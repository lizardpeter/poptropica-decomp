model.onEnterFrame = function()
{
   if(this.charState != "action" && this.charState != "stand")
   {
      this.charState = "stand";
      this.avatar.gotoAndPlay("stand");
   }
};
