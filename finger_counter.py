import time
import cv2
import mediapipe as mp
from mediapipe.tasks import python
from mediapipe.tasks.python import vision

# Landmark indices for the 5 fingertips and their corresponding lower joints
FINGER_TIPS = [8, 12, 16, 20]   # Index, Middle, Ring, Pinky tips
FINGER_PIPS = [6, 10, 14, 18]   # Lower knuckle joints for those 4 fingers

# Drawing utilities from MediaPipe Tasks
mp_hands = mp.tasks.vision.HandLandmarksConnections
mp_drawing = mp.tasks.vision.drawing_utils
mp_drawing_styles = mp.tasks.vision.drawing_styles

# Initialize HandLandmarker in VIDEO mode for frame-by-frame webcam tracking
base_options = python.BaseOptions(model_asset_path="hand_landmarker.task")
options = vision.HandLandmarkerOptions(
    base_options=base_options,
    running_mode=vision.RunningMode.VIDEO,
    num_hands=1,
    min_hand_detection_confidence=0.5,
    min_hand_presence_confidence=0.5,
    min_tracking_confidence=0.5
)
detector = vision.HandLandmarker.create_from_options(options)

def count_raised_fingers(hand_landmarks, handedness_label):
    """Counts raised fingers (0-5) using landmark coordinates."""
    fingers_up = 0

    # 1. Thumb check (moves horizontally; direction depends on Left vs Right hand)
    # Note: Because the webcam frame is flipped like a mirror, Left/Right labels are inverted
    thumb_tip = hand_landmarks[4]
    thumb_ip = hand_landmarks[3]
    if handedness_label == "Right":
        if thumb_tip.x > thumb_ip.x:
            fingers_up += 1
    else:
        if thumb_tip.x < thumb_ip.x:
            fingers_up += 1

    # 2. Other 4 fingers (in image coordinates, smaller Y means higher up on screen)
    for tip_id, pip_id in zip(FINGER_TIPS, FINGER_PIPS):
        if hand_landmarks[tip_id].y < hand_landmarks[pip_id].y:
            fingers_up += 1

    return fingers_up

# Open default webcam (index 0)
cap = cv2.VideoCapture(0)
start_time = time.time()

while cap.isOpened():
    ret, frame = cap.read()
    if not ret:
        print("Failed to grab webcam frame.")
        break

    # Flip horizontally for natural mirror-view interaction
    frame = cv2.flip(frame, 1)
    rgb_frame = cv2.cvtColor(frame, cv2.COLOR_BGR2RGB)
    mp_image = mp.Image(image_format=mp.ImageFormat.RGB, data=rgb_frame)

    # Timestamp in milliseconds (must strictly increase each frame)
    timestamp_ms = int((time.time() - start_time) * 1000)
    result = detector.detect_for_video(mp_image, timestamp_ms)

    finger_count = 0

    if result.hand_landmarks:
        for idx, hand_landmarks in enumerate(result.hand_landmarks):
            handedness = result.handedness[idx][0].category_name
            finger_count = count_raised_fingers(hand_landmarks, handedness)

            # Draw the 21 hand landmarks and skeleton connections
            mp_drawing.draw_landmarks(
                frame,
                hand_landmarks,
                mp_hands.HAND_CONNECTIONS,
                mp_drawing_styles.get_default_hand_landmarks_style(),
                mp_drawing_styles.get_default_hand_connections_style()
            )

    # Display the recognized finger count on screen
    cv2.rectangle(frame, (20, 20), (170, 110), (0, 0, 0), -1)
    cv2.putText(frame, str(finger_count), (65, 90),
                cv2.FONT_HERSHEY_SIMPLEX, 2.5, (0, 255, 0), 5)

    cv2.imshow("Live Finger Sign Recognition (Press 'q' to quit)", frame)

    if cv2.waitKey(1) & 0xFF == ord("q"):
        break

cap.release()
cv2.destroyAllWindows()
detector.close()
