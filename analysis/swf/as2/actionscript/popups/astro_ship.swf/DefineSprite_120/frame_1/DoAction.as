function positionGun()
{
   var _loc4_ = _parent.body;
   var _loc3_ = - _loc4_._height;
   switch(_loc4_.num)
   {
      case 1:
         this._y = _loc3_ - 20;
         break;
      case 2:
         this._y = _loc3_ - 20;
         break;
      case 3:
         this._y = _loc3_ - 18;
         break;
      case 4:
         this._y = _loc3_ - 20;
         break;
      case 5:
         this._y = _loc3_ - 3;
         break;
      case 6:
         this._y = _loc3_ + 24;
      default:
         return;
   }
}
stop();
positionGun();
