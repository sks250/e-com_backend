# formal_automata.py
# DFA model for Security Workflow

states = ["START", "CODE_CHECK", "NETWORK_SCAN", "COMPLETE"]
alphabet = ["bandit", "eslint", "nmap"]
transitions = {
    "START": {"bandit": "CODE_CHECK"},
    "CODE_CHECK": {"eslint": "NETWORK_SCAN"},
    "NETWORK_SCAN": {"nmap": "COMPLETE"}
}
current_state = "START"

input_symbols = ["bandit", "eslint", "nmap"]

for symbol in input_symbols:
    current_state = transitions[current_state][symbol]
    print(f"After {symbol}: {current_state}")

if current_state == "COMPLETE":
    print("✅ DFA accepted — Security workflow completed successfully!")
else:
    print("❌ DFA rejected — Workflow incomplete.")
