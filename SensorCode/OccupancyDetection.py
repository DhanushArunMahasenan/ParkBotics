#!/usr/bin/python
import RPi.GPIO as GPIO
from gpiozero import LED

from time import sleep

import time
from time import sleep
import firebase_admin
from firebase_admin import firestore, credentials

#assign LED pins
occupiedLed1 = LED(3)
unoccupiedLed1 = LED(2)

occupiedLed2 = LED(8)
unoccupiedLed2 = LED(7)

#unoccupied led, occupied led, trigger, echo
sensor_1 = [occupiedLed1, unoccupiedLed1, 7, 11]
sensor_2 = [occupiedLed2, unoccupiedLed2, 16, 18]

#initialize Firestone database
cred = credentials.Certificate("/home/park/park/parkbotics-90a69-firebase-adminsdk-4kurh-5e14f2dac8.json")
firebase_admin.initialize_app(cred)

#get Firestore client
db = firestore.client()

#reference to collection and document
doc_ref_P1 = db.collection("P1").document("occupancyStatus")
doc_ref_P2 = db.collection("P2").document("occupancyStatus")

#new data to replace document data
new_data = {"" : ""}


def measure(sensor):
    try:
        
          GPIO.setmode(GPIO.BOARD)
          
          #assign trigger pins
          PIN_TRIGGER = sensor[2]
          PIN_ECHO = sensor[3]

          GPIO.setup(PIN_TRIGGER, GPIO.OUT)
          GPIO.setup(PIN_ECHO, GPIO.IN)

          GPIO.output(PIN_TRIGGER, GPIO.LOW)

          #print("Waiting for sensor to settle")

          time.sleep(2)

          #print("Calculating distance")

          GPIO.output(PIN_TRIGGER, GPIO.HIGH)

          time.sleep(0.00001)

          GPIO.output(PIN_TRIGGER, GPIO.LOW)

          while GPIO.input(PIN_ECHO)==0:
               pulse_start_time = time.time()
          pulse_start_time = time.time()
          while GPIO.input(PIN_ECHO)==1:
               pulse_end_time = time.time()
          pulse_end_time = time.time()

          pulse_duration = pulse_end_time - pulse_start_time
          distance = round(pulse_duration * 17150, 2)
          print("Sensor:",sensor[2],"Distance:", distance, "cm")
          
          #car is occupying the parking spot
          #led on - occupied
          #led off - free spot
          if distance <= 10:
              #update LED
              sensor[0].on()
              sensor[1].off()

              #change 
              new_data = {"occupancy" : True}
              
              #check for sensor
              if sensor[2] == 7:
                  doc_ref_P1.set(new_data)
              else:
                  doc_ref_P2.set(new_data)
                  
          #car is too far away to be occupying the parking spot  
          else:
              #update LED
              sensor[0].off()
              sensor[1].on()
              
              new_data = {"occupancy" : False}
              
              #check for sensor
              if sensor[2] == 7:
                  doc_ref_P1.set(new_data)
              else:
                  doc_ref_P2.set(new_data)
              
    finally:
          GPIO.cleanup()

#measures distance every 2 seconds
while(1):
    measure(sensor_1)
    measure(sensor_2)
