class game.character.Tray
{
   var _clip;
   var _container;
   var _follow;
   var _slotIcons;
   var _slotNumber;
   var _slotPositions;
   var _slots;
   var _target;
   var _period = 0;
   var _usedSlots = 0;
   var ASSET = "tray";
   function Tray(target, container)
   {
      this._target = target;
      this._container = container;
      this._slotPositions = new Array();
      this._slotIcons = new Array();
      this._slots = new Array();
      this.display();
   }
   function reset()
   {
      var _loc2_ = 0;
      while(_loc2_ < this._slotIcons.length)
      {
         this._slotIcons[_loc2_].removeMovieClip();
         _loc2_ = _loc2_ + 1;
      }
      this._slotPositions = new Array();
      this._slotIcons = new Array();
      this._slots = new Array();
   }
   function destroy()
   {
      this._clip.onEnterFrame = null;
      this._clip.onPress = null;
      this._slots = null;
      this._slotPositions = null;
      this._clip.removeMovieClip();
   }
   function display()
   {
      var _loc2_ = this._container.getNextHighestDepth();
      this._clip = this._container.attachMovie(this.ASSET,this.ASSET + _loc2_,_loc2_);
   }
   function set slotNumber(slotNumber)
   {
      this._slotNumber = slotNumber;
      this._slotPositions = new Array(slotNumber);
      this._slotIcons = new Array(slotNumber);
      this._slots = new Array(slotNumber);
      this._usedSlots = 0;
      var _loc2_ = 0;
      while(_loc2_ < slotNumber)
      {
         this._slots[_loc2_] = null;
         _loc2_ = _loc2_ + 1;
      }
      if(slotNumber == 4)
      {
         this._slotPositions[0] = new flash.geom.Point(-30,-20);
         this._slotPositions[1] = new flash.geom.Point(30,-20);
         this._slotPositions[2] = new flash.geom.Point(30,20);
         this._slotPositions[3] = new flash.geom.Point(-30,20);
      }
      else
      {
         this._slotPositions[0] = new flash.geom.Point(-30,-20);
         this._slotPositions[1] = new flash.geom.Point(30,-20);
         this._slotPositions[2] = new flash.geom.Point(30,20);
         this._slotPositions[3] = new flash.geom.Point(-30,20);
         this._slotPositions[4] = new flash.geom.Point(75,-20);
         this._slotPositions[5] = new flash.geom.Point(75,20);
      }
      this.clip.gotoAndStop("slots" + slotNumber);
   }
   function update()
   {
      this._follow.update();
   }
   function clickEvent()
   {
   }
   function addOrder(order)
   {
      var _loc6_;
      var _loc4_;
      var _loc3_;
      var _loc2_;
      if(this._usedSlots < this._slots.length)
      {
         _loc6_ = this._clip.getNextHighestDepth();
         this._usedSlots = this._usedSlots + 1;
         _loc2_ = 0;
         while(_loc2_ < this._slots.length)
         {
            if(this._slots[_loc2_] == null)
            {
               _loc4_ = this._slotPositions[_loc2_];
               this._slots[_loc2_] = order;
               _loc3_ = this._clip.attachMovie(order,order + _loc6_,_loc6_,{_x:_loc4_.x,_y:_loc4_.y});
               this._slotIcons[_loc2_] = _loc3_;
               _loc3_._xscale = _loc3_._yscale = 0;
               caurina.transitions.Tweener.addTween(_loc3_,{time:0.75,_xscale:100,_yscale:100,transition:"easeOutElastic"});
               return true;
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      return false;
   }
   function removeOrder(order)
   {
      var _loc2_ = utils.ArrayUtils.getIndex(order,this._slots);
      if(_loc2_ > -1)
      {
         this._slots[_loc2_] = null;
         caurina.transitions.Tweener.addTween(this._slotIcons[_loc2_],{time:0.5,_xscale:0,_yscale:0,transition:"linear",onComplete:Delegate.create(this,this.remove,this._slotIcons[_loc2_])});
         this._slotIcons[_loc2_].removeMovieClip();
         this._usedSlots = this._usedSlots - 1;
         return "ok";
      }
      if(this._usedSlots == 0)
      {
         return "empty";
      }
      return "wrong";
   }
   function throwAway()
   {
      var _loc2_ = 0;
      while(_loc2_ < this._slots.length)
      {
         if(this._slots[_loc2_] != game.character.OrderType.DIRTY && this._slots[_loc2_] != null)
         {
            this.removeOrder(this._slots[_loc2_]);
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
   function remove(clip)
   {
      clip.removeMovieClip();
      clip = null;
   }
   function get clip()
   {
      return this._clip;
   }
   function get roomForMore()
   {
      return this._usedSlots < this._slots.length;
   }
   function get totalDirty()
   {
      var _loc2_ = utils.ArrayUtils.findElements(["dirty"],this._slots,true);
      return _loc2_.length;
   }
}
