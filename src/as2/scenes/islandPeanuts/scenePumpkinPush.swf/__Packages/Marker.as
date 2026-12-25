class Marker extends Entity
{
   function Marker()
   {
      super();
   }
   function init()
   {
      this._visible = false;
   }
   function doHit(p)
   {
      if(this._visible == true)
      {
         return;
      }
      this._alpha = 16;
      this._visible = true;
      this.onEnterFrame = this.fadeIn;
      _root.camera.scene.doSave(this);
      return null;
   }
   function fadeIn()
   {
      this._alpha += 2;
      if(this._alpha >= 100)
      {
         delete this.onEnterFrame;
      }
   }
}
