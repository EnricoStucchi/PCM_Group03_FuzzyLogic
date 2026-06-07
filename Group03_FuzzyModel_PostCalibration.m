% Predictive model for construction crew productivity in curtainwall facade installation using Fuzzy Logic - POST CALIBRATION

clear; clc; close all;

%% PHASE 1: DEFINITION OF THE FUZZY SUB-MODELS

% SUB-MODEL: WEATHER
fis_weather = sugfis('Name', 'Weather');
fis_weather = addInput(fis_weather, [0 60], 'Name', 'Temperature');
fis_weather = addInput(fis_weather, [0 50], 'Name', 'Precipitation');
fis_weather = addInput(fis_weather, [0 150], 'Name', 'Wind');
fis_weather = addOutput(fis_weather, [0 100], 'Name', 'Weather');

fis_weather = addMF(fis_weather, 'Temperature', 'trapmf', [-3.161 0.4079 10.37 21.09], 'Name', 'Low');
fis_weather = addMF(fis_weather, 'Temperature', 'trapmf', [9.516 19.34 26.68 35.85], 'Name', 'Ideal');
fis_weather = addMF(fis_weather, 'Temperature', 'trapmf', [24.09 36.78 45.47 51.52], 'Name', 'High');
fis_weather = addMF(fis_weather, 'Precipitation', 'trapmf', [-7.675 -1.096 1.487 7.025], 'Name', 'Light');
fis_weather = addMF(fis_weather, 'Precipitation', 'trapmf', [2.859 9.387 19.37 32.13], 'Name', 'Moderate');
fis_weather = addMF(fis_weather, 'Precipitation', 'trapmf', [18.84 29.89 57.65 67.24], 'Name', 'Heavy');
fis_weather = addMF(fis_weather, 'Wind', 'trapmf', [-32.41 -2.714 8.784 27.23], 'Name', 'Weak');
fis_weather = addMF(fis_weather, 'Wind', 'trapmf', [10.95 29.13 52.88 84.18], 'Name', 'Moderate');
fis_weather = addMF(fis_weather, 'Wind', 'trapmf', [51.49 84.77 151 175.7], 'Name', 'Severe');

fis_weather = addMF(fis_weather, 'Weather', 'constant', 14.5, 'Name', 'Adverse');
fis_weather = addMF(fis_weather, 'Weather', 'constant', 25.5, 'Name', 'Mildly_Adverse');
fis_weather = addMF(fis_weather, 'Weather', 'constant', 44, 'Name', 'Transitional');
fis_weather = addMF(fis_weather, 'Weather', 'constant', 69.5, 'Name', 'Mostly_Favorable');
fis_weather = addMF(fis_weather, 'Weather', 'constant', 90.5, 'Name', 'Favorable');

rules_weather = [
    "If Temperature is Low and Wind is Weak and Precipitation is Light then Weather is Mildly_Adverse";
    "If Temperature is Low and Wind is Weak and Precipitation is Moderate then Weather is Adverse";
    "If Temperature is Low and Wind is Weak and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is Low and Wind is Moderate and Precipitation is Light then Weather is Adverse";
    "If Temperature is Low and Wind is Moderate and Precipitation is Moderate then Weather is Adverse";
    "If Temperature is Low and Wind is Moderate and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is Low and Wind is Severe and Precipitation is Light then Weather is Adverse";
    "If Temperature is Low and Wind is Severe and Precipitation is Moderate then Weather is Adverse";
    "If Temperature is Low and Wind is Severe and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is Ideal and Wind is Weak and Precipitation is Light then Weather is Favorable";
    "If Temperature is Ideal and Wind is Weak and Precipitation is Moderate then Weather is Transitional";
    "If Temperature is Ideal and Wind is Weak and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is Ideal and Wind is Moderate and Precipitation is Light then Weather is Mostly_Favorable";
    "If Temperature is Ideal and Wind is Moderate and Precipitation is Moderate then Weather is Mildly_Adverse";
    "If Temperature is Ideal and Wind is Moderate and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is Ideal and Wind is Severe and Precipitation is Light then Weather is Mildly_Adverse";
    "If Temperature is Ideal and Wind is Severe and Precipitation is Moderate then Weather is Adverse";
    "If Temperature is Ideal and Wind is Severe and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is High and Wind is Weak and Precipitation is Light then Weather is Mildly_Adverse";
    "If Temperature is High and Wind is Weak and Precipitation is Moderate then Weather is Adverse";
    "If Temperature is High and Wind is Weak and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is High and Wind is Moderate and Precipitation is Light then Weather is Adverse";
    "If Temperature is High and Wind is Moderate and Precipitation is Moderate then Weather is Adverse";
    "If Temperature is High and Wind is Moderate and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is High and Wind is Severe and Precipitation is Light then Weather is Adverse";
    "If Temperature is High and Wind is Severe and Precipitation is Moderate then Weather is Adverse";
    "If Temperature is High and Wind is Severe and Precipitation is Heavy then Weather is Adverse"
];
fis_weather = addRule(fis_weather, rules_weather);


