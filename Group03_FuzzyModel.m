
% Predictive model for construction crew productivity in curtainwall facade installation using Fuzzy Logic

clear; clc; close all;

%% PHASE 1: DEFINITION OF THE FUZZY SUB-MODELS

% SUB-MODEL: WEATHER
fis_weather = sugfis('Name', 'Weather');
fis_weather = addInput(fis_weather, [0 60], 'Name', 'Temperature');
fis_weather = addInput(fis_weather, [0 50], 'Name', 'Precipitation');
fis_weather = addInput(fis_weather, [0 150], 'Name', 'Wind');
fis_weather = addOutput(fis_weather, [0 100], 'Name', 'Weather');

fis_weather = addMF(fis_weather, 'Temperature', 'trapmf', [0 0 5 15], 'Name', 'Low');
fis_weather = addMF(fis_weather, 'Temperature', 'trapmf', [5 15 25 35], 'Name', 'Ideal');
fis_weather = addMF(fis_weather, 'Temperature', 'trapmf', [25 35 60 60], 'Name', 'High');
fis_weather = addMF(fis_weather, 'Precipitation', 'trapmf', [0 0 0.25 0.50], 'Name', 'Light');
fis_weather = addMF(fis_weather, 'Precipitation', 'trapmf', [0.25 0.50 0.75 1], 'Name', 'Moderate');
fis_weather = addMF(fis_weather, 'Precipitation', 'trapmf', [0.75 1 50 50], 'Name', 'Heavy');
fis_weather = addMF(fis_weather, 'Wind', 'trapmf', [0 0 11 12], 'Name', 'Weak');
fis_weather = addMF(fis_weather, 'Wind', 'trapmf', [11 12 40 59], 'Name', 'Moderate');
fis_weather = addMF(fis_weather, 'Wind', 'trapmf', [40 59 150 150], 'Name', 'Severe');

fis_weather = addMF(fis_weather, 'Weather', 'constant', 0, 'Name', 'Adverse');
fis_weather = addMF(fis_weather, 'Weather', 'constant', 25, 'Name', 'Mildly_Adverse');
fis_weather = addMF(fis_weather, 'Weather', 'constant', 50, 'Name', 'Transitional');
fis_weather = addMF(fis_weather, 'Weather', 'constant', 75, 'Name', 'Mostly_Favorable');
fis_weather = addMF(fis_weather, 'Weather', 'constant', 100, 'Name', 'Favorable');

