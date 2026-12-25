class ObjectCreator
{
   var depthMgr;
   var objTypes = ["LettuceBox","TrashCan","OrangeBox"];
   function ObjectCreator(dMgr)
   {
      this.depthMgr = dMgr;
   }
   function genObjs(scene, bg)
   {
      var _loc6_ = bg._x;
      var _loc12_ = _loc6_ + bg._width;
      var _loc8_ = 5 + Math.floor(3 * Math.random());
      var _loc7_ = (_loc12_ - _loc6_) / _loc8_;
      var _loc2_;
      var _loc4_;
      var _loc5_;
      var _loc9_ = [];
      var _loc10_ = scene.baseGround - 2;
      var _loc3_ = 0;
      while(_loc3_ < _loc8_)
      {
         _loc4_ = this.depthMgr.getBackDepth();
         _loc5_ = this.objTypes[Math.floor(Math.random() * this.objTypes.length)];
         _loc2_ = scene.attachMovie(_loc5_,_loc5_ + _loc4_,_loc4_);
         _loc2_._y = _loc10_;
         _loc2_._x = _loc6_ + _loc7_ * Math.random();
         _loc6_ += _loc7_ + _loc2_._width / 2;
         _loc9_.push(_loc2_);
         _loc3_ = _loc3_ + 1;
      }
      return _loc9_;
   }
}
