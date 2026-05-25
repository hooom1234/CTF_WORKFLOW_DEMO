# 🔄 CTF Workflow — Agent Reference Guide
> ไฟล์นี้สำหรับ Agent อ่านเพื่อทำความเข้าใจ workflow การทำงานทั้งหมด

---

## Phase 0 — Session Start (ทำทุกครั้ง)

เมื่อผู้ใช้บอกว่าจะเริ่มโจทย์ CTF ให้ทำตามลำดับนี้:

```
1. อ่าน ~/Cheat_docs/AGENT_BRIEFING.md       → เข้าใจ context และ environment
2. อ่าน ~/Cheat_docs/CTF_WORKFLOW.md          → ไฟล์นี้ เข้าใจ workflow
3. อ่าน SKILL.md ของ skill ที่เกี่ยวข้อง    → ~/Desktop/.agents/skills/[skill]/SKILL.md
4. ขอข้อมูลโจทย์จากผู้ใช้ถ้ายังไม่มี
```

---

## Phase 1 — Information Gathering

### ข้อมูลที่ต้องได้จากผู้ใช้ก่อนเริ่ม:

```yaml
challenge_name: ""        # ชื่อโจทย์
category: ""              # web | pwn | crypto | rev | forensics | misc | osint | malware
url_or_nc: ""             # http://... หรือ nc host port
credentials: ""           # user:pass (ถ้ามี)
files: []                 # binary, pcap, zip, source code ฯลฯ
description: ""           # ข้อความ description จากโจทย์
ctf_event: ""             # ชื่อ event เช่น PicoCTF2026
```

### ถ้าผู้ใช้ให้ข้อมูลไม่ครบ ให้ถามเพิ่มเติม:
- URL / nc address คืออะไร?
- มีไฟล์ให้ดาวน์โหลดไหม?
- โจทย์บอกว่าอะไร (description)?

---

## Phase 2 — Triage & Category Routing

### Decision Tree:

```
มี URL/web app?
  YES → ctf-web skill
    ├── มี login form      → SQLi, Auth bypass
    ├── มี file upload     → File Upload bypass
    ├── มี URL parameter   → LFI, SSRF, SQLi
    ├── มี template engine → SSTI
    └── มี JWT token       → JWT attacks

มี binary/nc ที่รับ input?
  YES → ctf-pwn skill
    ├── x64 ELF           → Buffer overflow, ROP
    ├── มี format string  → Format string exploit
    └── มี heap alloc     → Heap exploitation

มี ciphertext/math/number?
  YES → ctf-crypto skill
    ├── มี n, e, c        → RSA attacks
    ├── มี AES + IV       → AES attacks (ECB/CBC)
    └── มี XOR pattern    → XOR analysis

มีไฟล์ binary ให้วิเคราะห์?
  YES → ctf-reverse skill
    ├── ELF/PE            → Ghidra / IDA
    ├── APK               → jadx / apktool
    └── obfuscated        → de-obfuscation

มี pcap / memory dump / disk image?
  YES → ctf-forensics skill
    ├── .pcap             → Wireshark / tshark
    ├── memory.dmp        → Volatility3
    └── disk image        → Autopsy / testdisk

มีไฟล์ภาพ / เสียง / ไฟล์แปลกๆ (Stego)?
  YES → ctf-forensics (stego)
    ├── .png/.jpg         → stegsolve, zsteg, steghide
    ├── .wav/.mp3         → sonic visualizer, spectrogram
    └── QR code           → ctf-misc

ไม่ชัดเจน / ผสม?
  → ctf-misc skill (encoding, pyjail, stego, QR)
```

---

## Phase 3 — Execution

### 3.0 Time Budget (แนะนำ)
| Phase | เวลา |
|---|---|
| Triage + Initial recon | 15 นาที |
| First exploit attempt | 30 นาที |
| ถ้ายังไม่คืบ → ขอ Hint จาก Agent | - |
| ถ้าเกิน 2 ชั่วโมง → skip (ย้ายไป Unsolved) | - |

### 3.1 สร้าง Challenge Workspace
```bash
new-chall [CATEGORY]_[NUM]_[slug]
# โครงสร้างที่ได้:
# ~/CTF_Workspace/ACTIVE/WEB_01_login-bypass/
#   ├── README.md
#   ├── source/       ← ไฟล์โจทย์
#   ├── exploit/
#   │   ├── exploit.py
#   │   └── notes.md
#   ├── docker/
#   └── artifacts/
```

### 3.2 Activate Python Environment
```bash
source ~/.ctf-tools/venv/bin/activate
# หรือ alias:
ctf-env
```

### 3.3 การวิเคราะห์และชี้แนะโดย Agent (Agent's Role)

