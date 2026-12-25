class Collapsible extends VelocityModifier
{
   var MAX_USES;
   var dispatchEvent;
   var mElements;
   var ELEMENT_MASS = 1;
   var GROUND = 5500;
   var mFriction = 0.5;
   function Collapsible()
   {
      super(null,0,new flash.geom.Point(0,0));
      this.MAX_USES = 1;
      this.mElements = new GroupManager();
   }
   function addElement(element, group)
   {
      element.id = this.mElements.addElement(element,undefined,group);
      element.groupID = group;
   }
   function update()
   {
      super.update();
      var _loc5_ = this.mElements.getAllElements();
      var _loc3_;
      var _loc6_;
      var _loc4_ = 0;
      while(_loc4_ < _loc5_.length)
      {
         _loc3_ = _loc5_[_loc4_];
         if(!_loc3_.active)
         {
            if(_loc3_.checkHit(super.player.hit))
            {
               this.hitReaction(_loc3_);
               return undefined;
            }
         }
         else
         {
            _loc3_.update();
            _loc6_ = _loc3_.position;
            if(_loc6_.y > this.GROUND)
            {
               _loc3_.asset.removeMovieClip();
               this.mElements.removeElement(_loc3_.id,_loc3_.groupID);
            }
         }
         _loc4_ = _loc4_ + 1;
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
      super.addPoints(false,10000);
      var _loc7_ = this.mElements.getGroup(hitElement.groupID);
      var _loc3_;
      var _loc11_ = super.player.velocity;
      var _loc6_ = new flash.geom.Point(Math.abs(_loc11_.x),Math.abs(_loc11_.y));
      var _loc5_ = new flash.geom.Point();
      var _loc4_ = 0;
      while(_loc4_ < _loc7_.length)
      {
         _loc3_ = _loc7_[_loc4_];
         _loc3_.active = true;
         _loc5_ = _loc6_.clone();
         if(hitElement.asset._x > _loc3_.asset._x)
         {
            _loc5_.x = - _loc6_.x;
         }
         if(hitElement.asset._y > _loc3_.asset._y)
         {
            _loc5_.y = - _loc6_.y;
         }
         _loc3_.velocity = _loc5_;
         if(_loc3_.asset.item)
         {
            this.dispatchEvent({type:"CheckItem",item:_loc3_.asset.item});
         }
         _loc4_ = _loc4_ + 1;
      }
      super.player.velocity = new flash.geom.Point(_loc11_.x * this.mFriction,_loc11_.y * this.mFriction);
   }
   function hideTransition()
   {
   }
}
