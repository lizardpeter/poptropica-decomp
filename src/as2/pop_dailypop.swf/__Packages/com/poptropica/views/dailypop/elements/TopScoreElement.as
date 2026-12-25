class com.poptropica.views.dailypop.elements.TopScoreElement
{
   function TopScoreElement()
   {
   }
   function setTopScoreMC(pTarger)
   {
      this._top_score_mc = pTarger;
   }
   function setTopScoreVO(pTopScoreVO, pPeriod, pOnTopScoreElementIneted) /*: 5 3 4 2 */
   {
      this._topScoreVO = pTopScoreVO;
      this._onTopScoreElementIneted = pOnTopScoreElementIneted;
      <MovieClip>(this._top_score_mc.mcPeriod).gotoAndStop("_" + pPeriod);
      <TextField>(this._top_score_mc.tfName).text = this._topScoreVO.name;
      <TextField>(this._top_score_mc.tfScore).text = String(this._topScoreVO.__get__highscore());
      this._avatar_mc = this._top_score_mc.mcAvatar;
      this._swfLoader = new com.poptropica.util.loaders.SwfLoader();
      this._swfLoader.addEventListener(com.poptropica.events.LoaderEvent.LOAD_INIT, com.poptropica.util.EventDelegate.create(this, this.onAvatarLoaded));
      this._swfLoader.load("char.swf", this._avatar_mc);
   }
   function onAvatarLoaded()
   {
      this._top_score_mc.onEnterFrame = com.poptropica.util.EventDelegate.create(this, this.initAvatar);
   }
   function initAvatar()
   {
      if(this._avatar_mc.loadingFinished)
      {
         delete this._top_score_mc.onEnterFrame;
         this._avatar_mc.avatar.setLook(this._topScoreVO.__get__look());
         this._avatar_mc.avatar.setParts();
         this._avatar_mc.avatar.removeActiveSpecialAbilities();
         delete this._avatar_mc.onPress;
         this._avatar_mc.avatar._x = 45;
         this._avatar_mc.avatar._y = 77;
         this._onTopScoreElementIneted();
      }
   }
}
