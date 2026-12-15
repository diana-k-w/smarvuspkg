#' Data from an International Multi-Centre Study of Statistics and Mathematics Anxieties and Related Variables in University Students (SMARVUS).
#'
#' International survey data, including measures of anxieties, statistics-related academic information, and demographics.
#'
#' @format A data frame with 12,570 rows and 787 variables:
#' \describe{
#'   \item{unique_id}{participants unique ID}
#'   \item{survey_id}{corresponds to the filename of each Qualtrics survey}
#'   \item{country}{country survey was administered}
#'   \item{language}{language survey was administered}
#'   \item{incentive}{incentive offered for taking survey}
#'   \item{participation_context}{how survey was completed}
#'   \item{progress}{percentage completed}
#'   \item{duration}{seconds spent on survey}
#'   \item{start_date}{date/time participant started the survey}
#'   \item{end_date}{date/time participant finished the survey}
#'   \item{university}{university participant attended}
#'   \item{eligibility_ug}{whether participant is an undergraduate student}
#'   \item{eligibility_stats}{whether participant studied statistics within degree}
#'   \item{degree_major}{main degree subject}
#'   \item{degree_minor}{minor degree subject}
#'   \item{degree_level_maths}{whether participants is studying other math-reated courses}
#'   \item{degree_level_maths_specify}{specific names of maths-related courses}
#'   \item{degree_year}{current year of degree course}
#'   \item{age}{age of participant}
#'   \item{gender}{gender of participant}
#'   \item{spld}{participant's diagnosis of specific learning difficulties}
#'   \item{attention_amnesty}{attetion check}
#'   \item{Q7.1_1}{Studying for a statistics exam}
#'   \item{Q7.1_2}{Interpreting meaning of a table in a journal article}
#'   \item{Q7.1_3}{Asking statistics teacher for help}
#'   \item{Q7.1_4}{Doing coursework for a statistics course}
#'   \item{Q7.1_5}{Making objective decision based on empirical data}
#'   \item{Q7.1_6}{Reading journal article including statistical analyses}
#'   \item{Q7.1_7}{Deciding appropriate analysis for research project}
#'   \item{Q7.1_8}{Doing statistics exam}
#'   \item{Q7.1_9}{Reading a car advertisement including figures}
#'   \item{Q7.1_10}{Walking into room of statistics test}
#'   \item{Q7.1_11}{Interpreting meaning of a probability value}
#'   \item{Q7.1_12}{Arranging to put body of data into computer}
#'   \item{Q7.1_13}{Finding another student got a different answer in a statistical problem}
#'   \item{Q7.1_14}{Determining whether to reject/retain null hypothesis}
#'   \item{Q7.1_15}{Waking up on the day of a statistics test}
#'   \item{Q7.1_16}{Asking tacher for help in understanding statistical output}
#'   \item{Q7.1_17}{Understanding odds in a lottery}
#'   \item{Q7.1_18}{Watching student search computer output from their research project}
#'   \item{Q7.1_19}{Asking someone in computer lab for help in understanding statistical output}
#'   \item{Q7.1_20}{Understanding statistical analyses described in abstract of a journal article}
#'   \item{Q7.1_21}{Enrolling in a statistics course}
#'   \item{Q7.1_22}{Going over final statistics examination after being marked}
#'   \item{Q7.1_23}{Asking student for help in understanding output}
#'   \item{Q7.1_24}{Select 1 - attention check}
#'   \item{Q7.2_1}{Studying for statistics test}
#'   \item{Q7.2_2}{Taking statistics section of a university entrance exam}
#'   \item{Q7.2_3}{Taking an exam in a statistics course - quiz}
#'   \item{Q7.2_4}{Taking an exam in a statistics course - final}
#'   \item{Q7.2_5}{Thinking about an upcoming statistics test 1 week before}
#'   \item{Q7.2_6}{Thinking about an upcoming statistics test 1 day before}
#'   \item{Q7.2_7}{Thinking about an upcoming statistics test 1 hour before}
#'   \item{Q7.2_8}{Completing certain statistics classes to fulfill requirements}
#'   \item{Q7.2_9}{Receiving final statistics grade}
#'   \item{Q7.2_10}{Given a surprise test in statistics class}
#'   \item{Q7.2_11}{Calculating deviances of a set of scores on paper}
#'   \item{Q7.2_12}{Calculating squared deviances}
#'   \item{Q7.2_13}{Calculating sum of squared deviances}
#'   \item{Q7.2_14}{Calcuating variance of scores}
#'   \item{Q7.2_15}{Buying a statistics textbook}
#'   \item{Q7.2_16}{Watching teacher work on statistical equation}
#'   \item{Q7.2_17}{Signing up for a statistics course}
#'   \item{Q7.2_18}{Listening to student explain a statistics formula}
#'   \item{Q7.2_19}{Walking into a statistics class}
#'   \item{Q7.2_20}{Given set of statistical problems with subtraction}
#'   \item{Q7.2_21}{Given set of statistical problems with multiplication}
#'   \item{Q7.2_22}{Given set of statistical problems with addition}
#'   \item{Q7.2_23}{Given set of statistical problems with division}
#'   \item{Q8.1_1}{Studying for examination in maths course}
#'   \item{Q8.1_2}{Interpreting numbers in a table in a journal article}
#'   \item{Q8.1_3}{Asking maths teacher for help}
#'   \item{Q8.1_4}{Doing coursework for maths course}
#'   \item{Q8.1_5}{Making objective decision based on numerical information}
#'   \item{Q8.1_6}{Reading a journal article including mathematical analyses}
#'   \item{Q8.1_7}{Deciding how to approach mathematical problem}
#'   \item{Q8.1_8}{Doing an examination in maths course}
#'   \item{Q8.1_9}{Walking into a room to take a maths test}
#'   \item{Q8.1_10}{Interpreting probability of it raining on a weather app}
#'   \item{Q8.1_11}{Another student got different answer to a mathematics problem}
#'   \item{Q8.1_12}{Determining whether a mathematical statement is true/false}
#'   \item{Q8.1_13}{Waking up on the day of maths test}
#'   \item{Q8.1_14}{Asking teachers for help in understanding a mathematical solution}
#'   \item{Q8.1_15}{Watching student search computer output from their maths project}
#'   \item{Q8.1_16}{Asking someone in computer lab for help in understanding mathematical solution}
#'   \item{Q8.1_17}{Understanding numerical information described in an article}
#'   \item{Q8.1_18}{Enrolling in a maths course}
#'   \item{Q8.1_19}{Going over final examination in maths after being marked}
#'   \item{Q8.1_20}{Asking student for help in understanding a mathematical solution}
#'   \item{Q8.1_21}{Select 5 - attention check}
#'   \item{Q8.2_1}{Studying for a maths test}
#'   \item{Q8.2_2}{Taking maths section of a university entrance exam}
#'   \item{Q8.2_3}{Taking an exam in a maths course - quiz}
#'   \item{Q8.2_4}{Taking an exam in a maths course - final}
#'   \item{Q8.2_5}{Thinking about an upcoming maths test 1 week before}
#'   \item{Q8.2_6}{Thinking about an upcoming maths test 1 day before}
#'   \item{Q8.2_7}{Thinking about an upcoming maths test 1 hour before}
#'   \item{Q8.2_8}{Completing certain maths classes to fulfill requirements}
#'   \item{Q8.2_9}{Receiving final maths grade}
#'   \item{Q8.2_10}{Given surprise test in a maths class}
#'   \item{Q8.2_11}{Reading cash register receipt after purchase}
#'   \item{Q8.2_12}{Given numerical problems involving addition}
#'   \item{Q8.2_13}{Given subtraction problems}
#'   \item{Q8.2_14}{Given multiplication problems}
#'   \item{Q8.2_15}{Given division problems}
#'   \item{Q8.2_16}{Buying maths text book}
#'   \item{Q8.2_17}{Watching teacher work on algebraic equation}
#'   \item{Q8.2_18}{Signing up for a maths course}
#'   \item{Q8.2_19}{Listening to student explain maths formula}
#'   \item{Q8.2_20}{Walking into a maths class}
#'   \item{Q8.2_21}{Finding the codomain of a function}
#'   \item{Q8.2_22}{Finding the codomain of a function}
#'   \item{Q8.2_23}{Finding the codomain of a function}
#'   \item{Q8.2_24}{Finding the codomain of a function}
#'   \item{Q9.1_1}{Heart beats fast}
#'   \item{Q9.1_2}{Muscles are tense}
#'   \item{Q9.1_3}{Agonised over problems}
#'   \item{Q9.1_4}{Thinking others won't approve of me}
#'   \item{Q9.1_5}{Feeling like indecision causes missed opportunities}
#'   \item{Q9.1_6}{Feeling dizzy}
#'   \item{Q9.1_7}{Muscles feel weak}
#'   \item{Q9.1_8}{Feeling trembly and shaky}
#'   \item{Q9.1_9}{Picturing misfortune}
#'   \item{Q9.1_10}{Can't rid thoughts out of mind}
#'   \item{Q9.1_11}{Trouble remembering things}
#'   \item{Q9.1_12}{Face feels hot}
#'   \item{Q9.1_13}{Thinking the worst will happen}
#'   \item{Q9.1_14}{Arms and legs feel stiff}
#'   \item{Q9.1_15}{Throat feels dry}
#'   \item{Q9.1_16}{Keeping busy to avoid uncomfortable thoughts}
#'   \item{Q9.1_17}{Can't concentrate without irrelevant thoughts intruding}
#'   \item{Q9.1_18}{Breathing is fast and shallow}
#'   \item{Q9.1_19}{Worrying about lack of control over thoughts}
#'   \item{Q9.1_20}{Butterflies in the stomach}
#'   \item{Q9.1_21}{Palms feel clammy}
#'   \item{Q9.1_22}{Select 1 - attention check}
#'   \item{Q10.1_1}{Thinking about grades interferes with test performance}
#'   \item{Q10.1_2}{Defeat myself when taking important tests}
#'   \item{Q10.1_3}{Consequences of failing during tests}
#'   \item{Q10.1_4}{Feeling uneasy before test returns}
#'   \item{Q10.1_5}{Feeling tense during tests}
#'   \item{Q10.1_6}{Worrying before important exams}
#'   \item{Q10.1_7}{Thinking of unrelated things during tests}
#'   \item{Q10.1_8}{Thinking others are brighter during tests}
#'   \item{Q10.1_9}{Thinking about current events during test}
#'   \item{Q10.1_10}{Headache during important tests}
#'   \item{Q10.1_11}{Thinking about test difficulty}
#'   \item{Q10.1_12}{Wishing tests didn't bother as much}
#'   \item{Q10.1_13}{Anxious about tests}
#'   \item{Q10.1_14}{Thinking about poor performance interferes with concentration}
#'   \item{Q10.1_15}{Thinking about being elsewhere during tests}
#'   \item{Q10.1_16}{Distracted by upcoming events during tests}
#'   \item{Q10.1_17}{Mouth feels dry during tests}
#'   \item{Q10.1_18}{Trembling before/during tests}
#'   \item{Q10.1_19}{Break into cold sweat during tests}
#'   \item{Q10.1_20}{Nauseous during tests}
#'   \item{Q10.1_21}{Muscles tight during tests}
#'   \item{Q10.1_22}{Difficulty breathing during tests}
#'   \item{Q10.1_23}{Not paying attention to questions during tests}
#'   \item{Q10.1_24}{Thinking about next test during tests}
#'   \item{Q10.1_25}{Worrying before test not knowing what to expect}
#'   \item{Q11.1_1}{Worrying about other people's opinions}
#'   \item{Q11.1_2}{Afraid others notice shortcomings}
#'   \item{Q11.1_3}{Afraid others' disapproval}
#'   \item{Q11.1_4}{Afraid others will find a fault}
#'   \item{Q11.1_5}{Worried about what others think during conversation}
#'   \item{Q11.1_6}{Worried about impressions made}
#'   \item{Q11.1_7}{Too concerned by others' opinions}
#'   \item{Q11.1_8}{Worry about saying/doing wrong thing}
#'   \item{Q11.1_9}{Select 3 - attention check}
#'   \item{Q12.1_1}{Using phone in public}
#'   \item{Q12.1_2}{Participating in small group activity}
#'   \item{Q12.1_3}{Eating in public}
#'   \item{Q12.1_4}{Drinking with others}
#'   \item{Q12.1_5}{Taking to someone in authority}
#'   \item{Q12.1_6}{Acting,performing,speaking in front of an audience}
#'   \item{Q12.1_7}{Going to a party}
#'   \item{Q12.1_8}{Working while being observed}
#'   \item{Q12.1_9}{Writing while being observed}
#'   \item{Q12.1_10}{Calling someone you don't know very well}
#'   \item{Q12.1_11}{Talking face to face with someone you dont't know very well}
#'   \item{Q12.1_12}{Meeting strangers}
#'   \item{Q12.1_13}{Urinating in a public bathroom}
#'   \item{Q12.1_14}{Entering a room when others are already seated}
#'   \item{Q12.1_15}{Being the center of attention}
#'   \item{Q12.1_16}{Speaking up in a meeting}
#'   \item{Q12.1_17}{Taking a test of your ability, skill, knowledge}
#'   \item{Q12.1_18}{Expressing disagreement/disapproval to someone not known}
#'   \item{Q12.1_19}{Looking someone not known well in the eyes}
#'   \item{Q12.1_20}{Giving prepared oral talk to group}
#'   \item{Q12.1_21}{Making someone's acquintance for romantic/sexual relationship}
#'   \item{Q12.1_22}{Returning goods for refund}
#'   \item{Q12.1_23}{Giving a party}
#'   \item{Q12.1_24}{Resisting high pressure sales person}
#'   \item{Q13.1_1}{Creating creative solution to problem}
#'   \item{Q13.1_2}{Creating unique way of doing something}
#'   \item{Q13.1_3}{Thinking from new perspective}
#'   \item{Q13.1_4}{Open-mindedness and creative thinking}
#'   \item{Q13.1_5}{Solving problems in open-minded manner}
#'   \item{Q13.1_6}{Improvising}
#'   \item{Q13.1_7}{Thinking outside the box}
#'   \item{Q13.1_8}{Focus on novelty in new situations}
#'   \item{Q13.1_9}{Solving problems in the exact way taught}
#'   \item{Q13.1_10}{Following established method of doing something}
#'   \item{Q13.1_11}{Thinking in a fixed system}
#'   \item{Q13.1_12}{Thinking in a methodical way}
#'   \item{Q13.1_13}{Working with established correct and incorrect procedures}
#'   \item{Q13.1_14}{Carefully following instructions}
#'   \item{Q13.1_15}{Thinking by the book}
#'   \item{Q13.1_16}{Focus on precision in new situations}
#'   \item{Q13.1_17}{Select 2 - attention check}
#'   \item{Q14.1_1}{Unforseen events are upsetting}
#'   \item{Q14.1_2}{Frustration with lack of information}
#'   \item{Q14.1_3}{Uncertainty keeps from living full life}
#'   \item{Q14.1_4}{Look ahead to avoid surprises}
#'   \item{Q14.1_5}{Small event affects planning}
#'   \item{Q14.1_6}{Uncertainty paralyses actions}
#'   \item{Q14.1_7}{Can't function well with uncertainty}
#'   \item{Q14.1_8}{Desire to know the future}
#'   \item{Q14.1_9}{Dislike surprises}
#'   \item{Q14.1_10}{Smallest doubt affects acting}
#'   \item{Q14.1_11}{Organise in advance}
#'   \item{Q14.1_12}{Must leave uncertain situations}
#'   \item{Q15.1_1}{Ability to achieve most goals}
#'   \item{Q15.1_2}{Ability to accomplish difficult tasks}
#'   \item{Q15.1_3}{Ability to obtain important outcomes}
#'   \item{Q15.1_4}{Success in any endeavour}
#'   \item{Q15.1_5}{Successfully overcome challenges}
#'   \item{Q15.1_6}{Confidence in performing different tasks effectively}
#'   \item{Q15.1_7}{Can do most tasks well}
#'   \item{Q15.1_8}{Perform well in tough positions}
#'   \item{Q15.1_9}{Select 4 - attention check}
#'   \item{Q16.1_1}{Work on difficult information}
#'   \item{Q16.1_2}{Quick assignment progression}
#'   \item{Q16.1_3}{Guess difficult information}
#'   \item{Q16.1_4}{Others solving difficult problems}
#'   \item{Q16.1_5}{Skip difficult information}
#'   \item{Q16.1_6}{Work on difficult problem}
#'   \item{Q16.1_7}{Skip difficult problem}
#'   \item{Q17.1}{Adam's age}
#'   \item{Q17.2}{Time for 50 printers to print 50 pages}
#'   \item{Q17.3}{days for mould to cover half of loaf}
#'   \item{Q18.1}{strength of belief in gods}
#'   \item{crt_check1}{how many questions participants believes are answered correctly}
#'   \item{crt_check2}{did participant research any answers online}
#'   \item{do_block_crt}{whether CRT block presented before/after the biG block}
#'   \item{do_block_big}{whether BiG block presented before/after CRT block}
#'   \item{do_q_crt_1}{whether Q17.2 presented 1st,2nd, 3rd}
#'   \item{do_q_crt_2}{whether Q17.3 presented 1st,2nd, 3rd}
#'   \item{do_q_crt_3}{whether Q17.4 presented 1st,2nd, 3rd}
#'   \item{math_edu_type}{which participant exams took}
#'   \item{math_edu_type_other}{specify which exams}
#'   \item{math_edu_grade}{grade participant received for exam}
#'   \item{math_edu_mths}{how long ago (months) exam was taken}
#'   \item{math_edu_level}{highest level of math education/grade in high school}
#'   \item{math_edu_level_other}{specify - e.g. international equivalent}
#'   \item{math_edu_grade_yr10}{final grade received in Year 10 mathematics education}
#'   \item{math_edu_grade_yr11_entry}{final grade received in Year 11/12 entry mathematics education}
#'   \item{math_edu_grade_yr11_int}{final grade received in Year 11/12 intermediate mathematics education}
#'   \item{math_edu_grade_yr11_adv}{final grade received in Year 11/12 advanced mathematics education}
#'   \item{math_edu_grade_other}{final grade received in other mathematics education}
#'   \item{math_edu_mths_yr10}{how long ago (months) finished year 10 mathematics education}
#'   \item{math_edu_mths_yr11_entry}{how long ago (months) finished year 11/12 entry mathematics education}
#'   \item{math_edu_mths_yr11_int}{how long ago (months) finished year 11/12 intermediate mathematics education}
#'   \item{math_edu_mths_yr11_adv}{how long ago (months) finished year 11/12 advanced mathematics education}
#'   \item{math_edu_mths_other}{how long ago (months) finished other mathematics education}
#'   \item{math_edu_primary_level}{what primary level maths courses were taken}
#'   \item{math_edu_grade_grade10}{average math score (%) in grade 10}
#'   \item{math_edu_grade_grade11}{average math score (%) in grade 11}
#'   \item{math_edu_grade_grade12}{average math score (%) in grade 12}
#'   \item{math_edu_mths_grade10}{how long ago (months) finished grade 10 mathematics education}
#'   \item{math_edu_mths_grade11}{how long ago (months) finished grade 11 mathematics education}
#'   \item{math_edu_mths_grade12}{how long ago (months) finished grade 12 mathematics education}
#'   \item{math_edu_grade12_course1}{which math courses taken in grade 12}
#'   \item{math_edu_grade12_course2}{which math courses taken in grade 12}
#'   \item{math_edu_grade12_course3}{which math courses taken in grade 12}
#'   \item{math_edu_grade12_course4}{which math courses taken in grade 12}
#'   \item{math_edu_grade12_course5}{which math courses taken in grade 12}
#'   \item{math_edu_grade12_course6}{which math courses taken in grade 12}
#'   \item{math_edu_grade12_course7}{which math courses taken in grade 12}
#'   \item{math_edu_grade12_course8}{which math courses taken in grade 12}
#'   \item{math_edu_grade12_course7_specify}{specific math courses taken in grade 12}
#'   \item{math_edu_grade12_course8_specify}{specific math courses taken in grade 12}
#'   \item{math_edu_grade_grade10a}{average math score (%) in grade 10 mathematics education}
#'   \item{math_edu_grade_grade11a}{average math score (%) ingrade 11 mathematics education}
#'   \item{math_edu_grade_grade12_course1}{average math score (%) in grade 12 - calculus and vectors}
#'   \item{math_edu_grade_grade12_course2}{average math score (%) in grade 12 - advanced functions}
#'   \item{math_edu_grade_grade12_course3}{average math score (%) in grade 12 - mathematics and data management}
#'   \item{math_edu_grade_grade12_course4}{average math score (%) in grade 12 - mathematics for college technology}
#'   \item{math_edu_grade_grade12_course5}{average math score (%) in grade 12 - foundations for college mathematics}
#'   \item{math_edu_grade_grade12_course6}{average math score (%) in grade 12 - mathematics for work and everyday life}
#'   \item{math_edu_grade_grade12_course7}{average math score (%) in grade 12 - other mathematics education}
#'   \item{math_edu_grade_grade12_course8}{average math score (%) in grade 12 - other mathematics education}
#'   \item{math_edu_mths_grade10a}{how long ago (months) finished grade 10 mathematics education}
#'   \item{math_edu_mths_grade11a}{how long ago (months) finished grade 11 mathematics education}
#'   \item{math_edu_mths_grade12_course1}{how long ago (months) finished calculus and vectors}
#'   \item{math_edu_mths_grade12_course2}{how long ago (months) finished advanced functions}
#'   \item{math_edu_mths_grade12_course3}{how long ago (months) finished mathematics and data management}
#'   \item{math_edu_mths_grade12_course4}{how long ago (months) finished mathematics for college technology}
#'   \item{math_edu_mths_grade12_course5}{how long ago (months) finished foundations for college mathematics}
#'   \item{math_edu_mths_grade12_course6}{how long ago (months) finished mathematics for work and everday life}
#'   \item{math_edu_mths_grade12_course7}{how long ago (months) finished other mathematics education}
#'   \item{math_edu_mths_grade12_course7_specify}{how long ago (months) finished other mathematics education}
#'   \item{math_edu_grade_grade10b}{average maths score (%) in grade 10 mathematics education}
#'   \item{math_edu_grade_grade11b}{average maths score (%) in grade 11 mathematics education}
#'   \item{math_edu_mths_grade10b}{how long ago (months) finished grade 10 mathematics education}
#'   \item{math_edu_mths_grade11b}{how long ago (months) finished grade 11 mathematics education}
#'   \item{math_edu_grade_grade10c}{average maths score (%) in grade 10 mathematics education}
#'   \item{math_edu_mths_grade10c}{how long ago (months) finished grade 10 mathematics education}
#'   \item{math_edu_pre_uni_course1}{math qualifications from last three years before university with grades - course 1 name}
#'   \item{math_edu_pre_uni_grade1}{math qualifications from last three years before university with grades - course 1 grade}
#'   \item{math_edu_pre_uni_course2}{math qualifications from last three years before university with grades - course 2 name}
#'   \item{math_edu_pre_uni_grade2}{math qualifications from last three years before university with grades - course 2 grade}
#'   \item{math_edu_pre_uni_course3}{math qualifications from last three years before university with grades - course 3 name}
#'   \item{math_edu_pre_uni_grade3}{math qualifications from last three years before university with grades - course 3 grade}
#'   \item{math_edu_pre_uni_course4}{math qualifications from last three years before university with grades - course 4 name}
#'   \item{math_edu_pre_uni_grade4}{math qualifications from last three years before university with grades - course 4 grade}
#'   \item{math_edu_pre_uni_mths1}{how long ago (months) finished mathematics qualification - course 1}
#'   \item{math_edu_pre_uni_mths2}{how long ago (months) finished mathematics qualification - course 2}
#'   \item{math_edu_pre_uni_mths3}{how long ago (months) finished mathematics qualification - course 3}
#'   \item{math_edu_pre_uni_mths4}{how long ago (months) finished mathematics qualification - course 4}
#'   \item{math_edu_grade_gcse}{final grade received for mathematics education - GCSE}
#'   \item{math_edu_grade_as_level}{final grade received for mathematics education - AS levels}
#'   \item{math_edu_grade_a_level}{final grade received for mathematics education - A Level}
#'   \item{math_edu_mths_gcse}{how long ago (months) finished mathematics education - GCSE}
#'   \item{math_edu_mths_as_level}{how long ago (months) finished mathematics education - AS Levels}
#'   \item{math_edu_mths_a_level}{how long ago (months) finished mathematics education - A Levels}
#'   \item{math_edu_grade_jnr_cert}{final grade received for mathematics education - Junior Certificate}
#'   \item{math_edu_grade_leaving_cert_app}{final grade received for mathematics education - Leaving Certificate Applied}
#'   \item{math_edu_grade_leaving_cert}{final grade received for mathematics education - Leaving Certificate}
#'   \item{math_edu_mths_jnr_cert}{how long ago (months) finished mathematics education - Junior Certificate}
#'   \item{math_edu_mths_leaving_cert_app}{final grade received for mathematics education - Leaving Certificate Applied}
#'   \item{math_edu_mths_leaving_cert}{final grade received for mathematics education - Leaving Certificate}
#'   \item{math_edu_grade_standard}{final grade received for mathematics education - National 4/5 or Standard Grade/GCSE}
#'   \item{math_edu_grade_higher}{final grade received for mathematics education - Higher/AS Levels}
#'   \item{math_edu_grade_adv_higher}{final grade received for mathematics education - Advanced Higher/A Level}
#'   \item{math_edu_mths_standard}{final grade received for mathematics education - National 4/5 or Standard Grade/GCSE}
#'   \item{math_edu_mths_higher}{final grade received for mathematics education - Higher/AS Levels}
#'   \item{math_edu_mths_adv_higher}{final grade received for mathematics education - Advanced Higher/A Level}
#'   \item{math_edu_grade_act}{score received for math portion - ACT}
#'   \item{math_edu_grade_sat}{score received for math portion - SAT}
#'   \item{math_edu_type_act}{which standardized tests taken - ACT}
#'   \item{math_edu_type_sat}{which standardized tests taken - SAT}
#'   \item{math_edu_type_none}{which standardized tests taken - none}
#'   \item{math_edu_type_specify}{which standardized tests taken - other}
#'   \item{math_edu_mths_act}{how long ago (months) completed - ACT}
#'   \item{math_edu_mths_sat}{how long ago (months) completed - SAT}
#'   \item{math_edu_grade_vwo_wiskunde_a}{final grade received for VWO Wiskunde A}
#'   \item{math_edu_grade_vwo_wiskunde_b}{final grade received for VWO Wiskunde B}
#'   \item{math_edu_grade_vwo_wiskunde_c}{final grade received for VWO Wiskunde C}
#'   \item{math_edu_grade_wiskundetoets}{final grade received for Mathematics Deficiency Exam to enter university}
#'   \item{math_edu_grade_abitur_matura}{final grade received for Abitur/Matura}
#'   \item{math_edu_mths_vwo_wiskunde_a}{how long ago (months) finished VWO Wiskunde A}
#'   \item{math_edu_mths_vwo_wiskunde_b}{how long ago (months) finished VWO Wiskunde B}
#'   \item{math_edu_mths_vwo_wiskunde_c}{how long ago (months) finished VWO Wiskunde C}
#'   \item{math_edu_mths_wiskundetoets}{how long ago (months) finished Mathematics Deficiency Exam to enter university}
#'   \item{math_edu_mths_abitur_matura}{how long ago (months) finished Abitur/Matura}
#'   \item{maths_edu_grade_10th_std_scc}{final grade received for 10th Std/SCC}
#'   \item{maths_edu_grade_12th_std_hsc}{final grade received for 11th Std/HCC}
#'   \item{maths_edu_mths_10th_std_scc}{how long ago (months) finished 10th Std/SCC}
#'   \item{maths_edu_mths_12th_std_hsc}{how long ago (months) finished 11th Std/HCC}
#'   \item{math_edu_grade_olevel_spm}{final grade received for O level/SPM}
#'   \item{math_edu_mths_o_level_spm}{how long ago (months) finished O level/SPM}
#'   \item{math_edu_mths_uec_stpm_etc}{final grade received for UEC/STPM/A Levels/Pre-U}
#'   \item{math_edu_grade_high_school}{final grade received for high school mathematics education}
#'   \item{math_edu_grade_senior_high}{final grade received for senior high school mathematics education}
#'   \item{math_edu_mths_high_school}{how long ago (months) finished high school mathematics education}
#'   \item{math_edu_mths_senior_high}{how long ago (months) finished senior high school mathematics education}
#'   \item{math_edu_grade_mittlere}{grade when graduated - Intermediate school leaving certificate or secondary school certificate}
#'   \item{math_edu_grade_matura_abitur}{grade when graduated - Matura/Arbitur}
#'   \item{math_edu_mths_mittlere}{how long ago (months) obtained Intermediate school leaving certificate or secondary school certificate}
#'   \item{math_edu_mths_matura_abitur}{how long ago (months) obtained Matura/Arbitur}
#'   \item{math_edu_uni_entrance_option}{option used to access university}
#'   \item{math_edu_bacc_modality}{modality in 2nd Baccalaureate}
#'   \item{math_edu_yrs}{how long (years) since taking math course before college}
#'   \item{math_edu_grade_hochschulreife}{final grade received for Hochschulreife}
#'   \item{math_edu_mths_hochschulreife}{how long ago (months) finished Hochschulreife}
#'   \item{math_edu_grade_brevet_colleges}{final grade received for Brevet des colleges}
#'   \item{math_edu_grade_baccalaureate}{final grade received for Baccalaurate}
#'   \item{math_edu_mths_brevet_colleges}{how long ago (months) finished Brevet des colleges}
#'   \item{math_edu_mths_baccalaureate}{how long ago (months) finished Baccalaureate}
#'   \item{math_edu_grade_cess}{final grade received for Certificat d'études secondaires supérieures }
#'   \item{math_edu_mths_cess}{how long ago (months) finished Certificat d'études secondaires supérieures}
#'   \item{math_edu_take_enem}{whether participant took National High School Exam (ENEM)}
#'   \item{math_edu_grade_enem}{score from National High School Exam (ENEM)}
#'   \item{math_edu_year_emen}{year participant took last National High School Exam (ENEM)}
#'   \item{math_edu_no_years}{years since last math exam}
#'   \item{math_edu_grade_liseye}{final grade received for Liseye giriş sınavı}
#'   \item{math_edu_grade_universiteye}{final grade received for Üniversiteye giriş sınavı}
#'   \item{math_edu_mths_liseye}{how long ago (months) finished Liseye giriş sınavı}
#'   \item{math_edu_mths_universiteye}{how long ago (months) finished Üniversiteye giriş sınavı}
#'   \item{math_edu_grade_lai}{final grade received for Lai matemaatika}
#'   \item{math_edu_grade_kitsas}{final grade received for Kitsas matemaatika}
#'   \item{math_edu_grade_uldine}{final grade received for Üldine matemaatikaeksam}
#'   \item{math_edu_mths_lai}{how long ago (months) finished Lai matemaatika}
#'   \item{math_edu_mths_kitsas}{how long ago (months) finished Kitsas matemaatika}
#'   \item{math_edu_mths_uldine}{how long ago (months) finished Üldine matemaatikaeksam}
#'   \item{math_edu_grade_total}{gpa for high school/high school maths courses}
#'   \item{math_edu_grade_erettsegi}{final grade received for Érettségi}
#'   \item{math_edu_grade_emelt_szintu}{final grade received for Emelt szintű érettségi}
#'   \item{math_edu_mths_erettsegi}{how long ago (months) finished Érettségi}
#'   \item{math_edu_mths_emelt_szintu}{how long ago (months) finished Emelt szintű érettségi}
#'   \item{math_edu_grade_zdravstvena}{final grade received for Srednja zdravstvena šola}
#'   \item{math_edu_mths_zdravstvena}{how long ago (months) finished Srednja zdravstvena šola}
#'   \item{math_edu_mths_gimnazija}{how long ago (months) finished Gimnazija}
#'   \item{math_edu_grade_srednjoj_skoli}{final grade received for u srednjoj školi}
#'   \item{math_edu_grade_fakultativni}{final grade received for kao fakultativni predmet na studijama}
#'   \item{math_edu_grade_obavezni}{final grade received for kao obavezni predmet na studijama}
#'   \item{math_edu_mths_srednjoj_skoli}{how long ago (months) finished u srednjoj školi}
#'   \item{math_edu_mths_fakultativni}{how long ago (months) finished kao fakultativni predmet na studijama}
#'   \item{math_edu_mths_obavezni}{how long ago (months) finished kao obavezni predmet na studijama}
#'   \item{math_edu_grade_podstawowy}{final grade received for Podstawowy}
#'   \item{math_edu_grade_rozszerzony}{final grade received for Rozszerzony}
#'   \item{math_edu_mths_podstawowy}{how long ago (months) finished Podstawowy}
#'   \item{math_edu_mths_rozszerzony}{how long ago (months) finished Rozszerzony}
#'   \item{math_edu_grade_capacitate}{final grade received for Examenul de capacitate}
#'   \item{math_edu_grade_bacalaureat}{final grade received for Bacalaureat}
#'   \item{math_edu_mths_capacitate}{how long ago (months) finished Examenul de capacitate}
#'   \item{math_edu_mths_bacalaureat}{how long ago (months) finished Bacalaureat}
#'   \item{math_edu_grade_maturita}{final grade received for Maturita}
#'   \item{math_edu_grade_strednej_skole}{final grade received for Matematika na strednej škole (bez maturity z matematiky)}
#'   \item{math_edu_mths_maturita}{how long ago (months) finished Maturita}
#'   \item{math_edu_mths_strednej_skole}{how long ago (months) finished Matematika na strednej škole (bez maturity z matematiky)}
#'   \item{math_edu_grade_lower}{final grade received for 初中学业水平 (junior high school)}
#'   \item{math_edu_grade_general}{final grade received for 普通高中学业水平 (general high school)}
#'   \item{math_edu_mths_lower}{how long ago (months) finished 初中学业水平 (junior high school)}
#'   \item{math_edu_mths_general}{how long ago (months) finished 普通高中学业水平 (general high school)}
#'   \item{math_edu_units_matriculation}{amount of units in math}
#'   \item{math_edu_grade_matriculation}{grade received in matriculation exam}
#'   \item{math_edu_yrsmths_matriculation}{how long ago (months/years) since matriculation exam}
#'   \item{math_edu_psychometric}{psychometric test with mathematical part}
#'   \item{math_edu_grade_psychometric}{grade received for math part in psychometric test}
#'   \item{math_edu_yrsmths_psychometric}{how long (months/years) since psychometric exam}
#'   \item{math_edu_grade_secondary}{final grade receievd for ال مرحلة الثانوی ة (secondary stage)}
#'   \item{math_edu_grade_undergrad}{final grade receievd for ال مرحلة الجامعیة (undergraduate stage)}
#'   \item{math_edu_mths_secondary}{how long ago (months) finished ال مرحلة الثانوی ة (secondary stage)}
#'   \item{math_edu_mths_undergrad}{how long ago (months) finished ال مرحلة الجامعیة (undergraduate stage)}
#'   \item{math_edu_grade_gymnasio}{final grade received for Εξετάσεις αποφοίτησης γυμνασίου}
#'   \item{math_edu_grade_lykeion}{final grade received for εξετάσεις αποφοίτησης λυκείου}
#'   \item{math_edu_mths_gymnasio}{how long ago (months) finished Εξετάσεις αποφοίτησης γυμνασίου}
#'   \item{math_edu_mths_lykeion}{how long ago (months) finished εξετάσεις αποφοίτησης λυκείου}
#'   \item{math_edu_grade_sta}{final grade received for ДПА з математики}
#'   \item{math_edu_grade_external}{final grade received for ЗНО з математики}
#'   \item{math_edu_mths_sta}{how long ago (months) finished ДПА з математики}
#'   \item{math_edu_mths_external}{how long ago (months) finished ЗНО з математики}
#'   \item{stats_edu_first_module}{whether currently studying first statistics course/module}
#'   \item{stats_edu_module_1}{statistics modules previously taken - 1}
#'   \item{stats_edu_module_2}{statistics modules previously taken - 2}
#'   \item{stats_edu_module_3}{statistics modules previously taken - 3}
#'   \item{stats_edu_module_4}{statistics modules previously taken - 4}
#'   \item{stats_edu_module_5}{statistics modules previously taken - 5}
#'   \item{stats_edu_module_6}{statistics modules previously taken - 6}
#'   \item{stats_edu_module_specify}{statistics modules previously taken - other}
#'   \item{stats_edu_grade}{final grade for last statistics course}
#'   \item{stats_edu_grade_1}{final grade for each university-level statistics module previously taken - 1}
#'   \item{stats_edu_grade_2}{final grade for each university-level statistics module previously taken - 2}
#'   \item{stats_edu_grade_3}{final grade for each university-level statistics module previously taken - 3}
#'   \item{stats_edu_grade_4}{final grade for each university-level statistics module previously taken - 4}
#'   \item{stats_edu_grade_5}{final grade for each university-level statistics module previously taken - 5}
#'   \item{stats_edu_grade_6}{final grade for each university-level statistics module previously taken - 6}
#'   \item{stats_edu_grade_baskent_1}{letter grade for statsitics courses taken before}
#'   \item{stats_edu_grade_baskent_2}{letter grade for statsitics courses taken before}
#'   \item{stats_edu_grade_edited}{final grade for last statistics course}
#'   \item{stats_edu_grade_1_edited}{final grade for each university-level statistics module previously taken - 1}
#'   \item{stats_edu_grade_2_edited}{final grade for each university-level statistics module previously taken - 2}
#'   \item{stats_edu_grade_3_edited}{final grade for each university-level statistics module previously taken - 3}
#'   \item{stats_edu_grade_4_edited}{final grade for each university-level statistics module previously taken - 4}
#'   \item{stats_edu_grade_5_edited}{final grade for each university-level statistics module previously taken - 5}
#'   \item{stats_edu_grade_6_edited}{final grade for each university-level statistics module previously taken - 6}
#'   \item{stats_edu_grade_data_type}{type of grade used}
#'   \item{stats_edu_grade_scale}{lowest to highest grade obtainable for self-reported grades}
#'   \item{is_stats_module}{statistics course taken at the time of survey}
#'   \item{average_overall_grade}{average final overall grade of students in module}
#'   \item{is_stats_module_code}{course code of statistics course}
#'   \item{mod_start_date}{start of course}
#'   \item{mod_end_date}{end of course}
#'   \item{software_excel}{which software used - Excel}
#'   \item{software_jamovi}{which software used - Jamovi}
#'   \item{software_jasp}{which software used - JASP}
#'   \item{software_r}{which software used - R/RStudio}
#'   \item{software_sas}{which software used - SAS}
#'   \item{software_spss_amos}{which software used - SPSS AMOS}
#'   \item{software_spss_stats}{which software used - SPSS Statistics}
#'   \item{software_none}{which software used - None}
#'   \item{software_other}{which software used - Other}
#'   \item{software_specify}{which software used - Other (text)}
#'   \item{freq_or_bayes}{whether taught frequentist/Bayesian statistics}
#'   \item{topic_covariates}{whether covered Adjusting for covariates}
#'   \item{topic_algebra}{whether covered algebraic calculations}
#'   \item{topic_anova}{whether covered ANOVA}
#'   \item{topic_bayes_factors}{whether covered Bayes factors}
#'   \item{topic_bayes_theorem}{whether covered Bayes theorem}
#'   \item{topic_bootstrapping}{whether covered Bootstrapping}
#'   \item{topic_calculus}{whether covered Calculus}
#'   \item{topic_casual_inference}{whether covered Causal inference}
#'   \item{topic_causality}{whether covered Causality}
#'   \item{topic_conf_ints}{whether covered Confidence intervals}
#'   \item{topic_correlation}{whether covered Correlation}
#'   \item{topic_data_wrangling}{whether covered Data cleaning/wrangling}
#'   \item{topic_data_vis}{whether covered Data visualisation}
#'   \item{topic_distributions}{whether covered Distributions}
#'   \item{topic_descriptive_stats}{whether covered Descriptive statistics}
#'   \item{topic_effect_sizes}{whether covered Effect size}
#'   \item{topic_exp_design}{whether covered Experimental Design}
#'   \item{topic_factor_analysis}{whether covered Factor analysis}
#'   \item{topic_moderation}{whether covered Moderation/Interactions}
#'   \item{topic_linear_models}{whether covered Linear model}
#'   \item{topic_logistic_reg}{whether covered Logistic regression}
#'   \item{topic_mediation}{whether covered Mediation}
#'   \item{topic_meta_analysis}{whether covered Meta-analysis}
#'   \item{topic_assumptions}{whether covered Model assumptions}
#'   \item{topic_multi_comparisons}{whether covered Multiple comparisons}
#'   \item{topic_multi_regression}{whether covered Mutliple regression}
#'   \item{topic_non_para}{whether covered Non-parametric tests}
#'   \item{topic_nhst}{whether covered Null hypothesis significance testing}
#'   \item{topic_ols}{whether covered OLS estimation}
#'   \item{topic_open_science}{whether covered Open Science}
#'   \item{topic_philosophy}{whether covered Philosophy of science}
#'   \item{topic_probability}{whether covered probability}
#'   \item{topic_psychometrics}{whether covered Psychometrics}
#'   \item{topic_qual}{whether covered Qualitative methods}
#'   \item{topic_reliability}{whether covered Reliability coefficients}
#'   \item{topic_regression}{whether covered Regression}
#'   \item{topic_rep_crisis}{whether covered Replication crisis}
#'   \item{topic_report_writing}{whether covered Report writing}
#'   \item{topic_robust_tests}{whether covered Robust tests}
#'   \item{topic_power}{whether covered Statistical power}
#'   \item{topic_software}{whether covered Statistical software}
#'   \item{topic_ttest}{whether covered T-test}
#'   \item{topic_other_a}{whether covered other (specify)}
#'   \item{topic_other_b}{whether covered other (specify)}
#'   \item{topic_other_c}{whether covered other (specify)}
#'   \item{topic_other_d}{whether covered other (specify)}
#'   \item{topic_specify_a}{whether covered other (specify) - text}
#'   \item{topic_specify_b}{whether covered other (specify) - text}
#'   \item{topic_specify_c}{whether covered other (specify) - text}
#'   \item{topic_specify_d}{whether covered other (specify) - text}
#'   \item{instructor_type}{whether led by main discipline instructors}
#'   \item{instructor_type_main_specify}{whether led by main discipline instructors (specify)}
#'   \item{instructor_type_other_specify}{whether led by other discipline instructors (specify)}
#'   \item{in_person_percent}{percentage of in-person teaching}
#'   \item{in_person_reduction}{whether less students in person-teaching after COVID-19}
#'   \item{teaching_mode_lectures}{modes of teaching - lectures}
#'   \item{teaching_mode_practicals}{modes of teaching - practicals}
#'   \item{teaching_mode_seminars}{modes of teaching - seminars}
#'   \item{teaching_mode_other_a}{modes of teaching - other}
#'   \item{teaching_mode_other_b}{modes of teaching - other}
#'   \item{teaching_mode_specify_a}{modes of teaching - other (specify)}
#'   \item{teaching_mode_specify_b}{modes of teaching - other (specify0}
#'   \item{hrs_pw_lectures}{average hours per week for lectures}
#'   \item{hrs_pw_practicals}{average hours per week for practicals}
#'   \item{hrs_pw_seminars}{average hours per week for seminars}
#'   \item{hrs_pw_other_a}{average hours per week for other}
#'   \item{hrs_pw_other_b}{average hours per week for other}
#'   \item{in_person_lectures}{lectures delivered online or in-person}
#'   \item{in_person_lectures_specify}{lectures delivered other (specify)}
#'   \item{sync_lectures}{online lectures delivered live or pre-recorded}
#'   \item{sync_lectures_specify}{onlne lectures delivered other (specify)}
#'   \item{in_person_practicals}{practicals delievred online or in-person}
#'   \item{in_person_practicals_specify}{practicals delivered other (specify)}
#'   \item{in_person_seminars}{seminars delivered online or in-person}
#'   \item{in_person_seminars_specify}{seminars delivered other (specify)}
#'   \item{in_person_other_a}{teaching delivered online or in-person}
#'   \item{in_person_other_a_specify}{teaching delivered other (specify)}
#'   \item{in_person_other_b}{teaching delivered online or in-person}
#'   \item{in_person_other_b_specify}{teaching delivered other (specify)}
#'   \item{assess_type_final_exam}{type of assessment - Final exam(s)}
#'   \item{assess_type_take_away_paper}{type of assessment - Take-Away Paper}
#'   \item{assess_type_coursework}{type of assessment - Coursework}
#'   \item{assess_type_regular_testing}{type of assessment - Regular testing}
#'   \item{assess_type_attendance}{type of assessment - Attendance}
#'   \item{assess_type_other_a}{type of assessment - other}
#'   \item{assess_type_other_b}{type of assessment - other}
#'   \item{assess_type_other_c}{type of assessment - other}
#'   \item{assess_type_other_a_specify}{type of assessment - other (text)}
#'   \item{assess_type_other_b_specify}{type of assessment - other (text)}
#'   \item{assess_type_other_c_specify}{type of assessment - other (text)}
#'   \item{assess_percent_final_exam}{percentage contribution - Final exams}
#'   \item{assess_percent_take_away_paper}{percentage contribution - Take-Away Paper}
#'   \item{assess_percent_coursework}{percentage contribution - Coursework}
#'   \item{assess_percent_regular_testing}{percentage contribution - Regular testing}
#'   \item{assess_percent_attendance}{percentage contribution - Attendance}
#'   \item{assess_percent_other_a}{percentage contribution - other}
#'   \item{assess_percent_other_b}{percentage contribution - other}
#'   \item{assess_percent_other_c}{percentage contribution - other}
#'   \item{no_of_exams}{amount of final exams}
#'   \item{length_exam_single}{length of final exam (minutes)}
#'   \item{date_exam_single}{date of final exam}
#'   \item{in_person_exam_single}{in-person or online final exam}
#'   \item{in_person_exam_single_specify}{other mode of final exam}
#'   \item{scale_exam_single}{numerical continuous scale grading for final exam}
#'   \item{scale_exam_single_yes_specify}{numerical continuous scale grading for final exam - yes (specify)}
#'   \item{scale_exam_single_no_specify}{numerical continuous scale grading for final exam - no (specify)}
#'   \item{length_exam_multi1}{length of final exams - 1}
#'   \item{length_exam_multi2}{length of final exams - 2}
#'   \item{length_exam_multi3}{length of final exams - 3}
#'   \item{length_exam_multi4}{length of final exams - 4}
#'   \item{date_exam_multi1}{date of final exams}
#'   \item{date_exam_multi2}{date of final exams}
#'   \item{date_exam_multi3}{date of final exams}
#'   \item{date_exam_multi4}{date of final exams}
#'   \item{in_person_exam_multi1}{in-person or online final exams}
#'   \item{in_person_exam_multi2}{in-person or online final exams}
#'   \item{in_person_exam_multi3}{in-person or online final exams}
#'   \item{in_person_exam_multi4}{in-person or online final exams}
#'   \item{scale_exam_multi1}{numerical continuous scale grading for first final exam}
#'   \item{scale_exam_multi1_yes_specify}{numerical continuous scale grading for first final exam - yes (specify)}
#'   \item{scale_exam_multi1_no_specify}{numerical continuous scale grading for first final exam - no (specify)}
#'   \item{scale_exam_multi2}{numerical continuous scale grading for second final exam}
#'   \item{scale_exam_multi2_yes_specify}{numerical continuous scale grading for second final exam - yes (specify)}
#'   \item{scale_exam_multi2_no_specify}{numerical continuous scale grading for second final exam - no (specify)}
#'   \item{scale_exam_multi3}{numerical continuous scale grading for third final exam}
#'   \item{scale_exam_multi3_yes_specify}{numerical continuous scale grading for third final exam - yes (specify)}
#'   \item{scale_exam_multi3_no_specify}{numerical continuous scale grading for third final exam - no (specify)}
#'   \item{scale_exam_multi4}{numerical continuous scale grading for fourth final exam}
#'   \item{scale_exam_multi4_yes_specify}{numerical continuous scale grading for fourth final exam - yes (specify)}
#'   \item{scale_exam_multi4_no_specify}{numerical continuous scale grading for fourth final exam - no (specify)}
#'   \item{no_types_reg_tests}{amount of regular testing}
#'   \item{freq_reg_tests_single}{frequency of regular testing}
#'   \item{freq_reg_tests_single_specify}{frequency of regular testing (specify)}
#'   \item{format_reg_tests_single}{format of regular testing}
#'   \item{format_reg_tests_single_cwk_specify}{format of regular testing - coursework task}
#'   \item{timed_reg_tests_single}{whether regular tests were timed}
#'   \item{time_reg_tests_single}{time alllocated for exam (minutes)}
#'   \item{all_marks_reg_tests_single}{whether all test marks contributed to final grade}
#'   \item{all_marks_reg_tests_single_no_specify}{whether all test marks contributed to final grade - no}
#'   \item{all_marks_reg_tests_single_other_specify}{whether all test marks contributed to final grade - other}
#'   \item{scale_reg_tests_single}{whether regular tests graded with numerical continuous scale}
#'   \item{scale_reg_tests_single_yes_specify}{whether regular tests graded with numerical continuous scale - yes}
#'   \item{scale_reg_tests_single_no_specify}{whether regular tests graded with numerical continuous scale - no}
#'   \item{format_reg_tests_multi1}{format of first type of regular tests}
#'   \item{format_reg_tests_multi1_cwk_specify}{format of first type of regular tests - coursework tasks}
#'   \item{freq_reg_tests_multi1}{frequency of first type of regular testing}
#'   \item{freq_reg_tests_multi1_specify}{frequency of first type of regular testing - other}
#'   \item{timed_reg_tests_multi1}{whether first type of regular tests were timed}
#'   \item{time_reg_tests_multi1}{time alllocated for tests (minutes)}
#'   \item{all_marks_reg_tests_multi1}{whether all first set of regular testing marks contributed to final grade}
#'   \item{all_marks_reg_tests_multi1_no_specify}{whether all first set of regular testing marks contributed to final grade - no}
#'   \item{format_reg_tests_multi2}{format of second type of regular tests}
#'   \item{format_reg_tests_multi2_cwk_specify}{format of second type of regular tests - coursework task}
#'   \item{freq_reg_tests_multi2}{frequency of second type of regular testing}
#'   \item{freq_reg_tests_multi2_specify}{frequency of second type of regular testing - other}
#'   \item{timed_reg_tests_multi2}{whether second type of regular tests were timed}
#'   \item{time_reg_tests_multi2}{time alllocated for tests (minutes)}
#'   \item{all_marks_reg_tests_multi2}{whether all second set of regular testing marks contributed to final grade}
#'   \item{all_marks_reg_tests_multi2_no_specify}{whether all first set of regular testing marks contributed to final grade - no}
#'   \item{all_marks_reg_tests_multi2_other_specify}{whether all first set of regular testing marks contributed to final grade - other}
#'   \item{no_of_taps}{amount of take-away papers in module}
#'   \item{time_taps_single}{time allocated for take-away paper}
#'   \item{start_date_tap_single}{date take-away paper released}
#'   \item{end_date_tap_single}{date take-away paper due}
#'   \item{scale_tap_single}{whether take-away paper graded with numerical continuous scale}
#'   \item{scale_tap_single_yes_specify}{whether regular tests graded with numerical continuous scale - yes}
#'   \item{scale_tap_single_no_specify}{whether regular tests graded with numerical continuous scale - no}
#'   \item{time_taps_multi1}{time allocated for take-away paper - 1}
#'   \item{time_taps_multi2}{time allocated for take-away paper - 2}
#'   \item{time_taps_multi3}{time allocated for take-away paper - 3}
#'   \item{time_taps_multi4}{time allocated for take-away paper - 4}
#'   \item{start_date_tap_multi1}{take-away paper date released - 1}
#'   \item{start_date_tap_multi2}{take-away paper date released - 2}
#'   \item{start_date_tap_multi3}{take-away paper date released - 3}
#'   \item{start_date_tap_multi4}{take-away paper date released - 4}
#'   \item{end_date_tap_multi1}{take-away paper date due - 1}
#'   \item{end_date_tap_multi2}{take-away paper date due - 2}
#'   \item{end_date_tap_multi3}{take-away paper date due - 3}
#'   \item{end_date_tap_multi4}{take-away paper date due - 4}
#'   \item{scale_tap_multi1}{whether first take-away paper graded with numerical continuous scale}
#'   \item{scale_tap_multi1_yes_specify}{whether first take-away paper graded with numerical continuous scale - yes}
#'   \item{scale_tap_multi2}{whether second take-away paper graded with numerical continuous scale}
#'   \item{scale_tap_multi2_yes_specify}{whether second take-away paper graded with numerical continuous scale - yes}
#'   \item{scale_tap_multi3}{whether third take-away paper graded with numerical continuous scale}
#'   \item{scale_tap_multi3_yes_specify}{whether third take-away paper graded with numerical continuous scale - yes}
#'   \item{scale_tap_multi4}{whether fourth take-away paper graded with numerical continuous scale}
#'   \item{scale_tap_multi4_yes_specify}{whether fourth take-away paper graded with numerical continuous scale - yes}
#'   \item{no_of_cwk}{amount of graded coursework required}
#'   \item{format_cwk_single}{format of coursework task}
#'   \item{format_cwk_single_report_specify}{format of coursework task = lab report}
#'   \item{format_cwk_single_other_specify}{format of coursework task - other}
#'   \item{deadline_cwk_single}{coursework deadline}
#'   \item{scale_cwk_single}{whether coursework graded with numerical continuous scale}
#'   \item{scale_cwk_single_yes_specify}{whether coursework graded with numerical continuous scale - yes}
#'   \item{scale_cwk_single_no_specify}{whether coursework graded with numerical continuous scale - no}
#'   \item{format_cwk_multi1_full_report}{format of coureswork task - Lab report - 1}
#'   \item{format_cwk_multi2_full_report}{format of coureswork task - Lab report - 2}
#'   \item{format_cwk_multi3_full_report}{format of coureswork task - Lab report - 3}
#'   \item{format_cwk_multi4_full_report}{format of coureswork task - Lab report - 4}
#'   \item{format_cwk_multi5_full_report}{format of coureswork task - Lab report - 5}
#'   \item{format_cwk_multi6_full_report}{format of coureswork task - Lab report - 6}
#'   \item{format_cwk_multi7_full_report}{format of coureswork task - Lab report - 7}
#'   \item{format_cwk_multi8_full_report}{format of coureswork task - Lab report - 8}
#'   \item{format_cwk_multi9_full_report}{format of coureswork task - Lab report - 9}
#'   \item{format_cwk_multi1_partial_report}{format of coureswork task - Lab report specific - 1}
#'   \item{format_cwk_multi2_partial_report}{format of coureswork task - Lab report specific - 2}
#'   \item{format_cwk_multi3_partial_report}{format of coureswork task - Lab report - specific - 3}
#'   \item{format_cwk_multi4_partial_report}{format of coureswork task - Lab report - specific - 4}
#'   \item{format_cwk_multi5_partial_report}{format of coureswork task - Lab report - specific - 5}
#'   \item{format_cwk_multi10_partial_report}{format of coureswork task - Lab report - specific - 6}
#'   \item{format_cwk_multi1_proposal}{format of coureswork task - Research proposal - 1}
#'   \item{format_cwk_multi2_proposal}{format of coureswork task - Research proposal - 2}
#'   \item{format_cwk_multi8_proposal}{format of coureswork task - Research proposal - 3}
#'   \item{format_cwk_multi1_other1}{format of coursework task - other - 1}
#'   \item{format_cwk_multi2_other1}{format of coursework task - other - 2}
#'   \item{format_cwk_multi3_other1}{format of coursework task - other - 3}
#'   \item{format_cwk_multi4_other1}{format of coursework task - other - 4}
#'   \item{format_cwk_multi5_other1}{format of coursework task - other - 5}
#'   \item{format_cwk_multi_other1_specify}{format of coursework task - other specify}
#'   \item{format_cwk_multi1_other2}{format of coursework task - other - 1}
#'   \item{format_cwk_multi2_other2}{format of coursework task - other - 2}
#'   \item{format_cwk_multi3_other2}{format of coursework task - other - 3}
#'   \item{format_cwk_multi_other2_specify}{format of coursework task - other specify}
#'   \item{format_cwk_multi6_other3}{format of coursework task - other - 6}
#'   \item{format_cwk_multi_other3_specify}{format of coursework task - other specify}
#'   \item{format_cwk_multi7_other4}{format of coursework task - other - 7}
#'   \item{format_cwk_multi_other4_specify}{format of coursework task - other specify}
#'   \item{format_cwk_multi9_other5}{format of coursework task - other - 9}
#'   \item{format_cwk_multi_other5_specify}{format of coursework task - other specify}
#'   \item{format_cwk_multi10_other6}{format of coursework task - other - 10}
#'   \item{format_cwk_multi_other6_specify}{format of coursework task - other specify}
#'   \item{deadline_cwk_multi1}{deadline for coursework task - 1}
#'   \item{deadline_cwk_multi2}{deadline for coursework task - 2}
#'   \item{deadline_cwk_multi3}{deadline for coursework task - 3}
#'   \item{deadline_cwk_multi4}{deadline for coursework task - 4}
#'   \item{deadline_cwk_multi5}{deadline for coursework task - 5}
#'   \item{deadline_cwk_multi6}{deadline for coursework task - 6}
#'   \item{deadline_cwk_multi7}{deadline for coursework task - 7}
#'   \item{deadline_cwk_multi8}{deadline for coursework task - 8}
#'   \item{deadline_cwk_multi9}{deadline for coursework task - 9}
#'   \item{deadline_cwk_multi10}{deadline for coursework task - 10}
#'   \item{scale_cwk_multi1}{whether first coursework graded with numerical continuous scale}
#'   \item{scale_cwk_multi1_yes_specify}{whether first coursework graded with numerical continuous scale - yes}
#'   \item{scale_cwk_multi1_no_specify}{whether first coursework graded with numerical continuous scale - no}
#'   \item{scale_cwk_multi2}{whether second coursework graded with numerical continuous scale}
#'   \item{scale_cwk_multi2_yes_specify}{whether second coursework graded with numerical continuous scale - yes}
#'   \item{scale_cwk_multi2_no_specify}{whether second coursework graded with numerical continuous scale - no}
#'   \item{scale_cwk_multi3}{whether third coursework graded with numerical continuous scale}
#'   \item{scale_cwk_multi3_yes_specify}{whether third coursework graded with numerical continuous scale - yes}
#'   \item{scale_cwk_multi3_no_specify}{whether third coursework graded with numerical continuous scale - no}
#'   \item{scale_cwk_multi4}{whether fourth coursework graded with numerical continuous scale}
#'   \item{scale_cwk_multi4_yes_specify}{whether fourth coursework graded with numerical continuous scale - yes}
#'   \item{scale_cwk_multi4_no_specify}{whether fourth coursework graded with numerical continuous scale - no}
#'   \item{scale_cwk_multi5}{whether fifth coursework graded with numerical continuous scale}
#'   \item{scale_cwk_multi5_yes_specify}{whether fifth coursework graded with numerical continuous scale - yes}
#'   \item{scale_cwk_multi5_no_specify}{whether fifth coursework graded with numerical continuous scale - no}
#'   \item{scale_cwk_multi6}{whether sixth coursework graded with numerical continuous scale}
#'   \item{scale_cwk_multi6_yes_specify}{whether sixth coursework graded with numerical continuous scale - yes}
#'   \item{scale_cwk_multi6_no_specify}{whether sixth coursework graded with numerical continuous scale - no}
#'   \item{scale_cwk_multi7}{whether seventh coursework graded with numerical continuous scale}
#'   \item{scale_cwk_multi7_yes_specify}{whether seventh coursework graded with numerical continuous scale - yes}
#'   \item{scale_cwk_multi7_no_specify}{whether seventh coursework graded with numerical continuous scale - no}
#'   \item{scale_cwk_multi8}{whether eighth coursework graded with numerical continuous scale}
#'   \item{scale_cwk_multi8_yes_specify}{whether eighth coursework graded with numerical continuous scale - yes}
#'   \item{scale_cwk_multi8_no_specify}{whether eighth coursework graded with numerical continuous scale - no}
#'   \item{scale_cwk_multi9}{whether ninth coursework graded with numerical continuous scale}
#'   \item{scale_cwk_multi9_yes_specify}{whether ninth coursework graded with numerical continuous scale - yes}
#'   \item{scale_cwk_multi9_no_specify}{whether ninth coursework graded with numerical continuous scale - no}
#'   \item{scale_cwk_multi10}{whether tenth coursework graded with numerical continuous scale}
#'   \item{scale_cwk_multi10_no_specify}{whether tenth coursework graded with numerical continuous scale - no}
#'   \item{tasks_other1}{description of assessment requirements}
#'   \item{date_other1}{date assessment taken}
#'   \item{scale_other1}{whether assessment graded with numerical continuous scale}
#'   \item{scale_other1_yes_specify}{whether assessment graded with numerical continuous scale - yes}
#'   \item{scale_other1_no_specify}{whether assessment graded with numerical continuous scale - no}
#'   \item{info_other1}{additional assessment information}
#'   \item{tasks_other2}{description of assessment requirements}
#'   \item{date_other2}{date assessment taken}
#'   \item{scale_other2}{whether assessment graded with numerical continuous scale}
#'   \item{scale_other2_yes_specify}{whether assessment graded with numerical continuous scale - yes}
#'   \item{scale_other2_no_specify}{whether assessment graded with numerical continuous scale - no}
#'   \item{info_other2}{additional assessment information}
#'   \item{tasks_other3}{description of assessment requirements}
#'   \item{date_other3}{date assessment taken}
#'   \item{scale_other3}{whether assessment graded with numerical continuous scale}
#'   \item{scale_other3_yes_specify}{whether assessment graded with numerical continuous scale - yes}
#'   \item{scale_other3_no_specify}{whether assessment graded with numerical continuous scale - no}
#'   \item{summative_instructor_written}{non-graded written instructor feedack}
#'   \item{summative_instructor_verbal}{non-graded verbal instructor feedback}
#'   \item{summative_instructor_grade}{non-graded instructor given grade}
#'   \item{summative_peer_written}{non-graded written peer feedback}
#'   \item{summative_peer_verbal}{non-graded verbal peer feedback}
#'   \item{summative_peer_grade}{non-graded peer given grade}
#'   \item{summative_none}{non-graded feedback - no}
#'   \item{additional_info}{other important module assessment information}
#'   \item{grade_module_name}{statistics module taken at the time of survey}
#'   \item{grade}{grade for statistics module taken at the time of survey}
#'   \item{grade_low}{lowest grade obtainable}
#'   \item{grade_high}{highest grade obtainable}
#'   \item{grade_category_notes}{categorical grades}
#' }
#' @source \url{https://osf.io/374vn/files/3482g}
"smarvus"

#' Codebook for the SMARVUS data
#'
#' Describes every column of `smarvus`: the question, its scale and subscale,
#' whether it is reverse scored, and a descriptive name for the item columns.
#'
#' @format A data frame with 787 rows, one per column of `smarvus`:
#' \describe{
#'   \item{variable_label}{Column name in smarvus}
#'   \item{new_name}{Descriptive name for the question columns, NA for others}
#'   \item{master_survey_q_no}{Question number in the master survey}
#'   \item{data_type}{Type of data}
#'   \item{measurement_scale}{The scale the question belongs to}
#'   \item{sub_scale}{The subscale the question belongs to}
#'   \item{reverse_scored}{Whether the question is reverse scored}
#'   \item{description_question_item}{The question text}
#'   \item{response_options_post_processing}{Response options after processing}
#'   \item{modification_notes}{Notes on modifications}
#'   \item{data_processing_notes}{Notes on data processing}
#'   \item{other_notes}{Other notes}
#' }
"smarvus_codebook"
