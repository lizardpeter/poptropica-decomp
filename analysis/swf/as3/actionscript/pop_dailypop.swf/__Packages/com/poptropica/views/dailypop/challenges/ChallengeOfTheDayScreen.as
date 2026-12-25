class com.poptropica.views.dailypop.challenges.ChallengeOfTheDayScreen
{
   var _btn_qo;
   var _chQuizTitle;
   var _mc_challenge;
   var _mc_title;
   var _tf_title;
   function ChallengeOfTheDayScreen()
   {
      mx.events.EventDispatcher.initialize(this);
   }
   function dispatchEvent(pEvent)
   {
   }
   function addEventListener(pEventType, pHandler)
   {
   }
   function removeEventListener(pEventType, pHandler)
   {
   }
   function setChallengeMC(pChallengeMC)
   {
      this._mc_challenge = pChallengeMC;
      this._btn_qo = this._mc_challenge.mcGoBtn;
      this._mc_title = this._mc_challenge.mcTitle;
      this._tf_title = this._mc_title.tfText;
      this.activate();
   }
   function clear()
   {
      for(var _loc2_ in this)
      {
         if(typeof this[_loc2_] == "movieclip")
         {
            MovieClip(this[_loc2_]).removeMovieClip();
         }
         else
         {
            delete this[_loc2_];
         }
      }
   }
   function hide()
   {
      this._mc_challenge._visible = false;
      this.deActivate();
   }
   function show()
   {
      this.activate();
      this._mc_challenge._visible = true;
      com.poptropica.controllers.PopController.getInstance().track(com.poptropica.models.PopModel.getInstance().getCampaignName(),com.poptropica.events.trackEvents.DailypopEvent.EVENT_NAME,com.poptropica.events.trackEvents.DailypopEvent.CHALLENGES_OF_DAY_VIEWED);
   }
   function activate()
   {
      this._btn_qo.onRelease = com.poptropica.util.EventDelegate.create(this,this.onGoClick);
   }
   function deActivate()
   {
      delete this._btn_qo.onRelease;
   }
   function onGoClick()
   {
      var _loc2_ = new com.poptropica.views.dailypop.challenges.events.ChallengesEvent(com.poptropica.views.dailypop.challenges.events.ChallengesEvent.CHALLENGES_GO);
      this.dispatchEvent(_loc2_);
      this.hide();
   }
   function get chQuizTitle()
   {
      return this._chQuizTitle;
   }
   function set chQuizTitle(value)
   {
      this._chQuizTitle = value;
      this._tf_title.text = this._chQuizTitle;
   }
}
