class Donkey extends MovieClip
{
   var anim;
   var doneFunc;
   var npc;
   var npc_dx;
   var npc_dy;
   var onEnterFrame;
   var saddlePt;
   var scareFunc;
   function Donkey()
   {
      super();
      this.anim.gotoAndStop(1);
      this._visible = false;
   }
   function init(badguy)
   {
      this.npc = badguy;
      this.npc._xscale = - this.npc.charScale;
      this.npc.avatar.leg2._visible = false;
      this.npc.avatar.foot2._visible = false;
      var _loc2_ = this.anim.body;
      this.npc_dx = this.saddlePt._x - (this.anim._x + _loc2_._x);
      this.npc_dy = this.saddlePt._y - (this.anim._y + _loc2_._y);
   }
   function doStart()
   {
      this.anim.gotoAndPlay(1);
      this._visible = true;
      this.npc.action("twirlpistol");
      this.onEnterFrame = this.waitEnd;
   }
   function testHit(char)
   {
      if(Math.abs(char._x - this.npc._x) < 90)
      {
         if(Math.abs(this.npc._y - (char._y - 100)) < 80)
         {
            return true;
         }
      }
      return false;
   }
   function waitEnd()
   {
      this.npc._x = this._x + this.anim._x + this.anim.body._x + this.npc_dx;
      this.npc._y = this._y + this.anim._y + this.anim.body._y + this.npc_dy;
      if(this.anim._currentframe == this.anim._totalframes)
      {
         delete this.onEnterFrame;
         this.anim.gotoAndStop(1);
         this._visible = false;
         this.doneFunc();
      }
      else if(this.anim._currentframe == 12)
      {
         this.scareFunc();
      }
   }
}
