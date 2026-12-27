#!/usr/bin/python
import RPi.GPIO as GPIO
from gpiozero import LED

from time import sleep

import time
from time import sleep


led = LED(2)

#variable to help report occupancy status
#Default value is False
occupancy = False

def measure():
     try:
		GPIO.setmode(GPIO.BOARD)

		PIN_TRIGGER = 7
		PIN_ECHO = 11

		GPIO.setup(PIN_TRIGGER, GPIO.OUT)
		GPIO.setup(PIN_ECHO, GPIO.IN)

		GPIO.output(PIN_TRIGGER, GPIO.LOW)

		print("Waiting for sensor to settle")

		time.sleep(2)

		print("Calculating distance")

		GPIO.output(PIN_TRIGGER, GPIO.HIGH)

		time.sleep(0.00001)

		GPIO.output(PIN_TRIGGER, GPIO.LOW)

		while GPIO.input(PIN_ECHO)==0:
			pulse_start_time = time.time()
		while GPIO.input(PIN_ECHO)==1:
			pulse_end_time = time.time()

		pulse_duration = pulse_end_time - pulse_start_time
		distance = round(pulse_duration * 17150, 2)
		print("Distance:",distance,"cm")

		#car is occupying the parking spot
		#led on - occupied
		#led off - free spot
		if distance <= 10:
			led.on()
			occupancy = True
		#car is too far away to be occupying the parking spot
		else:
			occupancy = False
			led.off()

		print(occupancy)
	
    finally:
          GPIO.cleanup()

while(1):
    measure()
    sleep(2)
