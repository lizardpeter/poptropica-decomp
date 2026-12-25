class SceneStates
{
   var LSO;
   var mScope;
   var mState;
   var mStateNames;
   var INIT = 0;
   var EXIT_FROM_WINDOW = 1;
   var HIT_BY_BIGWHEEL = 2;
   var BEAT_GAME = 3;
   var GOT_MEMBERSHIP_CARD = 4;
   var GARAGE_OPEN = 5;
   var FREGLEY_REVEALED = 6;
   var SHOW_SNOWPLOW = 7;
   var SNOWPLOW_SHOWN = 8;
   var SHOW_GANG = 9;
   var FINALE = 10;
   var GAME_COMPLETE = 11;
   function SceneStates(scope)
   {
      this.mScope = scope;
      this.mStateNames = ["init","exit from window","hit by bigwheel","beat twisted","got membership card","garage open","fregley revealed","show snowplow","snowplow shown","show gang","sled ride complete","game complete"];
      this.LSO = SharedObject.getLocal("Char","/");
   }
   function update()
   {
      this.mState = this.INIT;
      if(this.mScope.char.avatar.checkEvent("wimpy_exitedMannysWindow"))
      {
         this.mState = this.EXIT_FROM_WINDOW;
      }
      if(this.mScope.char.avatar.checkEvent("wimpy_sawMannyOnBigWheel"))
      {
         this.mState = this.HIT_BY_BIGWHEEL;
      }
      if(this.mScope.char.avatar.checkEvent("wimpy_beatTwistedWizard"))
      {
         this.mState = this.BEAT_GAME;
      }
      if(this.mScope.char.avatar.checkItem(this.mScope.joshieCardNum))
      {
         this.mState = this.GOT_MEMBERSHIP_CARD;
      }
      if(this.mScope.char.avatar.checkEvent("wimpy_openedGarage"))
      {
         this.mState = this.GARAGE_OPEN;
      }
      if(this.mScope.char.avatar.checkItem(this.mScope.bingoTrollNum))
      {
         this.mState = this.FREGLEY_REVEALED;
      }
      if(this.mScope.char.avatar.checkEvent("wimpy_gregStoppedGame"))
      {
         this.mState = this.SHOW_SNOWPLOW;
      }
      if(this.mScope.char.avatar.checkEvent("wimpy_plowedLaundromat"))
      {
         this.mState = this.SNOWPLOW_SHOWN;
      }
      if(this.mScope.char.avatar.checkEvent("wimpy_gotManny"))
      {
         this.mState = this.SHOW_GANG;
      }
      if(this.mScope.char.avatar.checkEvent("wimpy_wonSled"))
      {
         this.mState = this.FINALE;
      }
      if(this.mScope.char.avatar.checkItem(this.mScope.medallionNum))
      {
         this.mState = this.GAME_COMPLETE;
      }
      trace("SceneStates :: Current scene state : " + this.mStateNames[this.mState]);
   }
   function get state()
   {
      return this.mState;
   }
   function set state(state)
   {
      this.mState = state;
   }
}
