🏠 House Price Prediction

A machine learning project that predicts house prices from property characteristics. The project covers the complete workflow from data exploration and preprocessing to model comparison, hyperparameter tuning, model serialization, and deployment through a FastAPI prediction API.

📌 Project Overview

This project uses the Housing.csv dataset and builds regression models to estimate house prices from features such as:

Area

Number of bedrooms

Number of bathrooms

Number of stories

Main road access

Guest room availability

Basement availability

Hot water heating

Air conditioning

Parking spaces

Preferred area

Furnishing status

The dataset contains 545 records and 13 columns, with price as the target variable.

The machine learning workflow was developed in a Jupyter Notebook and the trained model was exported as house_model.pkl. The exported model is then loaded by a FastAPI backend to provide predictions through an HTTP API.

✨ Features

Exploratory data analysis using Pandas, Matplotlib, and Seaborn

Missing-value checking and data cleaning

Categorical feature encoding

Numerical feature scaling

Log transformation for selected skewed numerical features

Scikit-learn preprocessing pipeline

Linear Regression baseline

Random Forest Regression

Randomized hyperparameter search with 5-fold cross-validation

Model evaluation using R², MAE, and RMSE

Trained model serialization using Pickle

FastAPI REST API for real-time predictions

Pydantic input validation

CORS support for frontend/API integration

🧠 Machine Learning Pipeline

The project uses a ColumnTransformer containing separate preprocessing pipelines for different feature groups.

1. Skewed numerical features

The following features receive a log1p transformation followed by StandardScaler:

area
bathrooms
stories
parking

2. Other numerical features

bedrooms is processed using StandardScaler.

3. Ordinal categorical feature

furnishingstatus is encoded using OrdinalEncoder with the following order:

furnished
semi-furnished
unfurnished

4. Nominal categorical features

The following binary categorical features are processed using OneHotEncoder(handle_unknown="ignore"):

mainroad
guestroom
basement
hotwaterheating
airconditioning
prefarea

The complete preprocessing workflow is combined with the regression model inside a Scikit-learn Pipeline.

🤖 Models

Two main regression approaches were evaluated:

Linear Regression

Random Forest Regression

A default Random Forest was first trained and evaluated. Random Forest was then tuned using RandomizedSearchCV.

Train/Test Split

The dataset was divided using:

train_test_split(
    X,
    y,
    test_size=0.3,
    random_state=42
)

This results in a 70/30 training/testing split.

🔧 Hyperparameter Tuning

RandomizedSearchCV was used with:

cv=5

n_iter=15

scoring="r2"

random_state=42

n_jobs=-1

The searched Random Forest parameters were:

n_estimators:       [100, 200, 300]
max_depth:          [5, 10, 15]
min_samples_split:  [2, 5, 10]
min_samples_leaf:   [1, 2, 4]

Best Random Forest Parameters

The tuning process selected:

n_estimators      = 200
max_depth         = 15
min_samples_split = 10
min_samples_leaf  = 2

📊 Model Evaluation

The notebook compared Linear Regression, the default Random Forest, and the tuned Random Forest.

Model

Test R²

Test MAE

Test RMSE

Linear Regression

0.650259

916,606.13

1,227,241

Random Forest (Default)

0.561744

972,745.36

—

Random Forest (Tuned)

0.583069

974,166.02

1,339,951

Important: The notebook's model comparison shows Linear Regression achieving the highest test R² among the evaluated models. However, the model exported for the API is the tuned Random Forest pipeline selected by RandomizedSearchCV.

💾 Model Export

The best Random Forest pipeline is serialized to:

house_model.pkl

The saved object contains the preprocessing pipeline and tuned Random Forest model together, so the API can receive raw feature values without manually reproducing the training transformations.

🚀 FastAPI Backend

The FastAPI application loads the trained model with:

model = joblib.load("house_model.pkl")

API Endpoints

GET /

Returns a simple API status message.

Example response:

{
  "message": "House price prediction API"
}

POST /predict

Accepts house information and returns a predicted price.

Request Body

{
  "area": 5000,
  "bedrooms": 3,
  "bathrooms": 2,
  "stories": 2,
  "mainroad": "yes",
  "guestroom": "no",
  "basement": "yes",
  "hotwaterheating": "no",
  "airconditioning": "yes",
  "parking": 2,
  "prefarea": "yes",
  "furnishingstatus": "semi-furnished"
}

Response

{
  "price": 5000000.0
}

The actual returned value depends on the trained model and input features.

✅ Input Validation

The API uses Pydantic to validate incoming data.

Examples of constraints include:

area must be at least 1000 sq.ft

bedrooms must be non-negative

bathrooms must be non-negative

stories must be non-negative

parking must be non-negative

Binary property features accept yes or no

furnishingstatus accepts:

furnished

semi-furnished

unfurnished

Invalid input is handled with an HTTP 400 response, while prediction failures are handled with an HTTP 500 response.

🗂️ Project Structure

A typical project structure is:

house-price-prediction/
│
├── Housing.csv
├── project4.ipynb
├── main.py
├── house_model.pkl
├── requirements.txt
└── README.md

The exact filenames and directory structure may vary depending on how the project is organized locally.

🛠️ Technologies Used

Machine Learning

Python

NumPy

Pandas

Scikit-learn

Pickle

Data Visualization

Matplotlib

Seaborn

Backend

FastAPI

Pydantic

Uvicorn

Pandas

Joblib

⚙️ Installation

Clone the repository and move into the project directory:

git clone <your-repository-url>
cd house-price-prediction

Create a virtual environment:

python -m venv .venv

Activate it on Windows:

.venv\Scripts\activate

Activate it on Linux/macOS:

source .venv/bin/activate

Install the required dependencies:

pip install -r requirements.txt

▶️ Run the API

Start the FastAPI server with Uvicorn:

uvicorn main:app --reload

The API will normally be available at:

http://127.0.0.1:8000

FastAPI also provides interactive API documentation at:

http://127.0.0.1:8000/docs

🔄 End-to-End Workflow

Housing.csv
    │
    ▼
Data Loading
    │
    ▼
Data Cleaning & EDA
    │
    ▼
Feature Selection
    │
    ▼
Train/Test Split
    │
    ▼
Preprocessing Pipeline
    ├── Log Transformation
    ├── Standard Scaling
    ├── Ordinal Encoding
    └── One-Hot Encoding
    │
    ▼
Model Training
    ├── Linear Regression
    └── Random Forest Regression
    │
    ▼
RandomizedSearchCV
    │
    ▼
Tuned Random Forest Pipeline
    │
    ▼
house_model.pkl
    │
    ▼
FastAPI
    │
    ▼
POST /predict
    │
    ▼
Predicted House Price

📈 Visualization

The notebook also includes model-analysis visualizations, including an Actual vs Predicted House Prices scatter plot and a comparison of actual and predicted values.

⚠️ Disclaimer

This project is intended for educational and demonstration purposes. The predicted price is generated from a machine learning model trained on the provided housing dataset and should not be treated as a professional real-estate valuation.

👨‍💻 Author

Anuj Shrestha

This project demonstrates the implementation of a complete machine learning regression workflow and its integration into a production-style FastAPI prediction service.