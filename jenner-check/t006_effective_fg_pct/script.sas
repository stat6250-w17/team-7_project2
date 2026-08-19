/* Adapted from STAT6250-01_w17-team-7_project2_data_analysis_by_YM.sas
   (Research Question 1: Effective Field Goal Percentage) plus the FGP
   dataset it depends on from data_preparation.sas.
   The original %includes data_preparation.sas and shell-cd's to the
   script's own directory to resolve that include; this bundle inlines
   the data-prep steps directly (with mock data replacing the PROC HTTP
   fetch — see t001_data_prep_pipeline) so the file is self-contained.
   Both the FGP-building block (from data_preparation.sas) and the
   PROC PRINT block (from data_analysis_by_YM.sas) are copied unmodified. */

/* Adapted from STAT6250-01_w17-team-7_project2_data_preparation.sas
   The original loads michael_jordan_basic.txt / michael_jordan_adv.txt /
   lebron_james_basic.txt / lebron_james_adv.txt over the wire with PROC HTTP
   (proc http url="https://raw.githubusercontent.com/.../data/...txt" ...).
   Jenner bundles are network-isolated, so this bundle substitutes real
   per-game excerpts (16 games each) taken verbatim from those same files
   as committed in the repo, loaded inline instead of fetched. Everything
   from the MERGE onward is copied unmodified from the original file. */

data michael_basic_raw;
  infile datalines dsd dlm=',';
  length Loc $1 Opp $3 Margin $8;
  input Rk G Date :yymmdd10. Age $ Tm $ Loc $ Opp $ Margin $ GS MP $
        FG FGA FGperc ThreeP ThreePA ThreePperc FT FTA FTperc
        ORB DRB TRB AST STL BLK TOV PF PTS GmSc;
  format Date yymmdd10.;
  datalines;
1,1,1996-11-01,33-258,CHI,@,BOS,W (+9),1,43:00,10,22,.455,0,5,.000,10,13,.769,1,3,4,3,0,0,1,2,30,19.3
2,2,1996-11-02,33-259,CHI,,PHI,W (+29),1,30:00,11,20,.550,3,7,.429,2,2,1.000,1,1,2,5,4,0,2,2,27,23.1
3,3,1996-11-05,33-262,CHI,,VAN,W (+23),1,31:00,9,18,.500,3,5,.600,1,1,1.000,2,5,7,3,4,0,4,2,22,17.2
4,4,1996-11-06,33-263,CHI,@,MIA,W (+6),1,40:00,18,33,.545,1,2,.500,13,14,.929,1,5,6,0,1,1,0,1,50,37.2
5,5,1996-11-08,33-265,CHI,@,DET,W (+18),1,36:00,6,14,.429,1,3,.333,2,2,1.000,1,3,4,8,1,0,0,3,15,14.6
6,6,1996-11-09,33-266,CHI,,BOS,W (+12),1,32:00,10,23,.435,0,2,.000,7,11,.636,2,1,3,3,1,0,0,2,27,17.3
7,7,1996-11-11,33-268,CHI,,PHO,W (+18),1,35:00,12,21,.571,1,1,1.000,1,2,.500,1,1,2,5,1,1,3,1,26,18.5
8,8,1996-11-13,33-270,CHI,,MIA,W (+32),1,34:00,8,23,.348,0,1,.000,12,16,.750,1,4,5,3,1,0,0,3,28,17.3
9,9,1996-11-15,33-272,CHI,@,CHH,W (+23),1,29:00,15,25,.600,4,5,.800,4,4,1.000,0,1,1,2,1,1,1,2,38,28.1
10,10,1996-11-16,33-273,CHI,,ATL,W (+28),1,35:00,11,23,.478,0,1,.000,3,4,.750,0,5,5,3,1,0,2,2,25,14.7
11,11,1996-11-20,33-277,CHI,@,PHO,W (+14),1,35:00,16,29,.552,0,0,.000,5,6,.833,1,3,4,4,1,1,2,3,37,25.6
12,12,1996-11-21,33-278,CHI,@,DEN,W (+18),1,34:00,12,23,.522,0,2,.000,7,7,1.000,4,3,7,3,2,1,2,2,31,25.4
13,13,1996-11-23,33-280,CHI,@,UTA,L (-5),1,39:00,17,32,.531,0,6,.000,10,12,.833,1,5,6,4,2,1,2,3,44,32.1
14,14,1996-11-25,33-282,CHI,@,LAC,W (+4),1,43:00,14,26,.538,1,3,.333,11,12,.917,1,6,7,2,2,4,2,3,40,32.5
15,15,1996-11-29,33-286,CHI,@,DAL,W (+19),1,40:00,13,23,.565,4,5,.800,6,6,1.000,0,7,7,4,2,0,2,1,36,29.6
16,16,1996-11-30,33-287,CHI,@,SAS,W (+9),1,38:00,14,35,.400,2,5,.400,5,5,1.000,0,9,9,3,0,0,1,0,35,19.9
;
run;

