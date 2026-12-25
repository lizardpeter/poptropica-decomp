package game.data
{
   import game.util.ProxyUtils;
   import game.util.Utils;
   
   public class PlayerLocation
   {
      
      public static const AS2_TYPE:uint = 1;
      
      public static const AS3_TYPE:uint = 2;
      
      private var islandType:uint;
      
      private var islandName:String;
      
      private var sceneName:String;
      
      private var sceneX:Number = NaN;
      
      private var sceneY:Number = NaN;
      
      private var playerDirection:String;
      
      public function PlayerLocation()
      {
         super();
      }
      
      public static function nameForType(param1:uint) : String
      {
         var _loc2_:String = "unknownType";
         switch(int(param1) - 1)
         {
            case 0:
               _loc2_ = "AS2";
               break;
            case 1:
               _loc2_ = "AS3";
         }
         return _loc2_;
      }
      
      public static function instanceFromInitializer(param1:Object) : PlayerLocation
      {
         var _loc2_:PlayerLocation = new PlayerLocation();
         Utils.overlayObjectProperties(param1,_loc2_) as PlayerLocation;
         trace("your playerlocation comes out to be",_loc2_);
         return _loc2_;
      }
      
      public static function instanceFromPopURL(param1:String) : PlayerLocation
      {
         var _loc3_:Object = ProxyUtils.parsePopURL(param1);
         var _loc2_:PlayerLocation = new PlayerLocation();
         _loc2_.type = 1;
         _loc2_.island = _loc3_.island;
         _loc2_.scene = _loc3_.scene;
         if(!(isNaN(_loc3_.playerX) || isNaN(_loc3_.playerY)))
         {
            _loc2_.locX = _loc3_.playerX;
            _loc2_.locY = _loc3_.playerY;
         }
         _loc2_.direction = _loc3_.direction;
         return _loc2_;
      }
      
      public function get type() : uint
      {
         return islandType;
      }
      
      public function set type(param1:uint) : void
      {
         islandType = param1;
      }
      
      public function get island() : String
      {
         return islandName;
      }
      
      public function set island(param1:String) : void
      {
         islandName = param1;
      }
      
      public function get scene() : String
      {
         return sceneName;
      }
      
      public function set scene(param1:String) : void
      {
         sceneName = param1;
      }
      
      public function get locX() : Number
      {
         return sceneX;
      }
      
      public function set locX(param1:Number) : void
      {
         sceneX = param1;
      }
      
      public function get locY() : Number
      {
         return sceneY;
      }
      
      public function set locY(param1:Number) : void
      {
         sceneY = param1;
      }
      
      public function get direction() : String
      {
         return playerDirection;
      }
      
      public function set direction(param1:String) : void
      {
         playerDirection = param1;
      }
      
      public function get popURL() : String
      {
         var _loc1_:String = null;
         if(1 == type)
         {
            if(island && scene)
            {
               _loc1_ = "pop://gameplay/" + island + "/" + scene;
               if(!(isNaN(locX) || isNaN(locY)))
               {
                  _loc1_ += "/" + locX + "/" + locY;
                  if(direction)
                  {
                     _loc1_ += "/" + direction;
                  }
               }
            }
            return _loc1_;
         }
         return null;
      }
      
      public function toString() : String
      {
         var _loc1_:String = "[PlayerLocation";
         _loc1_ += " type:" + PlayerLocation.nameForType(type);
         _loc1_ += " island:" + island;
         _loc1_ += " scene:" + scene;
         if(!(isNaN(locX) || isNaN(locY)))
         {
            _loc1_ += " x:" + locX + " y:" + locY;
         }
         if(direction)
         {
            _loc1_ += " dir:" + direction;
         }
         return _loc1_ + "]";
      }
   }
}

