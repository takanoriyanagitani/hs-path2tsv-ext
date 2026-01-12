FROM haskell:9.12.2-slim-bookworm AS builder
RUN echo cabal update date: 2026-01-05
RUN cabal update --verbose=2

WORKDIR /hs-path2tsv-ext
COPY --link ./hs-path2tsv-ext.cabal ./
RUN cabal update --verbose=2
RUN cabal build --only-dependencies
COPY --link ./app/ ./app/

RUN cabal build
RUN cp $( cabal list-bin hs-path2tsv-ext | fgrep --max-count=1 hs-path2tsv-ext ) /usr/local/bin/
RUN which hs-path2tsv-ext
RUN find . -type f | hs-path2tsv-ext | sort


FROM debian:bookworm-slim
COPY --link --from=builder /usr/local/bin/hs-path2tsv-ext /usr/local/bin/

CMD ["/usr/local/bin/hs-path2tsv-ext"]