data michael_adv_raw;
  infile datalines dsd dlm=',';
  length Loc $1 Opp $3 Margin $8;
  input Rk G Date :yymmdd10. Age $ Tm $ Loc $ Opp $ Margin $ GS MP $
        TSperc eFGperc ORBperc DRBperc TRBperc ASTperc STLperc BLKperc
        TOVperc USGperc ORtg DRtg GmSc;
  format Date yymmdd10.;
  datalines;
1,1,1996-11-01,33-258,CHI,@,BOS,W (+9),1,43:00,.541,.455,3.7,7.8,6.1,10.9,0.0,0.0,3.5,29.9,118,109,19.3
2,2,1996-11-02,33-259,CHI,,PHI,W (+29),1,30:00,.647,.625,3.6,3.2,3.4,30.3,6.3,0.0,8.7,31.1,128,83,23.1
3,3,1996-11-05,33-262,CHI,,VAN,W (+23),1,31:00,.597,.583,7.2,15.5,11.7,20.1,7.0,0.0,17.8,30.5,112,73,17.2
4,4,1996-11-06,33-263,CHI,@,MIA,W (+6),1,40:00,.638,.561,2.4,14.0,7.7,0.0,1.3,2.1,0.0,41.6,144,111,37.2
5,5,1996-11-08,33-265,CHI,@,DET,W (+18),1,36:00,.504,.464,3.8,9.1,6.8,38.1,1.6,0.0,0.0,21.5,136,101,14.6
6,6,1996-11-09,33-266,CHI,,BOS,W (+12),1,32:00,.485,.435,6.7,3.6,5.2,16.1,1.5,0.0,0.0,36.0,112,98,17.3
7,7,1996-11-11,33-268,CHI,,PHO,W (+18),1,35:00,.594,.595,2.7,3.1,2.9,30.4,1.5,2.2,12.1,31.5,109,91,18.5
8,8,1996-11-13,33-270,CHI,,MIA,W (+32),1,34:00,.466,.348,3.4,12.5,8.1,17.1,1.6,0.0,0.0,41.2,107,80,17.3
9,9,1996-11-15,33-272,CHI,@,CHH,W (+23),1,29:00,.710,.680,0.0,3.8,2.1,15.6,1.8,2.5,3.6,42.1,146,99,28.1
10,10,1996-11-16,33-273,CHI,,ATL,W (+28),1,35:00,.505,.478,0.0,13.7,8.2,15.9,1.6,0.0,7.5,38.5,99,82,14.7
11,11,1996-11-20,33-277,CHI,@,PHO,W (+14),1,35:00,.585,.552,2.9,8.6,5.8,23.8,1.4,1.8,5.9,38.9,122,102,25.6
12,12,1996-11-21,33-278,CHI,@,DEN,W (+18),1,34:00,.594,.522,12.0,9.0,10.5,18.4,2.9,2.1,7.1,34.3,126,95,25.4
13,13,1996-11-23,33-280,CHI,@,UTA,L (-5),1,39:00,.590,.531,2.9,16.6,9.3,30.6,2.8,2.0,5.1,47.3,123,114,32.1
14,14,1996-11-25,33-282,CHI,@,LAC,W (+4),1,43:00,.639,.558,2.5,15.9,9.1,16.7,2.6,7.1,6.0,35.6,132,91,32.5
15,15,1996-11-29,33-286,CHI,@,DAL,W (+19),1,40:00,.702,.652,0.0,15.8,8.7,16.3,2.5,0.0,7.2,28.6,146,99,29.6
16,16,1996-11-30,33-287,CHI,@,SAS,W (+9),1,38:00,.470,.429,0.0,25.8,13.2,18.7,0.0,0.0,2.6,46.5,99,98,19.9
;
run;

data lebron_basic_raw;
  infile datalines dsd dlm=',';
  length Loc $1 Opp $3 Margin $8 PlusMinus $4;
  input Rk G Date :yymmdd10. Age $ Tm $ Loc $ Opp $ Margin $ GS MP $
        FG FGA FGperc ThreeP ThreePA ThreePperc FT FTA FTperc
        ORB DRB TRB AST STL BLK TOV PF PTS GmSc PlusMinus $;
  format Date yymmdd10.;
  datalines;
