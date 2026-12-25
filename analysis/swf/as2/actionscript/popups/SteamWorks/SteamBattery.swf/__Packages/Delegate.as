class Delegate
{
   function Delegate()
   {
   }
   static function create(target, handler)
   {
      var _loc4_ = function()
      {
         var _loc2_ = arguments.callee;
         var _loc3_ = arguments.concat(_loc2_.initArgs);
         return _loc2_.handler.apply(_loc2_.target,_loc3_);
      };
      _loc4_.target = target;
      _loc4_.handler = handler;
      _loc4_.initArgs = arguments.slice(2);
      return _loc4_;
   }
}
