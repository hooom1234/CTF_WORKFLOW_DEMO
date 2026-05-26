# 🛡️ CTF Knowledge Base & Workspace Workflow

คลังเก็บข้อมูล Cheat Sheets สำเร็จรูปสำหรับลุยโจทย์ CTF (Capture The Flag) พร้อมระบบ Workspace Workflow และ Automation CLI Scripts ที่ออกแบบมาเพื่อการทำงานร่วมกับ AI Coding Agent (เช่น Cursor, Claude Code, Antigravity) ให้มีประสิทธิภาพและเป็นระบบสูงสุด

---

## 📌 ภาพรวม (Overview)
Repository นี้คือศูนย์กลางความรู้เกี่ยวกับการทำโจทย์ CTF ในหลากหลายหมวดหมู่ ร่วมกับการนำระบบ **Structured Workflow** มาใช้ในการจัดการความรู้, การทำงานแบบจำกัดเวลา (Time Boxing), และการบันทึกขั้นตอนแนวคิด (Hypothesis Logging) เพื่อไม่ให้หลงทิศทางระหว่างการวิเคราะห์ช่องโหว่ โดยมีระบบ Automation Scripts คอยอำนวยความสะดวกในการจัดสรรโครงสร้างโฟลเดอร์สำหรับโจทย์แต่ละข้อ

---

## 🗂️ ส่วนประกอบหลักในคลังความรู้ (Key Components)

### 1. หมวดหมู่ Cheat Sheets ตามสายโจทย์ (CTF Categories)
คลังความรู้แยกตาม Category ชัดเจน พร้อมไฟล์ดัชนีนำทาง:
*   **Web Exploit:** SQLi, XSS, SSRF, SSTI, Deserialization, File Upload Bypass, JWT Attacks, XXE, Path Traversal
*   **Pwn / Binary:** Buffer Overflow (BOF), ROP Chain, Heap Exploitation, Format String Attacks
*   **Reverse Engineering:** Ghidra Tips, IDA Pro, Anti-Debugging, Assembly x86-64, Android APK Analysis
*   **Cryptography:** RSA, AES, XOR, Elliptic Curve Cryptography (ECC), CyberChef Recipes
*   **Privilege Escalation:** Linux/Windows Privilege Escalation, Docker Escape, Active Directory Attacks
*   **OSINT & Recon:** Google Dorking, Image/Metadata Analysis, Steganography
*   **Network & Misc Forensics:** Wireshark Packet Analysis, Network Pivoting, Memory & Disk Forensics, File Magic Headers

### 2. คลังอ้างอิงออฟไลน์ (Offline References)
รวบรวมคลังความรู้ยอดนิยมในวงการ Cyber Security เพื่อให้สามารถเรียกค้นหาแบบ Offline ได้ทันทีโดยไม่ต้องต่ออินเทอร์เน็ต:
*   📂 [PayloadsAllTheThings](References/PayloadsAllTheThings/) - รวม Payloads ยอดนิยมสำหรับทำเว็บและช่องโหว่ทั่วไป
*   📂 [HackTricks](References/hacktricks/) - คลังความรู้แนวการทำ Pentesting และ CTF ที่ใหญ่ที่สุด
*   📂 [GTFOBins](References/GTFOBins.github.io/) - รวบรวม Unix Binaries สำหรับอ้อมขีดจำกัดสิทธิ์ (PrivEsc)
*   📂 [LOLBAS](References/LOLBAS/) - Windows Binaries ที่สามารถนำมาประยุกต์ใช้เพื่อการรันโค้ดและยกระดับสิทธิ์

### 3. Agent Integration Workflow
กำหนดขอบเขตและกรอบการทำงานระหว่าง **ผู้ใช้งาน (Tawan)** และ **AI Agent (ผู้ชี้แนะ)**:
*   📄 **[AGENT_BRIEFING.md](./AGENT_BRIEFING.md)**: บรีฟสั้นๆ เพื่อป้อนสติและสร้างความคุ้นเคยเกี่ยวกับ Workspace ให้กับ Agent ในทุกๆ แชทเปิดใหม่
*   📄 **[CTF_WORKFLOW.md](./CTF_WORKFLOW.md)**: รายละเอียดขั้นตอนการดำเนินงานตั้งแต่เริ่มวิเคราะห์โจทย์ (Triage), การตั้งสมมติฐาน (Hypothesis), การแยกทางตัน (Dead Ends), จนถึงขั้นตอนการ Archive สรุปคำตอบ

### 4. Automation CLI Scripts & Terminal Aliases
สคริปต์สำหรับการ Setup สภาพแวดล้อมและ Shortcuts ใน Terminal เพื่อทำงานด่วน เช่น:
*   `ctf-env`: เปิดใช้งาน Python Virtual Environment (pwntools, z3-solver, gmpy2)
*   `new-chall <NAME>`: สร้างโฟลเดอร์โจทย์พร้อมแบ่งหมวดหมู่และวางเทมเพลตมาตรฐาน
*   `chall-solved <NAME> <EVENT>`: ย้ายโจทย์ที่เคลียร์แล้วเข้าหมวดจัดเก็บ (Archive)
*   `chall-unsolved <NAME> <EVENT>`: ย้ายโจทย์ที่หมดเวลาหรือทำไม่สำเร็จไปศึกษาภายหลัง

---

## 📂 โครงสร้างโฟลเดอร์ (Directory Structure)

