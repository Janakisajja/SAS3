/* File with no headers */
/* Jenner bundle note: the runner uploads only this script's SAS text (no data
   files travel with it), so the CSV rows from shoes_no_header.csv in the source
   repo are inlined below via DATALINES/DSD in place of PROC IMPORT's file= read.
   getnames=no in the original meant PROC IMPORT auto-names columns VAR1-VAR7;
   the DATA step below reproduces that naming. The PROC PRINT step is unchanged. */
data work.shoes;
    infile datalines dsd dlm=',';
    length VAR1 $ 26 VAR2 $ 13 VAR3 $ 11 VAR5 $ 10 VAR6 $ 11 VAR7 $ 8;
    input VAR1 $ VAR2 $ VAR3 $ VAR4 VAR5 $ VAR6 $ VAR7 $;
    datalines;
Africa,Boot,Addis Ababa,12,"$29,761","$191,821",$769
Africa,Men's Casual,Addis Ababa,4,"$67,242","$118,036","$2,284"
Asia,Boot,Bangkok,1,"$1,996","$9,576",$80
Asia,Men's Dress,Bangkok,1,"$3,033","$20,831",$52
Canada,Boot,Calgary,8,"$17,720","$63,280",$472
Canada,Men's Dress,Calgary,1,"$12,775","$39,663",$353
Central America/Caribbean,Boot,Kingston,33,"$102,372","$393,376","$4,454"
Central America/Caribbean,Men's Casual,Kingston,28,"$576,112","$1,159,556","$20,005"
Eastern Europe,Boot,Budapest,22,"$74,102","$317,515","$3,341"
Eastern Europe,Men's Casual,Budapest,6,"$66,936","$87,655","$3,944"
Middle East,Boot,Al-Khobar,10,"$15,062","$44,658",$765
Middle East,Men's Casual,Al-Khobar,24,"$340,201","$616,745","$13,251"
Pacific,Boot,Auckland,12,"$20,141","$97,919",$962
Pacific,Men's Dress,Auckland,1,"$4,892",$538,$325
South America,Boot,Bogota,19,"$15,312","$35,805","$1,229"
South America,Men's Casual,Bogota,2,"$20,835","$43,155","$1,136"
United States,Boot,Chicago,16,"$82,483","$305,061","$3,735"
United States,Men's Casual,Chicago,26,"$408,978","$831,672","$17,907"
Western Europe,Boot,Copenhagen,2,"$1,663","$4,657",$129
Western Europe,Men's Casual,Copenhagen,1,"$38,492","$90,672",$767
;
run;

proc print data=work.shoes (obs=6) noobs;
run;
