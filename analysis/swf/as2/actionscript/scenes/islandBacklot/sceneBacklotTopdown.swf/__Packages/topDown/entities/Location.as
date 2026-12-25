class topDown.entities.Location extends topDown.entities.Entity
{
   var charX;
   var charY;
   var inst;
   var sceneFile;
   var visible;
   var x;
   var y;
   function Location(hitClip, scFile, scStr, cx, cy)
   {
      super(hitClip._x,hitClip._y,topDown.entities.Entity.RAD_PER_DEG * hitClip._rotation,hitClip.getGeometry());
      this.sceneFile = scFile;
      this.charX = cx;
      this.charY = cy;
      this.x = hitClip._x;
      this.y = hitClip._y;
      this.inst = hitClip;
      hitClip._alpha = 0;
      hitClip.angle = 360;
      hitClip.labelText = scStr;
      hitClip._visible = this.visible = true;
      hitClip.onRelease = this.makeClick();
      hitClip.onRollOver = _root.exitClickRollOver;
   }
   function makeClick()
   {
      var _loc3_ = function()
      {
         arguments.callee.scene.clickLocation(arguments.callee.loc);
      };
      _loc3_.loc = this;
      _loc3_.scene = topDown.entities.Entity.Scene;
      return _loc3_;
   }
   function doDisable()
   {
      this.inst._visible = false;
      delete this.inst.onRelease;
      delete this.inst.onRollOver;
   }
   function getSceneFile()
   {
      return this.sceneFile;
   }
   function arrived()
   {
   }
}
