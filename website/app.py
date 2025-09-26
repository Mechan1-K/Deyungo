from flask import Flask, render_template

app = Flask(__name__)

@app.route("/")
def index():
    return render_template("index.html")

@app.route("/download")
def download():
    return render_template("download.html")

# DODAJEMY NOWĄ ŚCIEŻKĘ
@app.route("/how-to-play")
def how_to_play():
    return render_template("how-to-play.html")

if __name__ == "__main__":
    app.run(debug=True)