% SUB-MODEL: TEAM WORK
fis_teamwork = sugfis('Name', 'Team_work');
fis_teamwork = addInput(fis_teamwork, [0 12], 'Name', 'Team');
fis_teamwork = addInput(fis_teamwork, [0 60], 'Name', 'Experience');
fis_teamwork = addInput(fis_teamwork, [0 100], 'Name', 'Relations');
fis_teamwork = addOutput(fis_teamwork, [0 100], 'Name', 'Efficacy');

fis_teamwork = addMF(fis_teamwork, 'Team', 'trapmf', [-0.722 -0.122 3.375 7.106], 'Name', 'Understaffed');
fis_teamwork = addMF(fis_teamwork, 'Team', 'trimf', [3.784 8.085 11.23], 'Name', 'Optimal');
fis_teamwork = addMF(fis_teamwork, 'Team', 'trapmf', [8.736 12.06 13.9 14.5], 'Name', 'Overstaffed');
fis_teamwork = addMF(fis_teamwork, 'Experience', 'trapmf', [-11.29 -1.613 6.958 19.79], 'Name', 'Low');
fis_teamwork = addMF(fis_teamwork, 'Experience', 'trimf', [11.08 28.53 50.41], 'Name', 'Medium');
fis_teamwork = addMF(fis_teamwork, 'Experience', 'trapmf', [38.45 52.01 64.91 75.14], 'Name', 'High');
fis_teamwork = addMF(fis_teamwork, 'Relations', 'trapmf', [-12.33 -1.821 16.73 40.54], 'Name', 'Fragmented');
fis_teamwork = addMF(fis_teamwork, 'Relations', 'trimf', [25.13 49.33 74.07], 'Name', 'Functional');
fis_teamwork = addMF(fis_teamwork, 'Relations', 'trapmf', [60.59 86.6 111.9 122.9], 'Name', 'Cohesive');

fis_teamwork = addMF(fis_teamwork, 'Efficacy', 'constant', 5, 'Name', 'Severely_Inadequate');
fis_teamwork = addMF(fis_teamwork, 'Efficacy', 'constant', 30, 'Name', 'Inadequate');
fis_teamwork = addMF(fis_teamwork, 'Efficacy', 'constant', 55, 'Name', 'Moderate');
fis_teamwork = addMF(fis_teamwork, 'Efficacy', 'constant', 80, 'Name', 'Acceptable');
fis_teamwork = addMF(fis_teamwork, 'Efficacy', 'constant', 95, 'Name', 'High_performing');

