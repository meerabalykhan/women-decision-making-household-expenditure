******merging files of females 
use "C:\Users\dell\Downloads\Stata-data-1\Stata data\Sec_04e_decisionmaking.dta"


merge m:m hhcode idc using "C:\Users\dell\Downloads\Stata-data-1\Stata data\Sec_04e_decisionmaking.dta"

keep if _merge==3
drop _merge


 merge  m:m hhcode idc using "C:\Users\dell\Downloads\Stata-data-1\Stata data\sec_2ab_education.dta"

 keep if _merge==3
 drop _merge


merge m:m hhcode idc using "C:\Users\dell\Downloads\Stata-data-1\Stata data\sec_1b_emp_income.dta"
keep if _merge==3
drop _merge


merge m:m hhcode idc using "C:\Users\dell\Downloads\Stata-data-1\Stata data\sec_02c_ict.dta"
keep if _merge==3
 drop _merge
 
 merge m:m hhcode idc using "C:\Users\dell\Downloads\Stata-data-1\Stata data\Sec_04a_pregnancyhistory.dta"
 
keep if _merge==3
 drop _merge
 
save "C:\Users\dell\Downloads\FYP 2025 HIES\merging 1.do.dta", replace
 
 ****merging hh member details
 
 use "C:\Users\dell\Downloads\Stata-data-1\Stata data\plist_roster.dta"
 
 merge m:m hhcode idc using "C:\Users\dell\Downloads\Stata-data-1\Stata data\sec_1b_emp_income.dta"
 drop _merge
 
 merge m:m hhcode idc using "C:\Users\dell\Downloads\Stata-data-1\Stata data\sec_2ab_education.dta"
drop _merge
save "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\merging 2 hhmembers.dta", replace

use "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\merging 2 hhmembers.dta"

bysort hhcode: egen hhsize = count (idc)
gen x=1 if s1aq51<15
bysort hhcode: egen child_under15= count(x)
gen x1 =1 if s1aq51>64
bysort hhcode: egen elder_above64 = count(x1)
gen x2 =1 if s1aq51>=15 & s1aq51<=64 
bysort hhcode: egen working_age_member = count(x2)

save "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\merging 2 hhmembers.dta", replace

use "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\merging 2 hhmembers.dta"
keep if s1aq02 == 1

rename s2bq05 head_edu
rename s1aq51 head_age
rename s1aq06 head_maritalstatus
rename s1bq02 head_emp
rename s1aq03 head_gender

keep hhcode idc region province head_edu head_age head_maritalstatus head_emp head_gender hhsize child_under15 elder_above64 working_age_member

save "C:\Users\dell\Downloads\Stata-data-1\head file.dta", replace

use "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\merging 1.dta"
merge m:1 hhcode using "C:\Users\dell\Downloads\Stata-data-1\head file.dta"              
keep if _merge==3
 drop _merge	
save "C:\Users\dell\Downloads\Stata-data-1\merging female and head.dta", replace

*******household expenditure

use "C:\Users\dell\Downloads\Stata-data-1\Stata data\sec_6a_consum_exp.dta"

///Expenditure///

keep hhcode itc v1
reshape wide v1, i(hhcode) j (itc)
save "C:\Users\dell\Downloads\Stata-data-1\hh consumption.dta", replace

use "C:\Users\dell\Downloads\Stata-data-1\hh consumption.dta"

egen milk_exp = rowtotal(v111401 v111402 v111403 v111404 v111405 v111406 v111407 v111408 v111409 v111410)

egen meat_exp = rowtotal(v111201 v111202 v111203 v111204)

egen fish_exp = rowtotal(v111301 v111302)

egen fruit_exp = rowtotal(v111601 v111602 v111603 v111604 v111605 v111606 v111607 v111608 v111609 v111610 v111611)

egen dryfruit_exp = rowtotal(v111612 v111613)
gen dryfruit_exp_annual = dryfruit_exp *26

egen vegetables_exp = rowtotal(v111701 v111702 v111703 v111704 v111705 v111706 v111707 v111708 v111709 v111710 v111711 v111712 v111713)


egen confectionary_exp = rowtotal(v111801 v111802 v111803 v111804 v111805 v111806 v111807 v111808 v111809 v111810)


