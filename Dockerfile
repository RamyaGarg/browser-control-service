# Stateless Browser Control Service
# Python 3.11 + Chrome + Firefox bundled, so /start works in unprivileged
# containers (Render/Railway) where the browser sandboxes must be disabled.
FROM python:3.11-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
        ca-certificates fonts-liberation libasound2 libatk-bridge2.0-0 libatk1.0-0 \
        libcups2 libdbus-1-3 libgbm1 libgtk-3-0 libnspr4 libnss3 \
        libxcomposite1 libxdamage1 libxext6 libxrandr2 wget xdg-utils \
    && rm -rf /var/lib/apt/lists/*

RUN wget -q -O /tmp/chrome.deb https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
    && apt-get update && apt-get install -y /tmp/chrome.deb && rm -f /tmp/chrome.deb \
    && ln -sf /opt/google/chrome/chrome /usr/bin/google-chrome

RUN apt-get update && apt-get install -y --no-install-recommends firefox-esr \
    && ln -sf /usr/bin/firefox-esr /usr/bin/firefox && rm -rf /var/lib/apt/lists/*

RUN useradd -m -u 1000 app && mkdir -p /tmp/browser_sessions && chown -R app:app /tmp/browser_sessions

USER app
WORKDIR /app

COPY requirements.txt ./requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

ENV PORT=8000 \
    NO_BROWSER_SANDBOX=1

EXPOSE 8000

CMD ["python", "backend/main.py"]