rules_weather = [
    "If Temperature is Low and Wind is Weak and Precipitation is Light then Weather is Mildly_Adverse";
    "If Temperature is Low and Wind is Weak and Precipitation is Moderate then Weather is Adverse"; 
    "If Temperature is Low and Wind is Weak and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is Low and Wind is Moderate and Precipitation is Light then Weather is Mildly_Adverse";
    "If Temperature is Low and Wind is Moderate and Precipitation is Moderate then Weather is Adverse";
    "If Temperature is Low and Wind is Moderate and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is Low and Wind is Severe and Precipitation is Light then Weather is Adverse";
    "If Temperature is Low and Wind is Severe and Precipitation is Moderate then Weather is Adverse";
    "If Temperature is Low and Wind is Severe and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is Ideal and Wind is Weak and Precipitation is Light then Weather is Favorable";
    "If Temperature is Ideal and Wind is Weak and Precipitation is Moderate then Weather is Mostly_Favorable"; 
    "If Temperature is Ideal and Wind is Weak and Precipitation is Heavy then Weather is Mildly_Adverse"; 
    "If Temperature is Ideal and Wind is Moderate and Precipitation is Light then Weather is Mostly_Favorable"; 
    "If Temperature is Ideal and Wind is Moderate and Precipitation is Moderate then Weather is Transitional";
    "If Temperature is Ideal and Wind is Moderate and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is Ideal and Wind is Severe and Precipitation is Light then Weather is Mildly_Adverse"; 
    "If Temperature is Ideal and Wind is Severe and Precipitation is Moderate then Weather is Adverse";
    "If Temperature is Ideal and Wind is Severe and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is High and Wind is Weak and Precipitation is Light then Weather is Mildly_Adverse"; 
    "If Temperature is High and Wind is Weak and Precipitation is Moderate then Weather is Adverse";
    "If Temperature is High and Wind is Weak and Precipitation is Heavy then Weather is Adverse";
    "If Temperature is High and Wind is Moderate and Precipitation is Light then Weather is Transitional"; 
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

fis_teamwork = addMF(fis_teamwork, 'Team', 'trapmf', [0 0 1 4], 'Name', 'Understaffed');
fis_teamwork = addMF(fis_teamwork, 'Team', 'trimf', [1 4 6], 'Name', 'Optimal');
fis_teamwork = addMF(fis_teamwork, 'Team', 'trapmf', [4 6 12 12], 'Name', 'Overstaffed');
fis_teamwork = addMF(fis_teamwork, 'Experience', 'trapmf', [0 0 4 6], 'Name', 'Low');
fis_teamwork = addMF(fis_teamwork, 'Experience', 'trimf', [4 6 12], 'Name', 'Medium');
fis_teamwork = addMF(fis_teamwork, 'Experience', 'trapmf', [6 12 60 60], 'Name', 'High');
fis_teamwork = addMF(fis_teamwork, 'Relations', 'trapmf', [0 0 30 50], 'Name', 'Fragmented');
fis_teamwork = addMF(fis_teamwork, 'Relations', 'trimf', [30 50 70], 'Name', 'Functional');
fis_teamwork = addMF(fis_teamwork, 'Relations', 'trapmf', [50 70 100 100], 'Name', 'Cohesive');

fis_teamwork = addMF(fis_teamwork, 'Efficacy', 'constant', 0, 'Name', 'Severely_Inadequate');
fis_teamwork = addMF(fis_teamwork, 'Efficacy', 'constant', 30, 'Name', 'Inadequate');
fis_teamwork = addMF(fis_teamwork, 'Efficacy', 'constant', 50, 'Name', 'Moderate');
fis_teamwork = addMF(fis_teamwork, 'Efficacy', 'constant', 70, 'Name', 'Acceptable');
fis_teamwork = addMF(fis_teamwork, 'Efficacy', 'constant', 100, 'Name', 'High_performing');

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
    "IF Experience is High AND Team is Understaffed AND Relations is Cohesive THEN Efficacy is Acceptable";
    "IF Experience is High AND Team is Optimal AND Relations is Fragmented THEN Efficacy is Moderate"; 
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

fis_fatigue = addMF(fis_fatigue, 'Time', 'trapmf', [7 7 11 13], 'Name', 'Early');
fis_fatigue = addMF(fis_fatigue, 'Time', 'trimf', [11 13 17], 'Name', 'Middle');
fis_fatigue = addMF(fis_fatigue, 'Time', 'trapmf', [13 17 19 19], 'Name', 'Late');
fis_fatigue = addMF(fis_fatigue, 'Duration', 'trapmf', [1 1 4 6], 'Name', 'Short');
fis_fatigue = addMF(fis_fatigue, 'Duration', 'trapmf', [4 6 7 9], 'Name', 'Standard');
fis_fatigue = addMF(fis_fatigue, 'Duration', 'trapmf', [7 9 10 10], 'Name', 'Long');
fis_fatigue = addMF(fis_fatigue, 'Consecutive_days', 'trapmf', [1 1 2 3], 'Name', 'Few');
fis_fatigue = addMF(fis_fatigue, 'Consecutive_days', 'trimf', [2 3 4], 'Name', 'Moderate');
fis_fatigue = addMF(fis_fatigue, 'Consecutive_days', 'trapmf', [3 4 5 5], 'Name', 'Many');

fis_fatigue = addMF(fis_fatigue, 'Fatigue', 'constant', 0, 'Name', 'Very_Low');
fis_fatigue = addMF(fis_fatigue, 'Fatigue', 'constant', 25, 'Name', 'Low');
fis_fatigue = addMF(fis_fatigue, 'Fatigue', 'constant', 50, 'Name', 'Moderate');
fis_fatigue = addMF(fis_fatigue, 'Fatigue', 'constant', 75, 'Name', 'High');
fis_fatigue = addMF(fis_fatigue, 'Fatigue', 'constant', 100, 'Name', 'Extreme');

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
    "If Time is Late AND Duration is Long AND Consecutive_days is Few THEN Fatigue is Extreme"; 
    "If Time is Late AND Duration is Long AND Consecutive_days is Moderate THEN Fatigue is Extreme";
    "If Time is Late AND Duration is Long AND Consecutive_days is Many THEN Fatigue is Extreme"
];
fis_fatigue = addRule(fis_fatigue, rules_fatigue);


