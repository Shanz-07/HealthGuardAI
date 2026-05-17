import paho.mqtt.client as mqtt
import mysql.connector as mysqlctr

conn=mysqlctr.connect(host="localhost",user="root",passwd="Rehan@123",database="sensordata")
cursor=conn.cursor()

mqtt_server="d287c88e8a7f44c2b123817e11a7094c.s1.eu.hivemq.cloud"
mqtt_port=8883
mqtt_user="hivemq.webclient.1757931978266"
mqtt_pass=";:8<c?D0lIdj91kAaBJC"

table_no=1
total_queries=0
max_queries=20

def create_table_topicx(table,pH_topic,turbidity_topic,pH_value,turbidity_value):
    cursor.execute(f"CREATE TABLE IF NOT EXISTS {table}(id INT AUTO_INCREMENT PRIMARY KEY, {pH_topic} FLOAT,{turbidity_topic} FLOAT," \
    "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)")
    cursor.execute(f"INSERT INTO {table}({pH_topic},{turbidity_topic}) VALUES(%s,%s)", (pH_value, turbidity_value))
    conn.commit()



def on_connect(client,userdata,flags,rc):
    if rc==0:
        print("Connected to MQTT Broker!")
        client.subscribe("Sonitpur/sensordata")
        client.subscribe("Kamrup/sensordata")
        client.subscribe("Pherzawl/sensordata")
        client.subscribe("Jampuihills/sensordata")
        client.subscribe("Lakhuti/sensordata")
        client.subscribe("Dhubri/sensordata")
    else:
        print("Failed to connect, return code %d\n", rc)

def on_message(client,userdata,msg):
    
    if msg.topic=="Sonitpur/sensordata":
        table="Sonitpur_sensordata"
        print(f"Received message: {msg.payload.decode()} on topic: Sonitpur/sensordata")
        
        payload=msg.payload.decode().split(",")
        pH=float(payload[0].split("=")[1])
        turbidity=float(payload[1].split("=")[1])

        create_table_topicx(table,"pH","turbidity",pH,turbidity)
    elif msg.topic=="Kamrup/sensordata":
        table="Kamrup_sensordata"
        print(f"Received message: {msg.payload.decode()} on topic: Kamrup/sensordata")
        payload=msg.payload.decode().split(",")
        pH=float(payload[0].split("=")[1])
        turbidity=float(payload[1].split("=")[1])
        create_table_topicx(table,"pH","turbidity",pH,turbidity)

    elif msg.topic=="Pherzawl/sensordata":
        table="Pherzawl_sensordata"
        print(f"Received message: {msg.payload.decode()} on topic: Pherzawl/sensordata")
        payload=msg.payload.decode().split(",")
        pH=float(payload[0].split("=")[1])
        turbidity=float(payload[1].split("=")[1])
        create_table_topicx(table,"pH","turbidity",pH,turbidity)

    elif msg.topic=="Jampuihills/sensordata":
        table="Jampuihills_sensordata"
        print(f"Received message: {msg.payload.decode()} on topic: Jampuihills/sensordata")
        payload=msg.payload.decode().split(",")
        pH=float(payload[0].split("=")[1])
        turbidity=float(payload[1].split("=")[1])
        create_table_topicx(table,"pH","turbidity",pH,turbidity)

    elif msg.topic=="Lakhuti/sensordata":
        table="Lakhuti_sensordata"
        print(f"Received message: {msg.payload.decode()} on topic: Lakhuti/sensordata")
        payload=msg.payload.decode().split(",")
        pH=float(payload[0].split("=")[1])
        turbidity=float(payload[1].split("=")[1])
        create_table_topicx(table,"pH","turbidity",pH,turbidity)

    elif msg.topic=="Dhubri/sensordata":
        table="Dhubri_sensordata"
        print(f"Received message: {msg.payload.decode()} on topic: Dhubri/sensordata")
        payload=msg.payload.decode().split(",")
        pH=float(payload[0].split("=")[1])
        turbidity=float(payload[1].split("=")[1])
        create_table_topicx(table,"pH","turbidity",pH,turbidity)

    
client=mqtt.Client()
client.username_pw_set(mqtt_user,mqtt_pass)
client.tls_set()
client.on_connect=on_connect
client.on_message=on_message
client.connect(mqtt_server,mqtt_port)
client.loop_forever()
