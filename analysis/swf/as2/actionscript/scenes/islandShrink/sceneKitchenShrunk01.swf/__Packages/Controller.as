class Controller extends MovieClip
{
   var char;
   var curTime;
   var grid;
   var onEnterFrame;
   var scene;
   function Controller()
   {
      super();
   }
   function init(curScene)
   {
      this.curTime = 0;
      Entity.CurScene = this.scene = curScene;
      Entity.Char = this.char = this.scene.char;
      Entity.Grid = this.grid = new ObjectGrid(10,this.scene._width);
      this.initObjects();
   }
   function initObjects()
   {
      var _loc2_;
      for(var _loc3_ in this.scene)
      {
         _loc2_ = this.scene[_loc3_];
         if(_loc2_ instanceof Entity)
         {
            this.grid.addToRange(_loc2_.getMinX(),_loc2_.getMaxX(),_loc2_);
            _loc2_.init();
         }
      }
   }
   function doEnable()
   {
      this.onEnterFrame = this.doUpdate;
   }
   function doDisable()
   {
      delete this.onEnterFrame;
   }
   function doUpdate()
   {
      this.curTime++;
      var _loc2_ = Entity.CurHit;
      if(_loc2_ != null)
      {
         _loc2_.hitTime = this.curTime;
         if(_loc2_.hittable == true && _loc2_.doHit(this.char) == false)
         {
            if(this.char.currentHit == _loc2_)
            {
               this.char.currentHit = null;
               this.char.ground = this.char.baseGround;
            }
            Entity.CurHit = null;
         }
      }
      var _loc7_ = this.grid.getCellNum(this.char._x - this.char._width / 2);
      var _loc6_ = this.grid.getCellNum(this.char._x + this.char._width / 2);
      var _loc4_;
      var _loc5_ = _loc7_;
      var _loc3_;
      while(_loc5_ <= _loc6_)
      {
         _loc4_ = this.grid.getObjects(_loc5_);
         _loc3_ = _loc4_.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = _loc4_[_loc3_];
            if(_loc2_.hittable == true && _loc2_.hitTime < this.curTime)
            {
               _loc2_.hitTime = this.curTime;
               _loc2_.doHit(this.char);
            }
            _loc3_ = _loc3_ - 1;
         }
         _loc5_ = _loc5_ + 1;
      }
   }
}
