const int STEP_PIN = 8;
const int ADC_PIN = A0;

const unsigned long SAMPLE_INTERVAL_US = 1200; // Seri (23,5 uF) icin 1,2 ms
const int SAMPLES_PER_CYCLE = 150;
const int NUM_CYCLES = 4;
const unsigned long DISCHARGE_MS = 1000;

void setup() {
  pinMode(STEP_PIN, OUTPUT);
  digitalWrite(STEP_PIN, LOW);

  Serial.begin(115200);
  delay(1500); // IDE / Serial Monitor baglantisi icin bekleme (while (!Serial) yok)

  for (int c = 1; c <= NUM_CYCLES; c++) {
    digitalWrite(STEP_PIN, LOW);
    delay(DISCHARGE_MS);

    Serial.print("CYCLE_");
    Serial.print(c);
    Serial.println("_START");

    unsigned long t0 = micros();
    digitalWrite(STEP_PIN, HIGH);

    for (int i = 0; i < SAMPLES_PER_CYCLE; i++) {
      unsigned long targetUs = (unsigned long)i * SAMPLE_INTERVAL_US;
      while ((unsigned long)(micros() - t0) < targetUs) {
      }

      unsigned long elapsedUs = micros() - t0;
      int adcVal = analogRead(ADC_PIN);

      Serial.print(elapsedUs);
      Serial.print(",");
      Serial.println(adcVal);
      delayMicroseconds(40);
    }

    digitalWrite(STEP_PIN, LOW);
    Serial.print("CYCLE_");
    Serial.print(c);
    Serial.println("_END");
    Serial.flush();
  }
}

void loop() {
}