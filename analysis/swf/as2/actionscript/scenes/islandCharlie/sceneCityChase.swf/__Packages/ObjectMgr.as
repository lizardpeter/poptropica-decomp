class ObjectMgr
{
   var char;
   var npcs;
   var objGen;
   var objects;
   var scene;
   function ObjectMgr(sc, sceneNpcs, depthMgr)
   {
      this.scene = sc;
      this.char = sc.char;
      this.objects = [];
      this.objGen = new ObjectCreator(depthMgr);
      this.npcs = sceneNpcs;
      Obstacle.ObjMgr = this;
   }
   function doUpdate()
   {
      var _loc5_;
      var _loc4_;
      var _loc8_;
      var _loc6_;
      var _loc7_ = this.objects.length - 1;
      var _loc3_;
      while(_loc7_ >= 0)
      {
         _loc5_ = this.objects[_loc7_];
         if(_loc5_._x < - _root.camera._x - 600)
         {
            this.killObject(_loc7_);
         }
         else if(_loc5_.maxHits > 0)
         {
            _loc3_ = this.npcs.length - 1;
            while(_loc3_ >= 0)
            {
               _loc4_ = this.npcs[_loc3_];
               if(_loc4_.curState == ChaseNpc.CHASE)
               {
                  _loc8_ = _loc4_.getChar();
                  _loc6_ = _loc5_.testHit(_loc8_);
                  if(_loc6_ != 0)
                  {
                     _loc5_.maxHits = _loc5_.maxHits - 1;
                     _loc4_.doHit(_loc6_);
                  }
               }
               _loc3_ = _loc3_ - 1;
            }
         }
         _loc7_ = _loc7_ - 1;
      }
   }
   function killObject(i)
   {
      var _loc2_ = this.objects[i];
      this.objects[i] = this.objects[this.objects.length - 1];
      this.objects.length -= 1;
      _loc2_.removeMovieClip();
   }
   function objClick()
   {
      var _loc3_ = arguments.caller.obj;
      if(Math.abs(this.char._x - _loc3_._x) > 80 + _loc3_._width / 2)
      {
         return undefined;
      }
      if(Math.abs(this.char._y - _loc3_._y) > _loc3_._height)
      {
         return undefined;
      }
      _loc3_.doHit();
   }
   function procObjects(bg)
   {
      var _loc5_ = this.objGen.genObjs(this.scene,bg);
      var _loc3_;
      var _loc4_;
      var _loc2_ = _loc5_.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = _loc5_[_loc2_];
         _loc4_ = mx.utils.Delegate.create(this,this.objClick);
         _loc4_.obj = _loc3_;
         _loc3_.onPress = _loc4_;
         _loc2_ = _loc2_ - 1;
      }
      this.objects = this.objects.concat(_loc5_);
   }
   function addObject(obj)
   {
      this.objects.push(obj);
   }
}
