class PlayerManager
{
   var SAFE_OBSTACLE_DISTANCE = 280;
   function PlayerManager(scope)
   {
      this.mScope = scope;
      this.mGroup = new GroupManager();
      this.mClips = new Array();
   }
   function addPlayer(clip, handicap, human, name, gameID) /*: 8 3 5 7 4 6 */
   {
      var _loc2_ = new Object();
      _loc2_.clip = clip;
      _loc2_.pole = null;
      _loc2_.inAir = false;
      _loc2_.human = human;
      _loc2_.handicap = handicap;
      _loc2_.name = name;
      _loc2_.gameID = gameID;
      this.mGroup.addElement(_loc2_, clip);
      this.mClips.push(clip);
   }
   function getClips()
   {
      return this.mClips;
   }
   function getCurrentPole(clip)
   {
      var _loc2_ = this.mGroup.getElementByID(clip);
      return _loc2_.pole;
   }
   function setCurrentPole(clip, pole)
   {
      var _loc2_ = this.mGroup.getElementByID(clip);
      _loc2_.pole = pole;
   }
   function addPoles(poles)
   {
      this.mPoles = poles;
   }
   function moveToNextNearestPole(player)
   {
      var _loc2_ = this.mPoles.getNextNearestPole(player, this.getCurrentPole(player));
      this.moveToPole(player, _loc2_);
   }
   function getDistanceFromPole(clip)
   {
      var _loc3_ = this.getCurrentPole(clip);
      var _loc2_ = new Object();
      _loc2_.x = clip._x - _loc3_._x;
      _loc2_.y = clip._y - _loc3_._y;
      return _loc2_;
   }
   function moveToNearestPole(player)
   {
      var _loc2_ = this.mPoles.getNearestPole(player);
      this.moveToPole(player, _loc2_);
   }
   function moveToPoleInDirection(player, direction)
   {
      var _loc3_ = this.mGroup.getElementByID(player);
      var _loc2_ = this.mPoles.getClips();
      var _loc4_ = undefined;
      if(!_loc3_.inAir)
      {
         if(direction > 0 && _loc3_.pole != _loc2_[_loc2_.length - 1] || direction < 0 && _loc3_.pole != _loc2_[0])
         {
            _loc4_ = utils.ArrayUtils.getIndex(_loc3_.pole, _loc2_);
            this.moveToPole(player, _loc2_[_loc4_ + direction]);
         }
      }
   }
   function moveToPole(player, pole, noVisual) /*: 13 2 3 12 */
   {
      if(!noVisual)
      {
         _loc4_ = this.mGroup.getElementByID(player);
         _loc4_.inAir = true;
         player.avatar.gotoAndPlay("falling");
         if(pole._x > player._x)
         {
            player._xscale = -player.charScale;
         }
         else
         {
            player._xscale = player.charScale;
         }
         caurina.transitions.Tweener.addTween(player, {transition: "easeInOutSine", _x: pole._x, time: 0.5, onComplete: mx.utils.Delegate.create(this, this.reachedPole), onCompleteParams: [player]});
         caurina.transitions.Tweener.addTween(player.avatar, {transition: "easeInSine", _y: player.avatar._y - 40, time: 0.25});
         caurina.transitions.Tweener.addTween(player.avatar, {transition: "easeOutSine", _y: player.avatar._y, time: 0.25, delay: 0.25});
      }
      this.setCurrentPole(player, pole);
   }
   function reachedPole(player)
   {
      var _loc2_ = this.mGroup.getElementByID(player);
      player.avatar.gotoAndPlay("climbstart");
      _loc2_.inAir = false;
   }
   function checkForObstacles()
   {
      var _loc4_ = undefined;
      var _loc2_ = undefined;
      for(var _loc3_ = 0; _loc3_ < this.mGroup.getTotalGroupElements(); _loc3_++)
      {
         _loc2_ = this.mGroup.getElementByIndex(_loc3_);
         if(_loc2_.pole != null && !_loc2_.human)
         {
            _loc4_ = this.mPoles.getObstacles(_loc2_.pole);
            if(_loc4_.length > 0)
            {
               this.checkObstacleProximity(_loc2_.clip, _loc4_);
            }
         }
      }
   }
   function stunPlayer(playerClip) /*: 9 3 */
   {
      var _loc2_ = this.mGroup.getElementByID(playerClip);
      _loc2_.hold = false;
      _loc2_.stunned = true;
      caurina.transitions.Tweener.addTween(playerClip.avatar, {transition: "easeOut", _rotation: 360, time: 1, onComplete: mx.utils.Delegate.create(this, this.playerRecovered), onCompleteParams: [playerClip]});
   }
   function playerRecovered(playerClip)
   {
      var _loc2_ = this.mGroup.getElementByID(playerClip);
      _loc2_.hold = false;
      _loc2_.stunned = false;
   }
   function getStunned(playerClip)
   {
      var _loc2_ = this.mGroup.getElementByID(playerClip);
      return _loc2_.stunned;
   }
   function getName(playerClip)
   {
      var _loc2_ = this.mGroup.getElementByID(playerClip);
      return _loc2_.name;
   }
   function getHighestPlayer()
   {
      var _loc4_ = 9999;
      var _loc3_ = undefined;
      var _loc5_ = undefined;
      for(var _loc2_ = 0; _loc2_ < this.mClips.length; _loc2_++)
      {
         _loc3_ = this.mClips[_loc2_];
         if(_loc3_._y < _loc4_)
         {
            _loc5_ = _loc3_;
            _loc4_ = _loc3_._y;
         }
      }
      return _loc5_;
   }
   function getPlayerOrder()
   {
      var _loc3_ = undefined;
      var _loc4_ = new Array();
      for(var _loc2_ = 0; _loc2_ < this.mGroup.getTotalGroupElements(); _loc2_++)
      {
         _loc3_ = this.mGroup.getElementByIndex(_loc2_);
         _loc3_.height = Number(_loc3_.clip._y);
         _loc4_.push(_loc3_);
      }
      return _loc4_.sortOn("height");
   }
   function checkObstacleProximity(playerClip, obstacles)
   {
      var _loc5_ = undefined;
      var _loc2_ = undefined;
      var _loc6_ = undefined;
      for(var _loc3_ = 0; _loc3_ < obstacles.length; _loc3_++)
      {
         _loc2_ = this.mGroup.getElementByID(playerClip);
         if(!_loc2_.inAir && !_loc2_.stunned && !_loc2_.hold)
         {
            _loc5_ = obstacles[_loc3_];
            if(_loc5_._y < playerClip._y)
            {
               if(playerClip._y - _loc5_._y < this.SAFE_OBSTACLE_DISTANCE)
               {
                  _loc6_ = utils.Utils.getRandomNumber(0, _loc2_.handicap, Math.round);
                  if(_loc6_ == 0)
                  {
                     this.moveToNextNearestPole(playerClip);
                  }
                  else
                  {
                     _loc2_.hold = true;
                  }
                  return;
               }
            }
         }
      }
   }
}