rules_teamwork = [
    "IF Experience is Low AND Team is Understaffed AND Relations is Fragmented THEN Efficacy is Severely_Inadequate"; 
    "IF Experience is Low AND Team is Understaffed AND Relations is Functional THEN Efficacy is Inadequate"; 
    "IF Experience is Low AND Team is Understaffed AND Relations is Cohesive THEN Efficacy is Moderate"; 
    "IF Experience is Low AND Team is Optimal AND Relations is Fragmented THEN Efficacy is Inadequate"; 
    "IF Experience is Low AND Team is Optimal AND Relations is Functional THEN Efficacy is Moderate"; 
    "IF Experience is Low AND Team is Optimal AND Relations is Cohesive THEN Efficacy is Acceptable"; 
    "IF Experience is Low AND Team is Overstaffed AND Relations is Fragmented THEN Efficacy is Severely_Inadequate"; 
    "IF Experience is Low AND Team is Overstaffed AND Relations is Functional THEN Efficacy is Inadequate"; 
    "IF Experience is Low AND Team is Overstaffed AND Relations is Cohesive THEN Efficacy is Moderate"; 
    "IF Experience is Medium AND Team is Understaffed AND Relations is Fragmented THEN Efficacy is Inadequate"; 
    "IF Experience is Medium AND Team is Understaffed AND Relations is Functional THEN Efficacy is Moderate"; 
    "IF Experience is Medium AND Team is Understaffed AND Relations is Cohesive THEN Efficacy is Acceptable"; 
    "IF Experience is Medium AND Team is Optimal AND Relations is Fragmented THEN Efficacy is Moderate"; 
    "IF Experience is Medium AND Team is Optimal AND Relations is Functional THEN Efficacy is Acceptable"; 
    "IF Experience is Medium AND Team is Optimal AND Relations is Cohesive THEN Efficacy is High_performing"; 
    "IF Experience is Medium AND Team is Overstaffed AND Relations is Fragmented THEN Efficacy is Inadequate"; 
    "IF Experience is Medium AND Team is Overstaffed AND Relations is Functional THEN Efficacy is Moderate"; 
    "IF Experience is Medium AND Team is Overstaffed AND Relations is Cohesive THEN Efficacy is Acceptable"; 
    "IF Experience is High AND Team is Understaffed AND Relations is Fragmented THEN Efficacy is Moderate"; 
    "IF Experience is High AND Team is Understaffed AND Relations is Functional THEN Efficacy is Acceptable"; 
    "IF Experience is High AND Team is Understaffed AND Relations is Cohesive THEN Efficacy is High_performing"; 
    "IF Experience is High AND Team is Optimal AND Relations is Fragmented THEN Efficacy is Acceptable"; 
    "IF Experience is High AND Team is Optimal AND Relations is Functional THEN Efficacy is High_performing"; 
    "IF Experience is High AND Team is Optimal AND Relations is Cohesive THEN Efficacy is High_performing"; 
    "IF Experience is High AND Team is Overstaffed AND Relations is Fragmented THEN Efficacy is Moderate"; 
    "IF Experience is High AND Team is Overstaffed AND Relations is Functional THEN Efficacy is Acceptable"; 
    "IF Experience is High AND Team is Overstaffed AND Relations is Cohesive THEN Efficacy is High_performing" 
];
fis_teamwork = addRule(fis_teamwork, rules_teamwork);


% SUB-MODEL: FATIGUE
fis_fatigue = sugfis('Name', 'Fatigue');
fis_fatigue = addInput(fis_fatigue, [7 19], 'Name', 'Time');
fis_fatigue = addInput(fis_fatigue, [1 10], 'Name', 'Duration');
fis_fatigue = addInput(fis_fatigue, [1 5], 'Name', 'Consecutive_days');
fis_fatigue = addOutput(fis_fatigue, [0 100], 'Name', 'Fatigue');

fis_fatigue = addMF(fis_fatigue, 'Time', 'trapmf', [6.059 6.817 9.245 11.75], 'Name', 'Early');
fis_fatigue = addMF(fis_fatigue, 'Time', 'trimf', [10.02 13.06 16.29], 'Name', 'Middle');
fis_fatigue = addMF(fis_fatigue, 'Time', 'trapmf', [14.15 17.15 19.46 20.25], 'Name', 'Late');
fis_fatigue = addMF(fis_fatigue, 'Duration', 'trapmf', [-0.2312 0.7688 3.011 5.437], 'Name', 'Short');
fis_fatigue = addMF(fis_fatigue, 'Duration', 'trapmf', [3.447 5.86 8.358 10.36], 'Name', 'Standard');
fis_fatigue = addMF(fis_fatigue, 'Duration', 'trapmf', [8.188 10.19 11.69 12.69], 'Name', 'Long');
fis_fatigue = addMF(fis_fatigue, 'Consecutive_days', 'trapmf', [-0.03845 0.9615 1.761 3.298], 'Name', 'Few');
fis_fatigue = addMF(fis_fatigue, 'Consecutive_days', 'trimf', [1.994 3.064 4.312], 'Name', 'Moderate');
fis_fatigue = addMF(fis_fatigue, 'Consecutive_days', 'trapmf', [3.036 4.35 5.568 6.568], 'Name', 'Many');

