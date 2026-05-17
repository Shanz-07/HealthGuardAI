import paho.mqtt.client as mqtt
import mysql.connector as mysqlctr
mqtt_server="d287c88e8a7f44c2b123817e11a7094c.s1.eu.hivemq.cloud"
mqtt_port=8883
mqtt_user="hivemq.webclient.1757931978266"
mqtt_pass=";:8<c?D0lIdj91kAaBJC"

table_no=1
total_queries=0
max_queries=20

def mysql_connection():
    global conn
    conn=mysqlctr.connect(host="localhost",user="root",passwd="Rehan@123",database="sensordata")
    if conn.is_connected():
        print("Connection established with mySql")
    else:
        print("MYSQL service is unavailable...")

def query_execution(pH,turbidity):
    global table_no,total_queries,max_queries
    cursor=conn.cursor()
    table_name=f"sensor_data_{table_no}"
    cursor.execute(f"CREATE TABLE IF NOT EXISTS {table_name}(id INT AUTO_INCREMENT PRIMARY KEY,pH FLOAT,"
    f"turbidity FLOAT,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)")
    cursor.execute(f"INSERT INTO {table_name}(pH,turbidity) VALUES(%s,%s)",(pH,turbidity))
    conn.commit()
    total_queries+=1
    print(f"Data inserted into {table_name}, row {total_queries}")
    if total_queries>=max_queries:
        print(f"table {table_no} is completed, fetching new table")
        table_no+=1
        total_queries=0

def on_connect(client,userdata,flags,rc):
    if rc==0:
        print("Connected to MQTT Broker!")
        client.subscribe("sensordata")
    else:
        print("Failed to connect, return code %d\n", rc)

def on_message(client,userdata,msg):
    print(f"Received message: {msg.payload.decode()} on topic: {msg.topic}")
    payload=msg.payload.decode().split(",")
    pH=float(payload[0].split("=")[1])
    turbidity=float(payload[1].split("=")[1])
    query_execution(pH,turbidity)

mysql_connection()
client=mqtt.Client()
client.username_pw_set(mqtt_user,mqtt_pass)
client.tls_set()
client.on_connect=on_connect
client.on_message=on_message
client.connect(mqtt_server,mqtt_port)
client.loop_forever()
