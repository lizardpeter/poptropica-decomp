class SceneStates
{
   var LSO;
   var mScope;
   var mState;
   var mStateNames;
   var INIT = 0;
   var SCOOTER_STOLEN = 1;
   var GAME_COMPLETE = 2;
   function SceneStates(scope)
   {
      this.mScope = scope;
      this.mStateNames = ["init","scooter stolen","game complete"];
      this.LSO = SharedObject.getLocal("Char","/");
   }
   function update()
   {
      this.mState = this.INIT;
      if(this.mScope.checkEvent("wimpy_sawMannyOnScooter"))
      {
         this.mState = this.SCOOTER_STOLEN;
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
