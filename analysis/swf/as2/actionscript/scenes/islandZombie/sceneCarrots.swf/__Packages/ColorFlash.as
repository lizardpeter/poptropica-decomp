class ColorFlash
{
   var ct;
   var flasher;
   var t;
   function ColorFlash(flashClip)
   {
      this.flasher = flashClip;
      this.t = 0;
      this.ct = new flash.geom.ColorTransform(0,0,0,0,0,0,0,0);
      this.flasher.beginFill(0,100);
      this.flasher.lineTo(700,0);
      this.flasher.lineTo(700,540);
      this.flasher.lineTo(0,540);
      this.flasher.endFill();
      this.flasher._visible = false;
   }
   function doFlash()
   {
      if(this.t > 1.5707963267948966)
      {
         this.t = 3.141592653589793 - this.t;
      }
      this.flasher._visible = true;
      if(this.flasher.onEnterFrame == null)
      {
         this.flasher.onEnterFrame = mx.utils.Delegate.create(this,this.update);
      }
   }
   function update()
   {
      this.t += 0.14;
      if(this.t >= 3.141592653589793)
      {
         delete this.flasher.onEnterFrame;
         this.ct.redOffset = 0;
         this.ct.alphaOffset = 0;
         this.flasher.transform.colorTransform = this.ct;
         this.flasher._visible = false;
         return undefined;
      }
      this.flasher._x = - _root.camera._x - 40;
      this.flasher._y = - _root.camera._y - 40;
      var _loc3_ = Math.sin(this.t);
      this.ct.alphaOffset = 60 * _loc3_;
      this.ct.redOffset = 250 * _loc3_;
      this.flasher.transform.colorTransform = this.ct;
   }
}
