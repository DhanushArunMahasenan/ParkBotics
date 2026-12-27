from gpiozero import LED
from gpiozero import Button

from time import sleep

led = LED(2)
button = Button(6,pull_up=False)
# 
# # 
while True:
#     led.on()
#     sleep(1)
#     led.off()
#     sleep(1)
    
    if button.is_pressed:
        print("Pressed")
        led.on()
        sleep(1)
    else:
        print("Released")
        led.off()
        sleep(1)