fis_fatigue = addMF(fis_fatigue, 'Fatigue', 'constant', 15, 'Name', 'Very_Low');
fis_fatigue = addMF(fis_fatigue, 'Fatigue', 'constant', 35, 'Name', 'Low');
fis_fatigue = addMF(fis_fatigue, 'Fatigue', 'constant', 55, 'Name', 'Moderate');
fis_fatigue = addMF(fis_fatigue, 'Fatigue', 'constant', 75, 'Name', 'High');
fis_fatigue = addMF(fis_fatigue, 'Fatigue', 'constant', 95, 'Name', 'Extreme');

rules_fatigue = [
    "If Time is Early AND Duration is Short AND Consecutive_days is Few THEN Fatigue is Very_Low"; 
    "If Time is Early AND Duration is Short AND Consecutive_days is Moderate THEN Fatigue is Low"; 
    "If Time is Early AND Duration is Short AND Consecutive_days is Many THEN Fatigue is Moderate"; 
    "If Time is Early AND Duration is Standard AND Consecutive_days is Few THEN Fatigue is Low"; 
    "If Time is Early AND Duration is Standard AND Consecutive_days is Moderate THEN Fatigue is Moderate"; 
    "If Time is Early AND Duration is Standard AND Consecutive_days is Many THEN Fatigue is High"; 
    "If Time is Early AND Duration is Long AND Consecutive_days is Few THEN Fatigue is Moderate"; 
    "If Time is Early AND Duration is Long AND Consecutive_days is Moderate THEN Fatigue is High"; 
    "If Time is Early AND Duration is Long AND Consecutive_days is Many THEN Fatigue is Extreme"; 
    "If Time is Middle AND Duration is Short AND Consecutive_days is Few THEN Fatigue is Low"; 
    "If Time is Middle AND Duration is Short AND Consecutive_days is Moderate THEN Fatigue is Moderate"; 
    "If Time is Middle AND Duration is Short AND Consecutive_days is Many THEN Fatigue is High"; 
    "If Time is Middle AND Duration is Standard AND Consecutive_days is Few THEN Fatigue is Moderate"; 
    "If Time is Middle AND Duration is Standard AND Consecutive_days is Moderate THEN Fatigue is High"; 
    "If Time is Middle AND Duration is Standard AND Consecutive_days is Many THEN Fatigue is High"; 
    "If Time is Middle AND Duration is Long AND Consecutive_days is Few THEN Fatigue is High"; 
    "If Time is Middle AND Duration is Long AND Consecutive_days is Moderate THEN Fatigue is Extreme"; 
    "If Time is Middle AND Duration is Long AND Consecutive_days is Many THEN Fatigue is Extreme"; 
    "If Time is Late AND Duration is Short AND Consecutive_days is Few THEN Fatigue is Moderate"; 
    "If Time is Late AND Duration is Short AND Consecutive_days is Moderate THEN Fatigue is High"; 
    "If Time is Late AND Duration is Short AND Consecutive_days is Many THEN Fatigue is High"; 
    "If Time is Late AND Duration is Standard AND Consecutive_days is Few THEN Fatigue is High"; 
    "If Time is Late AND Duration is Standard AND Consecutive_days is Moderate THEN Fatigue is Extreme"; 
    "If Time is Late AND Duration is Standard AND Consecutive_days is Many THEN Fatigue is Extreme"; 
    "If Time is Late AND Duration is Long AND Consecutive_days is Few THEN Fatigue is High"; 
    "If Time is Late AND Duration is Long AND Consecutive_days is Moderate THEN Fatigue is Extreme"; 
    "If Time is Late AND Duration is Long AND Consecutive_days is Many THEN Fatigue is Extreme" 
];
fis_fatigue = addRule(fis_fatigue, rules_fatigue);


