# ⛓ Blockchain Student Record System

**Department of Blockchain Technology — Malla Reddy University**
Batch B-03 | Guide: Ms. Manasa

---

## 📁 Project Structure

```
blockchain_srms/
├── Cargo.toml              ← Rust dependencies
├── src/
│   └── main.rs             ← Rust backend (blockchain + HTTP API)
├── blockchain_frontend.html ← Frontend (open in browser)
└── seed.sh                 ← Demo data script
```

---

## 🚀 How to Run

### Step 1 — Install Rust
```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source $HOME/.cargo/env
```

### Step 2 — Setup Project
```bash
mkdir blockchain_srms && cd blockchain_srms
mkdir src
# Copy Cargo.toml into blockchain_srms/
# Copy main.rs into blockchain_srms/src/
```

### Step 3 — Run the Backend
```bash
cargo run
# API starts at http://127.0.0.1:8080
```

### Step 4 — Open the Frontend
Open `blockchain_frontend.html` in your browser.
Make sure the backend is running first!

---

## 🔌 API Endpoints

| Method | Endpoint              | Description                        |
|--------|-----------------------|------------------------------------|
| GET    | `/`                   | API status                         |
| GET    | `/stats`              | Total blocks, students, validity   |
| GET    | `/chain`              | Full blockchain                    |
| GET    | `/chain/validate`     | Verify chain integrity             |
| GET    | `/students`           | All student records                |
| POST   | `/students`           | Add new student (mines new block)  |
| GET    | `/students/:id`       | Get student by UUID                |
| GET    | `/blocks/:index`      | Get block by index number          |

---

## 📨 POST /students — Request Body

```json
{
  "name": "Gunturi Tharani",
  "roll_number": "2411CS070018",
  "department": "Blockchain Technology",
  "email": "tharani@university.edu",
  "year": 2,
  "semester": 2,
  "attendance": 87.5,
  "certificates": ["Python Basics", "AWS Cloud Practitioner"],
  "grades": [
    { "subject": "Blockchain Fundamentals", "marks": 92.0, "grade": "A+" },
    { "subject": "Data Structures",         "marks": 85.0, "grade": "A"  },
    { "subject": "Cryptography",            "marks": 78.0, "grade": "B+" }
  ]
}
```

---

## ⛏ How the Blockchain Works

```
Block #0 (Genesis)
├── hash:          "00a3f8..."
├── previous_hash: "0"
└── data:          Genesis record

        ↕ linked via hash

Block #1 (First Student)
├── hash:          "00b91c..."  ← SHA-256 of (index + timestamp + data + prev_hash + nonce)
├── previous_hash: "00a3f8..."  ← must match Block #0 hash exactly
└── data:          StudentRecord { name, grades, attendance... }

        ↕

Block #2 (Second Student)
├── hash:          "00d44e..."
├── previous_hash: "00b91c..."
└── data:          StudentRecord { ... }
```

### Proof of Work
Each block is **mined** — the server increments a `nonce` until the SHA-256 hash starts with `"00"`. This makes tampering computationally expensive.

### Tamper Detection
`GET /chain/validate` recomputes every block's hash from scratch. Any alteration to stored data — even one character — produces a completely different hash, immediately flagging the tampering.

---

## 🛠 Tech Stack

| Layer    | Technology                          |
|----------|-------------------------------------|
| Backend  | Rust (stdlib only — TcpListener)    |
| Hashing  | SHA-256 via `sha2` crate            |
| IDs      | UUID v4 via `uuid` crate            |
| Encoding | `hex` crate                         |
| Frontend | Vanilla HTML / CSS / JavaScript     |
| Fonts    | Space Mono + DM Sans (Google Fonts) |

---

## 👥 Team

| Name                        | Roll Number   |
|-----------------------------|---------------|
| Gunturi Tharani             | 2411CS070018  |
| Tumu Sai Surya Sri Manohar  | 2411CS070035  |
| Baswa Rupesh Satya Sai Ram  | 2411CS070005  |
| Uppari Praveen              | 2411CS070067  |

**Guide:** Ms. Manasa
"# blockchain" 
