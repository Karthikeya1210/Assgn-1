FROM python:3.10-slim

RUN apt-get update && apt-get install -y \
    default-jdk wget curl git openpyxl \
    && rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
ENV PATH=$PATH:$JAVA_HOME/bin

WORKDIR /app
COPY environment.yml .

RUN pip install --no-cache-dir \
    pyspark==3.5.0 scikit-learn==1.4.0 pandas==2.2.0 \
    numpy==1.26.3 matplotlib==3.8.2 seaborn==0.13.2 \
    mlflow==2.10.0 scipy==1.12.0 jupyterlab==4.1.0 \
    pyarrow==14.0.2 openpyxl==3.1.2

COPY . .

RUN mkdir -p data/{processed,models,checkpoints,samples,schemas,tableau_exports} \
             report/figures

EXPOSE 8888

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", \
     "--no-browser", "--allow-root", "--NotebookApp.token=''"]
