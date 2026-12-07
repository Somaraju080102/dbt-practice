import os, redshift_connector

conn = redshift_connector.connect(
    host=os.environ["RS_HOST"], port=5439, database="dev",
    user="admin", password=os.environ["RS_PASSWORD"])
cur = conn.cursor()
cur.execute("select current_database(), current_user")
print(cur.fetchall())