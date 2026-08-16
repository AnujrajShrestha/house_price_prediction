FROM python:3.14.3

WORKDIR /main

COPY requirements.txt
RUN pip install -re requirements.txt .

COPY . .

EXPOSE 8000

CMD ['uvicorn','main:app','--host','0.0.0.0','--port'.'8000']