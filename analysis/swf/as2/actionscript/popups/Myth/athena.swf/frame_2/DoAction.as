athena.avatar.gotoAndStop(1304);
athena.electrify(16777215);
athena.avatar.head.mouth.gotoAndStop("talk");
scroll.fldInfo.autoSize = "center";
scroll.fldInfo.text = _root.athenaText;
scroll.fldInfo._y += (168 - scroll.fldInfo._height) / 2;
t = 0;
by = athena._y;
scroll._xscale = 10;
athena.onEnterFrame = function()
{
   t += 0.1;
   athena._y = by + 6 * Math.sin(t);
   if(athena._alpha < 100)
   {
      athena._alpha += 2;
   }
   if(t > 15)
   {
      this.avatar.head.mouth.gotoAndStop(this.avatar.mouthFrame);
   }
};
scroll.onEnterFrame = function()
{
   if(this._xscale < 100)
   {
      this._xscale += (101 - this._xscale) / 4;
   }
   else
   {
      delete this.onEnterFrame;
      this._xscale = 100;
   }
};
