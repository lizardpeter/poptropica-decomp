package game.scenes.carnival.tunnelLove.systems
{
   import ash.tools.ListIteratingSystem;
   import engine.components.Motion;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.collider.PlatformCollider;
   import game.scenes.carnival.CarnivalEvents;
   import game.scenes.carnival.tunnelLove.TunnelLove;
   import game.scenes.carnival.tunnelLove.nodes.BoatNode;
   
   public class BoatSystem extends ListIteratingSystem
   {
      
      private var _sceneGroup:TunnelLove;
      
      private var _container:DisplayObjectContainer;
      
      private var _events:CarnivalEvents;
      
      public function BoatSystem($container:DisplayObjectContainer, $group:TunnelLove, $events:CarnivalEvents)
      {
         _sceneGroup = $group;
         _container = $container;
         _events = $events;
         super(BoatNode,onUpdate);
      }
      
      private function onUpdate($node:BoatNode, $time:Number) : void
      {
         var boatSpatial:Spatial = $node.boat.boatEntity.get(Spatial);
         var boatMotion:Motion = $node.boat.boatEntity.get(Motion);
         var platMotion:Motion = $node.boat.platformEntity.get(Motion);
         if(boatSpatial.x >= 183 && boatSpatial.x < 275)
         {
            _sceneGroup.moveBeads();
         }
         else if(boatSpatial.x >= 3312 && boatSpatial.x < 3400)
         {
            _sceneGroup.moveBeads(true);
         }
         var platformCol:PlatformCollider = _sceneGroup.player.get(PlatformCollider);
         var playerSpatial:Spatial = _sceneGroup.player.get(Spatial);
         if(_sceneGroup.shellApi.checkEvent("teens_in_tunnel") && !_sceneGroup.shellApi.checkEvent("teens_frightened"))
         {
            if(boatSpatial.x >= 1900)
            {
               _sceneGroup.fadeOutBoatSound();
               if(boatMotion.velocity.x > 0)
               {
                  boatMotion.acceleration = new Point(-20,0);
                  platMotion.acceleration = new Point(-20,0);
                  if(boatMotion.velocity.x < 0)
                  {
                     boatMotion.acceleration.x = 0;
                     platMotion.acceleration.x = 0;
                     boatMotion.velocity.x = 0;
                     platMotion.velocity.x = 0;
                  }
               }
               else
               {
                  boatMotion.acceleration.x = 0;
                  platMotion.acceleration.x = 0;
                  boatMotion.velocity.x = 0;
                  platMotion.velocity.x = 0;
               }
            }
         }
         if(platformCol.ignoreNextHit == true && platformCol.baseGround == true)
         {
            platformCol.ignoreNextHit = false;
         }
         if(platformCol.baseGround == true)
         {
            _sceneGroup.fellInWater();
         }
      }
   }
}