1,1,2011-12-25,26-360,MIA,@,DAL,W (+11),1,36:16,11,19,.579,0,0,.000,15,19,.789,3,7,10,6,2,2,3,3,37,34.1,+27
2,2,2011-12-27,26-362,MIA,,BOS,W (+8),1,36:00,9,14,.643,0,0,.000,8,9,.889,1,5,6,5,2,1,3,3,26,23.6,-7
3,3,2011-12-28,26-363,MIA,@,CHA,W (+1),1,38:49,13,23,.565,0,0,.000,9,9,1.000,0,6,6,7,3,2,2,0,35,33.2,+5
4,4,2011-12-30,27-000,MIA,@,MIN,W (+2),1,37:13,16,26,.615,0,1,.000,2,4,.500,1,7,8,10,4,1,4,2,34,31.1,+14
5,5,2012-01-01,27-002,MIA,,CHA,W (+39),1,28:02,6,10,.600,0,0,.000,4,6,.667,0,9,9,5,1,0,2,2,16,15.0,+24
6,6,2012-01-02,27-003,MIA,,ATL,L (-8),1,38:33,11,18,.611,0,0,.000,6,9,.667,2,5,7,6,0,0,4,1,28,21.3,-1
7,7,2012-01-04,27-005,MIA,,IND,W (+35),1,37:41,12,21,.571,0,0,.000,9,11,.818,2,6,8,13,2,0,2,2,33,33.8,+31
8,8,2012-01-07,27-008,MIA,@,NJN,W (+11),1,37:23,11,17,.647,0,1,.000,10,12,.833,0,7,7,9,2,1,8,2,32,26.0,+7
9,9,2012-01-10,27-011,MIA,@,GSW,L (-5),1,42:33,10,19,.526,0,2,.000,6,8,.750,1,10,11,7,2,0,5,1,26,21.1,-5
10,10,2012-01-11,27-012,MIA,@,LAC,L (-6),1,41:53,7,19,.368,0,1,.000,9,17,.529,2,11,13,7,2,0,6,5,23,12.9,-9
11,11,2012-01-13,27-014,MIA,@,DEN,L (-13),1,37:11,13,20,.650,3,5,.600,6,11,.545,1,4,5,6,2,1,4,0,35,29.0,-16
12,12,2012-01-17,27-018,MIA,,SAS,W (+22),1,34:53,12,21,.571,4,6,.667,5,9,.556,1,4,5,10,0,0,4,0,33,26.4,+19
13,13,2012-01-19,27-020,MIA,,LAL,W (+11),1,37:13,12,27,.444,2,3,.667,5,7,.714,3,5,8,8,4,3,3,4,31,26.8,0
14,14,2012-01-21,27-022,MIA,,PHI,W (+21),1,35:47,12,17,.706,0,0,.000,4,4,1.000,0,9,9,5,4,3,4,1,28,28.8,+9
15,15,2012-01-22,27-023,MIA,,MIL,L (-9),1,37:22,8,18,.444,0,1,.000,12,13,.923,4,9,13,5,1,0,3,2,28,24.4,-4
16,16,2012-01-24,27-025,MIA,,CLE,W (+7),1,37:48,8,21,.381,1,4,.250,1,4,.250,1,4,5,5,2,0,5,1,18,7.3,+9
;
run;

data lebron_adv_raw;
  infile datalines dsd dlm=',';
  length Loc $1 Opp $3 Margin $8;
  input Rk G Date :yymmdd10. Age $ Tm $ Loc $ Opp $ Margin $ GS MP $
        TSperc eFGperc ORBperc DRBperc TRBperc ASTperc STLperc BLKperc
        TOVperc USGperc ORtg DRtg GmSc;
  format Date yymmdd10.;
  datalines;
