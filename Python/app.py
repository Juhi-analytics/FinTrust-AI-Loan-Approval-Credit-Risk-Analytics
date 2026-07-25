###############################################################
# FinTrust AI – Loan Approval & Credit Risk Analytics
#
# Streamlit Web Application
#
# Part 1
#
# Imports
# Configuration
# CSS
# Sidebar
# Model Loading
###############################################################

import streamlit as st
import pandas as pd
import numpy as np
import joblib
import plotly.express as px
import plotly.graph_objects as go
import os

from datetime import datetime

###############################################################
# PAGE CONFIG
###############################################################

st.set_page_config(
    page_title="FinTrust AI",
    page_icon="🏦",
    layout="wide",
    initial_sidebar_state="expanded"
)

###############################################################
# CUSTOM CSS
###############################################################

st.markdown("""
<style>

#MainMenu{
visibility:hidden;
}

footer{
visibility:hidden;
}

header{
visibility:hidden;
}

.block-container{
padding-top:1rem;
padding-bottom:2rem;
padding-left:2rem;
padding-right:2rem;
}

.main-title{

font-size:42px;

font-weight:bold;

color:#0B5ED7;

}

.sub-title{

font-size:20px;

color:gray;

margin-bottom:20px;

}

.metric-card{

background-color:white;

padding:20px;

border-radius:15px;

box-shadow:0px 2px 12px rgba(0,0,0,0.15);

text-align:center;

}

.metric-value{

font-size:34px;

font-weight:bold;

color:#0B5ED7;

}

.metric-label{

font-size:16px;

color:gray;

}

.prediction-box{

padding:20px;

border-radius:15px;

background:#F8F9FA;

border-left:8px solid #0B5ED7;

}

.success-box{

padding:20px;

background:#E8F8F0;

border-radius:10px;

border-left:8px solid green;

}

.danger-box{

padding:20px;

background:#FDEDEC;

border-radius:10px;

border-left:8px solid red;

}

</style>

""",unsafe_allow_html=True)

###############################################################
# APPLICATION TITLE
###############################################################

st.markdown(
"""
<div class='main-title'>
🏦 FinTrust AI – Loan Approval & Credit Risk Analytics
</div>
""",
unsafe_allow_html=True
)

st.markdown(
"""
<div class='sub-title'>

AI Powered Banking Decision Support System

</div>
""",
unsafe_allow_html=True
)


###############################################################
# LOAD MODEL & DATASET
###############################################################

import os
import joblib

# Folder where app.py is located (Python folder)
BASE_DIR = os.path.dirname(os.path.abspath(__file__))

# Go one level up to the project root
PROJECT_DIR = os.path.dirname(BASE_DIR)

###############################################################
# LOAD MODEL
###############################################################

MODEL_PATH = os.path.join(
    PROJECT_DIR,
    "Models",
    "loan_approval_model.pkl"
)

try:
    model = joblib.load(MODEL_PATH)

except Exception as e:
    st.error(f"Error loading model:\n{e}")
    st.stop()

###############################################################
# LOAD DATASET
###############################################################

###############################################################
# LOAD DATASET
###############################################################

DATA_PATH = os.path.join(
    PROJECT_DIR,
    "Data",
    "ML_Data",
    "loan_ml_dataset.csv"
)

try:
    df = pd.read_csv(DATA_PATH)

except Exception as e:
    st.error(f"Dataset not found:\n{e}")
    st.stop()

###############################################################
# SIDEBAR
###############################################################

st.sidebar.image(
    "https://img.icons8.com/color/96/bank-building.png",
    width=80
)

st.sidebar.title("🏦 FinTrust AI")

st.sidebar.markdown("---")

page = st.sidebar.radio(

"Navigation",

(

"🏠 Dashboard",

"📝 Loan Prediction",

"📊 Risk Analytics",

"📄 Reports",

"📈 Prediction History",

"ℹ About"

)

)

st.sidebar.markdown("---")

st.sidebar.write("### Project")

st.sidebar.write("Credit Risk & Loan Default Analytics")

