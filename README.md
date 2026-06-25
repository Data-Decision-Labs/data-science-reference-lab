# Messy Data Decision Lab — Reference Library (Release 1)

A notebook-first reference repository for students who need to revise data science and machine-learning concepts from foundations to applied business decisions.

## What is included

- **47 reference notebooks**
- Original diagrams and reusable datasets
- Cheat sheets and a decision-focused lab framework
- A safe GitHub setup script

## Quick start

```bash
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\Scripts\activate
pip install -r requirements.txt
jupyter lab
```

## Colab

Open any notebook in GitHub and replace the URL with the standard Colab GitHub path, or upload the repository to Drive.

## Learning paths

- **Beginner:** 00 → 01 → 02 → 03 → 04 → 05 → 06 → 07
- **Machine learning:** 08 → 09 → 10 → 11 → 12
- **Decision readiness:** 18 → 19

## Notebook index

### 00 Repository Guide

- [How to Use This Repository](00_repository_guide/01_how_to_use_this_repository.ipynb) — Beginner
- [Colab, Jupyter and Environment Setup](00_repository_guide/02_colab_jupyter_and_environment_setup.ipynb) — Beginner

### 01 Python Foundations

- [Variables and Data Types](01_python_foundations/01_variables_and_data_types.ipynb) — Beginner
- [Python Collections](01_python_foundations/02_collections_lists_tuples_dicts_sets.ipynb) — Beginner
- [Conditionals and Loops](01_python_foundations/03_conditionals_and_loops.ipynb) — Beginner
- [Functions and Scope](01_python_foundations/04_functions_and_scope.ipynb) — Beginner
- [Errors, Files and Modules](01_python_foundations/05_errors_files_and_modules.ipynb) — Beginner

### 02 Numpy Foundations

- [NumPy Arrays, Shapes and Indexing](02_numpy_foundations/01_arrays_shapes_and_indexing.ipynb) — Beginner
- [Vectorisation and Broadcasting](02_numpy_foundations/02_vectorisation_and_broadcasting.ipynb) — Intermediate
- [Aggregation, Randomness and Linear Algebra](02_numpy_foundations/03_aggregation_randomness_and_linear_algebra.ipynb) — Intermediate

### 03 Pandas And Data Handling

- [Pandas DataFrame Fundamentals](03_pandas_and_data_handling/01_dataframe_fundamentals.ipynb) — Beginner
- [Selecting, Filtering and Transforming Data](03_pandas_and_data_handling/02_select_filter_sort_transform.ipynb) — Beginner
- [GroupBy, Pivot Tables and Crosstabs](03_pandas_and_data_handling/03_groupby_pivot_and_crosstab.ipynb) — Intermediate
- [Merging, Joining and Concatenating Data](03_pandas_and_data_handling/04_merge_join_and_concat.ipynb) — Intermediate
- [Dates, Reshaping and Rolling Calculations](03_pandas_and_data_handling/05_dates_reshaping_and_rolling.ipynb) — Intermediate

### 04 Data Cleaning

- [Missing Values: Diagnosis and Treatment](04_data_cleaning/01_missing_values.ipynb) — Beginner
- [Duplicates and Entity Resolution](04_data_cleaning/02_duplicates_and_entity_resolution.ipynb) — Intermediate
- [Cleaning Text, Categories and Data Types](04_data_cleaning/03_text_categories_and_data_types.ipynb) — Beginner
- [Outliers and Business Rules](04_data_cleaning/04_outliers_and_business_rules.ipynb) — Intermediate
- [Data Leakage and Cleaning Audits](04_data_cleaning/05_data_leakage_and_cleaning_audits.ipynb) — Intermediate

### 05 Data Visualisation

- [Chart Selection and Matplotlib Fundamentals](05_data_visualisation/01_chart_selection_and_matplotlib.ipynb) — Beginner
- [Distribution, Relationship and Comparison Plots](05_data_visualisation/02_distribution_relationship_and_comparison_plots.ipynb) — Intermediate
- [Visual Storytelling and Misleading Charts](05_data_visualisation/03_visual_storytelling_and_misleading_charts.ipynb) — Intermediate

