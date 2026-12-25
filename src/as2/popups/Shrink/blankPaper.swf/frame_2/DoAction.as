if(!_root.char.avatar.checkEvent("shrink_readBlankPaper"))
{
   secretMessage._visible = false;
}
else if(_root.FunBrain_so.data.ShrinkShowingSecretMessage)
{
   _root.FunBrain_so.data.ShrinkShowingSecretMessage = false;
   secretMessage._alpha = -10;
   secretMessage.onEnterFrame = function()
   {
      this._alpha += 0.5;
      if(this._alpha >= 100)
      {
         delete this.onEnterFrame;
      }
   };
}
