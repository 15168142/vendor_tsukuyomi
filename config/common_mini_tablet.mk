# Inherit some common lineage stuff.
$(call inherit-product, vendor/lineage/config/common_mini_tablet.mk)

# Define tablet-specific variables
TARGET_IS_TABLET := true

# Inherit some common Starlight stuff.
$(call inherit-product, vendor/starlight/config/common.mk)
