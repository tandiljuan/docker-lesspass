FROM python:alpine

RUN python -m pip install lesspass

COPY entry.sh /usr/local/bin/

ENTRYPOINT ["entry.sh"]
