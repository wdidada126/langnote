    def __init__(
        self,
        n_classes=1000,
        bn_param=(0.1, 1e-3),
        dropout_rate=0.1,
        base_stage_width=None,
        base_depth=(2, 2, 2, 2, 2),
        width_mult_list=1.0,
        ks_list=3,
        expand_ratio_list=6,
        depth_list=4,
        no_mix_layer=False,
        fuse_blk1=False,
        se_stages=None,
    ):

        self.width_mult_list = val2list(width_mult_list, 1)
        self.ks_list = val2list(ks_list, 1)
        self.expand_ratio_list = val2list(expand_ratio_list, 1)
        self.depth_list = val2list(depth_list, 1)
        self.base_stage_width = base_stage_width
        self.base_depth = base_depth

        self.width_mult_list.sort()
        self.ks_list.sort()
        self.expand_ratio_list.sort()
        self.depth_list.sort()

        if base_stage_width == "google":
            base_stage_width = [32, 16, 24, 32, 64, 96, 160, 320, 1280]
        elif base_stage_width == "proxyless":
            # ProxylessNAS Stage Width
            base_stage_width = [32, 16, 24, 40, 80, 96, 192, 320, 1280]
        elif base_stage_width == "mcunet384":
            base_stage_width = [32, 16, 24, 40, 80, 96, 192, 320, 384]

        input_channel = [
            make_divisible(base_stage_width[0] * width_mult, 8)
            for width_mult in self.width_mult_list
        ]
        first_block_width = [
            make_divisible(base_stage_width[1] * width_mult, 8)
            for width_mult in self.width_mult_list
        ]
        last_channel = [
            make_divisible(base_stage_width[-1] * width_mult, 8)
            if width_mult > 1.0
            else base_stage_width[-1]
            for width_mult in self.width_mult_list
        ]

        # first conv layer
        if len(input_channel) == 1:
            first_conv = ConvLayer(
                3,
                max(input_channel),
                kernel_size=3,
                stride=2,
                use_bn=True,
                act_func="relu6",
                ops_order="weight_bn_act",
            )
        else:
            first_conv = DynamicConvLayer(
                in_channel_list=val2list(3, len(input_channel)),
                out_channel_list=input_channel,
                kernel_size=3,
                stride=2,
                act_func="relu6",
            )
        # first block
        if len(first_block_width) == 1:
            first_block_conv = MBInvertedConvLayer(
                in_channels=max(input_channel),
                out_channels=max(first_block_width),
                kernel_size=3,
                stride=1,
                expand_ratio=1,
                act_func="relu6",
                no_dw=fuse_blk1,
            )
        else:
            first_block_conv = DynamicMBConvLayer(
                in_channel_list=input_channel,
                out_channel_list=first_block_width,
                kernel_size_list=3,
                expand_ratio_list=1,
                stride=1,
                act_func="relu6",
                no_dw=fuse_blk1,
            )
        first_block = MobileInvertedResidualBlock(first_block_conv, None)

        input_channel = first_block_width

        # inverted residual blocks
        self.block_group_info = []
        blocks = [first_block]
        _block_index = 1

        stride_stages = [2, 2, 2, 1, 2, 1]
        if depth_list is None:
            n_block_list = [2, 3, 4, 3, 3, 1]
            self.depth_list = [4, 4]
            print("Use MobileNetV2 Depth Setting")
        else:
            n_block_list = [
                max(self.depth_list) + self.base_depth[i] for i in range(5)
            ] + [1]

        width_list = []
        for base_width in base_stage_width[2:-1]:
            width = [
                make_divisible(base_width * width_mult, 8)
                for width_mult in self.width_mult_list
            ]
            width_list.append(width)

        if se_stages is None:
            se_stages = [False] * (len(base_stage_width) - 3)
            assert len(se_stages) == len(width_list)

        for width, n_block, s, use_se in zip(
            width_list, n_block_list, stride_stages, se_stages
        ):
            self.block_group_info.append([_block_index + i for i in range(n_block)])
            _block_index += n_block

            output_channel = width
            for i in range(n_block):
                if i == 0:
                    stride = s
                else:
                    stride = 1

                mobile_inverted_conv = DynamicMBConvLayer(
                    in_channel_list=val2list(input_channel, 1),
                    out_channel_list=val2list(output_channel, 1),
                    kernel_size_list=ks_list,
                    expand_ratio_list=expand_ratio_list,
                    stride=stride,
                    act_func="relu6",
                    use_se=use_se[i] if isinstance(use_se, list) else use_se,
                )

                if stride == 1 and input_channel == output_channel:
                    shortcut = IdentityLayer(input_channel, input_channel)
                else:
                    shortcut = None

                mb_inverted_block = MobileInvertedResidualBlock(
                    mobile_inverted_conv, shortcut
                )

                blocks.append(mb_inverted_block)
                input_channel = output_channel
        # 1x1_conv before global average pooling
        if no_mix_layer:  # remove mix layer to reduce model size
            feature_mix_layer = None
            if len(self.width_mult_list) == 1:
                classifier = LinearLayer(
                    max(input_channel), n_classes, dropout_rate=dropout_rate
                )
            else:
                classifier = DynamicLinearLayer(
                    in_features_list=input_channel,
                    out_features=n_classes,
                    bias=True,
                    dropout_rate=dropout_rate,
                )
        else:
            if len(last_channel) == 1:
                feature_mix_layer = ConvLayer(
                    max(input_channel),
                    max(last_channel),
                    kernel_size=1,
                    use_bn=True,
                    act_func="relu6",
                )
                classifier = LinearLayer(
                    max(last_channel), n_classes, dropout_rate=dropout_rate
                )
            else:
                feature_mix_layer = DynamicConvLayer(
                    in_channel_list=input_channel,
                    out_channel_list=last_channel,
                    kernel_size=1,
                    stride=1,
                    act_func="relu6",
                )
                classifier = DynamicLinearLayer(
                    in_features_list=last_channel,
                    out_features=n_classes,
                    bias=True,
                    dropout_rate=dropout_rate,
                )

        super(OFAMCUNets, self).__init__(
            first_conv, blocks, feature_mix_layer, classifier
        )

        # set bn param
        self.set_bn_param(momentum=bn_param[0], eps=bn_param[1])

        # runtime_depth
        self.runtime_depth = [len(block_idx) for block_idx in self.block_group_info]
