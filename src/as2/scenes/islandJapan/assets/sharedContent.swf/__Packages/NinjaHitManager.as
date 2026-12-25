class NinjaHitManager
{
   static var HORIZONTAL = 1;
   static var VERTICAL = 2;
   static var DIVISIONS = 10;
   function NinjaHitManager(scene, hitChar)
   {
      if(scene.collisionOrientation == NinjaHitManager.VERTICAL)
      {
         this.orient = NinjaHitManager.VERTICAL;
      }
      else
      {
         this.orient = NinjaHitManager.HORIZONTAL;
      }
      NinjaHitObj.scene = scene;
      NinjaHitObj.char = this.char = hitChar;
      this.makeBoxes(scene);
      this.initNinjaHits(scene);
      this.mouseIsDown = false;
      this.loopClip = scene.createEmptyMovieClip("collisionClip", scene.getNextHighestDepth());
      this.loopClip.me = this;
   }
   function initNinjaHits(scene)
   {
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      for(var _loc5_ in scene)
      {
         _loc2_ = scene[_loc5_];
         if(_loc2_.ninjaHit == null)
         {
            continue;
         }
         else if(_loc2_.ninjaHit == "GrabHit")
         {
            _loc3_ = new GrabHitObj(_loc2_);
         }
         else if(_loc2_.ninjaHit == "GrappleHit")
         {
            _loc3_ = new GrappleHitObj(_loc2_);
         }
         else
         {
            continue;
         }
         if(this.orient == NinjaHitManager.HORIZONTAL)
         {
            this.addToBoxes(_loc3_, Math.floor((_loc2_._x - _loc2_._width / 2) / this.divSize), Math.floor((_loc2_._x + _loc2_._width / 2) / this.divSize));
         }
         else
         {
            this.addToBoxes(_loc3_, Math.floor((_loc2_._y - _loc2_._height / 2) / this.divSize), Math.floor((_loc2_._y + _loc2_._height / 2) / this.divSize));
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
      var _loc4_ = undefined;
      if(this.orient == NinjaHitManager.HORIZONTAL)
      {
         _loc4_ = this.boxes[Math.floor(this.char._x / this.divSize)];
      }
      else
      {
         _loc4_ = this.boxes[Math.floor(this.char._y / this.divSize)];
      }
      if(_loc4_ == null)
      {
         return;
      }
      var _loc3_ = undefined;
      for(var _loc2_ = _loc4_.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc3_ = _loc4_[_loc2_];
         if(_loc3_.hittable != true)
         {
         }
         else if(_loc3_.doHit(this.char, this.mouseIsDown) == true)
         {
         }
      }
   }
   function makeBoxes(scene)
   {
      this.boxes = new Array(NinjaHitManager.DIVISIONS);
      if(this.orient == NinjaHitManager.HORIZONTAL)
      {
         this.divSize = scene._width / NinjaHitManager.DIVISIONS;
         for(_loc2_ = 0; _loc2_ < NinjaHitManager.DIVISIONS; _loc2_++)
         {
            this.boxes[_loc2_] = [];
         }
      }
      else
      {
         this.divSize = scene._height / NinjaHitManager.DIVISIONS;
         for(_loc2_ = 0; _loc2_ < NinjaHitManager.DIVISIONS; _loc2_++)
         {
            this.boxes[_loc2_] = [];
         }
      }
   }
   function addHit(mc)
   {
      if(this.orient == NinjaHitManager.HORIZONTAL)
      {
         this.addToBoxes(mc, Math.floor((mc._x - mc._width / 2) / this.divSize), Math.floor((mc._x + mc._width / 2) / this.divSize));
      }
      else
      {
         this.addToBoxes(mc, Math.floor((mc._y - mc._height / 2) / this.divSize), Math.floor((mc._y + mc._height / 2) / this.divSize));
      }
   }
   function addToBoxes(mc, minBox, maxBox) /*: 6 5 4 3 */
   {
      if(minBox < 0)
      {
         minBox = 0;
      }
      if(maxBox >= NinjaHitManager.DIVISIONS)
      {
         maxBox = NinjaHitManager.DIVISIONS - 1;
      }
      for(var _loc2_ = minBox; _loc2_ <= maxBox; _loc2_++)
      {
         this.boxes[_loc2_].push(mc);
      }
   }
}
