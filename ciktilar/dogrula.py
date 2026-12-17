"""YZ'nin iddia ettiği sonuçları SQLite'ta çalıştırıp karşılaştırır. Kullanım: python dogrula.py"""
import sqlite3, re, pathlib
t = (pathlib.Path(__file__).parent / "sql-alistirmalari.sql").read_text(encoding="utf-8")
kurulum, *bolumler = re.split(r"(?=^-- \d\))", t, flags=re.M)
beklenen = [
 [(3,2,95),(1,1,90),(3,3,85),(1,2,80)],
 [("Ali",None),("Ayşe",90),("Mehmet",60)],
 [("Ayşe",2),("Mehmet",2),("Zeynep",2),("Ali",1),("Elif",1),("Can",0)],
 [("Python",81.67)],
 [("Zeynep","Python",95),("Ayşe","Veritabanı",90),("Zeynep","Matematik",85)],
]
db = sqlite3.connect(":memory:"); db.executescript(kurulum)
print("SQLite", sqlite3.sqlite_version)
for i,(q,b) in enumerate(zip(bolumler,beklenen),1):
    g = db.execute(q).fetchall()
    print(f"Soru {i}: {'DOĞRU' if g==b else 'YANLIŞ'}  ->  {g}")
