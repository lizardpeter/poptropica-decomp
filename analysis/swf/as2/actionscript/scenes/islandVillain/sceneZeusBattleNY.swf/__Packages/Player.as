class Player extends CloudChar
{
   var _x;
   var _y;
   var control;
   var midY;
   var myChar;
   var onEnterFrame;
   var onMouseDown;
   var scene;
   var vx;
   var vy;
   var zeus;
   function Player()
   {
      super();
   }
   function init(s, z, pMgr)
   {
      super.init(s,pMgr);
      this.zeus = z;
      this.myChar.avatar.loadPart("item","poseidon");
      this.myChar._x = this.myChar._y = 0;
   }
   function doStart()
   {
      delete this.myChar.avatar.item.active_obj.action;
      this.enable();
      this.onEnterFrame = this.doUpdate;
   }
   function doClick()
   {
      this.myChar.action("throw");
      this.scene.makeBolt(this._x + this.myChar._x,this._y + this.myChar._y + this.midY,this.scene._xmouse - this._x,this.scene._ymouse - (this._y + this.midY));
   }
   function doHit()
   {
      this.myChar.hurting = true;
      this.myChar.avatar.gotoAndPlay("hurt");
   }
   function doUpdate()
   {
      var _loc4_;
      var _loc3_;
      if(this.control == true)
      {
         this.doMouse();
      }
      this.vx *= 0.9;
      this.vy *= 0.9;
      this._x += this.vx;
      this._y += this.vy;
      super.doUpdate();
   }
   function doMouse()
   {
      var _loc2_ = this.scene._xmouse - this._x;
      var _loc3_ = this.scene._ymouse - (this._y + this.midY);
      this.vx += _loc2_ / 100;
      this.vy += _loc3_ / 100;
      if(_loc2_ > 0)
      {
         this.myChar._xscale = - this.myChar.charScale;
      }
      else
      {
         this.myChar._xscale = this.myChar.charScale;
      }
   }
   function enableShots()
   {
      this.onMouseDown = this.doClick;
   }
   function disableShots()
   {
      delete this.onMouseDown;
   }
   function enable()
   {
      this.control = true;
      this.onMouseDown = this.doClick;
   }
   function disable()
   {
      this.control = false;
      delete this.onMouseDown;
   }
}
