import paho.mqtt.client as mqtt
import random
import time
mqtt_server="d287c88e8a7f44c2b123817e11a7094c.s1.eu.hivemq.cloud"
mqtt_port=8883
mqtt_user="hivemq.webclient.1757931978266"
mqtt_pass=";:8<c?D0lIdj91kAaBJC"
topic1="Sonitpur/sensordata"
topic2="Kamrup/sensordata"
topic3="Pherzawl/sensordata"
topic4="Jampuihills/sensordata"
topic5="Lakhuti/sensordata"
topic6="Dhubri/sensordata"
client=mqtt.Client()
client.tls_set()
client.username_pw_set(mqtt_user,mqtt_pass)
client.connect(mqtt_server,mqtt_port)
client.loop_start()

while True:
    ph_t1=random.randint(6,10)
    turbidity_t1=random.uniform(0,2)
    client.publish(topic1,f"pH={ph_t1},Turbidity={turbidity_t1}")
    
    ph_t2=random.randint(6,10)
    turbidity_t2=random.uniform(0,2)
    client.publish(topic2,f"pH={ph_t2},Turbidity={turbidity_t2}")
    
    ph_t3=random.randint(6,10)
    turbidity_t3=random.uniform(0,2)
    client.publish(topic3,f"pH={ph_t3},Turbidity={turbidity_t3}")

    ph_t4=random.randint(6,10)
    turbidity_t4=random.uniform(0,2)
    client.publish(topic4,f"pH={ph_t4},Turbidity={turbidity_t4}")

    ph_t5=random.randint(6,10)
    turbidity_t5=random.uniform(0,2)
    client.publish(topic5,f"pH={ph_t5},Turbidity={turbidity_t5}")

    ph_t6=random.randint(6,10)
    turbidity_t6=random.uniform(0,2)
    client.publish(topic6,f"pH={ph_t6},Turbidity={turbidity_t6}")
    time.sleep(5)


   