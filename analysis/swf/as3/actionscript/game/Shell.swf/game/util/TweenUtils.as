package game.util
{
   import ash.core.Entity;
   import com.greensock.TweenMax;
   import engine.components.Tween;
   import engine.group.Group;
   
   public class TweenUtils
   {
      
      public function TweenUtils()
      {
         super();
      }
      
      public static function entityTo(param1:Entity, param2:Class, param3:Number, param4:Object, param5:String = "", param6:Number = 0) : TweenMax
      {
         var _loc8_:Tween = param1.get(Tween);
         var _loc9_:* = param1.get(param2);
         if(!_loc8_)
         {
            _loc8_ = new Tween();
            param1.add(_loc8_);
         }
         if(_loc9_ == null)
         {
            trace("Error :: to : entity did not have component");
            return null;
         }
         var _loc7_:TweenMax = _loc8_.to(_loc9_,param3,param4,param5);
         _loc7_.delay = param6;
         return _loc7_;
      }
      
      public static function entityFrom(param1:Entity, param2:Class, param3:Number, param4:Object, param5:String = "", param6:Number = 0) : TweenMax
      {
         var _loc8_:Tween = param1.get(Tween);
         var _loc9_:* = param1.get(param2);
         if(!_loc8_)
         {
            _loc8_ = new Tween();
            param1.add(_loc8_);
         }
         if(_loc9_ == null)
         {
            trace("Error :: to : entity did not have component");
            return null;
         }
         var _loc7_:TweenMax = _loc8_.from(_loc9_,param3,param4,param5);
         _loc7_.delay = param6;
         return _loc7_;
      }
      
      public static function entityFromTo(param1:Entity, param2:Class, param3:Number, param4:Object, param5:Object, param6:String = "", param7:Number = 0, param8:Group = null) : TweenMax
      {
         var _loc10_:Tween = param1.get(Tween);
         var _loc11_:* = param1.get(param2);
         if(!_loc10_)
         {
            _loc10_ = new Tween();
            param1.add(_loc10_);
         }
         if(_loc11_ == null)
         {
            trace("Error :: to : entity did not have component");
            return null;
         }
         var _loc9_:TweenMax = _loc10_.fromTo(_loc11_,param3,param4,param5,param6);
         _loc9_.delay = param7;
         return _loc9_;
      }
      
      public static function globalTo(param1:Group, param2:*, param3:Number, param4:Object, param5:String = "", param6:Number = 0) : TweenMax
      {
         var _loc8_:Tween = param1.groupEntity.get(Tween);
         if(!_loc8_)
         {
            _loc8_ = new Tween();
            param1.groupEntity.add(_loc8_);
         }
         if(param2 == null)
         {
            trace("Error :: to : entity did not have component");
            return null;
         }
         var _loc7_:TweenMax = _loc8_.to(param2,param3,param4,param5);
         _loc7_.delay = param6;
         return _loc7_;
      }
      
      public static function globalFrom(param1:Group, param2:*, param3:Number, param4:Object, param5:String = "", param6:Number = 0) : TweenMax
      {
         var _loc8_:Tween = param1.groupEntity.get(Tween);
         if(!_loc8_)
         {
            _loc8_ = new Tween();
            param1.groupEntity.add(_loc8_);
         }
         if(param2 == null)
         {
            trace("Error :: to : entity did not have component");
            return null;
         }
         var _loc7_:TweenMax = _loc8_.from(param2,param3,param4,param5);
         _loc7_.delay = param6;
         return _loc7_;
      }
      
      public static function globalFromTo(param1:Group, param2:*, param3:Number, param4:Object, param5:Object, param6:String = "", param7:Number = 0) : TweenMax
      {
         var _loc9_:Tween = param1.groupEntity.get(Tween);
         if(!_loc9_)
         {
            _loc9_ = new Tween();
            param1.groupEntity.add(_loc9_);
         }
         if(param2 == null)
         {
            trace("Error :: to : entity did not have component");
            return null;
         }
         var _loc8_:TweenMax = _loc9_.fromTo(param2,param3,param4,param5,param6);
         _loc8_.delay = param7;
         return _loc8_;
      }
   }
}

