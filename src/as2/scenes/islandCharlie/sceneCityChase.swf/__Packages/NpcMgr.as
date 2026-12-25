class NpcMgr
{
   var charlieSpeed = 12;
   function NpcMgr(sc)
   {
      this.scene = sc;
      this.goalX = sc.rightLimit - 320;
      mx.events.EventDispatcher.initialize(this);
      this.inactive = [];
   }
   function makeNpcs(count)
   {
      this.npcs = new Array(count);
      var _loc4_ = undefined;
      var _loc5_ = undefined;
      for(var _loc3_ = 0; _loc3_ < count; _loc3_++)
      {
         _loc4_ = this.scene.attachMovie("_char", "char" + (_loc3_ + 1), this.scene.getNextHighestDepth());
         _loc4_._x = -500 - _loc3_ * 100;
         _loc4_._y = this.scene.baseGround;
         _loc5_ = new ChaseNpc(_loc4_);
         this.npcs[_loc3_] = _loc5_;
      }
      _loc4_ = this.scene.attachMovie("_char", "char" + (count + 1), this.scene.getNextHighestDepth());
      _loc4_._x = -60;
      _loc4_._y = this.scene.baseGround;
      this.charlie = new ChaseNpc(_loc4_);
      _root.loadSceneChars(count + 1);
   }
   function initNpcs()
   {
      for(var _loc2_ = this.npcs.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.npcs[_loc2_].init();
      }
      this.charlie.init(true);
      this.charCtrl = new CharCtrl(this.scene.char, this.charlie.getChar());
   }
   function setCharHits(a)
   {
      this.charCtrl.setHits(a);
   }
   function setNpcDepths(depthMgr)
   {
      var _loc3_ = this.scene.baseGround;
      for(var _loc2_ = this.npcs.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.npcs[_loc2_].getChar().swapDepths(depthMgr.getYDepth(_loc3_));
      }
      this.charlie.getChar().swapDepths(depthMgr.getYDepth(_loc3_));
      this.charCtrl.getChar().swapDepths(depthMgr.getYDepth(_loc3_));
   }
   function doStart()
   {
      for(var _loc2_ = this.npcs.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.npcs[_loc2_].doStart();
         this.npcs[_loc2_].chase();
      }
      this.charlie.doStart();
      this.charlie.flee(this.goalX);
      this.charCtrl.doStart();
      this.doUpdate = this.update;
   }
   function update() /*: 9 */
   {
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      var _loc6_ = undefined;
      for(var _loc4_ = this.npcs.length - 1; _loc4_ >= 0; _loc4_--)
      {
         _loc3_ = this.npcs[_loc4_];
         _loc5_ = _loc3_.curState;
         if(_loc5_ == ChaseNpc.CHASE)
         {
            _loc6_ = this.charlie.__get___x() - _loc3_.__get___x();
            if(_loc6_ < 40 && Math.abs(_loc3_.__get___y() - this.charlie.__get___y()) < 20)
            {
               this.hitCharlie(_loc3_);
            }
            else
            {
               _loc6_ = (_loc6_ + 40) / 2400;
               if(_loc6_ > 1)
               {
                  _loc6_ = 1;
               }
               _loc3_.setRunSpeed((1 + _loc6_) * this.charlieSpeed);
            }
         }
         else if(_loc5_ == ChaseNpc.TRIPPED)
         {
            _loc3_.doTripped();
         }
         else if(_loc5_ == ChaseNpc.SLOWED)
         {
            _loc3_.doSlowed();
         }
         else if(_loc3_.curState == ChaseNpc.DAZED)
         {
            if(_loc3_.__get___x() + 50 < -_root.camera._x)
            {
               _loc3_.chase();
            }
         }
      }
      this.charCtrl.doUpdate();
      _loc6_ = this.goalX - this.charlie.getChar()._x;
      if(Math.abs(_loc6_) < 20)
      {
         this.dispatchEvent({target: this, type: "charlieWon"});
         this.doWin();
      }
      else if(_loc6_ < 1500)
      {
         this.charlieSpeed = 6;
      }
   }
   function doWin()
   {
      this.doUpdate = this.winLoop;
      for(var _loc2_ = this.npcs.length - 1; _loc2_ >= 0; _loc2_--)
      {
         this.npcs[_loc2_].doGrief();
      }
      this.charCtrl.doWin();
   }
   function winLoop()
   {
      this.charCtrl.doUpdate();
   }
   function getNpcs()
   {
      return this.npcs;
   }
   function hitCharlie(npc) /*: 8 6 */
   {
      var _loc4_ = this.charlie.getChar();
      npc.attack(_loc4_);
      if(this.charlie.curState != ChaseNpc.DAZED)
      {
         this.charlie.doDizzy();
      }
      var _loc3_ = undefined;
      for(var _loc2_ = this.npcs.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc3_ = this.npcs[_loc2_];
         if(_loc3_ == npc)
         {
         }
         else
         {
            _loc3_.follow(_loc4_);
         }
      }
      this.charCtrl.doLose();
      this.dispatchEvent({target: this, type: "gotCharlie", npc: npc});
   }
   function getCharlie()
   {
      return this.charlie;
   }
}