### 06 Statistics And Probability

- [Descriptive Statistics and Distributions](06_statistics_and_probability/01_descriptive_statistics_and_distributions.ipynb) — Beginner
- [Probability and Bayes’ Theorem](06_statistics_and_probability/02_probability_and_bayes.ipynb) — Intermediate
- [Sampling, CLT and Confidence Intervals](06_statistics_and_probability/03_sampling_clt_and_confidence_intervals.ipynb) — Intermediate
- [Hypothesis Tests, Correlation and A/B Testing](06_statistics_and_probability/04_hypothesis_tests_correlation_and_ab_testing.ipynb) — Intermediate

### 07 Exploratory Data Analysis

- [Exploratory Data Analysis Workflow](07_exploratory_data_analysis/01_eda_workflow.ipynb) — Beginner
- [Target and Segment Analysis](07_exploratory_data_analysis/02_target_and_segment_analysis.ipynb) — Intermediate

### 08 Feature Engineering

- [Scaling, Encoding and Transformations](08_feature_engineering/01_scaling_encoding_and_transformations.ipynb) — Intermediate
- [Domain Features, Interactions and Dates](08_feature_engineering/02_domain_features_interactions_and_dates.ipynb) — Intermediate
- [ColumnTransformer and Reusable Pipelines](08_feature_engineering/03_columntransformer_and_custom_pipelines.ipynb) — Intermediate

### 09 Supervised Learning

- [Supervised Learning Foundations](09_supervised_learning/01_supervised_learning_foundations.ipynb) — Beginner
- [Linear and Logistic Regression](09_supervised_learning/02_linear_and_logistic_regression.ipynb) — Intermediate
- [Decision Trees and Random Forests](09_supervised_learning/03_decision_trees_and_random_forests.ipynb) — Intermediate
- [KNN, SVM and Model Choice](09_supervised_learning/04_knn_svm_and_model_choice.ipynb) — Intermediate

### 10 Model Evaluation And Tuning

- [Classification Metrics and Thresholds](10_model_evaluation_and_tuning/01_classification_metrics_and_thresholds.ipynb) — Intermediate
- [ROC, Precision–Recall, Calibration and Regression Metrics](10_model_evaluation_and_tuning/02_roc_pr_calibration_and_regression_metrics.ipynb) — Intermediate
- [Cross-Validation and Hyperparameter Tuning](10_model_evaluation_and_tuning/03_cross_validation_and_hyperparameter_tuning.ipynb) — Intermediate

### 11 Unsupervised Learning

- [K-Means and Cluster Evaluation](11_unsupervised_learning/01_kmeans_and_cluster_evaluation.ipynb) — Intermediate
- [Hierarchical Clustering and Dendrograms](11_unsupervised_learning/02_hierarchical_clustering_and_dendrograms.ipynb) — Intermediate
- [DBSCAN and Density-Based Clustering](11_unsupervised_learning/03_dbscan_and_density_clustering.ipynb) — Intermediate

### 12 Feature Selection And Dimensionality Reduction

- [Feature Selection Methods](12_feature_selection_and_dimensionality_reduction/01_feature_selection_methods.ipynb) — Intermediate
- [PCA, Explained Variance and Visualisation](12_feature_selection_and_dimensionality_reduction/02_pca_explained_variance_and_visualisation.ipynb) — Intermediate

### 18 Business Decision Making

- [From Prediction to Business Decision](18_business_decision_making/01_from_prediction_to_business_decision.ipynb) — Intermediate
- [Lift, Profit and Executive Recommendations](18_business_decision_making/02_lift_profit_and_executive_recommendations.ipynb) — Intermediate

### 19 Messy Data Decision Labs

- [How to Approach a Messy Data Decision Lab](19_messy_data_decision_labs/01_how_to_approach_a_messy_data_decision_lab.ipynb) — Intermediate

## Repository philosophy

Every notebook connects a technical concept to interpretation, common mistakes, practice, and a real decision. The goal is not to memorise syntax; it is to make defensible decisions with data.

## Academic integrity

Students may use these notebooks for revision and adaptation. Submitted projects should cite reused material and include their own reasoning.