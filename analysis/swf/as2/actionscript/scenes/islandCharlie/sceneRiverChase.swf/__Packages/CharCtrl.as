class CharCtrl
{
   var char;
   var curFloat;
   var curHit;
   var dispatchEvent;
   var maxY;
   function CharCtrl(p, ymax)
   {
      this.char = p;
      this.maxY = ymax;
      p.avatar.loadPart("item","wkcream");
      mx.events.EventDispatcher.initialize(this);
   }
   function doUpdate()
   {
      if(this.char.currentHit != this.curHit)
      {
         if(this.curHit != null)
         {
            this.curFloat.playerOff(this.char);
            this.curFloat = this.curHit = null;
         }
         if(this.char.currentHit != null)
         {
            this.curHit = this.char.currentHit;
            this.curFloat = this.curHit.myClip;
            this.curFloat.playerLand(this.char);
         }
      }
      else if(this.curHit != null && this.curHit.id == null)
      {
         this.char.platformOff();
         this.curFloat = this.curHit = null;
      }
      if(this.char._y >= this.maxY && this.char.currentHit == null && WhipPlatform.CurWhip == null)
      {
         this.char.mouseFollow = false;
         this.char.airControl = false;
         this.dispatchEvent({target:this,type:"playerSank"});
      }
   }
   function takeControl()
   {
      this.char.mouseFollow = false;
      this.char.airControl = false;
   }
   function stopChar()
   {
      this.char.enterSave = this.char.onEnterFrame;
      this.char.mouseFollow = false;
      this.char.airControl = false;
      delete this.char.onEnterFrame;
   }
   function startChar()
   {
      this.char.onEnterFrame = this.char.enterSave;
   }
   function getChar()
   {
      return this.char;
   }
}
