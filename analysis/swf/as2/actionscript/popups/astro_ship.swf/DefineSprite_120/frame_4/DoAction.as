function positionGun()
{
   var _loc4_ = _parent.body;
   var _loc3_ = - _loc4_._height;
   switch(_loc4_.num)
   {
      case 1:
         this._y = _loc3_ + 54;
         break;
      case 2:
         this._y = _loc3_ + 58;
         break;
      case 3:
         this._y = _loc3_ + 48;
         break;
      case 4:
         this._y = _loc3_ + 33;
         break;
      case 5:
         this._y = _loc3_ + 55;
         break;
      case 6:
         this._y = _loc3_ + 56;
      default:
         return;
   }
}
stop();
positionGun();
