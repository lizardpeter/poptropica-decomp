package game.scenes.carnival.tunnelLove.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.components.Spatial;
   import flash.geom.Point;
   
   public class Boat extends Component
   {
      
      public var boatEntity:Entity;
      
      public var ripples:Entity;
      
      public var platformEntity:Entity;
      
      public var platformOffset:Point;
      
      public var xVelocity:Number = 1;
      
      public function Boat($boatEntity:Entity, $platformEntity:Entity, $rippleEntity:Entity)
      {
         super();
         boatEntity = $boatEntity;
         platformEntity = $platformEntity;
         ripples = $rippleEntity;
         platformOffset = new Point(Spatial(boatEntity.get(Spatial)).x - Spatial(platformEntity.get(Spatial)).x,Spatial(boatEntity.get(Spatial)).y - Spatial(platformEntity.get(Spatial)).y);
      }
   }
}