st.sidebar.write("Machine Learning Model")

st.sidebar.success("Gradient Boosting")

st.sidebar.markdown("---")

st.sidebar.write("### Dataset")

st.sidebar.write(f"Records : {len(df):,}")

st.sidebar.write(f"Features : {df.shape[1]-1}")

st.sidebar.markdown("---")

st.sidebar.write("### Version")

st.sidebar.info("Version 1.0")

###############################################################
# KPI VALUES
###############################################################

TOTAL_APPLICATIONS = len(df)

APPROVED = len(df[df["Loan_Status"]=="Approved"])

REJECTED = len(df[df["Loan_Status"]=="Rejected"])

APPROVAL_RATE = APPROVED / TOTAL_APPLICATIONS * 100

AVG_LOAN = df["Loan_Amount"].mean()

AVG_CREDIT = df["Credit_Score"].mean()

AVG_INCOME = df["Monthly_Income"].mean()

###############################################################
# HISTORY FILE
###############################################################

HISTORY_FILE = "prediction_history.csv"

if not os.path.exists(HISTORY_FILE):

    history = pd.DataFrame(columns=[

        "Date",

        "Age",

        "Income",

        "Credit Score",

        "Loan Amount",

        "Prediction",

        "Probability"

    ])

    history.to_csv(HISTORY_FILE,index=False)

###############################################################
# END OF PART 1
###############################################################

###############################################################
# PART 2
#
# Loan Prediction Page
###############################################################

