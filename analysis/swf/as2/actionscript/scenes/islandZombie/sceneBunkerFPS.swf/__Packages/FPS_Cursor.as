class FPS_Cursor extends MovieClip
{
   var createFunc;
   var focus;
   var onMouseDown;
   var onMouseUp;
   var timer;
   var view;
   var V_MAX = 26;
   var fireRate = 5;
   var firing = false;
   function FPS_Cursor()
   {
      super();
   }
   function setCreateFunc(f)
   {
      this.createFunc = f;
   }
   function setHitFunc(f)
   {
      FPS_Bullet.HitFunc = f;
   }
   function init(v)
   {
      this.view = v;
      this.focus = v.getFocus();
   }
   function doUpdate()
   {
      this._x = this._parent._xmouse;
      this._y = this._parent._ymouse;
      if(this.firing && ++this.timer == this.fireRate)
      {
         this.doFire();
         this.timer = 0;
      }
   }
   function enableFire()
   {
      this.onMouseDown = this.startFire;
      this.onMouseUp = this.endFire;
   }
   function disableFire()
   {
      delete this.onMouseDown;
      this.firing = false;
   }
   function startFire()
   {
      this.firing = true;
      this.doFire();
      this.timer = 0;
   }
   function endFire()
   {
      this.firing = false;
   }
   function doFire()
   {
      var _loc3_ = this.createFunc(this._x,this._y);
      var _loc2_ = this.view.getCameraY(_loc3_._y);
      var _loc4_ = Math.sqrt(this.focus * this.focus + _loc2_ * _loc2_);
      var _loc5_ = new FPS_Bullet(_loc3_,_loc3_._x,this.view.camToWorldY(_loc2_,0),-10,this.V_MAX * _loc2_ / _loc4_,(- this.V_MAX) * this.focus / _loc4_);
      this.view.display(_loc5_);
      FPS_World.Inst.addObject(_loc5_);
   }
}
