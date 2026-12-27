#!/usr/bin/python
import RPi.GPIO as GPIO
from gpiozero import LED

from time import sleep

import time
from time import sleep
import firebase_admin
from firebase_admin import firestore, credentials


occupiedLed = LED(3)
unoccupiedLed = LED(2)

#variable to help report occupancy status
occupancy = False

#initialize Firestone database
cred = credentials.Certificate("/home/park/park/parkbotics-90a69-firebase-adminsdk-4kurh-5e14f2dac8.json")
firebase_admin.initialize_app(cred)

#get Firestore client
db = firestore.client()

#reference to collection and document
collection_name = "P1"
document_id = "occupancyStatus"

#new data to replace document data
new_data = {"" : ""}

#reference to the specific document
doc_ref = db.collection(collection_name).document(document_id)

def measure(occupancy):
    try:
          GPIO.setmode(GPIO.BOARD)

          PIN_TRIGGER = 7
          PIN_ECHO = 11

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
               print("while echo 0")
               pulse_start_time = time.time()
          while GPIO.input(PIN_ECHO)==1:
               pulse_end_time = time.time()
               print("while echo 1")


          pulse_duration = pulse_end_time - pulse_start_time
          distance = round(pulse_duration * 17150, 2)
          print("Distance:", distance, "cm")
          
          #car is occupying the parking spot
          #led on - occupied
          #led off - free spot
          if distance <= 10:
              occupiedLed.on()
              unoccupiedLed.off()
              
              new_data = {"occupancy" : True}
              doc_ref.set(new_data)
          else:
              #car is too far away to be occupying the parking spot
              occupiedLed.off()
              unoccupiedLed.on()
              
              new_data = {"occupancy" : False}
              doc_ref.set(new_data)
              
    finally:
          GPIO.cleanup()

#measures distance every 2 seconds
while(1):
    measure(occupancy)
    sleep(1)
