class CollisionManager
{
   static var HORIZONTAL = 1;
   static var VERTICAL = 2;
   static var DIVISIONS = 10;
   function CollisionManager(base)
   {
      if(base.collisionOrientation == CollisionManager.VERTICAL)
      {
         this.orient = CollisionManager.VERTICAL;
      }
      else
      {
         this.orient = CollisionManager.HORIZONTAL;
      }
      NinjaHit.scene = this.scene = base;
      this.makeBoxes();
      this.initScene();
      this.mouseIsDown = false;
      this.loopClip = this.scene.createEmptyMovieClip("collisionClip", this.scene.getNextHighestDepth());
      this.loopClip.me = this;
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
      if(this.orient == CollisionManager.HORIZONTAL)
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
   function makeBoxes()
   {
      this.boxes = new Array(CollisionManager.DIVISIONS);
      if(this.orient == CollisionManager.HORIZONTAL)
      {
         this.divSize = this.scene._width / CollisionManager.DIVISIONS;
         for(_loc2_ = 0; _loc2_ < CollisionManager.DIVISIONS; _loc2_++)
         {
            this.boxes[_loc2_] = [];
         }
      }
      else
      {
         this.divSize = this.scene._height / CollisionManager.DIVISIONS;
         for(_loc2_ = 0; _loc2_ < CollisionManager.DIVISIONS; _loc2_++)
         {
            this.boxes[_loc2_] = [];
         }
      }
   }
   function initScene()
   {
      var _loc2_ = undefined;
      for(var _loc3_ in this.scene)
      {
         _loc2_ = this.scene[_loc3_];
         if(typeof _loc2_ != "movieclip")
         {
            continue;
         }
         if(_loc2_ instanceof NinjaHit)
         {
            if(this.orient == CollisionManager.HORIZONTAL)
            {
               this.addToBoxes(_loc2_, Math.floor((_loc2_._x - _loc2_._width / 2) / this.divSize), Math.floor((_loc2_._x + _loc2_._width / 2) / this.divSize));
            }
            else
            {
               this.addToBoxes(_loc2_, Math.floor((_loc2_._y - _loc2_._height / 2) / this.divSize), Math.floor((_loc2_._y + _loc2_._height / 2) / this.divSize));
            }
         }
      }
   }
   function addHit(mc)
   {
      if(this.orient == CollisionManager.HORIZONTAL)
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
      if(maxBox >= CollisionManager.DIVISIONS)
      {
         maxBox = CollisionManager.DIVISIONS - 1;
      }
      for(var _loc2_ = minBox; _loc2_ <= maxBox; _loc2_++)
      {
         this.boxes[_loc2_].push(mc);
      }
   }
}