egen breads_exp = rowtotal(v111101 v111102 v111103 v111104 v111105 v111106 v111107 v111108 v111109 v111110 v111111 v111112 v111113 v111114 v111115 v111116 v111117 v111118 v111119 v111120)
gen breads_exp_annual = breads_exp*12
gen breads_foodshare = breads_exp_annual/totalfood_exp
gen breads_totalshare = breads_exp_annual/total_exp

egen oils_exp = rowtotal(v111501 v111502 v111503 v111504 v111505 v111506)

egen softdrinks_exp = rowtotal(v112201 v112202 v112203 v112204 v112205 v112206)
gen softdrinks_exp_annual = softdrinks_exp*26

egen hotbev_exp = rowtotal(v112101 v112102 v112103)
gen hotbev_exp_annual = hotbev_exp*12

egen spices_exp = rowtotal(v111901 v111902 v111903 v111904 v111905 v111906 v111907 v111908)
gen spices_exp_annual = spices_exp*26

egen condiment_exp = rowtotal(v111909 v111910 v111911 v111912)
gen condiment_exp_annual = condiment_exp*12

egen eatout_exp = rowtotal(v1110001 v1110002 v1110003 v1110004 v1110005 v1110006 v1110007 v1110008 v1110009 v1110010 v1110011 v1110012 v1110013 v1110014 v1110015 v1110016 v1110017 v1110018 v1110019 v1110020 v1110021)
gen eatout_exp_annual = eatout_exp*12
gen eatout_foodshare = eatout_exp_annual/totalfood_exp
gen breads_totalshare = eatout_exp_annual/total_exp
egen exp_miscellaneous_annual = rowtotal(condiment_exp_annual dryfruit_exp_annual spices_exp_annual softdrinks_exp_annual hotbev_exp_annual)
gen total_exp = z_e

egen totalfood_exp = rowtotal(exp_dairy_annual exp_poultry_annual exp_produce_annual exp_sweets_annual breads_exp_annual exp_oil_annual exp_miscellaneous_annual eatout_exp_annual)

egen totaledu_exp = rowtotal(education_exp stationary_exp)

egen exp_produce = rowtotal(fruit_exp vegetables_exp)
gen exp_produce_annual = exp_produce*26
gen produce_foodshare_ = exp_produce_annual/totalfood_exp
gen produce_totalshare = exp_produce_annual/total_exp

egen exp_poultry = rowtotal(meat_exp fish_exp)
gen exp_poultry_annual = exp_poultry*26
gen poultry_foodshare = exp_poultry_annual/totalfood_exp
gen poultry_totalshare = exp_poultry_annual/total_exp

egen exp_dairy = rowtotal(milk_exp)
gen exp_dairy_annual = exp_dairy*26
gen dairy_foodshare = exp_dairy_annual/totalfood_exp
gen dairy_totalshare = exp_dairy_annual/total_exp

egen exp_sweets = rowtotal(confectionary_exp)
gen exp_sweets_annual = exp_sweets*26
gen sweets_foodshare = exp_sweets_annual/totalfood_exp
gen sweets_totalshare = exp_sweets_annual/total_exp

egen exp_oil = rowtotal(oils_exp)
gen exp_oil_annual = exp_oil*12
gen oil_foodshare = exp_oil_annual/totalfood_exp
gen oil_totalshare = exp_oil_annual/total_exp

egen exp_miscellaneous_annual = rowtotal(condiment_exp_annual dryfruit_exp_annual spices_exp_annual softdrinks_exp_annual hotbev_exp_annual)
gen miscellaneous_foodshare = exp_miscellaneous_annual/totalfood_exp
gen miscellaneous_totalshare = exp_miscellaneous_annual/total_exp

egen tobacco_exp = rowtotal(v122001 v122002 v122003 v122004 v122005 v122006 v122007 v122008)
gen tobacco_exp_annual = tobacco_exp*12
egen totaledu_exp = rowtotal(education_exp stationary_exp)
egen clothing_exp = rowtotal(v131101 v131102 v131103 v131201 v131202 v131203 v131204 v131205 v131401 v131402)
egen footwear_exp = rowtotal(v132101 v132102 v132201)
egen health_exp = rowtotal(v161101 v161102 v162101 v162102 v162103 v162104)
egen recreation_exp = rowtotal(v193101 v193102 v193103 v194101 v194102 v194103 v195201 v195202 v195203)
egen education_exp = rowtotal(v1101001 v1101002 v1101003 v1101004 v1101005 v1101006)
egen stationary_exp = rowtotal(v195101 v195102 v195103 v195104)