% SUB-MODEL: EXECUTION VARIABLES
fis_execution = sugfis('Name', 'Execution_variables');
fis_execution = addInput(fis_execution, [0 100], 'Name', 'Fatigue');
fis_execution = addInput(fis_execution, [2 60], 'Name', 'Work_area_crowding');
fis_execution = addInput(fis_execution, [0 100], 'Name', 'Material_availability');
fis_execution = addOutput(fis_execution, [0 100], 'Name', 'Execution');

fis_execution = addMF(fis_execution, 'Fatigue', 'trapmf', [-16.03 -1.488 23.36 43.14], 'Name', 'Low');
fis_execution = addMF(fis_execution, 'Fatigue', 'trimf', [27.67 52.88 77.29], 'Name', 'Moderate');
fis_execution = addMF(fis_execution, 'Fatigue', 'trapmf', [63.88 83.1 114.7 129.2], 'Name', 'High');
fis_execution = addMF(fis_execution, 'Work_area_crowding', 'trapmf', [-8.92 -1.18 10.74 20.35], 'Name', 'Low');
fis_execution = addMF(fis_execution, 'Work_area_crowding', 'trimf', [14.93 28.56 47.9], 'Name', 'Optimal');
fis_execution = addMF(fis_execution, 'Work_area_crowding', 'trapmf', [35.63 50.84 65.3 75.87], 'Name', 'High');
fis_execution = addMF(fis_execution, 'Material_availability', 'trapmf', [-13.3 -2.296 20.89 45.48], 'Name', 'Low');
fis_execution = addMF(fis_execution, 'Material_availability', 'trimf', [28.98 52.17 76.53], 'Name', 'Moderate');
fis_execution = addMF(fis_execution, 'Material_availability', 'trapmf', [60.91 82.26 112 124], 'Name', 'High');

fis_execution = addMF(fis_execution, 'Execution', 'constant', 14, 'Name', 'Very_Poor');
fis_execution = addMF(fis_execution, 'Execution', 'constant', 34, 'Name', 'Poor');
fis_execution = addMF(fis_execution, 'Execution', 'constant', 54, 'Name', 'Fair');
fis_execution = addMF(fis_execution, 'Execution', 'constant', 74, 'Name', 'Acceptable');
fis_execution = addMF(fis_execution, 'Execution', 'constant', 94, 'Name', 'Optimal');

rules_exec = [
    "If Fatigue is Low AND Work_area_crowding is Low AND Material_availability is Low THEN Execution is Very_Poor"; 
    "If Fatigue is Low AND Work_area_crowding is Low AND Material_availability is Moderate THEN Execution is Fair"; 
    "If Fatigue is Low AND Work_area_crowding is Low AND Material_availability is High THEN Execution is Acceptable"; 
    "If Fatigue is Low AND Work_area_crowding is Optimal AND Material_availability is Low THEN Execution is Poor"; 
    "If Fatigue is Low AND Work_area_crowding is Optimal AND Material_availability is Moderate THEN Execution is Acceptable"; 
    "If Fatigue is Low AND Work_area_crowding is Optimal AND Material_availability is High THEN Execution is Optimal"; 
    "If Fatigue is Low AND Work_area_crowding is High AND Material_availability is Low THEN Execution is Very_Poor"; 
    "If Fatigue is Low AND Work_area_crowding is High AND Material_availability is Moderate THEN Execution is Poor"; 
    "If Fatigue is Low AND Work_area_crowding is High AND Material_availability is High THEN Execution is Fair"; 
    "If Fatigue is Moderate AND Work_area_crowding is Low AND Material_availability is Low THEN Execution is Very_Poor"; 
    "If Fatigue is Moderate AND Work_area_crowding is Low AND Material_availability is Moderate THEN Execution is Poor"; 
    "If Fatigue is Moderate AND Work_area_crowding is Low AND Material_availability is High THEN Execution is Fair"; 
    "If Fatigue is Moderate AND Work_area_crowding is Optimal AND Material_availability is Low THEN Execution is Poor"; 
    "If Fatigue is Moderate AND Work_area_crowding is Optimal AND Material_availability is Moderate THEN Execution is Fair"; 
    "If Fatigue is Moderate AND Work_area_crowding is Optimal AND Material_availability is High THEN Execution is Acceptable"; 
    "If Fatigue is Moderate AND Work_area_crowding is High AND Material_availability is Low THEN Execution is Very_Poor"; 
    "If Fatigue is Moderate AND Work_area_crowding is High AND Material_availability is Moderate THEN Execution is Poor"; 
    "If Fatigue is Moderate AND Work_area_crowding is High AND Material_availability is High THEN Execution is Fair"; 
    "If Fatigue is High AND Work_area_crowding is Low AND Material_availability is Low THEN Execution is Very_Poor"; 
    "If Fatigue is High AND Work_area_crowding is Low AND Material_availability is Moderate THEN Execution is Very_Poor"; 
    "If Fatigue is High AND Work_area_crowding is Low AND Material_availability is High THEN Execution is Poor"; 
    "If Fatigue is High AND Work_area_crowding is Optimal AND Material_availability is Low THEN Execution is Very_Poor"; 
    "If Fatigue is High AND Work_area_crowding is Optimal AND Material_availability is Moderate THEN Execution is Poor"; 
    "If Fatigue is High AND Work_area_crowding is Optimal AND Material_availability is High THEN Execution is Fair"; 
    "If Fatigue is High AND Work_area_crowding is High AND Material_availability is Low THEN Execution is Very_Poor"; 
    "If Fatigue is High AND Work_area_crowding is High AND Material_availability is Moderate THEN Execution is Very_Poor"; 
    "If Fatigue is High AND Work_area_crowding is High AND Material_availability is High THEN Execution is Poor" 
];
fis_execution = addRule(fis_execution, rules_exec);


