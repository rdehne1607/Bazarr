# Build with docker build -f homelab-scim/Dockerfile homelab-scim
FROM alpine:3.23 AS cpp
RUN apk add --no-cache g++ curl bash ca-certificates
WORKDIR /src
COPY compile.sh model.cpp listener.cpp test.cpp ./
RUN bash compile.sh /out
FROM ghcr.io/rdehne1607/bazarr@sha256:3d51911dccd2f109f3496b65de3328a2e4ce917928da5e1eb74432b826753c98
COPY --from=cpp /out/directory.so /opt/scim/directory.so
COPY sitecustomize.py /opt/scim/sitecustomize.py
ENV PYTHONPATH=/opt/scim
