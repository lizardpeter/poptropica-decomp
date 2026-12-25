package game.scenes.examples.movingHitAreas
{
   import ash.core.Entity;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.creators.scene.HitCreator;
   import game.data.scene.hit.MovingHitData;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   
   public class MovingHitAreas extends PlatformerGameScene
   {
      
      public function MovingHitAreas()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/movingHitAreas/";
         super.showHits = true;
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var movingLiquid:Entity = super.getEntityById("movingLiquid");
         var motion:Motion = movingLiquid.get(Motion);
         motion.pause = true;
         var interaction:Interaction = InteractionCreator.addToEntity(movingLiquid,["down"]);
         interaction.down.add(handleLiquidClicked);
         var sidewaysMover:Entity = super.getEntityById("sideways");
         interaction = InteractionCreator.addToEntity(sidewaysMover,["down"]);
         interaction.down.add(handleSidewaysClicked);
         super.loaded();
      }
      
      private function handleLiquidClicked(entity:Entity) : void
      {
         var motion:Motion = entity.get(Motion);
         motion.pause = !motion.pause;
      }
      
      private function handleSidewaysClicked(entity:Entity) : void
      {
         var movingHitData:MovingHitData = null;
         if(entity.get(Motion).velocity.length == 0)
         {
            movingHitData = entity.get(MovingHitData);
            movingHitData.points.reverse();
            movingHitData.pointIndex = 0;
         }
      }
      
      override protected function addCollisions(audioGroup:AudioGroup) : void
      {
         createCustomMover();
         super.addCollisions(audioGroup);
      }
      
      private function createCustomMover() : void
      {
         var hitCreator:HitCreator = new HitCreator();
         hitCreator.showHits = true;
         var movingHitData:MovingHitData = new MovingHitData();
         movingHitData.visible = "customMoverArt";
         var customMover:Entity = hitCreator.createHit(super._hitContainer["customMover"],"movingPlatform",movingHitData,this);
         var motion:Motion = customMover.get(Motion);
         motion.friction = new Point(0,0);
         motion.maxVelocity = new Point(400,400);
         var interaction:Interaction = InteractionCreator.addToEntity(customMover,["down"]);
         interaction.down.add(handleCustomDown);
      }
      
      private function handleCustomDown(entity:Entity) : void
      {
         var motion:Motion = entity.get(Motion);
         if(motion.acceleration.x == 0)
         {
            motion.acceleration.x = 100;
            motion.friction.x = 0;
         }
         else
         {
            motion.acceleration.x = 0;
            motion.friction.x = 500;
         }
      }
   }
}

