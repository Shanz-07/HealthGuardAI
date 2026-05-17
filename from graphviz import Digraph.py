from graphviz import Digraph

# Create flowchart
flow = Digraph("SmartHealthSystem", format="png")
flow.attr(rankdir="TB", size="8")

# Nodes
flow.node("start", "Start\n(Sensors Collect Data)", shape="oval", style="filled", color="lightgreen")
flow.node("input1", "ESP32 reads\nsensor values", shape="parallelogram", style="filled", color="lightyellow")
flow.node("process1", "Send data via MQTT", shape="rectangle", style="filled", color="lightblue")
flow.node("process2", "Flask Backend\nreceives data", shape="rectangle", style="filled", color="lightblue")
flow.node("process3", "Store in MySQL Database", shape="rectangle", style="filled", color="lightblue")
flow.node("decision", "Is water safe?", shape="diamond", style="filled", color="lightcoral")
flow.node("safe", "Mark as Safe in Dashboard", shape="rectangle", style="filled", color="lightblue")
flow.node("alert", "Trigger Alert to Health Officials", shape="rectangle", style="filled", color="lightblue")
flow.node("app", "Flutter App shows data\n+ water status", shape="rectangle", style="filled", color="lightblue")
flow.node("edu", "Education Module\n(Awareness)", shape="rectangle", style="filled", color="lightblue")
flow.node("end", "End", shape="oval", style="filled", color="lightgreen")

# Edges
flow.edge("start", "input1")
flow.edge("input1", "process1")
flow.edge("process1", "process2")
flow.edge("process2", "process3")
flow.edge("process3", "decision")
flow.edge("decision", "safe", label="Yes")
flow.edge("decision", "alert", label="No")
flow.edge("safe", "app")
flow.edge("alert", "app")
flow.edge("app", "edu")
flow.edge("edu", "end")

# Save as editable .dot file and PNG for preview
flow.save("/mnt/data/smart_health_flowchart.dot")
flow.render("/mnt/data/smart_health_flowchart", format="png")

"/mnt/data/smart_health_flowchart.png"