egen clothingfootwear_exp = rowtotal(clothing_exp footwear_exp)
egen total_exp = rowtotal( ///
clothingfootwear_exp dryfruit_exp_annual breads_exp_annual softdrinks_exp_annual ///
hotbev_exp_annual spices_exp_annual condiment_exp_annual eatout_exp_annual ///
exp_produce_annual exp_poultry_annual exp_dairy_annual exp_sweets_annual ///
exp_oil_annual tobacco_exp_annual totaledu_exp recreation_exp health_exp ///
)
egen totalfood_exp = rowtotal(exp_dairy_annual exp_poultry_annual exp_produce_annual exp_sweets_annual breads_exp_annual exp_oil_annual exp_miscellaneous_annual eatout_exp_annual)

gen breads_foodshare = breads_exp_annual/totalfood_exp
gen breads_totalshare = breads_exp_annual/total_exp

gen eatout_foodshare = eatout_exp_annual/totalfood_exp
gen eatout_totalshare = eatout_exp_annual/total_exp

gen produce_foodshare_ = exp_produce_annual/totalfood_exp
gen produce_totalshare = exp_produce_annual/total_exp


gen poultry_foodshare = exp_poultry_annual/totalfood_exp
gen poultry_totalshare = exp_poultry_annual/total_exp



gen dairy_foodshare = exp_dairy_annual/totalfood_exp
gen dairy_totalshare = exp_dairy_annual/total_exp



gen sweets_foodshare = exp_sweets_annual/totalfood_exp
gen sweets_totalshare = exp_sweets_annual/total_exp



gen oil_foodshare = exp_oil_annual/totalfood_exp
gen oil_totalshare = exp_oil_annual/total_exp


gen miscellaneous_foodshare = exp_miscellaneous_annual/totalfood_exp
gen miscellaneous_totalshare = exp_miscellaneous_annual/total_exp
save "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\4. hhconsumption expenditures", replace

use "C:\Users\HP\Desktop\Hies Microdata 2024-25\Out of Pocket Health Exp & Balance sheet\balancesheet.dta"


keep hhcode province region x z x_y z_e

save "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\5. balancedsheet", replace

use "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\4. hhconsumption expenditures"
merge 1:1 hhcode using "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\5. balancedsheet"

drop _merge
save "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\6. exp and balancedsheet", replace

use "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\merging 3 female and head.dta"
merge m:1 hhcode using "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\6. exp and balancedsheet"

keep if _merge==3
drop _merge
save "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\7. merging all data", replace
use "C:\Users\HP\Desktop\Hies Microdata 2024-25\statadatacopy\7. merging all data"

gen dependent = child_under15 + elder_above64
gen dep_ratio = working_age_member / dependent
 
 
///Head categories///

gen head_agecat = head_age
replace head_agecat = 1 if head_age >=15 & head_age <=24
replace head_agecat = 2 if head_age >=25 & head_age <=34
replace head_agecat = 3 if head_age >=35 & head_age <=44
replace head_agecat = 4 if head_age >=45 & head_age <=54
replace head_agecat = 5 if head_age >=55 & head_age <=64
replace head_agecat = 6 if head_age >=65 & head_age <=99

label define age_label 1 "15-24" 2 "25-34" 3 "35-44" 4 "45-54" 5 "55-64" 6 "65-99"
label values head_agecat age_label

gen head_edu_cat = .
replace head_edu_cat = 1 if head_edu==0
replace head_edu_cat = 2 if head_edu>=1  & head_edu<=5
replace head_edu_cat = 3 if head_edu>=6  & head_edu<=8
replace head_edu_cat = 4 if head_edu>=9  & head_edu<=10
replace head_edu_cat = 5 if head_edu>=11 & head_edu<=12
replace head_edu_cat = 6 if head_edu>=13 & head_edu<=16
replace head_edu_cat = 7 if head_edu>=17 & head_edu<=22

label define head_edu_label 1 "no edu" 2 "primary" 3 "middle" 4 "lower_sec" 5 "higher_sec" 6 "undergrad" 7 "postgrad"
label values head_edu_cat head_edu_label

