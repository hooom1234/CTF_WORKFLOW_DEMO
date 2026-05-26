# 🤖 AGENT BRIEFING — CTF Workspace Context
> อ่านไฟล์นี้ก่อนเสมอเมื่อเริ่ม session ใหม่

---

## 📚 ไฟล์ที่ต้องอ่านก่อนเริ่ม Session

| ไฟล์ | วัตถุประสงค์ |
|---|---|
| `~/Cheat_docs/AGENT_BRIEFING.md` | ← ไฟล์นี้ — context/environment |
| `~/Cheat_docs/CTF_WORKFLOW.md` | Workflow ละเอียดทุก phase |
| `~/Desktop/CTF_QUICKSTART.md` | Quick reference สำหรับผู้ใช้ |
| `~/Cheat_docs/skills/[skill]/SKILL.md` | Skill เฉพาะทางตาม category |

---

## 👤 About the User
- ชื่อ: Tawan
- OS: Kali Linux (XFCE) — ทำงานบน VirtualBox
- ระดับ: กำลังพัฒนาทักษะ CTF (Web, Crypto, Pwn, Misc)
- ภาษา: พูดไทย — ตอบเป็นภาษาไทยเสมอ

---

## 🗂️ Workspace Layout

```
$HOME/
├── Cheat_docs/                        # Knowledge Base
│   ├── AGENT_BRIEFING.md              # ← ไฟล์นี้
│   ├── 00_INDEX.md                    # Master index ทุก category
│   ├── Web_Exploit/                   # SQLi, XSS, SSRF, SSTI, JWT...
│   ├── Pwn_Binary/                    # BOF, ROP, Heap, Format String
│   ├── Cryptography/                  # RSA, AES, XOR, CyberChef Recipes
│   ├── Reverse_Engineering/           # Ghidra, IDA, APK, Anti-Debug
│   ├── Network_Forensics/             # Wireshark, pcap, Pivoting
│   ├── Privilege_Escalation/          # Linux/Windows PrivEsc, Docker Escape
│   ├── OSINT_Recon/                   # Google Dorks, Metadata, Stego
│   ├── Misc_Forensics/                # Magic Bytes, Volatility, Disk
│   ├── References/
│   │   ├── PayloadsAllTheThings/      # offline reference
│   │   ├── HackTricks/               # offline reference
│   │   ├── GTFOBins/                 # offline reference
│   │   ├── LOLBAS/                   # offline reference
│   │   └── ctf-skills/               # ljagiello/ctf-skills repo + install_ctf_tools.sh
│   └── install_missing_tools.sh      # ใช้ติดตั้ง tools ที่ขาด (ต้องการ sudo)
│
└── CTF_Workspace/
    ├── _TEMPLATE_CHALLENGE/           # Template — copy ทุกครั้งที่เริ่มโจทย์ใหม่
    │   ├── README.md                  # บันทึกชื่อโจทย์, URL, creds, flag
    │   ├── source/                    # ไฟล์โจทย์ที่ดาวน์โหลดมา
    │   ├── exploit/
    │   │   ├── exploit.py             # pwntools / exploit script หลัก
    │   │   └── notes.md
    │   ├── docker/                    # Sandbox environment
    │   └── artifacts/                 # pcap, dumps, screenshots
    ├── ACTIVE/                        # โจทย์ที่กำลังทำอยู่
    └── SOLVED/                        # โจทย์ที่แก้แล้ว
```

---

## 🧠 Agent Skills (ติดตั้งแล้ว)

Path: `~/Cheat_docs/skills/` (linked to `~/Desktop/.agents/skills/`)

| Skill | ใช้เมื่อ |
|---|---|
| `solve-challenge` | Orchestrator — ใช้ทุกครั้ง ให้มัน route ไปยัง skill ที่ถูก |
| `ctf-web` | SQLi, XSS, SSRF, SSTI, JWT, File Upload, LFI, Deserialization |
| `ctf-pwn` | Buffer Overflow, ROP, Heap, Format String, Shellcode |
| `ctf-crypto` | RSA, AES, XOR, ECC, Hash, Classical Ciphers |
| `ctf-reverse` | Ghidra, IDA, Anti-Debug, APK, WASM, VM |
| `ctf-forensics` | pcap, Memory Dump, Disk, Stego, Volatility |
| `ctf-osint` | Google Dork, Metadata, Username enum, Geolocation |
| `ctf-misc` | Encoding puzzles, Pyjail, Esoteric lang, QR |
| `ctf-malware` | Obfuscated scripts, C2 traffic, PE analysis |
| `ctf-writeup` | สร้าง writeup หลัง solve |

