STARLIGHT_BUILD_DATE := $(shell date -u +%Y%m%d-%H%M)

STARLIGHT_PLATFORM_VERSION := 17.0

ifeq ($(filter Release Development Community, $(STARLIGHT_BUILDTYPE)),)
    STARLIGHT_BUILDTYPE := Community
endif

STARLIGHT_VERSION := $(STARLIGHT_BUILD)-$(STARLIGHT_PLATFORM_VERSION)-$(STARLIGHT_BUILDTYPE)-$(STARLIGHT_BUILD_DATE)
STARLIGHT_VERSION_PROP := seventeen

# Starlight Platform Version
PRODUCT_PRODUCT_PROPERTIES += \
    ro.starlight.build.date=$(STARLIGHT_BUILD_DATE) \
    ro.starlight.device=$(STARLIGHT_BUILD) \
    ro.starlight.version=Starlight-$(STARLIGHT_VERSION) \
    net.pixelos.version=$(STARLIGHT_VERSION_PROP)

# Updater
ifeq ($(IS_OFFICIAL),true)
    PRODUCT_PRODUCT_PROPERTIES += \
        net.pixelos.build_type=ci
endif
