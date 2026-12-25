package game.scene.template
{
   import engine.components.Spatial;
   import game.components.hit.Gun;
   
   public class GunData
   {
      
      public var x:Number;
      
      public var y:Number;
      
      public var gunComponent:Gun;
      
      public var target:Spatial;
      
      public var targetInLocal:Boolean;
      
      public var asset:String;
      
      public var interactions:Array;
      
      public var fireKey:int;
      
      public var autoFire:Boolean;
      
      public var lockWhenInputInactive:Boolean;
      
      public var allowSleep:Boolean = true;
      
      public var ignoreOffscreenSleep:Boolean;
      
      public var addToSlot:Boolean;
      
      public var makeActive:Boolean = true;
      
      public function GunData()
      {
         super();
      }
   }
}

