import os
from dotenv import load_dotenv
from slack_sdk import WebClient

load_dotenv()
token = os.getenv("SLACK_BOT_TOKEN")
channel = os.getenv("SLACK_CHANNEL_ID")

client = WebClient(token=token)
msg = client.chat_postMessage(channel=channel, text="Test Message")
thread_ts = msg["ts"]
try:
    with open("test.txt", "w") as f:
        f.write("test")
    client.files_upload_v2(
        channel=channel,
        thread_ts=thread_ts,
        file="test.txt",
        filename="test.txt",
        initial_comment="Test Comment"
    )
    print("Success")
except Exception as e:
    print("Error:", e)
