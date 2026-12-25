class com.poptropica.models.vo.dailyPopVO.HighscoreVO
{
   function HighscoreVO(pHighscore, pName, pLook) /*: 5 3 4 2 */
   {
      this._highscore = pHighscore;
      this._name = pName;
      this._look = pLook;
   }
   function get highscore()
   {
      return this._highscore;
   }
   function get name()
   {
      return this._name;
   }
   function get look()
   {
      return this._look;
   }
}