% SUB-MODEL: EXECUTION
fis_execution = sugfis('Name', 'Execution_variables');
fis_execution = addInput(fis_execution, [0 100], 'Name', 'Fatigue');
fis_execution = addInput(fis_execution, [2 60], 'Name', 'Work_area_crowding');
fis_execution = addInput(fis_execution, [0 100], 'Name', 'Material_availability');
fis_execution = addOutput(fis_execution, [0 100], 'Name', 'Execution');

fis_execution = addMF(fis_execution, 'Fatigue', 'trapmf', [0 0 25 50], 'Name', 'Low');
fis_execution = addMF(fis_execution, 'Fatigue', 'trimf', [25 50 75], 'Name', 'Moderate');
fis_execution = addMF(fis_execution, 'Fatigue', 'trapmf', [50 75 100 100], 'Name', 'High');
fis_execution = addMF(fis_execution, 'Work_area_crowding', 'trapmf', [2 2 8 15], 'Name', 'Low');
fis_execution = addMF(fis_execution, 'Work_area_crowding', 'trimf', [8 15 35], 'Name', 'Optimal');
fis_execution = addMF(fis_execution, 'Work_area_crowding', 'trapmf', [15 35 60 60], 'Name', 'High');
fis_execution = addMF(fis_execution, 'Material_availability', 'trapmf', [0 0 15 35], 'Name', 'Low');
fis_execution = addMF(fis_execution, 'Material_availability', 'trimf', [15 35 65], 'Name', 'Moderate');
fis_execution = addMF(fis_execution, 'Material_availability', 'trapmf', [35 65 100 100], 'Name', 'High');

fis_execution = addMF(fis_execution, 'Execution', 'constant', 0, 'Name', 'Very_Poor');
fis_execution = addMF(fis_execution, 'Execution', 'constant', 30, 'Name', 'Poor');
fis_execution = addMF(fis_execution, 'Execution', 'constant', 50, 'Name', 'Fair');
fis_execution = addMF(fis_execution, 'Execution', 'constant', 70, 'Name', 'Acceptable');
fis_execution = addMF(fis_execution, 'Execution', 'constant', 100, 'Name', 'Optimal');

