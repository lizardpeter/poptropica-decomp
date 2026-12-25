class BeamGame
{
   var beams;
   var btns;
   var clickFunc;
   var crane;
   var filters;
   var glowEffect;
   var rollOutFunc;
   var rollOverFunc;
   var scene;
   function BeamGame(sc)
   {
      this.scene = sc;
      this.crane = this.scene.crane;
      this.glowEffect = [new flash.filters.GlowFilter(16777215,100,12,12,6,2,false,false)];
      this.clickFunc = this.makeClick();
      this.rollOverFunc = this.makeRollOver();
      this.rollOutFunc = this.makeRollOut();
      this.initBeams();
      this.crane.init(this,this.scene.char1);
   }
   function beamDropped()
   {
      var _loc3_;
      var _loc2_ = this.btns.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.btns[_loc2_];
         if(_loc3_.myBeam != null)
         {
            _loc3_._visible = true;
         }
         else
         {
            _loc3_._visible = false;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function beamPicked()
   {
      var _loc3_;
      var _loc2_ = this.btns.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.btns[_loc2_];
         if(_loc3_.myBeam != null)
         {
            _loc3_._visible = false;
         }
         else
         {
            _loc3_._visible = true;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function initBeams()
   {
      var _loc3_ = 0;
      var _loc2_ = this.scene["beam" + _loc3_];
      var _loc4_;
      this.beams = [];
      this.btns = [];
      while(_loc2_ != null)
      {
         _loc2_.swapDepths(this.scene.getNextHighestDepth());
         this.findObjects(_loc2_);
         this.beams.push(_loc2_);
         _loc4_ = this.makeBtn("btn" + _loc3_,_loc2_._x,_loc2_._y,_loc2_);
         this.btns.push(_loc4_);
         _loc3_ = _loc3_ + 1;
         _loc2_ = this.scene["beam" + _loc3_];
      }
      _loc4_ = this.makeBtn("btn" + _loc3_,(this.scene.beam0._x + this.scene.beam1._x) / 2,this.scene.beam0._y,null);
      this.btns.push(_loc4_);
   }
   function findObjects(beam)
   {
      var _loc5_ = 0;
      var _loc3_ = this.scene["obj" + _loc5_];
      var _loc6_;
      var _loc2_;
      var _loc7_ = [];
      while(_loc3_ != null)
      {
         if(beam.hitTest(_loc3_) == false)
         {
            _loc5_ = _loc5_ + 1;
            _loc3_ = this.scene["obj" + _loc5_];
         }
         else
         {
            _loc3_.swapDepths(this.scene.getNextHighestDepth());
            _loc7_.push(_loc3_);
            _loc3_.dx = _loc3_._x - beam._x;
            _loc3_.dy = _loc3_._y - beam._y;
            _loc6_ = 0;
            _loc2_ = this.scene["plat" + _loc5_ + "_" + _loc6_];
            while(_loc2_ != null)
            {
               _loc2_.dx = _loc2_._x - beam._x;
               _loc2_.dy = _loc2_._y - beam._y;
               _loc2_._alpha = 0;
               _loc7_.push(_loc2_);
               _loc6_ = _loc6_ + 1;
               _loc2_ = this.scene["plat" + _loc5_ + "_" + _loc6_];
            }
            _loc5_ = _loc5_ + 1;
            _loc3_ = this.scene["obj" + _loc5_];
         }
      }
      _loc3_ = this.scene.lunchPail;
      if(beam.hitTest(_loc3_) == true)
      {
         _loc3_.swapDepths(this.scene.getNextHighestDepth());
         _loc7_.push(_loc3_);
         _loc3_.dx = _loc3_._x - beam._x;
         _loc3_.dy = _loc3_._y - beam._y;
      }
      beam.objs = _loc7_;
   }
   function doStart()
   {
      _root.navBar._visible = false;
      _root.btnPause._visible = false;
      if(this.crane.hasBeam() == true)
      {
         this.beamPicked();
      }
      else
      {
         this.beamDropped();
      }
      this.crane.doStart();
   }
   function doStop()
   {
      _root.navBar._visible = true;
      _root.btnPause._visible = true;
      this.crane.doStop();
      var _loc4_;
      var _loc3_ = this.btns.length - 1;
      while(_loc3_ >= 0)
      {
         _loc4_ = this.btns[_loc3_];
         _loc4_._visible = false;
         _loc3_ = _loc3_ - 1;
      }
   }
   function makeBtn(str, x, y, beam)
   {
      var _loc2_ = this.scene.attachMovie("Beam",str,this.scene.getNextHighestDepth());
      _loc2_._x = x;
      _loc2_._y = y;
      _loc2_._visible = false;
      _loc2_.alphaClip();
      _loc2_.id = null;
      _loc2_.myBeam = beam;
      _loc2_.onRelease = this.clickFunc;
      _loc2_.onRollOver = this.rollOverFunc;
      _loc2_.onRollOut = this.rollOutFunc;
      return _loc2_;
   }
   function makeRollOver()
   {
      var _loc4_ = function()
      {
         _root.useArrow();
         this.filters = arguments.callee.glow;
      };
      _loc4_.glow = this.glowEffect;
      return _loc4_;
   }
   function makeRollOut()
   {
      return function()
      {
         this.filters = [];
      };
   }
   function makeClick()
   {
      var _loc3_ = function()
      {
         arguments.callee.crane.clickBeam(this);
      };
      _loc3_.crane = this.crane;
      return _loc3_;
   }
}