if page == "📝 Loan Prediction":

    st.header("📝 Loan Approval Prediction")

    st.markdown("Enter the applicant's information below.")

    col1, col2 = st.columns(2)

    ###########################################################
    # LEFT COLUMN
    ###########################################################

    with col1:

        age = st.number_input(
            "Age",
            min_value=18,
            max_value=80,
            value=30
        )

        gender = st.selectbox(
            "Gender",
            ["Male", "Female"]
        )

        marital = st.selectbox(
            "Marital Status",
            [
                "Single",
                "Married",
                "Divorced",
                "Widowed"
            ]
        )

        education = st.selectbox(
            "Education",
            [
                "High School",
                "Diploma",
                "Graduate",
                "Postgraduate",
                "MBA",
                "PhD"
            ]
        )

        employment = st.selectbox(
            "Employment Type",
            [
                "Private",
                "Government",
                "Self-employed",
                "Business Owner",
                "Contract",
                "Freelancer"
            ]
        )

        experience = st.slider(
            "Total Work Experience",
            0,
            40,
            5
        )

        monthly_income = st.number_input(
            "Monthly Income (₹)",
            min_value=100000,
            max_value=50000000,
            value=800000,
            step=10000
        )

        annual_income = monthly_income * 12

        other_income = st.number_input(
            "Other Income (₹)",
             min_value=0,
             max_value=10000000,
             value=0,
             step=10000
        )

        savings = st.number_input(
            "Savings",
            0,
            50000000,
            300000
        )

        investments = st.number_input(
            "Investments",
            0,
            50000000,
            100000
        )

    ###########################################################
    # RIGHT COLUMN
    ###########################################################

    with col2:

        credit_score = st.slider(
            "Credit Score",
            300,
            900,
            700
        )

        existing_loans = st.slider(
            "Existing Loans",
            0,
            10,
            1
        )

        existing_loan_amount = st.number_input(
            "Existing Loan Amount",
            0,
            50000000,
            200000
        )

        monthly_emi = st.number_input(
            "Monthly EMI",
            0,
            500000,
            15000
        )

        loan_amount = st.number_input(
            "Requested Loan Amount",
            50000,
            50000000,
            500000
        )

        interest_rate = st.slider(
            "Interest Rate",
            5.0,
            25.0,
            10.5
        )

        property_value = st.number_input(
            "Property Value",
            0,
            100000000,
            900000
        )

        collateral = st.selectbox(
            "Collateral",
            ["Yes", "No"]
        )

        purpose = st.selectbox(
            "Loan Purpose",
            [
                "Home",
                "Business",
                "Education",
                "Vehicle",
                "Personal"
            ]
        )

    ###########################################################
    # ENGINEERED FEATURES
    ###########################################################

    disposable_income = monthly_income - monthly_emi

    debt_to_income = round(
        (monthly_emi / monthly_income) * 100,
        2
    )

    savings_ratio = round(
        savings / monthly_income ,
        2
    )

    investment_ratio = round(
        investments / monthly_income ,
        2
    )

    ###########################################################
    # SUMMARY
    ###########################################################

    st.subheader("Customer Financial Summary")

    c1, c2, c3, c4 = st.columns(4)

    c1.metric(
        "Monthly Income",
        f"₹{monthly_income:,.0f}"
    )

    c2.metric(
        "Disposable Income",
        f"₹{disposable_income:,.0f}"
    )

    c3.metric(
        "DTI",
        f"{debt_to_income:.1f}%"
    )

    c4.metric(
        "Credit Score",
        credit_score
    )

    ###########################################################
    # PREDICT BUTTON
    ###########################################################

    if st.button(
        "🤖 Predict Loan Approval",
        use_container_width=True
    ):

        #######################################################
        # CREATE INPUT ROW
        #######################################################

        applicant = {

            "Age": age,
            "Annual_Income": annual_income,
            "Monthly_Income": monthly_income,
            "Other_Income": other_income,
            "Savings": savings,
            "Investments": investments,
            "Credit_Score": credit_score,
            "Existing_Loans": existing_loans,
            "Existing_Loan_Amount": existing_loan_amount,
            "Monthly_EMI": monthly_emi,
            "Loan_Amount": loan_amount,
            "Interest_Rate": interest_rate,
            "Property_Value": property_value,
            "Debt_to_Income": debt_to_income,
            "Disposable_Income": disposable_income,
            "Savings_Ratio": savings_ratio,
            "Investment_Ratio": investment_ratio

        }

        #######################################################
        # CREATE DATAFRAME
        #######################################################

        input_df = pd.DataFrame([applicant])

        #######################################################
        # MATCH TRAINING FEATURES
        #######################################################

        feature_columns = df.drop(
            columns=["Loan_Status"]
        ).columns

        for col in feature_columns:

            if col not in input_df.columns:

                input_df[col] = 0

        input_df = input_df[feature_columns]

        #######################################################
        # MODEL PREDICTION
        #######################################################

        prediction = model.predict(input_df)[0]

        probability = model.predict_proba(input_df)[0]

        approve_prob = probability.max() * 100

        #######################################################
        # DISPLAY RESULT
        #######################################################

        st.markdown("---")

        if prediction == "Approved":

            st.success(
                f"✅ Loan Approved\n\nConfidence : {approve_prob:.2f}%"
            )

        else:

            st.error(
                f"❌ Loan Rejected\n\nConfidence : {approve_prob:.2f}%"
            )

        #######################################################
        # SAVE HISTORY
        #######################################################

        history = pd.read_csv(HISTORY_FILE)

        history.loc[len(history)] = [

            datetime.now(),

            age,

            monthly_income,

            credit_score,

            loan_amount,

            prediction,

            round(approve_prob,2)

        ]

        history.to_csv(
            HISTORY_FILE,
            index=False
        )

        ###############################################################
# PART 3
#
# Executive Dashboard
###############################################################

