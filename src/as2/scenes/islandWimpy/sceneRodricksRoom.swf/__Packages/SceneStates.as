class SceneStates
{
   var INIT = 0;
   var GAME_COMPLETE = 1;
   function SceneStates(scope)
   {
      this.mScope = scope;
      this.mStateNames = ["init", "game complete"];
      this.LSO = SharedObject.getLocal("Char", "/");
   }
   function update()
   {
      this.mState = this.INIT;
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
