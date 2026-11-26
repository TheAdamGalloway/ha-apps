# Wraps the published monzo-credit-card-pot-sync image for Home Assistant.
# Pinned by digest (the :latest multi-arch index as of 2026-11-26).
FROM ghcr.io/theadamgalloway/monzo-credit-card-pot-sync@sha256:e39d666581dd504a9766e041e443e6479b8528a20871fdbd5538ce8ceaa5c0e4

COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD ["/run.sh"]
