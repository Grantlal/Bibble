import cv2
import os
import datetime

def setup_camera():
    # Initialize USB webcam
    camera = cv2.VideoCapture(0)
    return camera

def record_video(camera, output_path):
    # Video recording logic
    fourcc = cv2.VideoWriter_fourcc(*'XVID')
    out = cv2.VideoWriter(output_path, fourcc, 20.0, (640, 480))
    
    while True:
        ret, frame = camera.read()
        if not ret:
            break
        
        # Add timestamp
        timestamp = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        cv2.putText(frame, timestamp, (10, 30), 
                    cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 255, 0), 2)
        
        out.write(frame)