% MASTER MODEL: PRODUCTIVITY
fis_productivity = sugfis('Name', 'Productivity');
fis_productivity = addInput(fis_productivity, [0 100], 'Name', 'Climate');
fis_productivity = addInput(fis_productivity, [0 100], 'Name', 'Team_Efficacy');
fis_productivity = addInput(fis_productivity, [0 100], 'Name', 'Execution');
fis_productivity = addOutput(fis_productivity, [0 100], 'Name', 'Productivity');

fis_productivity = addMF(fis_productivity, 'Climate', 'trapmf', [-12.43 -2.006 17.51 38.31], 'Name', 'Adverse');
fis_productivity = addMF(fis_productivity, 'Climate', 'trimf', [24.81 48.71 74.45], 'Name', 'Transitional');
fis_productivity = addMF(fis_productivity, 'Climate', 'trapmf', [60.67 80.99 110.3 121.7], 'Name', 'Favourable');
fis_productivity = addMF(fis_productivity, 'Team_Efficacy', 'trapmf', [-16.59 -2.593 18.9 44.59], 'Name', 'Inadequate');
fis_productivity = addMF(fis_productivity, 'Team_Efficacy', 'trimf', [29.35 48.88 71.49], 'Name', 'Acceptable');
fis_productivity = addMF(fis_productivity, 'Team_Efficacy', 'trapmf', [56.32 81.33 111.4 125.4], 'Name', 'High_performing');
fis_productivity = addMF(fis_productivity, 'Execution', 'trapmf', [-13.37 -1.611 21.05 45.54], 'Name', 'Poor');
fis_productivity = addMF(fis_productivity, 'Execution', 'trimf', [29.47 50.36 71.84], 'Name', 'Acceptable');
fis_productivity = addMF(fis_productivity, 'Execution', 'trapmf', [58.21 82.26 111.7 124], 'Name', 'Optimal');

fis_productivity = addMF(fis_productivity, 'Productivity', 'constant', 11.5, 'Name', 'Very_Low');
fis_productivity = addMF(fis_productivity, 'Productivity', 'constant', 31.5, 'Name', 'Low');
fis_productivity = addMF(fis_productivity, 'Productivity', 'constant', 51.5, 'Name', 'Medium');
fis_productivity = addMF(fis_productivity, 'Productivity', 'constant', 71.5, 'Name', 'High');
fis_productivity = addMF(fis_productivity, 'Productivity', 'constant', 91.5, 'Name', 'Very_High');

