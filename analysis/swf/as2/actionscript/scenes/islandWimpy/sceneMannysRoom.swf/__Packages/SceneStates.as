class SceneStates
{
   var LSO;
   var mScope;
   var mState;
   var mStateNames;
   var INIT = 0;
   var GAME_COMPLETE = 1;
   function SceneStates(scope)
   {
      this.mScope = scope;
      this.mStateNames = ["init","game complete"];
      this.LSO = SharedObject.getLocal("Char","/");
   }
   function update()
   {
      this.mState = this.INIT;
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
