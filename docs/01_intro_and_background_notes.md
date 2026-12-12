1. Introduction
Problem statement and research motivation:
Across US universities, SAT tests are of great importance for admissions and scholarships. In both test results and grades, female students perform just like male students or even better than them. But in national reports (Niederle and Vesterlund, 2010), there is still a gap in maths test scores. The students who score well in maths have great chances to get into STEM degrees and get high-paying jobs. That’s why it is important to check whether this gap is the same across all states. Our study aims to test the difference between maths scores of male and female students using SAT results.
The data set:
We used the US School Scores dataset from Kaggle (SAT Scores from across the US). It has 99 features and 577 rows (each row showing average results of one of 53 US states and territories). The features include overall scores, average GPA of different subjects, family income groups, scores between different ranges, and gender splits for subjects’ scores. Our analysis is for Gender.Male.Math and Gender.Female.Math. Both columns have complete data and zero missing values.
Research question:
From 2005 to 2015, is there any statistical difference between the average state-level SAT Math scores of male and female students across the US? This research question establishes a difference in means between two groups.
Null hypothesis and alternative hypothesis (H0/H1)
We created a 2 sided hypothesis for testing of our research question at alpha=0.05.
Null hypothesis: From 2005 to 2015, there is no statistical difference between the average state-level SAT Math scores of male and female students across the US.
Alternative hypothesis: From 2005 to 2015, there is a statistical difference between the average state-level SAT Math scores of male and female students across the US.
Before actual test, we did not assume which group’s average is higher or lower. That is why a two sided hypothesis test is perfect.
 
Background research
Research papers:
The Kaggle file we are using is not only for data analytics project purposes. The results behind this data are widely used for research purposes in education.
Hyde et al. (2008) analysed maths scores of over 7 million US students from grade 2 to 11 and found almost no statistical difference between the average maths scores of male and female students in normal class tests. For tests like SAT and Mathematics competitions, Ellison and Swanson (2010) found that boys outperformed girls in securing the top ranks of test results. On SAT Math, nearly two times as many boys scored 800.
Niederle and Vesterlund (2010) asked the reason for this. They said that when students have different confidence and they compete on different tests (other than routine class tests), the difference in maths results looks greater. Reardon et al. (2019) analysed almost 10,000 US school districts and found that the overall average difference in results is very small. The clear differences can be seen in richer districts where boys’ results were better. The differences also depend on the states. In conclusion, the difference between girls and boys’ results depends on the test type and location where it is conducted.
Why RQ is of interest:
There is conflicting evidence in the literature about gender differences in mathematics performance. While overall state data indicates no difference between boys and girls in maths (Hyde et al., 2008) there is male bias in important tests like SAT for college entrance (Ellison and Swanson, 2010). Most of the research is either based on one-year national data or on mathematics competitions. The analysis of the gender difference in all 53 US states and territories from 2005 to 2015 will confirm the extent of the gender difference and will be a basis for further research into the influence of state participation rates.
