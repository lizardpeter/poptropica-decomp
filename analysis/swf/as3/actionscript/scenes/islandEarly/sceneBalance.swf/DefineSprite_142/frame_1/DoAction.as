targetRotation = 0;
delRotation = 0;
totalRotation = 0;
numPlayers = 0;
id = "hit";
funcName = "platformHit";
friction = baseDrag;
this.onEnterFrame = function()
{
   numPlayers = 0;
   totalRotation = 0;
   var _loc3_;
   for(var _loc4_ in _parent)
   {
      _loc3_ = _parent[_loc4_];
      if(_loc3_.isPlayer || _loc3_.isObject)
      {
         if(this.hitTest(_loc3_.coordinates.x,_loc3_.coordinates.y,true) && _loc3_.vSpeed >= 0 && _loc3_.dropping == false)
         {
            totalRotation += (_loc3_._x - this._x) / (this._width / 2) * 30;
            numPlayers++;
         }
      }
   }
   if(numPlayers == 0)
   {
      numPlayers = 1;
   }
   targetRotation = totalRotation / numPlayers;
   delRotation = (targetRotation - this._rotation) / 4;
   if(Math.abs(delRotation) > 1)
   {
      delRotation = delRotation / Math.abs(delRotation) * 1;
   }
   this._rotation += delRotation;
   visClip._rotation += delRotation;
};