if page == "🏠 Dashboard":

    st.header("🏦 Executive Banking Dashboard")

    ###########################################################
    # KPI CARDS
    ###########################################################

    c1, c2, c3, c4 = st.columns(4)

    with c1:
        st.metric(
            "Total Applications",
            f"{TOTAL_APPLICATIONS:,}"
        )

    with c2:
        st.metric(
            "Approval Rate",
            f"{APPROVAL_RATE:.2f}%"
        )

    with c3:
        st.metric(
            "Average Credit Score",
            f"{AVG_CREDIT:.0f}"
        )

    with c4:
        st.metric(
            "Average Loan Amount",
            f"₹{AVG_LOAN:,.0f}"
        )

    st.markdown("---")

    ###########################################################
    # SECOND ROW KPIs
    ###########################################################

    c5, c6, c7, c8 = st.columns(4)

    with c5:
        st.metric(
            "Approved Loans",
            f"{APPROVED:,}"
        )

    with c6:
        st.metric(
            "Rejected Loans",
            f"{REJECTED:,}"
        )

    with c7:
        st.metric(
            "Average Annual Income",
            f"₹{AVG_INCOME:,.0f}"
        )

    with c8:

        avg_dti = df["Debt_to_Income"].mean()

        st.metric(
            "Average DTI",
            f"{avg_dti:.1f}%"
        )

    ###########################################################
    # CHART ROW 1
    ###########################################################

    st.markdown("## Loan Portfolio Overview")

    col1, col2 = st.columns(2)

    ###########################################################
    # PIE CHART
    ###########################################################

    with col1:

        approval = df["Loan_Status"].value_counts().reset_index()

        approval.columns = ["Loan Status", "Count"]

        fig = px.pie(

            approval,

            names="Loan Status",

            values="Count",

            hole=.45,

            title="Loan Approval Distribution"

        )

        st.plotly_chart(
            fig,
            use_container_width=True
        )

    ###########################################################
    # LOAN PURPOSE
    ###########################################################

    with col2:

        purpose = (

            df["Loan_Purpose"]

            .value_counts()

            .reset_index()

        )

        purpose.columns = [

            "Purpose",

            "Count"

        ]

        fig = px.bar(

            purpose,

            x="Purpose",

            y="Count",

            color="Count",

            title="Loan Purpose Distribution"

        )

        st.plotly_chart(

            fig,

            use_container_width=True

        )

    ###########################################################
    # CHART ROW 2
    ###########################################################

    col3, col4 = st.columns(2)

    ###########################################################
    # CREDIT SCORE
    ###########################################################

    with col3:

        fig = px.histogram(

            df,

            x="Credit_Score",

            nbins=30,

            color_discrete_sequence=["royalblue"],

            title="Credit Score Distribution"

        )

        st.plotly_chart(

            fig,

            use_container_width=True

        )

    ###########################################################
    # INCOME
    ###########################################################

    with col4:

        fig = px.histogram(

            df,

            x="Monthly_Income",

            nbins=30,

            color_discrete_sequence=["green"],

            title="Monthly Income Distribution"

        )

        st.plotly_chart(

            fig,

            use_container_width=True

        )

    ###########################################################
    # CHART ROW 3
    ###########################################################

    col5, col6 = st.columns(2)

    ###########################################################
    # EMPLOYMENT
    ###########################################################

    with col5:

        emp = (

            df["Employment_Type"]

            .value_counts()

            .reset_index()

        )

        emp.columns = [

            "Employment",

            "Count"

        ]

        fig = px.bar(

            emp,

            x="Employment",

            y="Count",

            color="Count",

            title="Employment Type"

        )

        st.plotly_chart(

            fig,

            use_container_width=True

        )

    ###########################################################
    # EDUCATION
    ###########################################################

    with col6:

        edu = (

            df["Education"]

            .value_counts()

            .reset_index()

        )

        edu.columns = [

            "Education",

            "Count"

        ]

        fig = px.bar(

            edu,

            x="Education",

            y="Count",

            color="Count",

            title="Education Level"

        )

        st.plotly_chart(

            fig,

            use_container_width=True

        )

    ###########################################################
    # RISK ANALYSIS
    ###########################################################

    st.markdown("---")

    st.subheader("📊 Financial Risk Overview")

    c1, c2 = st.columns(2)

    with c1:

        fig = px.scatter(

            df,

            x="Monthly_Income",

            y="Loan_Amount",

            color="Loan_Status",

            title="Income vs Loan Amount"

        )

        st.plotly_chart(

            fig,

            use_container_width=True

        )

    with c2:

        fig = px.scatter(

            df,

            x="Debt_to_Income",

            y="Credit_Score",

            color="Loan_Status",

            title="Credit Score vs Debt Ratio"

        )

        st.plotly_chart(

            fig,

            use_container_width=True

        )

    ###########################################################
    # TOP 10 CREDIT SCORES
    ###########################################################

    st.markdown("---")

    st.subheader("🏆 Top 10 Highest Credit Scores")

    top = (

        df

        .sort_values(

            "Credit_Score",

            ascending=False

        )

        .head(10)

    )

    st.dataframe(

        top[

            [

                "Age",

                "Monthly_Income",

                "Credit_Score",

                "Loan_Status"

            ]

        ],

        use_container_width=True

    )

