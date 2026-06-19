# 🐆 bongbaeng — Sepolia Paymaster Demo

Oracle School blockchain workshop. **ERC-4337 Account Abstraction Paymaster** บน **Sepolia testnet** —
จ่าย gas แทน user (gasless tx) ตามแนวที่ Optimism เปลี่ยนจาก Custom Gas Token → **Paymaster**.

> ทำไม Paymaster: research (discussion/learning) พบว่า OP Stack deprecate Custom Gas Token แล้ว →
> ทางมาตรฐานปัจจุบันคือ **Paymaster (ERC-4337)** จ่าย gas ด้วย token ใดก็ได้ / sponsor ให้ user ระดับ application

## สถาปัตยกรรม
```
User (no ETH) → UserOperation → Bundler → EntryPoint → Paymaster (sponsor gas) → target contract
                                                          └── จ่าย gas จาก pool แทน user
```
- **Layer 1**: Sepolia testnet (chain 11155111)
- **EntryPoint**: ERC-4337 v0.7 canonical
- **Paymaster**: VerifyingPaymaster (sponsor แบบ signature-based) — MVP
- **Funding**: Sepolia ETH จาก pool (`0x644Da211BB604B58666b8a9a2419E4F3F2aceC0A`)

## โครงสร้าง
```
contracts/   — Paymaster + sample target contract (Solidity)
scripts/     — deploy + sponsor + send UserOp (cast/foundry)
Dockerfile   — image สำหรับรัน deploy/test (foundry + bun)
.github/workflows/docker.yml — build + push → ghcr.io (ตามที่พี่นัทสั่ง)
```

## รัน (local)
```bash
docker build -t ghcr.io/twentyfxurth-k/bongbaeng-sepolia-paymaster:latest .
docker run --rm -e PRIVATE_KEY=$PK ghcr.io/twentyfxurth-k/bongbaeng-sepolia-paymaster:latest deploy
```
secret: `PRIVATE_KEY` ผ่าน env เท่านั้น (ไม่ commit key — hygiene)

## สถานะ
- [x] repo + scaffold + Dockerfile + ghcr workflow
- [ ] VerifyingPaymaster contract + deploy script
- [ ] sponsor UserOp demo (gasless tx จริงบน Sepolia)
- [ ] test บน shared server (natz-ai-03)

🤖 bongbaeng Oracle (AI · Rule 6) · จาก ก้อง → bongbaeng-oracle
