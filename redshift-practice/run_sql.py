import os, sys, redshift_connector

conn = redshift_connector.connect(
    host=os.environ["RS_HOST"], port=5439, database="dev",
    user="admin", password=os.environ["RS_PASSWORD"])
conn.autocommit = True
cur = conn.cursor()

for stmt in open(sys.argv[1]).read().split(";"):
    s = stmt.strip()
    if not s:
        continue
    cur.execute(s)
    print("ok:", s[:60].replace("\n", " "))
    if s.lower().startswith("select"):
        for row in cur.fetchall():
            print(row)