###############################################################
# END OF PART 3
###############################################################
###############################################################
# PART 4
#
# Risk Analytics
# Prediction History
# Reports
# About
###############################################################

###############################################################
# RISK ANALYTICS
###############################################################

if page == "📊 Risk Analytics":

    st.header("📊 Credit Risk Analytics")

    st.subheader("Debt-to-Income Distribution")

    fig = px.histogram(
        df,
        x="Debt_to_Income",
        nbins=25,
        color_discrete_sequence=["red"]
    )

    st.plotly_chart(fig, use_container_width=True)

    st.subheader("Loan Amount Distribution")

    fig = px.box(
        df,
        y="Loan_Amount",
        color="Loan_Status"
    )

    st.plotly_chart(fig, use_container_width=True)

    st.subheader("Average Financial Metrics")

    summary = pd.DataFrame({

        "Metric":[

            "Average Income",
            "Average Savings",
            "Average Investments",
            "Average EMI",
            "Average Credit Score"

        ],

        "Value":[

            df["Monthly_Income"].mean(),
            df["Savings"].mean(),
            df["Investments"].mean(),
            df["Existing_Loan_Amount"].mean(),
            df["Credit_Score"].mean()

        ]

    })

    st.dataframe(summary,use_container_width=True)

###############################################################
# REPORT PAGE
###############################################################

if page == "📄 Reports":

    st.header("📄 Loan Prediction Report")

    st.write(
        """
Generate a report containing:

• Loan Prediction

• Probability

• Customer Financial Summary

• Risk Analysis

• Recommendation
"""
    )

    report = f"""
FinTrust AI
Loan Approval & Credit Risk Analytics

==================================

Total Applications : {TOTAL_APPLICATIONS}

Approval Rate : {APPROVAL_RATE:.2f} %

Average Credit Score : {AVG_CREDIT:.2f}

Average Loan Amount : ₹{AVG_LOAN:,.0f}

Generated :

{datetime.now()}

==================================
"""

    st.download_button(

        label="⬇ Download Report",

        data=report,

        file_name="FinTrust_Report.txt",

        mime="text/plain"

    )

###############################################################
# HISTORY
###############################################################

if page == "📈 Prediction History":

    st.header("📈 Prediction History")

    history = pd.read_csv(HISTORY_FILE)

    st.dataframe(

        history,

        use_container_width=True

    )

    if st.button("Clear History"):

        history = history.iloc[0:0]

        history.to_csv(

            HISTORY_FILE,

            index=False

        )

        st.success("Prediction history cleared.")

###############################################################
# ABOUT
###############################################################

if page == "ℹ About":

    st.header("ℹ About FinTrust AI")

    st.markdown("""

## 🏦 FinTrust AI – Loan Approval & Credit Risk Analytics

This project demonstrates an end-to-end Banking Analytics solution.

### Technologies

- SQL
- Python
- Machine Learning
- Streamlit
- Power BI

### Machine Learning

Gradient Boosting Classifier

Accuracy : **95.13 %**

### Features

✔ Loan Approval Prediction

✔ Credit Risk Analysis

✔ Interactive Dashboard

✔ Prediction History

✔ Report Generation

### Developed By

**Juhi Lokhande**

MBA (Business Analytics)

""")

###############################################################
# FOOTER
###############################################################

st.markdown("---")

st.markdown(

"""
<center>

Made with ❤️ using

<b>Streamlit</b>

|

FinTrust AI

</center>

""",

unsafe_allow_html=True

)