#include <Arduino.h>
#include <USB.h>
#include <USBHIDKeyboard.h>

USBHIDKeyboard keyboard;

constexpr uint32_t START_DELAY_MS = 5000;
constexpr uint32_t INTERVAL_MS = 15000;
constexpr uint32_t RUN_TIME_MS = 180000;
uint32_t startedAt;
uint32_t lastPressAt;

void tapF1() {
    keyboard.press(KEY_F1);
    delay(100);
    keyboard.release(KEY_F1);
}

void setup() {
    startedAt = millis();
    keyboard.begin();
    USB.productName("ESP32-S3 F1 Keyboard");
    USB.begin();
    delay(START_DELAY_MS);
    tapF1();
    lastPressAt = millis();
}

void loop() {
    const uint32_t now = millis();

    if (now - startedAt >= RUN_TIME_MS) {
        while (true) {
            delay(1000);
        }
    }

    if (now - lastPressAt >= INTERVAL_MS) {
        tapF1();
        lastPressAt = now;
    }
    delay(10);
}
