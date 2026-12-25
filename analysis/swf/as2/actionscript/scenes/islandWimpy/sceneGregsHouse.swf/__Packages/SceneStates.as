class SceneStates
{
   var LSO;
   var mScope;
   var mState;
   var mStateNames;
   var INIT = 0;
   var EXIT_FROM_WINDOW = 1;
   var GREG_PLAY_GAME = 2;
   var BEAT_GAME = 3;
   var LAUNDRY_OPEN = 4;
   var GARAGE_OPEN = 5;
   var GREG_PLAY_GAME2 = 6;
   var GREG_OUTSIDE = 7;
   var GAME_COMPLETE = 8;
   function SceneStates(scope)
   {
      this.mScope = scope;
      this.mStateNames = ["init","exit from window","greg play game","beat game","garage open","greg play game2","greg outside","game complete"];
      this.LSO = SharedObject.getLocal("Char","/");
   }
   function update()
   {
      this.mState = this.INIT;
      if(this.mScope.char.avatar.checkEvent("wimpy_exitedMannysWindow"))
      {
         this.mState = this.EXIT_FROM_WINDOW;
      }
      if(this.mScope.char.avatar.checkItem(this.mScope.gameGuideNum))
      {
         this.mState = this.GREG_PLAY_GAME;
      }
      if(this.mScope.char.avatar.checkEvent("wimpy_beatTwistedWizard"))
      {
         this.mState = this.BEAT_GAME;
      }
      if(this.mScope.char.avatar.checkEvent("wimpy_openLaundryRoom"))
      {
         this.mState = this.LAUNDRY_OPEN;
      }
      if(this.mScope.char.avatar.checkEvent("wimpy_openedGarage"))
      {
         this.mState = this.GARAGE_OPEN;
      }
      if(this.mScope.char.avatar.checkEvent("wimpy_fixedWipers"))
      {
         this.mState = this.GREG_PLAY_GAME2;
      }
      if(this.mScope.char.avatar.checkEvent("wimpy_gregStoppedGame"))
      {
         this.mState = this.GREG_OUTSIDE;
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
