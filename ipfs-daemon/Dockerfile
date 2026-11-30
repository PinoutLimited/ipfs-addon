ARG BUILD_FROM
FROM $BUILD_FROM
USER root

WORKDIR /

RUN apk add --no-cache "kubo~0.35.0"

# Copy data for add-on
COPY run.sh /
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
