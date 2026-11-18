
## 当次 Actions 结果

Diffuse：512×512、8spp、seed=7，三轮按1/4、4/1、1/4线程顺序。完整PPM和线性float图均字节一致。

单线程中位数 3745.907ms；四线程 1485.656ms；时间比 2.521。只代表当前runner，不保证加速。

Microfacet roughness=0.25：512×512、32spp、4线程、seed=7，5972.586886ms。

Microfacet roughness=0.65：512×512、32spp、4线程、seed=7，5987.321251ms。

间接光验证：128×128、64spp，非光源区域均值 full=0.177490 / direct=0.094456。
