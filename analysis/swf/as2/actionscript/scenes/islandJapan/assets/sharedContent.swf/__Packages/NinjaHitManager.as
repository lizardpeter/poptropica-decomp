class NinjaHitManager
{
   var boxes;
   var char;
   var divSize;
   var loopClip;
   var me;
   var mouseIsDown;
   var orient;
   static var HORIZONTAL = 1;
   static var VERTICAL = 2;
   static var DIVISIONS = 10;
   function NinjaHitManager(scene, hitChar)
   {
      if(scene.collisionOrientation == VERTICAL)
      {
         this.orient = VERTICAL;
      }
      else
      {
         this.orient = HORIZONTAL;
      }
      NinjaHitObj.scene = scene;
      NinjaHitObj.char = this.char = hitChar;
      this.makeBoxes(scene);
      this.initNinjaHits(scene);
      this.mouseIsDown = false;
      this.loopClip = scene.createEmptyMovieClip("collisionClip",scene.getNextHighestDepth());
      this.loopClip.me = this;
   }
   function initNinjaHits(scene)
   {
      var _loc2_;
      var _loc3_;
      for(var _loc5_ in scene)
      {
         _loc2_ = scene[_loc5_];
         if(_loc2_.ninjaHit != null)
         {
            if(_loc2_.ninjaHit == "GrabHit")
            {
               _loc3_ = new GrabHitObj(_loc2_);
            }
            else
            {
               if(_loc2_.ninjaHit != "GrappleHit")
               {
                  continue;
               }
               _loc3_ = new GrappleHitObj(_loc2_);
            }
            if(this.orient == HORIZONTAL)
            {
               this.addToBoxes(_loc3_,Math.floor((_loc2_._x - _loc2_._width / 2) / this.divSize),Math.floor((_loc2_._x + _loc2_._width / 2) / this.divSize));
            }
            else
            {
               this.addToBoxes(_loc3_,Math.floor((_loc2_._y - _loc2_._height / 2) / this.divSize),Math.floor((_loc2_._y + _loc2_._height / 2) / this.divSize));
            }
         }
      }
   }
   function setChar(c)
   {
      this.char = c;
      NinjaHit.char = c;
   }
   function doStart()
   {
      Mouse.addListener(this);
      this.loopClip.onEnterFrame = this.loopFrame;
   }
   function doStop()
   {
      Mouse.removeListener(this);
      delete this.loopClip.onEnterFrame;
   }
   function onMouseUp()
   {
      this.mouseIsDown = false;
   }
   function onMouseDown()
   {
      this.mouseIsDown = true;
   }
   function loopFrame()
   {
      this.me.doUpdate();
   }
   function doUpdate()
   {
      var _loc4_;
      if(this.orient == HORIZONTAL)
      {
         _loc4_ = this.boxes[Math.floor(this.char._x / this.divSize)];
      }
      else
      {
         _loc4_ = this.boxes[Math.floor(this.char._y / this.divSize)];
      }
      if(_loc4_ == null)
      {
         return undefined;
      }
      var _loc3_;
      var _loc2_ = _loc4_.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.hittable == true)
         {
            if(_loc3_.doHit(this.char,this.mouseIsDown) == true)
            {
            }
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function makeBoxes(scene)
   {
      this.boxes = new Array(DIVISIONS);
      var _loc2_;
      if(this.orient == HORIZONTAL)
      {
         this.divSize = scene._width / DIVISIONS;
         _loc2_ = 0;
         while(_loc2_ < DIVISIONS)
         {
            this.boxes[_loc2_] = [];
            _loc2_ = _loc2_ + 1;
         }
      }
      else
      {
         this.divSize = scene._height / DIVISIONS;
         _loc2_ = 0;
         while(_loc2_ < DIVISIONS)
         {
            this.boxes[_loc2_] = [];
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function addHit(mc)
   {
      if(this.orient == HORIZONTAL)
      {
         this.addToBoxes(mc,Math.floor((mc._x - mc._width / 2) / this.divSize),Math.floor((mc._x + mc._width / 2) / this.divSize));
      }
      else
      {
         this.addToBoxes(mc,Math.floor((mc._y - mc._height / 2) / this.divSize),Math.floor((mc._y + mc._height / 2) / this.divSize));
      }
   }
   function addToBoxes(mc, minBox, maxBox)
   {
      if(minBox < 0)
      {
         minBox = 0;
      }
      if(maxBox >= DIVISIONS)
      {
         maxBox = DIVISIONS - 1;
      }
      var _loc2_ = minBox;
      while(_loc2_ <= maxBox)
      {
         this.boxes[_loc2_].push(mc);
         _loc2_ = _loc2_ + 1;
      }
   }
}
