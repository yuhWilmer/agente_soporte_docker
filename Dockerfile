# ==========================================
# Dockerfile: Agente de Soporte Inteligente
# Práctica 3: Mi Agente en un Contenedor
# ==========================================

# 1. Partir de la imagen base oficial de Python 3.12 (versión slim para menor peso)
FROM python:3.12-slim

# 2. Desactivar el buffering de Python para ver los mensajes y logs al instante
ENV PYTHONUNBUFFERED=1

# 3. Establecer /app como carpeta de trabajo dentro del contenedor
WORKDIR /app

# 4. Copiar solo requirements.txt para aprovechar la caché de capas de Docker
COPY requirements.txt .

# 5. Instalar dependencias sin guardar caché temporal de pip
RUN pip install --no-cache-dir -r requirements.txt

# 6. Copiar el script del agente a la carpeta de trabajo
COPY agente_soporte.py .

# 7. Comando principal del contenedor (soporta argumentos como --una-vez al final)
ENTRYPOINT ["python", "agente_soporte.py"]
