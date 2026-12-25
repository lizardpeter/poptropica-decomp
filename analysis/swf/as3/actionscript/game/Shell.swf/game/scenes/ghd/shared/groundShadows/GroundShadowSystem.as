package game.scenes.ghd.shared.groundShadows
{
   import ash.core.Engine;
   import engine.components.Spatial;
   import game.data.motion.time.FixedTimestep;
   import game.systems.GameSystem;
   import game.util.GeomUtils;
   
   public class GroundShadowSystem extends GameSystem
   {
      
      public function GroundShadowSystem()
      {
         super(GroundShadowNode,nodeUpdate,nodeAdded,nodeRemoved);
         super.fixedTimestep = FixedTimestep.MOTION_TIME;
         super.linkedUpdate = "motion";
         super._defaultPriority = 12;
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         super.addToEngine(systemManager);
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         super.removeFromEngine(systemManager);
      }
      
      public function nodeUpdate(node:GroundShadowNode, time:Number) : void
      {
         var dist:Number = NaN;
         var newScale:Number = NaN;
         var shadow:GroundShadow = node.shadow;
         var spatial:Spatial = node.spatial;
         var targetSpat:Spatial = node.follow.target;
         if(shadow.on)
         {
            node.display.visible = true;
            dist = GeomUtils.dist(spatial.x,spatial.y,targetSpat.x,targetSpat.y);
            if(dist > 100 && targetSpat.y < spatial.y)
            {
               newScale = shadow.scaleMultiplyer / Math.sqrt(dist);
               if(newScale < shadow.scaleMin)
               {
                  newScale = shadow.scaleMin;
               }
               else if(newScale > shadow.scaleMax)
               {
                  newScale = shadow.scaleMax;
               }
               shadow.scaleCurrent = newScale;
               spatial.scale = shadow.scaleCurrent;
            }
            else
            {
               shadow.on = false;
               node.display.visible = false;
            }
         }
         else
         {
            node.display.visible = false;
         }
      }
      
      public function nodeAdded(node:GroundShadowNode) : void
      {
      }
      
      public function nodeRemoved(node:GroundShadowNode) : void
      {
      }
   }
}

