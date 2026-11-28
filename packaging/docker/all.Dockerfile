ARG BASE_IMAGE=pratapkute/paisa:latest
FROM ${BASE_IMAGE}

USER root
RUN apk --no-cache add hledger beancount
USER paisa

WORKDIR /home/paisa

CMD ["paisa", "serve"]