rules_prod = [
    "IF Team_Efficacy is Inadequate AND Climate is Adverse AND Execution is Poor THEN Productivity is Very_Low"; 
    "IF Team_Efficacy is Inadequate AND Climate is Adverse AND Execution is Acceptable THEN Productivity is Low"; 
    "IF Team_Efficacy is Inadequate AND Climate is Adverse AND Execution is Optimal THEN Productivity is Medium"; 
    "IF Team_Efficacy is Inadequate AND Climate is Transitional AND Execution is Poor THEN Productivity is Very_Low"; 
    "IF Team_Efficacy is Inadequate AND Climate is Transitional AND Execution is Acceptable THEN Productivity is Low"; 
    "IF Team_Efficacy is Inadequate AND Climate is Transitional AND Execution is Optimal THEN Productivity is Medium"; 
    "IF Team_Efficacy is Inadequate AND Climate is Favourable AND Execution is Poor THEN Productivity is Low"; 
    "IF Team_Efficacy is Inadequate AND Climate is Favourable AND Execution is Acceptable THEN Productivity is Medium"; 
    "IF Team_Efficacy is Inadequate AND Climate is Favourable AND Execution is Optimal THEN Productivity is High"; 
    "IF Team_Efficacy is Acceptable AND Climate is Adverse AND Execution is Poor THEN Productivity is Very_Low"; 
    "IF Team_Efficacy is Acceptable AND Climate is Adverse AND Execution is Acceptable THEN Productivity is Medium"; 
    "IF Team_Efficacy is Acceptable AND Climate is Adverse AND Execution is Optimal THEN Productivity is Medium"; 
    "IF Team_Efficacy is Acceptable AND Climate is Transitional AND Execution is Poor THEN Productivity is Low"; 
    "IF Team_Efficacy is Acceptable AND Climate is Transitional AND Execution is Acceptable THEN Productivity is Medium"; 
    "IF Team_Efficacy is Acceptable AND Climate is Transitional AND Execution is Optimal THEN Productivity is High"; 
    "IF Team_Efficacy is Acceptable AND Climate is Favourable AND Execution is Poor THEN Productivity is Medium"; 
    "IF Team_Efficacy is Acceptable AND Climate is Favourable AND Execution is Acceptable THEN Productivity is High"; 
    "IF Team_Efficacy is Acceptable AND Climate is Favourable AND Execution is Optimal THEN Productivity is High"; 
    "IF Team_Efficacy is High_performing AND Climate is Adverse AND Execution is Poor THEN Productivity is Low"; 
    "IF Team_Efficacy is High_performing AND Climate is Adverse AND Execution is Acceptable THEN Productivity is Medium"; 
    "IF Team_Efficacy is High_performing AND Climate is Adverse AND Execution is Optimal THEN Productivity is High"; 
    "IF Team_Efficacy is High_performing AND Climate is Transitional AND Execution is Poor THEN Productivity is Medium"; 
    "IF Team_Efficacy is High_performing AND Climate is Transitional AND Execution is Acceptable THEN Productivity is High"; 
    "IF Team_Efficacy is High_performing AND Climate is Transitional AND Execution is Optimal THEN Productivity is Very_High"; 
    "IF Team_Efficacy is High_performing AND Climate is Favourable AND Execution is Poor THEN Productivity is Medium"; 
    "IF Team_Efficacy is High_performing AND Climate is Favourable AND Execution is Acceptable THEN Productivity is Very_High"; 
    "IF Team_Efficacy is High_performing AND Climate is Favourable AND Execution is Optimal THEN Productivity is Very_High" 
];
fis_productivity = addRule(fis_productivity, rules_prod);


%% PHASE 2: FUZZY TREE CONSTRUCTION

clear fisArray 
fisArray(1) = fis_fatigue;
fisArray(2) = fis_teamwork;
fisArray(3) = fis_weather;
fisArray(4) = fis_execution;
fisArray(5) = fis_productivity;

connections = [
    "Fatigue/Fatigue",                 "Execution_variables/Fatigue";
    "Team_work/Efficacy",              "Productivity/Team_Efficacy";
    "Weather/Weather",                 "Productivity/Climate";
    "Execution_variables/Execution",   "Productivity/Execution"
];

fis_tree = fistree(fisArray, connections);


%% PHASE 3: INTERACTIVE DASHBOARD (PRODUCTIVITY CALCULATOR)