```text
.
├── .agents/                    # ค่ากำหนดและตัวเสริมสำหรับ AI Coding Agent (Agent Skills)
│   ├── skills/
│   │   ├── ctf-crypto          # สกิลวิเคราะห์และทำโจทย์ Cryptography
│   │   ├── ctf-forensics       # สกิลวิเคราะห์และทำโจทย์ Forensics
│   │   ├── ctf-malware         # สกิลวิเคราะห์และทำโจทย์ Malware Analysis
│   │   ├── ctf-misc            # สกิลวิเคราะห์และทำโจทย์ Misc / Pyjail / Encodings
│   │   ├── ctf-osint           # สกิลวิเคราะห์และทำโจทย์ OSINT / Recon
│   │   ├── ctf-pwn             # สกิลวิเคราะห์และทำโจทย์ Pwn / Binary Exploitation
│   │   ├── ctf-reverse         # สกิลวิเคราะห์และทำโจทย์ Reverse Engineering
│   │   ├── ctf-web             # สกิลวิเคราะห์และทำโจทย์ Web Exploitation
│   │   ├── ctf-writeup         # สกิลสรุปและเขียน Writeup
│   │   ├── git-commit          # สกิลช่วยเขียน commit message ในรูปแบบ Conventional Commits
│   │   ├── readme-i18n         # สกิลจัดการแปลเอกสาร README หลายภาษา
│   │   └── solve-challenge     # สกิลวิเคราะห์และตรวจสอบโจทย์เพื่อหาแนวทาง
│   └── workflows/
│       └── ctf.md              # เวิร์กโฟลว์จำลองสำหรับเริ่มโจทย์ CTF
├── Cryptography/               # สรุปสูตรและเทคนิคการถอดรหัส (Crypto)
├── Misc_Forensics/             # เทคนิคการสืบค้นและกู้คืนไฟล์ (Forensics / Misc)
├── Network_Forensics/          # การวิเคราะห์ Network Packet และการเจาะระบบเครือข่าย
├── OSINT_Recon/                # วิธีการสืบค้นข้อมูลจากแหล่งเปิดและการทำภารกิจหาพิกัด
├── Privilege_Escalation/       # คู่มือยกระดับสิทธิ์ (PrivEsc) ทั้งบน Windows/Linux
├── Pwn_Binary/                 # การวิเคราะห์และเขียนสคริปต์เจาะ Binary / Exploit
├── References/                 # คลังความรู้อ้างอิงภายนอก (แบบ Offline)
├── Reverse_Engineering/        # เทคนิคการย้อนกระบวนการโปรแกรม (Ghidra, IDA, Assembly)
├── Web_Exploit/                # คู่มือหาช่องโหว่เว็บบอร์ดและ API
├── 00_INDEX.md                 # หน้าสารบัญหลัก
├── AGENT_BRIEFING.md           # บรีฟแนวทางการทำงานของ AI Agent
├── CTF_QUICKSTART.md           # ขั้นตอนการลุยโจทย์แบบด่วนสำหรับคุณ Tawan
├── CTF_WORKFLOW.md             # ข้อตกลงและกระบวนการทำงานแบบเต็มรูปแบบ
├── install_missing_tools.sh    # สคริปต์เช็คและติดตั้งเครื่องมือหลักที่อาจขาดหายในระบบ
└── skills-lock.json            # ไฟล์ล็อกเวอร์ชันของ Agent Skills
```

---

## 🚀 เริ่มต้นใช้งานด่วน (Quick Start)

1.  **โหลด Config คำสั่ง (Aliases):**
    ```bash
    source ~/.bashrc
    ```
2.  **เปิดใช้ Python Environment:**
    ```bash
    ctf-env
    ```
3.  **สร้างโจทย์ข้อใหม่:**
    ```bash
    new-chall WEB_01_login-bypass
    ```

---

## 🤝 การแชร์และการส่งต่องาน (For Collaborators)
สำหรับใครที่ได้รับแชร์ Repository นี้ไป:
1.  แนะนำให้อ่าน **[CTF_QUICKSTART.md](./CTF_QUICKSTART.md)** เพื่อทำความเข้าใจลำดับขั้นตอนการเริ่มเขียน Exploit
2.  หากใช้งานร่วมกับ AI Coding Agent สามารถ Copy เนื้อหาใน **[AGENT_BRIEFING.md](./AGENT_BRIEFING.md)** ส่งเป็น Prompt แรกสุดในแชท เพื่อให้ตัว Agent เข้าใจโครงสร้างไดเรกทอรีนี้ได้อย่างสมบูรณ์แบบ

---

## 🎖️ แหล่งข้อมูลอ้างอิงและเครดิต (Credits & References)
คลังข้อมูลอ้างอิงภายนอก (References) และชุดเครื่องมือใน Repository นี้ได้รับการรวบรวมและพัฒนามาจากโอเพนซอร์สโปรเจกต์ระดับโลก ดังต่อไปนี้:

*   **[PayloadsAllTheThings](https://github.com/swisskyrepo/PayloadsAllTheThings)** - พัฒนาโดย [swisskyrepo](https://github.com/swisskyrepo)
*   **[HackTricks](https://github.com/carlospolop/hacktricks)** - พัฒนาโดย [carlospolop](https://github.com/carlospolop)
*   **[GTFOBins](https://github.com/GTFOBins/GTFOBins.github.io)** - รวบรวมโดยโปรเจกต์ [GTFOBins](https://github.com/GTFOBins)
*   **[LOLBAS](https://github.com/LOLBAS-Project/LOLBAS)** - รวบรวมโดยโปรเจกต์ [LOLBAS-Project](https://github.com/LOLBAS-Project)
*   **[ctf-skills](https://github.com/ljagiello/ctf-skills)** - พัฒนาโดย [ljagiello](https://github.com/ljagiello)

*ขอขอบคุณเหล่านักพัฒนาและชุมชน Cyber Security ทุกท่านสำหรับคลังข้อมูลคุณภาพเพื่อการศึกษาเหล่านี้ครับ* 🙏
