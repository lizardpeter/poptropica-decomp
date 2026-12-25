class Poles
{
   function Poles(scope)
   {
      this.mClips = new Array();
      this.mGroup = new GroupManager();
   }
   function addPole(clip)
   {
      var _loc2_ = new Object();
      _loc2_.clip = clip;
      _loc2_.obstacles = new Array();
      this.mGroup.addElement(_loc2_, clip);
      this.mClips.push(clip);
   }
   function getClips()
   {
      return this.mClips;
   }
   function getNearestPole(target)
   {
      var _loc4_ = 999999;
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      var _loc7_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this.mClips.length; _loc2_++)
      {
         _loc3_ = this.mClips[_loc2_];
         _loc5_ = Math.abs(_loc3_._x - target._x);
         if(Math.abs(_loc3_._x - target._x) < _loc4_)
         {
            _loc4_ = _loc5_;
            _loc7_ = _loc3_;
         }
      }
      return _loc7_;
   }
   function addObstacle(obstacle, poleClip) /*: 5 4 3 */
   {
      var _loc2_ = this.mGroup.getElementByID(poleClip);
      _loc2_.obstacles.push(obstacle);
   }
   function removeObstacle(obstacle, poleClip) /*: 5 4 3 */
   {
      var _loc2_ = this.mGroup.getElementByID(poleClip);
      utils.ArrayUtils.removeElement(obstacle, _loc2_.obstacles);
   }
   function getObstacles(poleClip)
   {
      var _loc2_ = this.mGroup.getElementByID(poleClip);
      return _loc2_.obstacles;
   }
   function getNextNearestPole(target, currentPole)
   {
      var _loc4_ = 999999;
      var _loc2_ = undefined;
      var _loc5_ = undefined;
      var _loc7_ = undefined;
      for(var _loc3_ = 0; _loc3_ < this.mClips.length; _loc3_++)
      {
         _loc2_ = this.mClips[_loc3_];
         if(_loc2_ != currentPole)
         {
            _loc5_ = Math.abs(_loc2_._x - target._x);
            if(Math.abs(_loc2_._x - target._x) < _loc4_)
            {
               _loc4_ = _loc5_;
               _loc7_ = _loc2_;
            }
         }
      }
      return _loc7_;
   }
}