Agent จะ **ไม่ลงมือเขียน Exploit แบบเต็มรูปแบบ** เพื่อประหยัด Token และส่งเสริมให้ผู้เล่นเรียนรู้ โดย Agent จะทำหน้าที่:
1. อธิบายกลไกของช่องโหว่ที่พบ
2. แนะนำลำดับขั้นตอนการโจมตี (Methodology)
3. ให้ Hint, ทริก หรือ Snippet โค้ดสั้นๆ ที่จำเป็น
4. ดึงข้อมูลอ้างอิงจาก `Cheat_docs/` เพื่อให้ผู้เล่นไปศึกษาและลงมือทำเอง

### 3.4 การลงมือปฏิบัติโดยผู้เล่น (Player's Role)

ผู้เล่นจะเป็นคนเขียน Exploit หลัก โดยบันทึกไว้ที่:
```
~/CTF_Workspace/ACTIVE/[ชื่อด่าน]/exploit/exploit.py
```
**การ Iterate จนกว่าจะได้ Flag**:
1. ผู้เล่นรัน Exploit ด้วยตนเอง
2. หากเจอ Error หรือไม่ได้ Flag ผู้เล่นจะส่ง Error กลับมาให้ Agent
3. Agent ช่วย Debug, วิเคราะห์สาเหตุ และแนะนำทางแก้
4. ทำซ้ำจนกว่าจะได้ Flag
```

---

## Phase 4 — Flag Capture & Wrap Up

### 4.1 บันทึก Flag
เพิ่ม flag ใน `README.md` ของ challenge:
```markdown
## Flag
\`\`\`
picoCTF{example_flag_here}
\`\`\`
```

### 4.2 Archive Challenge (Solved / Unsolved)
ถ้าได้ Flag (Solved):
```bash
chall-solved [CHALLENGE_FOLDER] [EVENT_NAME]
# ตัวอย่าง:
chall-solved WEB_01_login-bypass PicoCTF2026
```
ถ้าทำไม่สำเร็จหรือหมดเวลา (Unsolved):
```bash
chall-unsolved [CHALLENGE_FOLDER] [EVENT_NAME]
# แล้วอย่าลืมไปจด Knowledge Gap ไว้ที่:
# ~/CTF_Workspace/to_study.md
```

### 4.3 สร้าง Writeup (ถ้าผู้ใช้ต้องการ)
```
ใช้ ctf-writeup skill
อ่าน ~/Desktop/.agents/skills/ctf-writeup/SKILL.md
```

---

## Quick Reference — Common Commands

### Web Testing
```bash
# Directory bruteforce
ffuf -u http://target/FUZZ -w /usr/share/wordlists/dirb/common.txt -mc 200,301,302

# SQLi quick test
sqlmap -u "http://target/?id=1" --batch --dbs --level 2

# Request inspection
curl -v -X POST http://target/login -d "user=admin&pass=test"
```

### Pwn
```bash
# Binary info
checksec ./binary
file ./binary
strings ./binary | grep -i flag

# Find offset
python3 -c "from pwn import *; print(cyclic(200))"
```

### Crypto
```bash
# Identify hash
haiti [hash]

# Crack hash
hashcat -a 0 -m 0 hash.txt /usr/share/wordlists/rockyou.txt

# RSA tool
RsaCtfTool --publickey pub.pem --uncipherfile cipher.bin
```

### Forensics
```bash
# File type
file suspicious_file
xxd suspicious_file | head -20

# Strings extraction
strings -n 8 binary_file | grep -i flag

# pcap
tshark -r capture.pcap -Y "http" -T fields -e http.request.uri

# Volatility
python3 -m volatility3.vol -f memory.dmp windows.pslist
```

---

## หมายเหตุสำคัญสำหรับ Agent

1. **ตอบเป็นภาษาไทยเสมอ** (ยกเว้น code/command/technical term)
2. **เป็นเพียงผู้ชี้แนะ** ให้ผู้เล่นเป็นคนลงมือเขียนและรัน Exploit เองเสมอ
3. **ช่วย Debug เป็นหลัก** เมื่อผู้เล่นส่ง Error กลับมาให้วิเคราะห์
4. **ถ้าต้องการ tool ที่ไม่มี** → บอกผู้ใช้ให้รัน `bash ~/Cheat_docs/install_missing_tools.sh`
5. **ถ้า Python package ขาด** → แนะนำผู้เล่นรัน `pip install [package]` ใน ctf-env venv
6. **ถ้า stuck** → เสนอ technique หรือมุมมองอื่นจาก Cheat_docs ให้ผู้เล่นพิจารณา

---

## ไฟล์ Agent ที่ต้องอ่านในแต่ละ Session

```
~/Cheat_docs/AGENT_BRIEFING.md    ← context/environment ทั้งหมด
~/Cheat_docs/CTF_WORKFLOW.md      ← ไฟล์นี้ — workflow
~/Desktop/CTF_QUICKSTART.md       ← quick reference สำหรับผู้ใช้
~/Desktop/.agents/skills/[skill]/SKILL.md  ← skill เฉพาะทาง
```