rules_exec = [
    "If Fatigue is Low AND Work_area_crowding is Low AND Material_availability is Low THEN Execution is Very_Poor"; 
    "If Fatigue is Low AND Work_area_crowding is Low AND Material_availability is Moderate THEN Execution is Fair"; 
    "If Fatigue is Low AND Work_area_crowding is Low AND Material_availability is High THEN Execution is Acceptable";
    "If Fatigue is Low AND Work_area_crowding is Optimal AND Material_availability is Low THEN Execution is Poor"; 
    "If Fatigue is Low AND Work_area_crowding is Optimal AND Material_availability is Moderate THEN Execution is Acceptable"; 
    "If Fatigue is Low AND Work_area_crowding is Optimal AND Material_availability is High THEN Execution is Optimal";
    "If Fatigue is Low AND Work_area_crowding is High AND Material_availability is Low THEN Execution is Very_Poor"; 
    "If Fatigue is Low AND Work_area_crowding is High AND Material_availability is Moderate THEN Execution is Fair"; 
    "If Fatigue is Low AND Work_area_crowding is High AND Material_availability is High THEN Execution is Acceptable";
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

fis_productivity = addMF(fis_productivity, 'Climate', 'trapmf', [0 0 25 50], 'Name', 'Adverse');
fis_productivity = addMF(fis_productivity, 'Climate', 'trimf', [25 50 75], 'Name', 'Transitional');
fis_productivity = addMF(fis_productivity, 'Climate', 'trapmf', [50 75 100 100], 'Name', 'Favourable');
fis_productivity = addMF(fis_productivity, 'Team_Efficacy', 'trapmf', [0 0 25 50], 'Name', 'Inadequate');
fis_productivity = addMF(fis_productivity, 'Team_Efficacy', 'trimf', [25 50 75], 'Name', 'Acceptable');
fis_productivity = addMF(fis_productivity, 'Team_Efficacy', 'trapmf', [50 75 100 100], 'Name', 'High_performing');
fis_productivity = addMF(fis_productivity, 'Execution', 'trapmf', [0 0 25 50], 'Name', 'Poor');
fis_productivity = addMF(fis_productivity, 'Execution', 'trimf', [25 50 75], 'Name', 'Acceptable');
fis_productivity = addMF(fis_productivity, 'Execution', 'trapmf', [50 75 100 100], 'Name', 'Optimal');

fis_productivity = addMF(fis_productivity, 'Productivity', 'constant', 0, 'Name', 'Very_Low');
fis_productivity = addMF(fis_productivity, 'Productivity', 'constant', 25, 'Name', 'Low');
fis_productivity = addMF(fis_productivity, 'Productivity', 'constant', 50, 'Name', 'Medium');
fis_productivity = addMF(fis_productivity, 'Productivity', 'constant', 75, 'Name', 'High');
fis_productivity = addMF(fis_productivity, 'Productivity', 'constant', 100, 'Name', 'Very_High');

rules_prod = [
    "IF Team_Efficacy is Inadequate AND Climate is Adverse AND Execution is Poor THEN Productivity is Very_Low"; 
    "IF Team_Efficacy is Inadequate AND Climate is Adverse AND Execution is Acceptable THEN Productivity is Very_Low"; 
    "IF Team_Efficacy is Inadequate AND Climate is Adverse AND Execution is Optimal THEN Productivity is Low"; 
    "IF Team_Efficacy is Inadequate AND Climate is Transitional AND Execution is Poor THEN Productivity is Very_Low";
    "IF Team_Efficacy is Inadequate AND Climate is Transitional AND Execution is Acceptable THEN Productivity is Low";
    "IF Team_Efficacy is Inadequate AND Climate is Transitional AND Execution is Optimal THEN Productivity is Medium";
    "IF Team_Efficacy is Inadequate AND Climate is Favourable AND Execution is Poor THEN Productivity is Low";
    "IF Team_Efficacy is Inadequate AND Climate is Favourable AND Execution is Acceptable THEN Productivity is Medium";
    "IF Team_Efficacy is Inadequate AND Climate is Favourable AND Execution is Optimal THEN Productivity is Medium";
    "IF Team_Efficacy is Acceptable AND Climate is Adverse AND Execution is Poor THEN Productivity is Very_Low";
    "IF Team_Efficacy is Acceptable AND Climate is Adverse AND Execution is Acceptable THEN Productivity is Low";
    "IF Team_Efficacy is Acceptable AND Climate is Adverse AND Execution is Optimal THEN Productivity is Medium"; 
    "IF Team_Efficacy is Acceptable AND Climate is Transitional AND Execution is Poor THEN Productivity is Low";
    "IF Team_Efficacy is Acceptable AND Climate is Transitional AND Execution is Acceptable THEN Productivity is Medium"; 
    "IF Team_Efficacy is Acceptable AND Climate is Transitional AND Execution is Optimal THEN Productivity is High"; 
    "IF Team_Efficacy is Acceptable AND Climate is Favourable AND Execution is Poor THEN Productivity is Low";
    "IF Team_Efficacy is Acceptable AND Climate is Favourable AND Execution is Acceptable THEN Productivity is High"; 
    "IF Team_Efficacy is Acceptable AND Climate is Favourable AND Execution is Optimal THEN Productivity is Very_High"; 
    "IF Team_Efficacy is High_performing AND Climate is Adverse AND Execution is Poor THEN Productivity is Low"; 
    "IF Team_Efficacy is High_performing AND Climate is Adverse AND Execution is Acceptable THEN Productivity is Medium"; 
    "IF Team_Efficacy is High_performing AND Climate is Adverse AND Execution is Optimal THEN Productivity is High"; 
    "IF Team_Efficacy is High_performing AND Climate is Transitional AND Execution is Poor THEN Productivity is Low"; 
    "IF Team_Efficacy is High_performing AND Climate is Transitional AND Execution is Acceptable THEN Productivity is High"; 
    "IF Team_Efficacy is High_performing AND Climate is Transitional AND Execution is Optimal THEN Productivity is Very_High"; 
    "IF Team_Efficacy is High_performing AND Climate is Favourable AND Execution is Poor THEN Productivity is Medium"; 
    "IF Team_Efficacy is High_performing AND Climate is Favourable AND Execution is Acceptable THEN Productivity is Very_High"; 
    "IF Team_Efficacy is High_performing AND Climate is Favourable AND Execution is Optimal THEN Productivity is Very_High"
];
fis_productivity = addRule(fis_productivity, rules_prod);


%% PHASE 2: FUZZY TREE CONSTRUCTION

disp('--- FISTREE CREATION ---');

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

%% PHASE 3: FUZZY LOGIC DESIGNER OPENING (PRE-CALIBRATION)

disp(' ');
disp('Opening Fuzzy Logic Designer...');
fuzzyLogicDesigner(fis_tree);
disp('*** THE MODEL IS NOW OPEN IN THE FUZZY LOGIC DESIGNER ***');
disp('You can explore the control surfaces and rules graphically.');
disp(' ');
disp('--> PRESS "ENTER" HERE IN THE COMMAND WINDOW WHEN YOU ARE READY');
disp('--> TO START THE AUTOMATIC CALIBRATION ON THE DATASET...');
pause; 


%% PHASE 4: DATASET LOADING

disp('Loading dataset "Synthetic_Dataset.csv"...');
opts = detectImportOptions('Synthetic_Dataset.csv', 'Delimiter', ';');
dataset = readtable('Synthetic_Dataset.csv', opts);

in_data = [ ...
    dataset.Hour_of_Day, ...                 
    dataset.Elapsed_Shift_Hour, ...          
    dataset.Consecutive_Days, ...            
    dataset.Number_of_Workers, ...           
    dataset.Experience_months, ...           
    dataset.Team_Relationships, ...          
    dataset.Temperature_C, ...               
    dataset.Precipitation_mm_h, ...          
    dataset.Wind_Speed_km_h, ...             
    dataset.Density_sqm_p, ...               
    dataset.Material_Availability_perc ...   
];
out_data = dataset.Productivity_perc;        


%% PHASE 5: GLOBAL AND LOCAL CALIBRATION

disp('Initializing tuning parameters (Inputs, Outputs, and Rules)...');

[in_set, out_set, rule_set] = getTunableSettings(fis_tree);

for i = 1:numel(rule_set)
    rule_set(i).Antecedent.Free = false;        
    rule_set(i).Consequent.AllowNot = false;    
    rule_set(i).Consequent.AllowEmpty = false;  
end
tuneSettings = [in_set; out_set; rule_set];

warning('off', 'fuzzy:evalfis:NoRuleFired');

startTime = tic;

options_pso = tunefisOptions("Method", "particleswarm");
options_pso.MethodOptions.MaxIterations = 2500;   
options_pso.MethodOptions.SwarmSize = 250;        
options_pso.UseParallel = true;                   
options_pso.Display = 'tuningonly';            

disp('--- START PHASE 1: Global Search (PSO - 2500 Iterations, Parallel) ---');
disp('Parallel computing starting (the PC will work at full capacity)...');
[tuned_fis_tree_stage1, ~] = tunefis(fis_tree, tuneSettings, in_data, out_data, options_pso);

options_ps = tunefisOptions("Method", "patternsearch");
options_ps.MethodOptions.MaxIterations = 1000;    
options_ps.UseParallel = true; 
options_ps.Display = 'tuningonly';   

disp('--- START PHASE 2: Local Refinement (Pattern Search - 1000 Iterations) ---');
[in_set2, out_set2, rule_set2] = getTunableSettings(tuned_fis_tree_stage1);
for i = 1:numel(rule_set2)
    rule_set2(i).Antecedent.Free = false; 
    rule_set2(i).Consequent.AllowNot = false; 
    rule_set2(i).Consequent.AllowEmpty = false;
end
tuneSettings2 = [in_set2; out_set2; rule_set2];

[tuned_fis_tree, ~] = tunefis(tuned_fis_tree_stage1, tuneSettings2, in_data, out_data, options_ps);
warning('on', 'fuzzy:evalfis:NoRuleFired');

elapsedTime = toc(startTime);
hours = floor(elapsedTime / 3600);
minutes = floor(mod(elapsedTime, 3600) / 60);
seconds = mod(elapsedTime, 60);

disp('--- CALIBRATION COMPLETED ---');


%% =========================================================================
% PHASE 6: RMSE EVALUATION AND CALIBRATION REPORT EXPORT IN EXCEL 
% =========================================================================
disp('--- PERFORMANCE EVALUATION ---');

out_orig = evalfis(fis_tree, in_data);
out_tuned = evalfis(tuned_fis_tree, in_data);

RMSE_orig = sqrt(mean((out_data - out_orig).^2));
RMSE_tuned = sqrt(mean((out_data - out_tuned).^2));

fprintf('\n================ FINAL RESULTS ================\n');
fprintf('Total time taken:  %d hours, %d minutes, %.0f seconds\n', hours, minutes, seconds);
fprintf('Original Model RMSE:  %.2f%%\n', RMSE_orig);
fprintf('Calibrated Model RMSE:  %.2f%%\n', RMSE_tuned);
fprintf('==================================================\n');

disp('--- GENERATING COMPLETE EXCEL REPORT... ---');
excel_name = 'Complete_System_Calibration_Report.xlsx';

Metric = {'Calibration Time'; 'Original Model RMSE'; 'Calibrated Model RMSE'; 'Absolute % Improvement'};
Value = {sprintf('%dh %dm %.0fs', hours, minutes, seconds); sprintf('%.2f%%', RMSE_orig); sprintf('%.2f%%', RMSE_tuned); sprintf('%.2f%%', (RMSE_orig - RMSE_tuned))};
T_perf = table(Metric, Value);
writetable(T_perf, excel_name, 'Sheet', 'Performance_Summary');

mf_data = {};
num_fis = numel(fis_tree.FIS);

for f = 1:num_fis
    f_orig = fis_tree.FIS(f);
    f_tuned = tuned_fis_tree.FIS(f);
    model_name = f_orig.Name;
    
    for i = 1:numel(f_orig.Inputs)
        var_name = f_orig.Inputs(i).Name;
        for m = 1:numel(f_orig.Inputs(i).MembershipFunctions)
            mf_name = f_orig.Inputs(i).MembershipFunctions(m).Name;
            p_orig = f_orig.Inputs(i).MembershipFunctions(m).Parameters;
            p_tuned = f_tuned.Inputs(i).MembershipFunctions(m).Parameters;
            
            str_orig = ['[ ', num2str(p_orig, '%.2f '), ' ]'];
            str_tuned = ['[ ', num2str(p_tuned, '%.2f '), ' ]'];
            
            mf_data = [mf_data; {model_name, 'Input', var_name, mf_name, str_orig, str_tuned}];
        end
    end
    
    for o = 1:numel(f_orig.Outputs)
        var_name = f_orig.Outputs(o).Name;
        for m = 1:numel(f_orig.Outputs(o).MembershipFunctions)
            mf_name = f_orig.Outputs(o).MembershipFunctions(m).Name;
            p_orig = f_orig.Outputs(o).MembershipFunctions(m).Parameters;
            p_tuned = f_tuned.Outputs(o).MembershipFunctions(m).Parameters;
            
            str_orig = num2str(p_orig, '%.2f');
            str_tuned = num2str(p_tuned, '%.2f');
            
            mf_data = [mf_data; {model_name, 'Output (Constant)', var_name, mf_name, str_orig, str_tuned}];
        end
    end
end

T_mf = cell2table(mf_data, 'VariableNames', {'Submodel', 'Variable_Type', 'Variable', 'MF_Name', 'Original_Parameters', 'Calibrated_Parameters'});
writetable(T_mf, excel_name, 'Sheet', 'Membership_Functions');

rules_data = {};

for f = 1:num_fis
    f_orig = fis_tree.FIS(f);
    f_tuned = tuned_fis_tree.FIS(f);
    model_name = f_orig.Name;
    
    str_rules_orig = cellstr(showrule(f_orig));
    str_rules_tuned = cellstr(showrule(f_tuned));
    
    for r = 1:numel(str_rules_orig)
        txt_orig = str_rules_orig{r};
        txt_tuned = str_rules_tuned{r};
        
        if strcmp(txt_orig, txt_tuned)
            status = 'Unchanged';
        else
            status = 'MODIFIED';
        end
        
        rule_id = sprintf('Rule %d', r);
        rules_data = [rules_data; {model_name, rule_id, txt_orig, txt_tuned, status}];
    end
end

T_rules = cell2table(rules_data, 'VariableNames', {'Submodel', 'Rule_ID', 'Original_Rule', 'Calibrated_Rule', 'Status'});
writetable(T_rules, excel_name, 'Sheet', 'Rules_Evolution');

save('CalibratedSite.mat', 'tuned_fis_tree');

disp('--- EXPORT AND SAVE COMPLETED! ---');
fprintf('You will find the file "%s" in your MATLAB folder.\n', excel_name);

figure('Name', 'High Resolution Site Productivity Calibration', 'Color', 'w');
plot(out_data, 'b-', 'LineWidth', 1.5, 'DisplayName', 'Real Data (Dataset)');
hold on;
plot(out_orig, 'r--', 'LineWidth', 1, 'DisplayName', 'Original Model Prediction');
plot(out_tuned, 'g-', 'LineWidth', 1.5, 'DisplayName', 'Calibrated Model Prediction (Double Tuning)');
title('Site Productivity: Real vs Structurally Calibrated Model');
xlabel('Dataset Samples');
ylabel('Productivity (%)');
legend('Location', 'best');
grid on; hold off;