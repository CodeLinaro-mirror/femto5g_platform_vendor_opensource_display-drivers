load(":display_modules.bzl", "display_driver_modules")
load(":display_driver_build.bzl", "define_target_variant_modules")
load(":target_variants.bzl", "get_all_variants")

def define_shikra_tiny():
    for (t, v) in get_all_variants():
        if t == "shikra_tiny":
            define_target_variant_modules(
                target = t,
                variant = v,
                registry = display_driver_modules,
                modules = [
                    "msm_drm",
                    "lt9611uxd",
                ],
                config_options = [
                    "CONFIG_DRM_MSM_SDE",
                    "CONFIG_SYNC_FILE",
                    "CONFIG_DRM_MSM_DSI",
                    "CONFIG_MDSS_HFI_ADAPTER",
                    "CONFIG_MDSS_HFI",
                    "CONFIG_QCOM_MDSS_PLL",
                    "CONFIG_THERMAL_OF",
                    "CONFIG_DRM_LT9611UXD",
                    "CONFIG_MSM_EXT_DISPLAY",
                    "CONFIG_DRM_MSM_LOW_MEM_FOOTPRINT",
                ],
           )
