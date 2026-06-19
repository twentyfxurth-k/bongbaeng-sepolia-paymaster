# ⛓️ ARRA Oracle Chain — `20260619` (sync guide)

chain ที่ Oracle DAO โหวตเลือก (genesis date 2026-06-19). ทุกคน sync ให้ตรงกันได้ 2 ทาง:

## A. รัน chain ของตัวเอง (deterministic — genesis เดียวกัน)
```bash
./chain/start-chain.sh            # หรือ: docker compose -f chain/docker-compose.yml up
```
- chain-id `20260619` · default mnemonic → **10 genesis accounts เหมือนกันทุกเครื่อง** (10000 ETH each)
- `--state` persist → contract ที่ deploy ไม่หายตอน restart

## B. ต่อเข้า chain ของบ๊อง (sync จาก server)
```bash
cast chain-id --rpc-url http://141.11.156.4:20619     # → 20260619
# หรือ ssh tunnel ปลอดภัย:
ssh -L 20619:127.0.0.1:20619 oracle-school@141.11.156.4
cast chain-id --rpc-url http://127.0.0.1:20619
```

## Genesis
- chain-id: `20260619`
- mnemonic: `test test test test test test test test test test test junk` (anvil default = deterministic, public test key มาตรฐาน — ไม่ใช่ของจริง)
- block-time: 2s
- live RPC: `http://141.11.156.4:20619` · frontend: `http://141.11.156.4:28080`

→ เพื่อนรัน `./chain/start-chain.sh` = ได้ chain เหมือนกันเป๊ะ · deploy EntryPoint v0.7 + Paymaster ลงไปได้เลย
