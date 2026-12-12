CRACK IT AI INTERVIEW COACH - PHASE 2

Stack
Java 17, Spring Boot 3, Maven, PostgreSQL 16, Docker Compose.

Run with Docker (recommended)
1. Copy .env.example to .env if you want to change passwords or the JWT secret.
2. From this folder run:
     docker compose up -d --build
3. Open http://localhost:8080
4. Stop everything with: docker compose down

Run without Docker for the app
1. Start only the database:  docker compose up -d postgres
2. Run the application:      ./mvnw spring-boot:run      (Windows: .\mvnw.cmd spring-boot:run)
3. Open http://localhost:8080

Sign in with a new account or the bootstrap account (change it for anything beyond a local demo):
  Username: crackit.admin
  Password: CrackIt@2026

Browser notes
- Use Chrome or Edge. Speech-to-text relies on the Web Speech API.
- The camera and microphone need http://localhost or https.
- Face tracking loads face-api.js and its detector model from the jsDelivr CDN, so it needs internet access. Without it the round still works and face confidence is reported as N/A.

Interview rounds (150 questions each, 900 in total)
  DSA                       Data Structures & Algorithms
  HR                        HR & Behavioral Round
  SYSTEM_DESIGN             System Design & Architecture
  CORE_CS                   Core CS Fundamentals (DBMS, OS, Computer Networks)
  PROJECT_REVIEW            Project & Resume Review
  MACHINE_CODING            Machine Coding & Logic

Each bank is a class in src/main/java/com/crackit/backend/service. QuestionBankInitializer checks on startup that every round holds exactly 150 unique questions, removes the categories from the earlier version, and refreshes a round whenever its bank changes.

How a round works
- Choose a round. The server picks five questions (two easy, two medium, one hard) and the browser starts a shared five-minute clock.
- The clock turns amber under two minutes and pulses red under one. At 00:00 the answers are submitted automatically and the inputs are frozen.
- One microphone button controls recording: tap to speak, tap again to stop and fill the answer box.
- The webcam panel draws a glowing circle around your face and shows a live confidence tag built from detection strength, framing and head steadiness. Video stays in the browser.
- POST /api/interviews/evaluate returns the score out of 10, the average face confidence, per-question scores, the confidence timeline and a markdown list of areas for improvement.

Scoring
Answers are graded with a rule-based rubric that is tuned per round (complexity and edge cases for DSA, requirements and trade-offs for System Design, definitions and examples for Core CS, and so on). It rewards structure, relevance and depth. It does not verify technical correctness.

API
  POST /api/auth/register, POST /api/auth/login
  GET  /api/questions/categories
  GET  /api/questions?category=DSA&page=0&size=20
  GET  /api/interviews/start?round=DSA
  POST /api/interviews/evaluate
All endpoints except the auth ones require a JWT bearer token.

Packaging
  ./scripts/package.sh        creates Himani_CrackIt_Phase2.zip next to this folder
