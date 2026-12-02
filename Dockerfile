FROM python:3@sha256:9a432b7f5e2d651c668113227e93fac71728470ccc792061e903c2f074741028

COPY /send-to-slack.py /

RUN pip install \
  slackclient

HEALTHCHECK CMD echo "healthcheck"

USER 1001

WORKDIR /
ENTRYPOINT ["/send-to-slack.py"]
