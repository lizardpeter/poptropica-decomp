class Sky
{
   static var MAX_CLOUDS = 7;
   function Sky()
   {
   }
   static function init(scope)
   {
      Sky.mScope = scope;
      Sky.mGroup = new GroupManager();
      mx.events.EventDispatcher.initialize(IslandManager);
   }
   static function update(cameraPosition)
   {
      var _loc5_ = Sky.mGroup.getAllElements();
      var _loc8_ = 900;
      var _loc7_ = 700;
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      var _loc4_ = MapCamera.getPlaneOffset(Sky.mScope);
      for(var _loc1_ = 0; _loc1_ < _loc5_.length; _loc1_++)
      {
         _loc2_ = _loc5_[_loc1_];
         _loc3_ = _loc2_.getMapPosition();
         if(Math.abs(cameraPosition.x + _loc4_.x - _loc3_.x) > _loc8_ || Math.abs(cameraPosition.y + _loc4_.y - _loc3_.y) > _loc7_)
         {
            _loc2_.hide();
            Sky.mGroup.removeElement(_loc2_.getID());
         }
      }
      if(utils.Utils.pickRandomNumber([0, 1]) == 1 && _loc5_.length < Sky.MAX_CLOUDS)
      {
         _loc10_ = _loc8_ - 100;
         _loc9_ = _loc7_ - 100;
         if(utils.Utils.pickRandomNumber([0, 1]) == 1)
         {
            _loc10_ = -_loc8_ + 100;
         }
         if(utils.Utils.pickRandomNumber([0, 1]) == 1)
         {
            _loc9_ = -_loc7_ + 100;
         }
         if(utils.Utils.pickRandomNumber([0, 1]) == 1)
         {
            _loc10_ = utils.Utils.getRandomNumber(-_loc8_ + 100, _loc8_ - 100);
         }
         else
         {
            _loc9_ = utils.Utils.getRandomNumber(-_loc7_ + 100, _loc7_ - 100);
         }
         _loc12_ = new flash.geom.Point(cameraPosition.x + _loc10_ + _loc4_.x, cameraPosition.y + _loc9_ + _loc4_.y);
         _loc11_ = utils.Utils.getRandomNumber(1, 3, Math.round);
         if(utils.Utils.getRandomNumber(1, 20, Math.round) == 1)
         {
            _loc11_ = utils.Utils.getRandomNumber(4, 7, Math.round);
         }
         Sky.createCloud(_loc12_, "cloud" + _loc11_);
      }
   }
   static function createCloud(position, asset)
   {
      var _loc1_ = new mapElement.Cloud(Sky.mScope, position, asset);
      var _loc2_ = Sky.mGroup.addElement(_loc1_);
      _loc1_.setID(_loc2_);
      _loc1_.display();
   }
   static function getClouds()
   {
      return Sky.mGroup.getAllElements();
   }
   static function getElementByID(id)
   {
      return Sky.mGroup.getElementByID(id);
   }
}