fig = figure('Name', 'Productivity Calculator - Calibrated Site', ...
             'Position', [200, 200, 620, 560], ...
             'MenuBar', 'none', ...
             'NumberTitle', 'off', ...
             'Color', [0.95 0.95 0.95]);

input_defs = {
    'Time of Day (Range: 7 - 19)', 14, [7 19];
    'Shift Duration in Hours (Range: 1 - 10)', 6, [1 10];
    'Consecutive Days Worked (Range: 1 - 5)', 3, [1 5];
    'Number of Workers in Team (Range: 0 - 12)', 5, [0 12];
    'Average Experience in Months (Range: 0 - 60)', 36, [0 60];
    'Interpersonal Relations (Range: 0 - 100)', 50, [0 100];
    'Ambient Temperature °C (Range: 0 - 60)', 24, [0 60];
    'Precipitation mm (Range: 0 - 50)', 0, [0 50];
    'Wind Speed km/h (Range: 0 - 150)', 5, [0 150];
    'Work Area Crowding (Range: 2 - 60)', 15, [2 60];
    'Material Availability % (Range: 0 - 100)', 90, [0 100]
};

num_inputs = size(input_defs, 1);
edit_handles = zeros(num_inputs, 1);

for i = 1:num_inputs
    if i <= 6
        x = 30;   y = 510 - (i * 65);
    else
        x = 330;  y = 510 - ((i - 6) * 65);
    end
    
    uicontrol(fig, 'Style', 'text', 'String', input_defs{i,1}, ...
              'Position', [x, y + 25, 260, 20], ...
              'HorizontalAlignment', 'left', ...
              'FontSize', 10, 'FontWeight', 'bold', 'BackgroundColor', [0.95 0.95 0.95]);
    
    edit_handles(i) = uicontrol(fig, 'Style', 'edit', 'String', num2str(input_defs{i,2}), ...
                                'Position', [x, y, 120, 25], ...
                                'HorizontalAlignment', 'center', ...
                                'FontSize', 10, 'BackgroundColor', [1 1 1]);
end

out_x = 330; out_y = 110;
uicontrol(fig, 'Style', 'text', 'String', 'ESTIMATED PRODUCTIVITY', ...
          'Position', [out_x, out_y + 55, 260, 25], ...
          'FontSize', 12, 'FontWeight', 'bold', ...
          'ForegroundColor', [0 0.45 0.74], 'BackgroundColor', [0.95 0.95 0.95]);

lbl_output = uicontrol(fig, 'Style', 'text', 'String', '-- %', ...
                       'Position', [out_x, out_y, 260, 50], ...
                       'FontSize', 26, 'FontWeight', 'bold', ...
                       'ForegroundColor', [0.39 0.58 0.19], 'BackgroundColor', [0.95 0.95 0.95]);

uicontrol(fig, 'Style', 'pushbutton', 'String', 'CALCULATE PRODUCTIVITY', ...
          'Position', [330, 40, 260, 45], ...
          'FontSize', 12, 'FontWeight', 'bold', ...
          'ForegroundColor', [1 1 1], 'BackgroundColor', [0 0.45 0.74], ...
          'Callback', @(src, event) calculateDashboardProductivity(edit_handles, fis_tree, lbl_output, input_defs));

calculateDashboardProductivity(edit_handles, fis_tree, lbl_output, input_defs);


%% CALLBACK LOGIC FUNCTION (CALCULATION MANAGEMENT AND INPUT VALIDATION)
function calculateDashboardProductivity(hdls, tree, lbl, defs)
    inputs = zeros(1, length(hdls));
    for k = 1:length(hdls)
        val = str2double(get(hdls(k), 'String'));
        limits = defs{k,3};
        
        if isnan(val) || val < limits(1) || val > limits(2)
            msg = sprintf('Invalid value for:\n"%s"\n\nPlease enter a number between %g and %g.', ...
                          defs{k,1}, limits(1), limits(2));
            errordlg(msg, 'Input Error');
            set(lbl, 'String', 'ERROR');
            return;
        end
        inputs(k) = val;
    end
    
    result = evalfis(tree, inputs);
    
    set(lbl, 'String', sprintf('%.2f %%', result));
end