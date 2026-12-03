# Usar una imagen oficial de python en su version Alpine
FROM python:3.15-alpine

# Establecer el directorio de trabajo
WORKDIR /app

# Copiar los archivos de requerimientos y el código fuente al contenedor
COPY requirements.txt .

# Instalar las dependencias
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el resto del código fuente al contenedor
COPY calculadora.py .

# Eliminar carpetas innecesarias
RUN rm -rf venv

# Comando para ejecutar la aplicación
CMD ["python", "calculadora.py"]