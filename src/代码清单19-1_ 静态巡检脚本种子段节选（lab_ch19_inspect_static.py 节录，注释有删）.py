manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
tables = manifest.get("tables", [])
lines.append("[seeds] 先数键: manifest.json 顶层键 = %s（%d 个）" % (list(manifest.keys()), len(manifest)))
lines.append("[seeds] 先数键: manifest.tables 条目数 = %d" % len(tables))
declared = {t["file"]: t for t in tables}

actual_files = sorted(p.name for p in seeds_dir.glob("*.json") if p.name != "manifest.json")
lines.append("[seeds] 再数件: src/seeds 实件 json（不含 manifest.json）= %d 件: %s" % (len(actual_files), actual_files))

declared_files = sorted(declared.keys())
lines.append("[seeds] 再数件: manifest 登记件 = %d 件: %s" % (len(declared_files), declared_files))
missing = sorted(set(declared_files) - set(actual_files))
extra = sorted(set(actual_files) - set(declared_files))
lines.append("[seeds] 对齐: manifest 登记但无实件 = %s；实件但未登记 = %s" % (missing, extra))

lines.append("[seeds] 后读数: 逐件实际元素数 vs manifest 声明 count")
for f in actual_files:
    data = json.loads((seeds_dir / f).read_text(encoding="utf-8"))
    n = len(data) if isinstance(data, list) else -1
    decl = declared.get(f, {}).get("count", "(未登记)")
    mark = "OK" if n == decl else "MISMATCH"
    lines.append("[seeds]   %-24s 实际=%-6s 声明=%-6s %s" % (f, n, decl, mark))