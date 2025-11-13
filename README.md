# Synapsis AI Engineer Challenge – People Counting System

## 1. Database Design Overview

Desain database ini digunakan untuk menyimpan:
- Data deteksi objek/orang (waktu, bounding box, track_id)
- Data counting (event masuk/keluar polygon)
- Konfigurasi area polygon (dinamis atau fixed)

Database menggunakan **SQLite** agar sederhana, ringan, dan mudah dijalankan oleh reviewer tanpa instalasi server.

---

## 2. Database Schema (Tables)

### 2.1. Table: areas
Menyimpan definisi area polygon.

| Column | Type | Description |
|--------|------|-------------|
| id | integer | Primary key |
| name | text | Nama area |
| description | text | Keterangan |
| polygon_coords | text (JSON) | Koordinat polygon |
| created_at | text | Timestamp |
| updated_at | text | Timestamp |

---

### 2.2. Table: detections
Menyimpan hasil deteksi per frame.

| Column | Type | Description |
|--------|------|-------------|
| id | integer | Primary key |
| track_id | text | ID tracking |
| timestamp | text | Waktu deteksi |
| frame_index | int | Frame ke-berapa |
| bbox_x1, y1, x2, y2 | float | Bounding box |
| area_id | int | FK ke areas |
| is_inside | boolean | Apakah objek di dalam area |

---

### 2.3. Table: events
Event masuk/keluar area polygon.

| Column | Type | Description |
|--------|------|-------------|
| id | integer | Primary key |
| track_id | text | ID tracker |
| area_id | int | FK ke areas |
| timestamp | text | Waktu event |
| event_type | text | enter / exit |

---

## 3. ERD (Entity Relationship Diagram)

ERD menunjukkan hubungan:
- `areas (1) → detections (*)`
- `areas (1) → events (*)`

![Database ERD](diagram/database_diagram.png)

---

## 4. System Design Diagram

Diagram proses:

1. Video input dibaca frame-by-frame
2. Model YOLO mendeteksi objek `person`
3. Tracking memberi `track_id`
4. Centroid dicek apakah masuk polygon (Shapely)
5. Jika ada perubahan inside/outside, event dicatat
6. Semua data masuk ke SQLite DB
7. API akan membaca dari DB

![System Diagram](diagram/system_flow.png)

---

## 5. How System Receives Video Input & Detects Objects

Sistem membaca video (file atau RTSP) menggunakan OpenCV.  
Setiap frame diproses oleh YOLOv8 untuk mendeteksi objek.  
Setiap objek diberi tracking ID.  
Perubahan posisi relatif terhadap polygon menghasilkan event “enter/exit.”  
Semua data disimpan ke tiga tabel database.

---

## 6. Files Related to Challenge 1

- `diagram/database_diagram.png` → ERD
- `diagram/system_flow.png` → System Design
- `people_counting.db` → SQLite Database
- `README.md` (file ini)

