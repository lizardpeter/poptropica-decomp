class com.poptropica.models.vo.dailyPopVO.challenges.QuizeResultVO
{
   function QuizeResultVO(id, qscore, qresult, time) /*: 6 3 4 5 2 */
   {
      this._id = id;
      this._score = qscore;
      this._result = qresult;
      this._time = time;
   }
   function get id()
   {
      return this._id;
   }
   function get quizScore()
   {
      return this._score;
   }
   function get quizResult()
   {
      return this._result;
   }
   function get time()
   {
      return this._time;
   }
}
