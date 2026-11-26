# Wraps the published monzo-credit-card-pot-sync image for Home Assistant.
# Pinned by digest (the :latest multi-arch index as of 2026-11-26).
FROM ghcr.io/theadamgalloway/monzo-credit-card-pot-sync@sha256:e39d666581dd504a9766e041e443e6479b8528a20871fdbd5538ce8ceaa5c0e4

# Patched copies of two upstream files: report the provider's error when an
# account link fails, instead of crashing with a 500. Remove once the fix is
# in the upstream image.
COPY overrides/app/domain/auth_providers.py ./app/domain/auth_providers.py
COPY overrides/app/web/auth.py ./app/web/auth.py

COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD ["/run.sh"]
