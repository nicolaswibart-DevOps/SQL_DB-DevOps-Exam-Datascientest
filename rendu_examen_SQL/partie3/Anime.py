import psycopg2

print("Script démarré ✅")

try:
    # Connexion à la base Anime
    conn = psycopg2.connect(
        database="examen_sql",   # ta vraie DB Anime
        host="127.0.0.1",
        user="daniel",
        password=""XXXXXXX", # --> à remplacer
        port="5432"
    )

    cur = conn.cursor()
    print("Connexion PostgreSQL OK ✅")

    # =========================
    # 1️⃣ Nom de la base
    # =========================
    cur.execute("SELECT current_database();")
    print("Base utilisée :", cur.fetchone()[0])

    # =========================
    # 2️⃣ Liste des tables
    # =========================
    print("\nTables dans la base :")
    cur.execute("""
        SELECT table_name
        FROM information_schema.tables
        WHERE table_schema = 'public'
        ORDER BY table_name;
    """)
    for table in cur.fetchall():
        print("-", table[0])

    # =========================
    # 3️⃣ Contenu de la table Anime
    # =========================
    print("\nContenu de la table Anime :")
    cur.execute("""
        SELECT IdAnime, English_NameAnime, ScoreAnime
        FROM Anime
        ORDER BY IdAnime;
    """)

    rows = cur.fetchall()
    for row in rows:
        print(row)

except Exception as e:
    print("Erreur ❌ :", e)

finally:
    if 'cur' in locals():
        cur.close()
    if 'conn' in locals():
        conn.close()
    print("\nFin du script 🔚")
