# Analisis Penjualan PT Sejahtera Bersama

Project BI Analyst (Bank Muamalat x Rakamin Academy): data penjualan 2020-2021.

## Hasil
- Total sales: $1,754,750.57
- Total qty: 11,654
- Total transaksi: 3,339
- Sales 2021 turun 7,8% dibanding 2020, terutama dari kategori Robots.

## Primary key
| Tabel | Primary key |
|---|---|
| Customers | CustomerID |
| Products | ProdNumber |
| Orders | OrderID |
| ProductCategory | CategoryID |

## Relationship
```mermaid
erDiagram
  CUSTOMERS ||--o{ ORDERS : CustomerID
  PRODUCTS ||--o{ ORDERS : ProdNumber
  PRODUCT_CATEGORY ||--o{ PRODUCTS : "CategoryID = Category"
```

## Isi repositori
- `index.html`: dashboard interaktif (buka di browser)
- `sql/`: query tabel master (BigQuery)
- `data/`: tabel master (email disamarkan)
- `report/`: presentasi

## Rekomendasi
1. Pulihkan penjualan Robots.
2. Tingkatkan retensi pelanggan.
3. Cross-selling dan bundling.
4. Fokus kampanye pada kota dengan sales tinggi.
