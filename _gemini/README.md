# งานตรวจเล่มด้วย Gemini

สร้าง bundle ใหม่ทุกครั้งที่แก้เนื้อหาหรือ render PDF ใหม่ (`out/` ไม่ได้ commit)

```
Rscript R/make-gemini-bundle.R
```

ได้ไฟล์ใน `_gemini/out/`
- `book-full.md` ทั้งเล่มพร้อมโค้ด มีเลขบรรทัด (~260k token)
- `book-prose.md` ทั้งเล่มเฉพาะร้อยแก้ว เก็บ `#|` ไว้ (~200k token)
- `chapters/NN-*.md` ทีละบท บรรทัดแรกบอกชื่อ PDF ต้นฉบับ APS ที่ต้องแนบคู่กัน
- `pdf-parts/book-pXXX-YYY.pdf` PDF ฉบับพิมพ์แบ่งทีละ 50 หน้า
- `manifest.csv` ไฟล์ ↔ เลขบทในเล่ม ↔ PDF ต้นฉบับ

| งาน | แนบ | prompt | จำนวนรอบ |
|---|---|---|---|
| 1 ตรวจ PDF ทีละหน้า | `pdf-parts/` ทีละไฟล์ | `00` + `01` (แก้ `{START}`) | 11 |
| 2 เทียบต้นฉบับ APS | PDF ต้นฉบับ + `chapters/NN` | `00` + `02` | 32 |
| 3 ความสม่ำเสมอทั้งเล่ม | `book-prose.md` | `00` + `03` (3 pass ในแชตเดียว) | 1 |
| 4 ลิขสิทธิ์ R4PDE | `r4pde-source.md` + `book-full.md` | `00` + `04` | 1 |

ข้อควรจำ
- ใช้ Gemini รุ่น Pro ใน AI Studio (context ยาวพอ) หนึ่งแชตต่องานหนึ่งชิ้น ห้ามรวมหลายบทในแชตเดียวสำหรับงาน 2
- ถ้า Gemini ขึ้น `CONTINUE FROM #n` ให้ตอบ "continue"
- เก็บผลแต่ละรอบเป็น `_gemini/reports/<งาน>-<ส่วน>.md` แล้วส่งให้พี่ต้นข้าวตรวจทีละข้อก่อนแก้ อย่าให้ Gemini แก้ไฟล์เอง
- งาน 4 ต้อง clone https://github.com/emdelponte/epidemiology-R เองก่อน แล้วรันสคริปต์โดยใส่ path ของ clone
