FROM ghcr.io/rdehne1607/bazarr:library-keys-20261220@sha256:fd80f9c1ebe8cf227a0ec9f8e6a005778ee9b52611192e4c80bf177072b9e76b
USER root
RUN apk add --no-cache py3-psycopg2 && /app/venv/bin/python -c 'import psycopg2'
COPY bazarr/app/config.py /app/Bazarr/bazarr/app/
COPY bazarr/subtitles/tools/translate/services/lingarr_translator.py /app/Bazarr/bazarr/subtitles/tools/translate/services/
USER 1000:1000
COPY custom_libs/subliminal_patch/providers/whisperai.py /app/Bazarr/custom_libs/subliminal_patch/providers/