gen hhsize_cat = .
replace hhsize_cat = 1 if hhsize >=1 & hhsize <=5
replace hhsize_cat = 2 if hhsize >=6 & hhsize <=10
replace hhsize_cat = 3 if hhsize >=11 & hhsize <=49
label define hhsize_label 1 "1-5" 2 "6-10" 3 "11-49"
label values hhsize_cat hhsize_label


///Female categories///

gen edu=s2bq05
replace edu=0 if s2bq05>=25 & s2bq05<=27
replace edu=12 if s2bq05==11
replace edu=14 if s2bq05==13
replace edu=16 if s2bq05==15
replace edu=16 if s2bq05>=17 & s2bq05<=21
replace edu=18 if s2bq05==22
replace edu=18 if s2bq05==24
replace edu=22 if s2bq05==23



gen edu_cat=.
replace edu_cat=1 if edu==0 & edu==28
replace edu_cat=2 if edu>=1 & edu<=5
replace edu_cat=3 if edu>=6 & edu<=8
replace edu_cat=4 if edu>=9 & edu<=10
replace edu_cat=5 if edu>=11 & edu<=12
replace edu_cat=6 if edu>=13 & edu<=16
replace edu_cat=7 if edu>=17 & edu<=22

label define edu_label 1"no edu" 2"primary" 3"middle" 4"lower_sec" 5"higher_sec" 6"undergrad" 7"postgrad" 
label values edu_cat edu_label



gen AFM_cat = .
replace AFM_cat = 1 if s4aq04 >=10 & s4aq04 <=14
replace AFM_cat = 2 if s4aq04 >=15 & s4aq04 <=19
replace AFM_cat = 3 if s4aq04 >=20 & s4aq04 <=24
replace AFM_cat = 4 if s4aq04 >=25 & s4aq04 <=29
replace AFM_cat = 5 if s4aq04 >=30 & s4aq04 <=48

label define AFMcat_label 1 "10-14" 2 "15-19" 3 "20-24" 4 "25-29" 5 "30-48"
label values AFM_cat AFMcat_label


gen age=s1aq51
replace age=1 if s1aq51 >=15 & <=17
replace age=2 if s1aq51 >=18 & <=25
replace age=3 if s1aq51 >=26 & <=35
replace age=4 if s1aq51 >=36 & <=45
replace age=5 if s1aq51 >=46 & <=49


gen maritalstatus=s1aq06
replace maritalstatus = 1 if s1aq06 == 1 | s1aq06 == 6
replace maritalstatus = 2 if s1aq06 == 3 | s1aq06 == 4 | s1aq06 == 5 
replace maritalstatus = 3 if s1aq06 == 2

label define maritalstatus_label 1 "Never married" 2 "Ever married" 3 "Currently married"
label values maritalstatus maritalstatus_label 


///Decision making///

gen decision_edu = .
replace decision_edu = 1 if s4eq01==1 | s4eq01==4 | s4eq01==5 |s4eq01==9
replace decision_edu = 0 if s4eq01==2 | s4eq01==3 | s4eq01==6 |s4eq01==7 |s4eq01==8
label define dummy 1 "yes" 0 "no"
label values decision_edu dummy

gen decision_emp = .
replace decision_emp = 1 if s4eq02==1 | s4eq02==4 | s4eq02==5 | s4eq02==9
replace decision_emp = 0 if s4eq02==2 | s4eq02==3 | s4eq02==6 | s4eq02==7 |s4eq02==8
label values decision_emp dummy

gen decision_marriage = .
replace decision_marriage = 1 if s4eq04==1 | s4eq04==4 |s4eq04==5
replace decision_marriage = 0 if s4eq04==2 | s4eq04==3 |s4eq04==6 |s4eq04==7
label values decision_marriage dummy

gen decision_food = .
replace decision_food = 1 if s4eq071==1 |s4eq071==4 | s4eq071==5
replace decision_food = 0 if s4eq071==2 |s4eq071==3 | s4eq071==6 |s4eq071==7
label values decision_food dummy 

gen decision_clothing = .
replace decision_clothing = 1 if s4eq072==1 |s4eq072==4 | s4eq072==5
replace decision_clothing = 0 if s4eq072==2 |s4eq072==3 | s4eq072==6 |s4eq072==7
label values decision_clothing dummy 

gen decision_medical = .
replace decision_medical = 1 if s4eq073==1 |s4eq073==4 | s4eq073==5
replace decision_medical = 0 if s4eq073==2 |s4eq073==3 | s4eq073==6 |s4eq073==7
label values decision_medical dummy 

