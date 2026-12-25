class quiz.Expert
{
   static var ATHLETE = "athlete";
   static var STARLET = "starlet";
   static var PROFESSOR = "professor";
   function Expert()
   {
   }
   static function init()
   {
      quiz.Expert.knowledge = new Array();
      quiz.Expert.knowledge[quiz.Expert.ATHLETE] = new Array();
      quiz.Expert.knowledge[quiz.Expert.ATHLETE].push(quiz.Category.SPORTS);
      quiz.Expert.knowledge[quiz.Expert.STARLET] = new Array();
      quiz.Expert.knowledge[quiz.Expert.STARLET].push(quiz.Category.BAD_GUYS);
      quiz.Expert.knowledge[quiz.Expert.STARLET].push(quiz.Category.LANDMARKS);
      quiz.Expert.knowledge[quiz.Expert.STARLET].push(quiz.Category.POPTROPICA);
      quiz.Expert.knowledge[quiz.Expert.STARLET].push(quiz.Category.SONG_TITLE);
      quiz.Expert.knowledge[quiz.Expert.STARLET].push(quiz.Category.WHERE_DID_I_SEE_THEM);
      quiz.Expert.knowledge[quiz.Expert.STARLET].push(quiz.Category.TRENDS);
      quiz.Expert.knowledge[quiz.Expert.PROFESSOR] = new Array();
      quiz.Expert.knowledge[quiz.Expert.PROFESSOR].push(quiz.Category.ANCIENT_CIVILIZATIONS);
      quiz.Expert.knowledge[quiz.Expert.PROFESSOR].push(quiz.Category.ART);
      quiz.Expert.knowledge[quiz.Expert.PROFESSOR].push(quiz.Category.GEOGRAPHY);
      quiz.Expert.knowledge[quiz.Expert.PROFESSOR].push(quiz.Category.HOMOPHONES);
      quiz.Expert.knowledge[quiz.Expert.PROFESSOR].push(quiz.Category.INVENTORS);
      quiz.Expert.knowledge[quiz.Expert.PROFESSOR].push(quiz.Category.UNITED_STATES);
      quiz.Expert.knowledge[quiz.Expert.PROFESSOR].push(quiz.Category.WORD_MEANINGS);
   }
}
