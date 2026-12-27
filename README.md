# Lettuce AI — Plant Health Diagnostics System

AI-powered plant phenotyping and intelligent agronomy assistant for lettuce crop health analysis.

Master’s Graduation Project — Beykoz University (Computer Engineering 2025–2026)

**Supervisor:** Assoc. Prof. Dr. G. Temelcan Ergenecoşar
**Student:** Khalil Gharssallah

## 🚀 Overview

Lettuce AI is a full-stack AI system that combines Machine Learning + Computer Vision + Conversational AI to analyze lettuce plant health in real time.

It provides:

*   📸 Instant lettuce image diagnosis (web + mobile)
*   🧠 4-class health classification:
    *   Healthy
    *   Mild Stress
    *   Moderate Stress
    *   Unhealthy
*   📊 Full agronomy report:
    *   Health status
    *   Confidence score
    *   Growth stage
    *   Leaf condition indicators
    *   AI recommendations
*   💬 Intelligent multilingual AI assistant (chat)
*   📱 Cross-platform support (Web + Mobile)

## 🧠 System Architecture

```mermaid
graph TD
    A[Mobile (Expo)] --> B(FastAPI Backend)
    C[Web (Next.js)] --> B
    B --> D[ML Model (Random Forest)]
    B --> E[Feature Extraction (OpenCV)]
    B --> F[AI Chat (Claude / Groq / fallback)]
```

## 🛠 Tech Stack

| Layer       | Technology                                    |
| :---------- | :-------------------------------------------- |
| Backend     | FastAPI, Python 3.11, OpenCV, scikit-learn    |
| ML Model    | Random Forest Classifier                      |
| Web App     | Next.js 15, React 18, TypeScript, Tailwind    |
| Mobile App  | Expo SDK 52, React Native, Expo Router        |
| Monorepo    | pnpm workspaces + Turborepo                   |
| AI Chat     | Claude / Groq / Offline NLP Engine            |

## ✨ Features

### 🌐 Web App (`apps/web`)

*   Image upload plant analyzer
*   AI Agronomist chat assistant
*   Dashboard with full plant report
*   Growth monitoring UI
*   REST API integration with backend

### 📱 Mobile App (`apps/mobile`)

*   Camera + gallery upload
*   Real-time plant diagnosis
*   AI chat assistant (multilingual)
*   History tracking
*   Offline fallback AI logic
*   Responsive Expo Router navigation

### 🧪 Backend (`backend`)

*   `/predict` → plant image analysis
*   Feature extraction pipeline:
    *   Hue / Saturation / Brightness
    *   Yellow stress ratio
    *   Leaf area estimation
    *   Texture analysis
*   ML inference with Random Forest
*   Structured agronomy recommendations

## ⚙️ Setup Instructions

### 1. Install dependencies

```bash
pnpm install
```

### 2. Environment setup

*   **Mobile** (`apps/mobile/.env`)

    ```
    EXPO_PUBLIC_API_URL=http://<AUTO_OR_LAN_IP>:8000
    EXPO_PUBLIC_WEB_URL=http://<AUTO_OR_LAN_IP>:3000
    ```

*   **Web** (`apps/web/.env.local`)

    ```
    ANTHROPIC_API_KEY=your_key
    GROQ_API_KEY=your_key
    ```

### 3. Backend setup

```bash
pip install -r requirements.txt
python scripts/train_model.py
```

## ▶️ Run Project

### Full system

```bash
pnpm dev
```

### Individual services

*   **Backend:**

    ```bash
pnpm dev:backend
    ```

*   **Web:**

    ```bash
pnpm dev:web
    ```

*   **Mobile:**

    ```bash
pnpm dev:mobile
    ```

## 📂 Project Structure

```
apps/
 ├── web/        → Next.js dashboard + API routes
 ├── mobile/     → Expo React Native app
backend/
 ├── main.py     → FastAPI server
 ├── model/      → ML pipeline
scripts/
 ├── train_model.py
models/
 ├── lettuce_model.pkl
```

## 🔌 API

`POST /predict`

Upload lettuce image → get diagnosis.

```json
{
  "health_status": "Healthy",
  "confidence": 0.91,
  "growth_stage": "Mature",
  "leaf_area": 18200,
  "recommendations": "Increase nitrogen slightly..."
}
```

## 🧠 AI Chat System

The assistant supports:

*   🌍 Multilingual input
*   🌱 Agriculture intelligence:
    *   Lettuce diseases
    *   Hydroponics (EC, pH, nutrients)
    *   Irrigation planning
    *   Growth optimization
*   💡 Context-aware answers (not static replies)

**Fallback system:**

If API fails → offline NLP engine activates
Uses keyword + intent detection

## 📡 Network Notes (IMPORTANT FIX)

To run on real devices:

*   Phone + PC must be on same Wi-Fi
*   Backend must use LAN IP, NOT localhost

Expo uses: `http://192.168.x.x:8000`

Auto-detection is recommended (future improvement).

## ⚠️ Known Issues (Resolved / In Progress)

*   Expo Web image upload serialization → FIXED (Blob conversion)
*   AI chat hardcoded responses → REMOVED
*   Require cycles in services → minimized
*   Some optional backend 422 validation edge cases → under monitoring
*   Mobile Expo bundler worklets crash → dependency cleanup applied

## 🧩 Design Philosophy

*   Minimal dependencies
*   Cross-platform first
*   Offline fallback intelligence
*   Production-ready ML pipeline
*   Clean monorepo architecture

## 📜 License

Academic project — Beykoz University (2025–2026)

## 🔥 Final Note

This system is designed as a real production-style AI agriculture assistant, not just a demo:

*   ML + CV pipeline
*   Real backend inference
*   Mobile + Web unified architecture
*   AI conversational layer

**License:** Academic project — Beykoz University (2025–2026)
