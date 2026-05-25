# ⚡ CTF Quick Start — Tawan's Cheatsheet

---

## 🟢 STEP 1 — เปิด Terminal แล้วรัน

```bash
source ~/.bashrc          # โหลด aliases (ทำทุกครั้งที่เปิด terminal ใหม่)
ctf-env                   # เปิด Python venv → pwntools, z3, gmpy2 พร้อมใช้
new-chall WEB_01_name     # สร้างโฟลเดอร์โจทย์ใหม่ (เปลี่ยน WEB_01_name)
```

### ตั้งชื่อโฟลเดอร์ตาม Pattern นี้:
| Category | ตัวอย่าง |
|---|---|
| Web | `WEB_01_login-bypass` |
| Pwn | `PWN_01_buffer-notes` |
| Crypto | `CRYPTO_01_rsa-small-e` |
| Rev | `REV_01_crackme` |
| Forensics | `FOR_01_suspicious-pcap` |
| Misc | `MISC_01_encodings` |

---

## 🟡 STEP 2 — บอก Agent ในแชท

คัดลอก template นี้แล้วกรอกข้อมูล:

```
อ่าน AGENT_BRIEFING.md แล้วเริ่มโจทย์ด้วยข้อมูลนี้:

ชื่อโจทย์:   [ชื่อโจทย์]
Category:    [web/pwn/crypto/rev/forensics/misc]
URL/NC:      [http://... หรือ nc host port]
Credentials: [user:pass ถ้ามี]
ไฟล์แนบ:    [binary/pcap/zip ถ้ามี — drag ใส่ ACTIVE/ชื่อด่าน/source/]
Description: [ข้อความจากโจทย์]
CTF Event:   [ชื่อ event]
```

---

## 🔵 STEP 3 — วิเคราะห์ & ลงมือทำ (Time Box: 2 ชม.)

**ส่วนของ Agent (ผู้ชี้แนะ):**
1. วิเคราะห์ช่องโหว่ และแนะนำแนวทาง (Methodology)
2. ให้ Hint/Snippet เบื้องต้น
3. ช่วย Debug โค้ดเมื่อติดปัญหา

**ส่วนของคุณ Tawan (ผู้ลงมือ):**
1. **[15 นาที]** สำรวจโจทย์เบื้องต้น (Triage)
2. **[30 นาที]** ลองเขียน Exploit ด้วยตัวเองที่ `exploit/exploit.py`
3. 📝 **จดบันทึก** Hypothesis และ Dead Ends ใน `exploit/notes.md` เสมอ
4. 🆘 **ติดขัด?** ส่ง Error หรือถาม Hint จาก Agent
5. ⏰ **เกิน 2 ชม.?** ตัดจบ แล้วนำไปเข้าหมวด Unsolved เพื่อศึกษาทีหลัง

---

## 🏆 STEP 4 — จบโจทย์ (Archive)

**ก่อน Archive:** อย่าลืมสรุป Vulnerability / Exploit Steps / Flag ลงใน `README.md`

**แบบที่ 1: ทำสำเร็จ (Solved)**
```bash
chall-solved CHALLENGE_NAME EVENT_NAME
```

**แบบที่ 2: ทำไม่สำเร็จ หรือหมดเวลา (Unsolved)**
```bash
chall-unsolved CHALLENGE_NAME EVENT_NAME
# 💡 อย่าลืมไปเพิ่มหัวข้อที่ต้องศึกษาต่อใน: ~/CTF_Workspace/to_study.md
```

---

## 🛠️ Shortcuts ที่ใช้บ่อย

```bash
ctf              # cd ไปที่ ACTIVE challenges
cheat            # cd ไปที่ Cheat_docs
ctf-status       # เช็ค tools ที่ติดตั้งแล้ว
ctf-env          # เปิด Python venv
new-chall NAME   # สร้างโฟลเดอร์โจทย์ใหม่
chall-solved     # ย้ายโจทย์ไป SOLVED/
chall-unsolved   # ย้ายโจทย์ไป SOLVED/UNSOLVED/
```

---

## 📂 Path สำคัญ

| สิ่งที่ต้องการ | Path |
|---|---|
| โจทย์ที่กำลังทำ | `~/CTF_Workspace/ACTIVE/` |
| โจทย์ที่แก้แล้ว | `~/CTF_Workspace/SOLVED/` |
| Cheat Sheets | `~/Cheat_docs/` |
| Template โจทย์ | `~/CTF_Workspace/_TEMPLATE_CHALLENGE/` |
| Reusable Tools | `~/CTF_Workspace/TOOLS/` |
| Agent Briefing | `~/Cheat_docs/AGENT_BRIEFING.md` |
| Workflow ละเอียด | `~/Cheat_docs/CTF_WORKFLOW.md` |

---

## 🆘 ถ้าเจอปัญหา

| ปัญหา | วิธีแก้ |
|---|---|
| `pwntools not found` | รัน `ctf-env` ก่อน |
| tool ไม่มี | `bash ~/Cheat_docs/install_missing_tools.sh` |
| alias ไม่ทำงาน | `source ~/.bashrc` |
| จำไม่ได้ว่า flag อยู่ไหน | เปิด `~/CTF_Workspace/ACTIVE/[ชื่อด่าน]/README.md` |
