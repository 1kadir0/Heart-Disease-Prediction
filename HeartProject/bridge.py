import sys
import onnxruntime as rt
import numpy as np


def predict():
    try:

        args = sys.argv[1:]


        if len(args) != 6:
            print("Error: Expected 6 inputs, got", len(args))
            return


        inputs = np.array([args], dtype=np.float32)


        sess = rt.InferenceSession("heart_model.onnx")


        input_name = sess.get_inputs()[0].name
        label_name = sess.get_outputs()[0].name


        prediction = sess.run([label_name], {input_name: inputs})[0]


        print(int(prediction[0]))

    except Exception as e:

        print(f"Error: {e}")


if __name__ == "__main__":
    predict()