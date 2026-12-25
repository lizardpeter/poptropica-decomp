class Collapsible extends VelocityModifier
{
   var ELEMENT_MASS = 1;
   var GROUND = 5500;
   var mFriction = 0.5;
   function Collapsible()
   {
      super(null, 0, new flash.geom.Point(0, 0));
      this.MAX_USES = 1;
      this.mElements = new GroupManager();
   }
   function addElement(element, group)
   {
      element.__set__id(this.mElements.addElement(element, undefined, group));
      element.__set__groupID(group);
   }
   function update()
   {
      super.update();
      var _loc5_ = this.mElements.getAllElements();
      var _loc3_ = undefined;
      var _loc6_ = undefined;
      for(var _loc4_ = 0; _loc4_ < _loc5_.length; _loc4_++)
      {
         _loc3_ = _loc5_[_loc4_];
         if(!_loc3_.__get__active())
         {
            if(_loc3_.checkHit(super.__get__player().__get__hit()))
            {
               this.hitReaction(_loc3_);
               return;
            }
         }
         else
         {
            _loc3_.update();
            _loc6_ = _loc3_.position;
            if(_loc6_.y > this.GROUND)
            {
               _loc3_.__get__asset().removeMovieClip();
               this.mElements.removeElement(_loc3_.__get__id(), _loc3_.__get__groupID());
            }
         }
      }
   }
   function set friction(friction)
   {
      this.mFriction = friction;
   }
   function get friction()
   {
      return this.mFriction;
   }
   function hitReaction(hitElement)
   {
      super.addPoints(false, 10000);
      var _loc7_ = this.mElements.getGroup(hitElement.__get__groupID());
      var _loc3_ = undefined;
      var _loc11_ = super.__get__player().__get__velocity();
      var _loc6_ = new flash.geom.Point(Math.abs(_loc11_.x), Math.abs(_loc11_.y));
      var _loc5_ = new flash.geom.Point();
      for(var _loc4_ = 0; _loc4_ < _loc7_.length; _loc4_++)
      {
         _loc3_ = _loc7_[_loc4_];
         _loc3_.__set__active(true);
         _loc5_ = _loc6_.clone();
         if(hitElement.__get__asset()._x > _loc3_.__get__asset()._x)
         {
            _loc5_.x = -_loc6_.x;
         }
         if(hitElement.__get__asset()._y > _loc3_.__get__asset()._y)
         {
            _loc5_.y = -_loc6_.y;
         }
         _loc3_.__set__velocity(_loc5_);
         if(_loc3_.__get__asset().item)
         {
            this.dispatchEvent({type: "CheckItem", item: _loc3_.__get__asset().item});
         }
      }
      super.__get__player().__set__velocity(new flash.geom.Point(_loc11_.x * this.mFriction, _loc11_.y * this.mFriction));
   }
   function hideTransition()
   {
   }
}
