class topDown.TopDownScene extends MovieClip
{
   var char;
   var engine;
   var entities;
   var hits;
   var mainView;
   var panner;
   var sizeGuide;
   function TopDownScene()
   {
      super();
      _root.loadSceneChars(0);
   }
   function init()
   {
      _root.navBar._visible = false;
      this.sizeGuide._visible = false;
      this.mainView.init(this.sizeGuide._width,this.sizeGuide._height);
      var _loc3_ = this.mainView.getBg();
      _loc3_.onRollOver = mx.utils.Delegate.create(this,this.bgRollOver);
      this.panner = new topDown.Panner(this.mainView,this.sizeGuide._width,this.sizeGuide._height);
      topDown.BitmapRegistry.Init();
      topDown.entities.Entity.Scene = this;
      topDown.entities.Entity.View = this.mainView;
      this.initHits();
      this.initEntities();
      topDown.entities.Entity.Ctrl = this.engine = new topDown.Engine(this,this.mainView,this.panner,this.hits,this.entities);
   }
   function initEntities()
   {
      var _loc4_ = this.mainView.getMidView();
      var _loc2_;
      this.entities = [];
      var _loc3_;
      for(var _loc5_ in _loc4_)
      {
         _loc2_ = _loc4_[_loc5_];
         if(typeof _loc2_ == "movieclip")
         {
            _loc3_ = _loc2_.createEntity();
            if(_loc3_ != null)
            {
               this.entities.push(_loc3_);
               if(_loc3_.getClip() != _loc2_)
               {
                  _loc2_.swapDepths(_loc4_.getNextHighestDepth());
                  _loc2_.removeMovieClip();
               }
            }
            else
            {
               _loc2_.swapDepths(this.mainView.getXYDepth(_loc2_._x,_loc2_._y));
            }
         }
      }
   }
   function initHits()
   {
      var _loc3_ = this.mainView.getHitView();
      var _loc2_;
      this.hits = [];
      var _loc4_;
      for(var _loc5_ in _loc3_)
      {
         _loc2_ = _loc3_[_loc5_];
         if(typeof _loc2_ == "movieclip")
         {
            _loc4_ = _loc2_.getGeometry();
            this.hits.push(_loc4_);
            _loc2_.swapDepths(_loc3_.getNextHighestDepth());
            _loc2_.removeMovieClip();
         }
      }
   }
   function init2()
   {
      this.sizeGuide.swapDepths(this.getNextHighestDepth());
      this.sizeGuide.removeMovieClip();
      this.killEnterFrames();
   }
   function startEngine()
   {
      this.engine.doStart();
   }
   function killEnterFrames()
   {
      delete this.char.onEnterFrame;
      var _loc3_ = this.char.avatar;
      delete _loc3_.foot1.onEnterFrame;
      delete _loc3_.foot2.onEnterFrame;
      delete _loc3_.hand1.onEnterFrame;
      delete _loc3_.hand2.onEnterFrame;
      delete _loc3_.head.onEnterFrame;
      _root.camera._x = _root.camera._y = 0;
      delete _root.pan;
      _root.camera.onEnterFrame = null;
   }
   function bgRollOver()
   {
      _root.pointer.gotoAndStop("arrow");
   }
   function initChars()
   {
      this.char.createBackPlayer();
      this.char.avatar.nextFrame();
      this.char._visible = false;
      _root.nextFrame();
   }
}
