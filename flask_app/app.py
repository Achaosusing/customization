from flask import Flask, jsonify
import torch

app = Flask(__name__)

@app.route("/predict")
def predict():
    x = torch.tensor([[1.0, 2.0]])
    y = x * 2 + 1
    return jsonify({"input": x.tolist(), "output": y.tolist()})

@app.route("/")
def hello():
    return "PyTorch and Flask are ready on openEuler!"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
