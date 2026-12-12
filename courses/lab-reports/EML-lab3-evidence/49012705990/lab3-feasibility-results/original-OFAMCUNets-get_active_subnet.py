    def get_active_subnet(self, preserve_weight=True):
        def get_or_copy_subnet(m, **kwargs):
            if hasattr(m, "get_active_subnet"):
                out = m.get_active_subnet(preserve_weight=preserve_weight, **kwargs)
            else:
                out = copy.deepcopy(m)
            return out

        first_conv = get_or_copy_subnet(self.first_conv, in_channel=3)
        input_channel = first_conv.out_channels

        blocks = [
            MobileInvertedResidualBlock(
                get_or_copy_subnet(
                    self.blocks[0].mobile_inverted_conv, in_channel=input_channel
                ),
                copy.deepcopy(self.blocks[0].shortcut),
            )
        ]

        input_channel = blocks[0].mobile_inverted_conv.out_channels

        # blocks
        for stage_id, block_idx in enumerate(self.block_group_info):
            depth = self.runtime_depth[stage_id]
            active_idx = block_idx[:depth]
            stage_blocks = []
            for idx in active_idx:
                stage_blocks.append(
                    MobileInvertedResidualBlock(
                        self.blocks[idx].mobile_inverted_conv.get_active_subnet(
                            input_channel, preserve_weight
                        ),
                        copy.deepcopy(self.blocks[idx].shortcut),
                    )
                )
                input_channel = stage_blocks[-1].mobile_inverted_conv.out_channels
            blocks += stage_blocks

        feature_mix_layer = get_or_copy_subnet(
            self.feature_mix_layer, in_channel=input_channel
        )
        input_channel = (
            feature_mix_layer.out_channels
            if feature_mix_layer is not None
            else input_channel
        )
        classifier = get_or_copy_subnet(self.classifier, in_features=input_channel)

        _subnet = MCUNets(first_conv, blocks, feature_mix_layer, classifier)
        _subnet.set_bn_param(**self.get_bn_param())
        return _subnet
