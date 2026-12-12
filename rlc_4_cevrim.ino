const int STEP_PIN = 8;
const int SENSE_PIN = A0;
const int NUM_CYCLES = 4;
const int NUM_SAMPLES = 150;
const unsigned long SAMPLE_INTERVAL_US = 2000;
const unsigned long DISCHARGE_MS = 800;

unsigned long timeUs[NUM_SAMPLES];
int adcVal[NUM_SAMPLES];

void setup() {
  Serial.begin(115200);
  pinMode(STEP_PIN, OUTPUT);
  digitalWrite(STEP_PIN, LOW);
  delay(300);

  for (int c = 1; c <= NUM_CYCLES; c++) {
    pinMode(SENSE_PIN, OUTPUT);
    digitalWrite(SENSE_PIN, LOW);
    delay(DISCHARGE_MS);
    pinMode(SENSE_PIN, INPUT);

    unsigned long t0 = micros();
    digitalWrite(STEP_PIN, HIGH);

    int idx = 0;
    unsigned long nextSample = t0;
    while (idx < NUM_SAMPLES) {
      unsigned long now = micros();
      if ((long)(now - nextSample) >= 0) {
        timeUs[idx] = now - t0;
        adcVal[idx] = analogRead(SENSE_PIN);
        idx++;
        nextSample += SAMPLE_INTERVAL_US;
      }
    }

    digitalWrite(STEP_PIN, LOW);
    pinMode(SENSE_PIN, OUTPUT);
    digitalWrite(SENSE_PIN, LOW);
    delay(500);
    pinMode(SENSE_PIN, INPUT);

    Serial.print("CYCLE_");
    Serial.print(c);
    Serial.println("_START");
    for (int i = 0; i < NUM_SAMPLES; i++) {
      Serial.print(timeUs[i]);
      Serial.print(",");
      Serial.println(adcVal[i]);
    }
    Serial.print("CYCLE_");
    Serial.print(c);
    Serial.println("_END");
  }
}

void loop() {
}