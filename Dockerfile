FROM python:3.12-slim-bookworm
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential \
        python3-greenlet \
        pip \
        git \
        wget \
        libgdal-dev \
        libcairo2 \
        libpango-1.0-0 \
        libpangocairo-1.0-0 \
    && rm -rf /var/lib/apt/lists/*
RUN pip install pipenv 
# COPY Pipfile Pipfile.lock ./
COPY . .
RUN pip install --upgrade pip pipenv
RUN echo "iniciando o instalacao dependências"
RUN pipenv install --deploy --system --verbose

RUN echo "iniciando o pipenv run..."
ENTRYPOINT ["sh", "-c", "alembic upgrade head && uvicorn main:app --host 0.0.0.0 --port 8000"]
