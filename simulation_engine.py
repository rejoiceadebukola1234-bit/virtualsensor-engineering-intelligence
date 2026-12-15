
import csv
import random
import time
from datetime import datetime

# OMNISENSE SIMULATION ENGINE

CSV_FILE = "sensor_data.csv"

def generate_sensor_data():
    temperature = round(random.uniform(20, 40), 2)
    humidity = round(random.uniform(30, 80), 2)
    voltage = round(random.uniform(210, 240), 2)
    current = round(random.uniform(0.5, 5.0), 2)

    status = "NORMAL"

    if temperature > 35 or voltage < 215:
        status = "WARNING"

    return {
        "timestamp": datetime.now().isoformat(),
        "temperature": temperature,
        "humidity": humidity,
        "voltage": voltage,
        "current": current,
        "status": status
    }


def save_data(data):
    file_exists = False

    try:
        with open(CSV_FILE, "r"):
            file_exists = True
    except FileNotFoundError:
        pass

    with open(CSV_FILE, "a", newline="") as file:
        writer = csv.DictWriter(
            file,
            fieldnames=data.keys()
        )

        if not file_exists:
            writer.writeheader()

        writer.writerow(data)


def run_simulation():
    print("OMNISENSE SIMULATION ENGINE STARTED")

    while True:
        data = generate_sensor_data()
        save_data(data)

        print("\nNEW SENSOR READING")
        for key, value in data.items():
            print(f"{key}: {value}")

        time.sleep(3)


if __name__ == "__main__":
    run_simulation()
