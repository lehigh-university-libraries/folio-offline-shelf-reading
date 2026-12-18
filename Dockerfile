FROM ghcr.io/lehigh-university-libraries/python3.13:main@sha256:a9b08d47f125c84febd07ed9a6e56d6ee0b4b89ab3f930f992df6684d568cfc1

COPY requirements.txt /app
RUN uv pip install \
   --break-system-packages \
   --system \
   -r /app/requirements.txt

COPY . /app

