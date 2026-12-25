bubble1.onEnterFrame = shrink;
jenny.mouth.gotoAndStop(1);
bubble2.fld.text = "What? Uh... I mean... yes!\nSave the school! That\'s been\nmy plan all along! *blush*";
bubble2.onEnterFrame = grow;
nate.mouth.gotoAndStop("talk");
nate.blush.onEnterFrame = function()
{
   if(this._alpha < 100)
   {
      this._alpha += 1;
   }
};
