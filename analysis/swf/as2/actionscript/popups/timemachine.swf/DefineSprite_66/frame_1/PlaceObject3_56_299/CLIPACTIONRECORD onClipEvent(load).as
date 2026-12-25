onClipEvent(load){
   desc = ["Present",2636,2642];
   curDate = new Date();
   futureYear = curDate.getFullYear() + 50;
   curYear = futureYear.toString();
   yearNum1 = curYear.charAt(2);
   yearNum2 = curYear.charAt(3);
   digits = "2,0," + yearNum1 + "," + yearNum2 + ",A,D";
}
