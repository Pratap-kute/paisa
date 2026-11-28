ARG BASE_IMAGE=pratapkute/paisa:latest
FROM ${BASE_IMAGE}

USER root
RUN apk --no-cache add beancount
USER paisa

WORKDIR /home/paisa

CMD ["paisa", "serve"]