1,1,2011-12-25,26-360,MIA,@,DAL,W (+11),1,36:16,.676,.579,10.4,21.1,16.1,33.9,2.7,4.9,9.9,34.7,141,90,34.1
2,2,2011-12-27,26-362,MIA,,BOS,W (+8),1,36:00,.724,.643,4.4,18.5,12.1,22.2,2.6,2.5,14.3,25.3,134,106,23.6
3,3,2011-12-28,26-363,MIA,@,CHA,W (+1),1,38:49,.649,.565,0.0,18.5,8.9,43.4,4.0,3.9,6.9,35.7,126,95,33.2
4,4,2011-12-30,27-000,MIA,@,MIN,W (+2),1,37:13,.612,.615,2.8,20.1,11.3,50.8,5.0,2.4,12.6,35.9,114,91,31.1
5,5,2012-01-01,27-002,MIA,,CHA,W (+39),1,28:02,.633,.600,0.0,29.1,17.7,22.7,1.7,0.0,13.7,23.1,119,84,15.0
6,6,2012-01-02,27-003,MIA,,ATL,L (-8),1,38:33,.638,.611,6.4,15.2,10.9,36.8,0.0,0.0,15.4,31.9,116,115,21.3
7,7,2012-01-04,27-005,MIA,,IND,W (+35),1,37:41,.639,.571,7.5,17.4,13.1,62.0,2.6,0.0,7.2,33.7,140,85,33.8
8,8,2012-01-07,27-008,MIA,@,NJN,W (+11),1,37:23,.718,.647,0.0,17.0,10.2,48.4,2.7,2.6,26.4,35.8,113,91,26.0
9,9,2012-01-10,27-011,MIA,@,GSW,L (-5),1,42:33,.577,.526,2.6,24.0,13.7,32.8,2.3,0.0,18.2,27.5,108,100,21.1
10,10,2012-01-11,27-012,MIA,@,LAC,L (-6),1,41:53,.434,.368,5.3,29.6,17.3,38.3,2.6,0.0,18.5,36.1,85,92,12.9
11,11,2012-01-13,27-014,MIA,@,DEN,L (-13),1,37:11,.705,.725,3.0,15.2,8.4,36.5,2.7,2.4,13.9,33.6,129,120,29.0
12,12,2012-01-17,27-018,MIA,,SAS,W (+22),1,34:53,.661,.667,4.0,15.7,10.0,46.7,0.0,0.0,13.8,40.5,132,115,26.4
13,13,2012-01-19,27-020,MIA,,LAL,W (+11),1,37:13,.515,.481,9.4,15.7,12.6,45.8,6.1,6.3,9.1,41.1,118,90,26.8
14,14,2012-01-21,27-022,MIA,,PHI,W (+21),1,35:47,.746,.706,0.0,25.7,14.5,24.0,6.0,5.9,17.6,30.2,129,88,28.8
15,15,2012-01-22,27-023,MIA,,MIL,L (-9),1,37:22,.590,.444,13.2,25.7,19.9,43.6,1.4,0.0,11.2,33.2,125,97,24.4
16,16,2012-01-24,27-025,MIA,,CLE,W (+7),1,37:48,.395,.405,4.0,16.9,10.2,29.1,2.9,0.0,18.0,35.8,75,97,7.3
;
run;

*Horizontally merge Michael data;
data michael_merged;
	merge michael_basic_raw michael_adv_raw;
	by Date;
	Player = "Michael Jordan"; *add Player attribute;
	Result = scan(Margin,1); *seperate Margin into 2 variables;
	Margin = scan(Margin,2);
run;

* Horizontally merge Lebron data;
data lebron_merged;
	merge lebron_basic_raw lebron_adv_raw;
	by Date;
	Player = "Lebron James"; *add Player attribute;
	Result = scan(Margin,1); *seperate Margin into 2 variables;
	Margin = scan(Margin,2);
run;

* Vertically merge the Michael and Lebron data;
proc append base=michael_merged data=lebron_merged force;
run;

data michael_merged;
	set michael_merged;
	MarginNum = input(Margin, 8.0);
	if Result = 'L' then MarginNum = -1 * MarginNum;
run;

* build analytic dataset from raw datasets with the least number of columns and
minimal cleaning/transformation needed to address research questions in
corresponding data-analysis files;

data MJ_LJ_analytic_file;
	retain
		Player
		Date
		Result
		MarginNum
		MP
		FG
		FGA
		ThreeP
		ThreePA
		FT
		FTA
		TRB
		AST
		STL
		BLK
		TOV
		PF
		PTS
		USGperc
	;
	keep
		Player
		Date
		Result
		MarginNum
		MP
		FG
		FGA
		ThreeP
		ThreePA
		FT
		FTA
		TRB
		AST
		STL
		BLK
		TOV
		PF
		PTS
		USGperc
	;
	set michael_merged;
run;


* ### YM Question 1, data prep, Effective Field Goal Percentage ### ;

proc sort data=MJ_LJ_analytic_file; by player;

proc means data=MJ_LJ_analytic_file sum noprint;
	var FG FGA ThreeP;
	class Player;
	
	output out=FGP sum=SumFG SumFGA SumThreeP
run;

data FGP;
	set FGP;
	FGperc = ((SumFG+0.5*SumThreeP)/SumFGA)*100;
run;

title1
"Research Question 1: Which player has higher overall Effective Field Goal 
 percentage?"
;

title2
"Rationale: Shooting is a fundamental point of comparison for basketball players."

;

footnote1
"Effective Field Goal Percentage is a statistic that adjusts for the fact that  a
 3-point field goal is worth more than a 2-point field goal."
;

footnote2
"Lebron James is leading this statistic, however, more analysis should be done on
 overall Field Goal Percentage to make sure that he maintains overall lead in 
 Field Goals."
;

*
Note: 
Methodology: Effective Field Goal Percentage (EFG%) is calculated by the formula
(Field_Goals + 0.5*Three_Points)/Field_Goal_Attempts. This is a measure of 
offensive ratings.
;


proc print data = FGP;
	id player;
	var FGperc;
	where not(missing(Player));
run;

title;
footnote;
