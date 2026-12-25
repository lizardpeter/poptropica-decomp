class RiverCtrl extends MovieClip
{
   var char;
   var charCtrl;
   var clipMgr;
   var depthMgr;
   var flotsam;
   var ldr;
   var onEnterFrame;
   var panMgr;
   var riverBg;
   var riverFg;
   var rocks;
   var scene;
   var scroller;
   var waitTime;
   var whipCan;
   var whipOverlay;
   static var MaxScrolls = 6;
   function RiverCtrl()
   {
      super();
   }
   function preInit(sc)
   {
      this.scene = sc;
      this.char = this.scene.char;
      this.panMgr = new PanMgr(sc);
      this.depthMgr = new DepthMgr(sc);
      this.scroller = this.scene.bg;
      this.scroller.init(this.panMgr);
      this.clipMgr = new ClipMgr(sc,this.char,this.panMgr,this.depthMgr);
   }
   function init()
   {
      this.loadWhipCream();
      this.initRiver();
      this.initChar();
      this.clipMgr.init(this.riverFg._y);
      this.clipMgr.addEventListener("reachedEnd",mx.utils.Delegate.create(this,this.reachedEnd));
      this.flotsam = this.scene.flotsam;
      this.flotsam.init(this.panMgr);
      this.flotsam.swapDepths(this.depthMgr.getForeDepth());
   }
   function doStart()
   {
      delete _root.pan;
      _root.camera.onEnterFrame = null;
      this.scroller.doStart();
      this.onEnterFrame = this.doUpdate;
      this.whipOverlay._visible = true;
   }
   function doUpdate()
   {
      this.clipMgr.doUpdate();
      this.charCtrl.doUpdate();
      this.panMgr.doUpdate();
      this.flotsam.doUpdate();
      if(this.rocks != null && this.rocks._x < this.panMgr.viewMax)
      {
         this.riverFg._x = this.riverBg._x = this.rocks._x - this.riverBg._width + 30;
      }
      else
      {
         this.riverFg._x = this.riverBg._x = this.panMgr.viewMin - 20;
      }
   }
   function disableWhip()
   {
      if(this.char._x < this.scene.endClip._x)
      {
         return undefined;
      }
      delete this.scene.endClip.onEnterFrame;
      var _loc2_ = this.whipOverlay.getBtn();
      _loc2_._alpha = 60;
      delete _loc2_.onRelease;
      delete _loc2_.onRollOver;
   }
   function toggleCream()
   {
      if(this.whipCan.active == false)
      {
         this.charCtrl.stopChar();
         delete this.onEnterFrame;
         this.whipOverlay.doEnable();
         this.whipCan.doEnable();
         this.riverFg.doStop();
         this.riverBg.doStop();
      }
      else
      {
         this.whipCan.doDisable();
         this.whipOverlay.doDisable();
         this.clipMgr.addCreams(this.whipCan.getPlats());
         this.charCtrl.startChar();
         this.onEnterFrame = this.doUpdate;
         this.riverFg.doStart();
         this.riverBg.doStart();
      }
   }
   function playerSank()
   {
      this.whipOverlay._visible = false;
      var _loc4_ = this.scene.createEmptyMovieClip("splash",this.depthMgr.getForeDepth());
      var _loc5_ = new Splash(_loc4_,this.char._x,this.char._y);
      this.charCtrl.removeEventListener("playerSank",arguments.caller);
      this.char.Ctrl.takeControl();
      _root.takeClick._visible = true;
      this.waitTime = 60;
      this.onEnterFrame = this.waitEnd;
   }
   function waitEnd()
   {
      if(this.waitTime-- > 0)
      {
         return undefined;
      }
      this.scene.doRetry = mx.utils.Delegate.create(this,this.doRetry);
      this.scene.doQuit = mx.utils.Delegate.create(this,this.doQuit);
      _root.popup("Charlie/loseScreen.swf",false,false,true);
      delete this.onEnterFrame;
   }
   function doRetry()
   {
      this.char.loadScene("RiverChase",99,390);
   }
   function doQuit()
   {
      this.char.loadScene("ChocolateRoom");
   }
   function charOnEndClip()
   {
      delete this.scene.endClip.playerLand;
      _root.takeClick._visible = true;
      this.charCtrl.takeControl();
      this.scene.winScene.doStart();
   }
   function reachedEnd()
   {
      var _loc5_ = this.scroller.attachMovie("EndBack","endScroll",this.scroller.getNextHighestDepth());
      this.scroller.addBg(_loc5_,true);
      this.scroller.removeEventListener("bgScrolled",arguments.caller);
      var _loc3_ = this.scroller.getBack(1);
      this.scene.rightLimit = _loc3_._x + _loc3_._width;
      this.clipMgr.makeEndAt(_loc3_._x + 1574);
      var _loc4_ = this.scene.endClip;
      this.clipMgr.removeEventListener("reachedEnd",arguments.caller);
      var _loc0_;
      var _loc6_ = this.scene.winScene = new WinScene(this.scene,this.char,this.scene.char1,this.depthMgr);
      _loc4_.onEnterFrame = mx.utils.Delegate.create(this,this.disableWhip);
      _loc4_.playerLand = mx.utils.Delegate.create(this,this.charOnEndClip);
      this.clipMgr.makeRocksAt(_loc3_._x + 2413);
      this.rocks = this.scene.rocks;
      this.rocks.wf.init();
      this.rocks.wf.setSpawnPt(this.riverBg.getLastPt());
      this.rocks.wf._y = this.riverBg._y - this.rocks._y;
   }
   function bgScrolled(bgClip)
   {
      if(--MaxScrolls > 0)
      {
         return undefined;
      }
      var _loc3_ = this.scroller.attachMovie("EndBack","endScroll",this.scroller.getNextHighestDepth());
      this.scroller.addBg(_loc3_);
      this.scroller.removeEventListener("bgScrolled",arguments.caller);
      var _loc4_ = bgClip._x + bgClip._width;
   }
   function makeBitmap(mc)
   {
      var _loc3_ = new flash.display.BitmapData(mc._width,mc._height,false,0);
      _loc3_.draw(mc);
      var _loc4_ = mc._name;
      mc._name += "tmp0";
      var _loc2_ = mc._parent.createEmptyMovieClip(_loc4_,mc._parent.getNextHighestDepth());
      _loc2_._x = mc._x;
      _loc2_._y = mc._y;
      _loc2_.attachBitmap(_loc3_,1,null,true);
      _loc2_.swapDepths(mc);
      mc.removeMovieClip();
   }
   function loadWhipCream()
   {
      this.whipOverlay = _root.createEmptyMovieClip("whipCream",_root.getNextHighestDepth());
      this.whipOverlay._x = 0;
      this.whipOverlay._y = 0;
      var _loc0_;
      var _loc3_ = this.ldr = new MovieClipLoader();
      _loc3_.addListener(this);
      _loc3_.loadClip("scenes/islandCharlie/assets/whipCream.swf",this.whipOverlay);
   }
   function onLoadError(mc, errCode, httpStatus)
   {
      _root.trc("creamy error: " + errCode + ", " + httpStatus);
   }
   function onLoadInit(mc)
   {
      this.whipOverlay._visible = false;
      var _loc3_ = this.whipOverlay.getBtn();
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onRelease = mx.utils.Delegate.create(this,this.toggleCream);
      this.ldr.removeListener(this);
      delete this.ldr;
      this.whipCan = new WhipCan(this.scene,this.depthMgr,_loc3_);
   }
   function initChar()
   {
      var _loc2_ = this.scene.char1;
      this.char.swapDepths(this.depthMgr.getHighDepth());
      _loc2_.swapDepths(this.depthMgr.getHighDepth());
      _loc2_._x = -100;
      _loc2_._visible = false;
      this.charCtrl = new CharCtrl(this.char,this.riverFg._y);
      this.charCtrl.addEventListener("playerSank",mx.utils.Delegate.create(this,this.playerSank));
   }
   function initRiver()
   {
      this.riverBg = this.scene.riverBg;
      this.riverBg.init(0,730,9530952,9530952,10,100,100,4);
      this.riverFg = this.scene.riverFg;
      this.riverFg.init(0,730,9530952,9530952,8,100,100,2);
      this.riverFg.addTide(0.05,null,0.19634954084936207);
      this.riverFg.swapDepths(this.depthMgr.getForeDepth());
   }
}
