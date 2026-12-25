class quiz.Expert
{
   static var knowledge;
   static var ATHLETE = "athlete";
   static var STARLET = "starlet";
   static var PROFESSOR = "professor";
   function Expert()
   {
   }
   static function init()
   {
      knowledge = new Array();
      knowledge[ATHLETE] = new Array();
      knowledge[ATHLETE].push(quiz.Category.SPORTS);
      knowledge[STARLET] = new Array();
      knowledge[STARLET].push(quiz.Category.BAD_GUYS);
      knowledge[STARLET].push(quiz.Category.LANDMARKS);
      knowledge[STARLET].push(quiz.Category.POPTROPICA);
      knowledge[STARLET].push(quiz.Category.SONG_TITLE);
      knowledge[STARLET].push(quiz.Category.WHERE_DID_I_SEE_THEM);
      knowledge[STARLET].push(quiz.Category.TRENDS);
      knowledge[PROFESSOR] = new Array();
      knowledge[PROFESSOR].push(quiz.Category.ANCIENT_CIVILIZATIONS);
      knowledge[PROFESSOR].push(quiz.Category.ART);
      knowledge[PROFESSOR].push(quiz.Category.GEOGRAPHY);
      knowledge[PROFESSOR].push(quiz.Category.HOMOPHONES);
      knowledge[PROFESSOR].push(quiz.Category.INVENTORS);
      knowledge[PROFESSOR].push(quiz.Category.UNITED_STATES);
      knowledge[PROFESSOR].push(quiz.Category.WORD_MEANINGS);
   }
}
