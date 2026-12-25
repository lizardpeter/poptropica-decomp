package game.scenes.time.everest3.systems
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import game.data.motion.time.FixedTimestep;
   import game.scenes.time.everest3.components.FallingIcicle;
   import game.scenes.time.everest3.nodes.FallingIcicleNode;
   import game.systems.GameSystem;
   
   public class FallingIcicleSystem extends GameSystem
   {
      
      private var soundPlayed:Boolean = false;
      
      private var waitCounter:Number = 0;
      
      public function FallingIcicleSystem()
      {
         super(FallingIcicleNode,updateNode);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
      }
      
      public function updateNode(node:FallingIcicleNode, time:Number) : void
      {
         var snowSpatial:Spatial = null;
         var icicle:FallingIcicle = node.fallingIcicle;
         var icicleDisplay:Display = node.display;
         var motion:Motion = node.motion;
         var spatial:Spatial = node.spatial;
         var playerSpatial:Spatial = this.group.shellApi.player.get(Spatial);
         switch(icicle.state)
         {
            case "stopped":
               icicleDisplay.visible = false;
               if(playerSpatial.y > icicle.range.x && playerSpatial.y < icicle.range.y)
               {
                  icicle.state = "drop";
               }
               break;
            case "drop":
               trace("Icicle\'s Name: " + node.entity.name);
               icicleDisplay.visible = true;
               spatial.x = playerSpatial.x;
               spatial.y = playerSpatial.y - 400;
               motion.velocity.y = icicle.velocity;
               for each(var snowball:Entity in icicle.snowballs)
               {
                  snowSpatial = snowball.get(Spatial);
                  snowSpatial.x = Math.random() * 80 - 40;
                  snowSpatial.y = -Math.random() * 140;
               }
               icicle.state = "falling";
               group.shellApi.triggerEvent("icicle_fall");
            case "falling":
               if(spatial.y > playerSpatial.y + 500)
               {
                  icicle.state = "gone";
               }
               break;
            case "gone":
               waitCounter += time;
               if(waitCounter > icicle.waitTime)
               {
                  icicle.state = "stopped";
                  waitCounter = 0;
                  soundPlayed = false;
               }
         }
      }
   }
}

