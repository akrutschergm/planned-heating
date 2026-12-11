FROM python:3.13-alpine

WORKDIR /code

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY src/ .

RUN mkdir -p /data
VOLUME /data
EXPOSE 8000

ENTRYPOINT ["python", "main.py", "-d", "/data", "--web-port", "8000"]
