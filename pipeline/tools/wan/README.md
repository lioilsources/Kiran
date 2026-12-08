# Wan boss loops

Smyčky animace bossů (Wan 2.2 I2V A14B, Apache 2.0, + lightx2v 4-step LoRA).
První i poslední snímek je sprite `rododendron` na plochém klíči, takže klip
plynule navazuje.

```bash
export COMFYUI_API_URL=http://<host>:8188
cd <pracovní adresář>
python3 <repo>/pipeline/tools/wan/batch.py            # všichni bossové bez snímků
python3 <repo>/pipeline/tools/wan/batch.py rtype      # jen vybraní

cd <repo>/pipeline
go run ./cmd/bossloop -frames <pracovní adresář>/out/rtype -key magenta \
  -sprite 420 -out ../tyrian_mobile/assets/skins/rtype
```

- Klíč: `green` pro růžové a červené skiny (`GREEN` v `batch.py`), jinak `magenta`.
- `-sprite` musí odpovídat `SIZE` v `batch.py` (výchozí 560 na plátně 640).
- Na SPARKu jen přes broker: `sparkctl exec <projekt> comfyui …`.
