
## 当次 Actions 结果

Diffuse：512×512、8spp、seed=7，三轮按1/4、4/1、1/4线程顺序。完整PPM和线性float图均字节一致。

单线程中位数 5814.105ms；四线程 2249.635ms；时间比 2.584。只代表当前runner，不保证加速。

Microfacet roughness=0.25：512×512、32spp、4线程、seed=7，9129.584665ms。

Microfacet roughness=0.65：512×512、32spp、4线程、seed=7，9010.338703ms。

间接光验证：128×128、64spp，非光源区域均值 full=0.179399 / direct=0.094514。
