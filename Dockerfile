FROM node:20-slim

# sharp و jimp محتاجين شوية مكتبات نظام عشان يشتغلوا صح
RUN apt-get update && apt-get install -y --no-install-recommends \
    libvips-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# ننسخ package.json الأول عشان الكاش يبقى فعّال (npm install مايتكررش
# إلا لو الباكدجات اتغيرت)
COPY package*.json ./
RUN npm install --omit=dev

# دلوقتي ننسخ باقي المشروع كله - كل الملفات والمجلدات (chat/, assets/,
# إلخ) بتتنسخ هنا، ده بيمنع مشكلة "Cannot find module" لو ملف كان ناقص
COPY . .

# مجلدات لازم تكون موجودة حتى لو فاضية عشان الكود ميعملش error وقت الكتابة
RUN mkdir -p auth_info downloads chat/data

EXPOSE 8080

CMD ["npm", "start"]
