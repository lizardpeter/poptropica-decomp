class SunShield extends MovieClip
{
   var onEnterFrame;
   var vx;
   var xmax;
   var xmin;
   function SunShield()
   {
      super();
      this.xmin = this._x - this._width;
      this.xmax = this._x;
      this.vx = 0;
      _root.camera.scene.shieldCamPoint._x = this._x + this._width / 2;
      _root.camera.scene.shieldCamPoint._y = this._y;
   }
   function doUpdate()
   {
      this._x += this.vx;
      _root.camera.scene.shieldCamPoint._x = this._x + this._width / 2;
      if(this._x > this.xmax)
      {
         this._x = this.xmax;
         this.vx = 0;
         delete this.onEnterFrame;
         _root.camera.scene.panChar = _root.camera.scene.char;
      }
      else if(this._x < this.xmin)
      {
         this._x = this.xmin;
         this.vx = 0;
         delete this.onEnterFrame;
         _root.camera.scene.panChar = _root.camera.scene.char;
      }
      this._parent.updateShield();
   }
   function doMove()
   {
      _root.camera.scene.panChar = _root.camera.scene.shieldCamPoint;
      if(this.vx == 0)
      {
         if(this._x == this.xmin)
         {
            this.vx = 8;
         }
         else
         {
            this.vx = -8;
         }
      }
      else
      {
         this.vx = - this.vx;
      }
      this.onEnterFrame = this.doUpdate;
   }
}
