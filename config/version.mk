PRODUCT_VERSION_MAJOR = 17
PRODUCT_VERSION_MINOR = 0

# Increase Lunaris Version with each major release.
MATRIXXREVIVED_VERSION := 12.2.0

MATRIXXREVIVED_RELEASE_CODE := Protium

MATRIXXREVIVED_BUILD_TYPE := $(shell vendor/lineage/build/verifykeys.sh $(DEFAULT_SYSTEM_DEV_CERTIFICATE))

ifeq ($(WITH_GMS), true)
  MATRIXXREVIVED_BUILD_VARIANT := Gapps
else
  MATRIXXREVIVED_BUILD_VARIANT := Vanilla
endif

# Internal version
LINEAGE_VERSION := MatrixxRevived$(MATRIXXREVIVED_VARIANT)-v$(MATRIXXREVIVED_VERSION)-$(MATRIXXREVIVED_BUILD_TYPE)-$(LINEAGE_BUILD)-$(MATRIXXREVIVED_BUILD_VARIANT)-$(shell date +%Y%m%d-%H%M)

# Display version
LINEAGE_DISPLAY_VERSION := MatrixxRevived-$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR)-$(LINEAGE_BUILD)-v$(MATRIXXREVIVED_VERSION)

# LineageOS version properties
PRODUCT_PRODUCT_PROPERTIES += \
    ro.matrixxrevived.build.version=$(MATRIXXREVIVED_VERSION) \
    ro.matrixxrevived.display.version=$(LINEAGE_DISPLAY_VERSION) \
    ro.matrixxrevived.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.matrixxrevived.build.variant=$(MATRIXXREVIVED_BUILD_VARIANT) \
    ro.matrixxrevived.release.type=$(MATRIXXREVIVED_BUILD_TYPE) \
    ro.matrixxrevived.release.code=$(MATRIXXREVIVED_RELEASE_CODE) \
    ro.matrixxrevived.version=$(PRODUCT_VERSION_MAJOR).$(PRODUCT_VERSION_MINOR) \
    ro.modversion=$(MATRIXXREVIVED_VERSION)
