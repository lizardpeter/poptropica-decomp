class WhipCan
{
   var active;
   var btnCream;
   var curPlat;
   var depthMgr;
   var plats;
   var scene;
   function WhipCan(sc, dMgr, creamBtn)
   {
      this.btnCream = creamBtn;
      this.scene = sc;
      this.depthMgr = dMgr;
      this.active = false;
      this.plats = [];
   }
   function init(sc, dMgr)
   {
      this.scene = sc;
      this.depthMgr = dMgr;
      this.plats = [];
   }
   function onMouseDown()
   {
      var _loc3_ = new flash.geom.Point(_root._xmouse,_root._ymouse);
      _root.localToGlobal(_loc3_);
      if(this.btnCream.hitTest(_loc3_.x,_loc3_.y))
      {
         this.curPlat = null;
         return undefined;
      }
      var _loc4_ = this.depthMgr.getForeDepth();
      this.curPlat = this.scene.attachMovie("WhipPlatform","whp" + _loc4_,_loc4_);
      this.curPlat._x = this.scene._xmouse;
      this.curPlat._y = this.scene._ymouse;
      this.curPlat.beginCreate();
   }
   function onMouseUp()
   {
      if(this.curPlat != null)
      {
         this.curPlat.endCreate();
         this.plats.push(this.curPlat);
         this.btnCream.onRelease();
      }
   }
   function getPlats()
   {
      return this.plats;
   }
   function doEnable()
   {
      this.active = true;
      _root.pointer._visible = false;
      this.plats.length = 0;
      this.curPlat = null;
      Mouse.addListener(this);
   }
   function doDisable()
   {
      this.active = false;
      _root.pointer._visible = true;
      Mouse.removeListener(this);
   }
}
