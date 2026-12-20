# Bazarr on Alpine

Run the standalone linux/amd64 image as UID and GID 1000. Persist /config and give this user write access to the volume. Use one volume per instance. 

```sh
podman run -d --name bazarr --cap-drop=all --security-opt=no-new-privileges \
  -v bazarr-config:/config:U -p 127.0.0.1:6767:6767 ghcr.io/rdehne1607/bazarr:media-alpine
```

Finish setup at http://127.0.0.1:6767/ before exposing the service. Use /media-settings for storage and OAuth. The settings key is under /config/media-native/Bazarr/admin.key. See [storage and OAuth](../STORAGE.md) for configuration and limitations. Keep databases local.

To rebuild from the committed checkout, run `bash alpine-media/build.sh` with rootless Podman, Bash, GNU tar, Git, curl, OpenSSL, Node 24, npm and Yarn Classic. The build script uses a temporary Alpine compiler container. The final image starts the application directly.

The image builds UnRAR 7.3.3 from the checksum-verified RARLAB source on Alpine. The executable is on PATH and its license is in /usr/share/licenses/unrar/license.txt. Run `bash alpine-media/test-unrar.sh ghcr.io/rdehne1607/bazarr:media-alpine` to verify the bundled RAR fixture offline with Bazarr's binary lookup and Python reader.
