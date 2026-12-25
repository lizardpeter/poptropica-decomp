function switchTV()
{
   _root.char._xscale = _root.char.charScale;
   commercial._visible = !commercial._visible;
   if(!ad._visible)
   {
      news._visible = false;
      ad._alpha = -200;
      ad._visible = true;
      ad.wait = 0;
      ad.onEnterFrame = function()
      {
         this.wait++;
         if(this.wait > 300)
         {
            this._alpha -= 10;
            if(this._alpha < 0)
            {
               delete this.onEnterFrame;
            }
         }
         else if(this._alpha < 100)
         {
            this._alpha += 5;
         }
         if(this.wait == 80)
         {
            _root.manualSay(_root.char, "It says to send\napplications to:\n123 Star Avenue,\nHollywood");
            _root.avatar.completeEvent("rtv_sawAddress");
         }
      };
   }
   else
   {
      news._visible = true;
      ad._visible = false;
      delete ad.onEnterFrame;
   }
}
commercial._visible = false;
ad._visible = false;
this.onRollOver = _root.useArrow;
targetClip = _parent[this._name + "Target"];
news = _parent[this._name + "News"];
this.onRelease = function()
{
   _root.char.clickClipTarget(targetClip);
};
targetClip.targetFunction = switchTV;
