function positionGun()
{
   var _loc4_ = _parent.body;
   var _loc3_ = - _loc4_._height + 20;
   switch(_loc4_.num)
   {
      case 1:
         this._y = _loc3_ + 10;
         break;
      case 2:
         this._y = _loc3_ + 15;
         break;
      case 3:
         this._y = _loc3_ + 10;
         break;
      case 4:
         this._y = _loc3_;
         break;
      case 5:
         this._y = _loc3_ + 10;
         break;
      case 6:
         this._y = _loc3_ + 10;
      default:
         return;
   }
}
stop();
positionGun();