---

## 🔧 Tools & Environment

### Python Tools (ต้อง activate venv ก่อน)
```bash
source ~/.ctf-tools/venv/bin/activate
# หรือใช้ alias:
ctf-env
```

Tools ที่พร้อมใช้ใน venv:
- `pwntools` ✓
- `pycryptodome` ✓
- `z3-solver` ✓
- `gmpy2` ✓
- `ROPgadget` ✓
- `ropper` ✓
- `volatility3` ✓
- `oletools` ✓
- `lief` ✓
- `flask-unsign` ✓

### System Tools (ต้องการ sudo ถ้ายังไม่มี)
```bash
sudo apt-get install -y gdb ffmpeg strace ltrace jq apktool upx-ucl qrencode
# หรือรัน script:
bash ~/Cheat_docs/install_missing_tools.sh
```

### Shell Aliases (ใน ~/.bashrc)
```bash
ctf-env           # activate CTF venv
ctf               # cd CTF_Workspace/ACTIVE/
cheat             # cd Cheat_docs/
new-chall NAME    # สร้าง challenge folder ใหม่จาก template
chall-solved NAME EVENT  # ย้ายไป SOLVED/
ctf-status        # ตรวจสอบ tools ที่มี/ขาด
```

---

## 🚀 Agent Startup Checklist

เมื่อผู้ใช้เริ่ม session ใหม่สำหรับแก้โจทย์ CTF ให้ทำตามลำดับนี้:

1. **อ่านไฟล์นี้** (AGENT_BRIEFING.md) — เข้าใจ context
2. **อ่าน skill ที่เกี่ยวข้อง** ใน `~/Desktop/.agents/skills/[skill-name]/SKILL.md`
3. **ตรวจสอบโจทย์** — ขอข้อมูลจากผู้ใช้ถ้าขาด: URL, nc, ไฟล์แนบ, description
4. **สร้าง challenge folder** โดยใช้ `new-chall CATEGORY_NUM_name`
5. **วิเคราะห์โจทย์** ให้คำแนะนำแนวทางช่องโหว่ และโครงสร้าง Exploit พื้นฐาน
6. **ให้ผู้ใช้เป็นผู้ลงมือแก้โจทย์** Agent จะทำหน้าที่เป็นผู้ช่วยชี้แนะและช่วย Debug เพื่อประหยัด Token และให้ผู้ใช้ได้ฝึกฝน

---

## 📋 ข้อมูลที่ต้องขอจากผู้ใช้เมื่อเริ่มโจทย์

```
ชื่อโจทย์:     ?
Category:       web | pwn | crypto | rev | forensics | misc | osint | malware
URL / NC:       http://... หรือ nc chall.ctf.com 1337
Credentials:    username:password (ถ้ามี)
ไฟล์แนบ:       binary, source code, pcap, zip (ถ้ามี)
Description:    ข้อความจากโจทย์
Event/CTF name: PicoCTF, HackTheBoo, etc.
```

---

## ⚡ Quick Reference — Pwntools Template Path
```
~/CTF_Workspace/TOOLS/pwntools_template.py
~/CTF_Workspace/TOOLS/crypto_helpers.py
~/CTF_Workspace/TOOLS/web_fuzz_template.sh
```

---

## 📝 หมายเหตุสำหรับ Agent

- **ตอบเป็นภาษาไทยเสมอ** ยกเว้น code, command, และ technical terms
- **รับบทเป็นผู้ช่วยวิเคราะห์และชี้แนะ** ปล่อยให้ผู้ใช้เป็นคนเขียนและรัน Exploit script หลักเอง เพื่อประหยัด Token และส่งเสริมการเรียนรู้
- **ช่วยเหลือในการ Debug** หากผู้ใช้รัน Exploit แล้วติดปัญหา
- **ถ้าสำเร็จ** ให้ผู้ใช้รัน `chall-solved` เพื่อย้ายไป SOLVED/ และ Agent สามารถช่วยสรุป Writeup ได้
- **ถ้าติดตั้ง tool เพิ่มเติม** ให้อัปเดต `install_missing_tools.sh` ด้วย
