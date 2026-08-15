FROM pytorch/pytorch:2.10.0-cuda13.0-cudnn9-runtime

ENV HOSTNAME='comfyui-gpu'
ENV PIP_BREAK_SYSTEM_PACKAGES=1
ENV MAX_CONTINUOUS_TASK=5
ENV TASK_NUMBER=1
ENV COMYUI_LIMI_NUMBER=2

WORKDIR /workspace

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        gcc \
        python3-dev \
        build-essential \
        libglib2.0-0 \
        redis-server \
        supervisor \
        tmux \
        vim \
        libmagickwand-dev \
        libgl1 \
        git \
        git-lfs \
        wget \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt /tmp/requirements.txt

COPY conf /workspace/conf

RUN pip config set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple

RUN python -m pip install pip -U && python -m pip install -r /tmp/requirements.txt && \
    rm -f /tmp/requirements.txt && mkdir -p /workspace/logs

RUN mkdir -p /etc/supervisor/conf.d

RUN mv /workspace/conf/redis.conf /etc/redis/redis.conf

RUN mv /workspace/conf/redis-service.conf /etc/supervisor/conf.d/