gen decision_recreation = .
replace decision_recreation = 1 if s4eq074==1 |s4eq074==4 | s4eq074==5
replace decision_recreation = 0 if s4eq074==2 |s4eq074==3 | s4eq074==6 |s4eq074==7
label values decision_recreation dummy 

///Employment status///

gen emp_status = .
replace emp_status = 1 if s1bq02==1 | s1bq02==2 |s1bq02==3 |s1bq02==4 |s1bq02==5 | s1bq02==7 |s1bq02==8 | s1bq02==9 |s1bq02==10
replace emp_status = 0 if s1bq02==6 | s1bq02==11 |s1bq02==12 |s1bq02==13 |s1bq02==14 | s1bq02==15 |s1bq02==16 | s1bq02==17 |s1bq02==18
label values emp_status dummy


gen heademp_status = .
replace heademp_status = 1 if head_emp==1 | head_emp==2 | head_emp==3 | head_emp==4 | head_emp==5 | head_emp==7 | head_emp==8 | head_emp==9 | head_emp==10
replace heademp_status = 0 if head_emp==6 | head_emp==11 | head_emp==12 | head_emp==13 | head_emp==14 | head_emp==15 | head_emp==16 | head_emp==17 | head_emp==18
label values heademp_status dummy



xtile income_quintile = x_y, nq(5)
label define incq 1 "Poorest 20%" 2 "Lower middle 20%" 3 "Middle 20%" 4 "Upper middle 20%" 5 "Richest 20%"
label values income_quintile incq

///Empowerment score///

egen empowerment_score = rowtotal(decision_edu decision_emp decision_marriage decision_food decision_clothing decision_medical decision_recreation)

label variable empowerment_score "Women's empowerment score (0-7)"

gen empowerment_cat = .
replace empowerment_cat = 1 if inrange(empowerment_score == 0)
replace empowerment_cat = 2 if inrange(empowerment_score, 2, 3, 4)
replace empowerment_cat = 3 if inrange(empowerment_score, 5, 6)
replace empowerment_cat = 4 if empowerment_score == 7

label define empcat 1 "No empowerment" 2 "Moderately empowered" 3 "Highly empowered" 4 "Most empowered"
label values empowerment_cat empcat

label define empcat 1 "Least empowered" 2 "Moderately empowered" 3 "Highly empowered" 4 "Most empowered"
label values empowerment_cat empcat

gen adults = working_age_member + elder_above6
gen AE = 0.3 + 0.7*adults +0.5*child_under15

gen clothingfootwear1_totalshare = clothingfootwear_exp/total_expd
gen recreation1_totalshare = recreation_exp/total_expd
gen health1_totalshare = health_exp/total_expd
gen tobacco1_totalshare = tobacco_exp_annual/total_expd
gen education1_totalshare = education_exp/total_expd
gen total_expd = z_e

tabstat bread_totalshare, stat(mean) by (region)

gen AETE = total_expd/AE
gen breadshare_AE = breads_exp_annual/AETE
gen eatoutshare_AE = eatout_exp_annual/AETE
gen produceshare_AE = exp_produce_annual/AETE
gen poultryshare_AE = exp_poultry_annual/AETE
gen dairyshare_AE = exp_dairy_annual/AETE
gen sweetshare_AE = exp_sweets_annual/AETE
gen oilshare_Ae = exp_oil_annual/AETE
gen miscshare_AE = exp_miscellaneous_annual/AETE

gen clothingshare_AE = clothingfootwear_exp/AETE
gen healthshare_AE = health_exp/AETE
gen educationshare_AE = totaledu_exp/AETE
gen recreationshare_AE = recreation_exp/AETE

gen foodshare_AE = totalfood_exp/AETE
egen totalfoodexp_AE = rowtotal(breadshare_AE eatoutshare_AE produceshare_AE poultryshare_AE dairyshare_AE sweetshare_AE oilshare_Ae miscshare_AE)

gen zelog = log(z_e)

use "C:\Users\dell\Downloads\Stata-data-1\merging all data.dta", clear

gen totalfoodshare = totalfood_exp/total_exp

gen fem_emp = 0
replace fem_emp = 1 if s1aq03==2 & emp_status==1
gen incomelog = log(x_y)

bysort hhcode: egen female_work = max(fem_emp)