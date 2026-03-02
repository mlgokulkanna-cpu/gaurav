FROM python:3.11

WORKDIR /app

COPY app.py .

RUN mkdir /data

VOLUME /data

CMD ["python", "app.py"]