---
title: "CyberChef Recipes"
category: "Cryptography"
tags: ["cyberchef","recipe","encoding","decoding","automation"]
tools: ["cyberchef"]
last_updated: "2026-05-18"
---

# CyberChef Recipes

## Vulnerability Overview
Reusable CyberChef recipes for common CTF encoding/decoding tasks.

## Recipes

### Decode Base64 → XOR → Hex
```
From_Base64('A-Za-z0-9+/=',true)
XOR({'option':'UTF8','string':'key'},'Standard',false)
To_Hex('Space',0)
```

### JWT Decode (no verify)
```
JWT_Decode()
```

### Multi-layer encoding detect
```
Magic(3,false,false,'')
```

### Extract strings from binary
```
Strings('Single_byte',4,'All_printable',false,false,false)
```

## CTF Patterns & Notes
- Magic operation → ค้นหา encoding อัตโนมัติ
- Offline CyberChef: `npx cyberchef` หรือ download HTML single file
