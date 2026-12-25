class TrashCtrl
{
   var baseMask;
   var burning;
   var char;
   var cnt;
   var conveyerHit4;
   var dispatchEvent;
   var fan;
   var holes;
   var plats;
   var scene;
   var spawning;
   var timer;
   var trash;
   var trashCan;
   function TrashCtrl(sc, pList, can)
   {
      mx.events.EventDispatcher.initialize(this);
      this.scene = sc;
      this.cnt = 100;
      this.timer = 0;
      this.baseMask = sc.baseMask;
      this.conveyerHit4 = sc.conveyerHit4;
      this.char = sc.char;
      this.fan = sc.fan;
      this.trashCan = can;
      this.trashCan.radius = 0;
      this.trash = [];
      this.burning = [];
      this.holes = [sc.hole1,sc.hole2];
      this.plats = pList;
      this.initPlats(pList);
      this.scene.trashSource.ctrl = this;
      this.placeTrash(399,389);
      this.placeTrash(639,629);
   }
   function startSpawn()
   {
      this.spawning = true;
      this.timer = 1;
      this.scene.trashSource.play();
   }
   function stopSpawn()
   {
      this.spawning = false;
   }
   function doUpdate()
   {
      if(this.spawning && this.timer++ % 1501 == 0)
      {
         this.scene.trashSource.play();
      }
      var _loc2_;
      var _loc4_;
      var _loc5_ = this.trash.length - 1;
      var _loc3_;
      for(; _loc5_ >= 0; _loc5_ = _loc5_ - 1)
      {
         _loc2_ = this.trash[_loc5_];
         if(_loc2_.isGum == true)
         {
            if(this.fan.hittable == true && this.fan.testHit(_loc2_))
            {
               this.trash[_loc5_] = this.trash[this.trash.length - 1];
               this.trash.pop();
               continue;
            }
            if(this.testHoles(_loc2_) == true)
            {
               this.trash[_loc5_] = this.trash[this.trash.length - 1];
               this.trash.pop();
               continue;
            }
         }
         _loc2_.doUpdate();
         _loc4_ = _loc2_.curHit;
         if(_loc4_ != null)
         {
            if(_loc2_.testHit(_loc4_) != false)
            {
               if(_loc4_ == this.conveyerHit4 && _loc2_._x - _loc2_.radius > this.baseMask._x)
               {
                  this.incinerate(_loc2_);
               }
               continue;
            }
            this.objOff(_loc2_,_loc4_);
         }
         _loc3_ = this.plats.length - 1;
         while(_loc3_ >= 0)
         {
            _loc4_ = this.plats[_loc3_];
            if(_loc2_.testHit(_loc4_) == true)
            {
               break;
            }
            _loc3_ = _loc3_ - 1;
         }
      }
      if(this.trashCan != null && this.testHoles(this.trashCan))
      {
         this.trashCan.groundClip.speed = this.trashCan.speed = 0;
         this.trashCan = null;
      }
      this.doIncinerator();
   }
   function testHoles(mc)
   {
      var _loc2_ = this.holes.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.holes[_loc2_].testHit(mc) == true)
         {
            this.holes[_loc2_] = this.holes[this.holes.length - 1];
            this.holes.pop();
            return true;
         }
         _loc2_ = _loc2_ - 1;
      }
      return false;
   }
   function doIncinerator()
   {
      var _loc2_;
      var _loc3_ = this.burning.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.burning[_loc3_];
         if(_loc2_._x - _loc2_.radius > this.baseMask._x + this.baseMask._width)
         {
            this.destroy(_loc2_);
            this.burning[_loc3_] = this.burning[this.burning.length - 1];
            this.burning.pop();
         }
         else
         {
            _loc2_.doUpdate();
            _loc2_.testHit(_loc2_.curHit);
         }
         _loc3_ = _loc3_ - 1;
      }
   }
   function objOff(obj, hit)
   {
      if(hit.speed != null)
      {
         obj.vx += hit.speed;
      }
      obj.curHit = null;
   }
   function incinerate(clip)
   {
      var _loc4_;
      if(clip.isPlayer == true)
      {
         clip.vx = 0;
         this.dispatchEvent({target:clip,type:"onPlayerBurned"});
      }
      else
      {
         _loc4_ = this.baseMask.duplicateMovieClip(clip._name + "msk",this.scene.getNextHighestDepth());
         _loc4_._x = this.baseMask._x;
         _loc4_._y = this.baseMask._y;
         clip.setMask(_loc4_);
         clip.myMask = _loc4_;
      }
      var _loc2_ = this.trash.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.trash[_loc2_] == clip)
         {
            this.trash[_loc2_] = this.trash[this.trash.length - 1];
            this.trash.pop();
            break;
         }
         _loc2_ = _loc2_ - 1;
      }
      this.burning.push(clip);
   }
   function addObj(obj)
   {
      this.trash.push(obj);
   }
   function addTrash()
   {
      var _loc2_ = this.scene.attachMovie("Trash","trsh" + this.cnt,this.cnt++);
      _loc2_._x = this.scene.trashSource._x;
      _loc2_._y = this.scene.trashSource._y + 155;
      this.trash.push(_loc2_);
   }
   function placeTrash(x, y)
   {
      var _loc2_ = this.scene.attachMovie("Trash","trsh" + this.cnt,this.cnt++);
      _loc2_._x = x;
      _loc2_._y = y;
      this.trash.push(_loc2_);
   }
   function addGum()
   {
      var _loc2_ = this.scene.attachMovie("GumBall","gum" + this.cnt,this.cnt++);
      _loc2_._x = this.scene.gumSource._x;
      _loc2_._y = this.scene.gumSource._y;
      this.trash.push(_loc2_);
   }
   function initPlats(a)
   {
      var _loc2_;
      var _loc3_ = a.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = this.plats[_loc3_];
         _loc2_.tan = Math.tan(_loc2_._rotation * 3.141592653589793 / 180);
         _loc2_.cos = Math.cos(_loc2_._rotation * 3.141592653589793 / 180);
         _loc2_.radius = _loc2_._width / 2;
         _loc3_ = _loc3_ - 1;
      }
   }
   function removeObj(mc)
   {
      var _loc2_ = this.trash.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.trash[_loc2_] == mc)
         {
            this.trash[_loc2_] = this.trash[this.trash.length - 1];
            this.trash.pop();
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function destroy(mc)
   {
      mc.myMask.removeMovieClip();
      mc.removeMovieClip();
   }
}
