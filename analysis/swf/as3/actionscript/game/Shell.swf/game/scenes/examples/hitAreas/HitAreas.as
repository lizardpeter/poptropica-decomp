package game.scenes.examples.hitAreas
{
   import ash.core.Entity;
   import engine.components.Display;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.components.entity.Sleep;
   import game.components.entity.collider.RadialCollider;
   import game.components.hit.Wall;
   import game.components.hit.Zone;
   import game.creators.scene.HitCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.scene.hit.HazardHitData;
   import game.data.scene.hit.MoverHitData;
   import game.data.scene.hit.MovingHitData;
   import game.scene.template.PlatformerGameScene;
   
   public class HitAreas extends PlatformerGameScene
   {
      
      public function HitAreas()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/hitAreas/";
         super.showHits = true;
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var btnClip:MovieClip = null;
         super.loaded();
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",20,14017023);
         btnClip = MovieClip(super._hitContainer).btn1;
         ButtonCreator.createButtonEntity(btnClip,this,toggleWall);
         ButtonCreator.addLabel(btnClip,"Toggle Wall",labelFormat,"centered");
         addCustomHits();
         configureZones();
         var door1:Entity = super.getEntityById("door1");
         Sleep(door1.get(Sleep)).ignoreOffscreenSleep = true;
         door1.ignoreGroupPause = true;
         Sleep(door1.get(Sleep)).sleeping = true;
         super.addSystem(new LastHitDisplaySystem(),15);
         super.player.add(new RadialCollider());
      }
      
      private function toggleWall(button:Entity) : void
      {
         var wall:Entity = super.getEntityById("wall1");
         if(wall.get(Wall))
         {
            wall.remove(Wall);
            Display(wall.get(Display)).visible = false;
         }
         else
         {
            wall.add(new Wall());
            Display(wall.get(Display)).visible = true;
         }
      }
      
      private function addCustomHits() : void
      {
         var hitCreator:HitCreator = new HitCreator();
         hitCreator.showHits = true;
         hitCreator.createHit(super._hitContainer["dynamicHit"],"platform",null,this);
         var moverHitData:MoverHitData = new MoverHitData();
         moverHitData.velocity = new Point(0,-600);
         var bouncyHit:Entity = hitCreator.createHit(super._hitContainer["dynamicHit2"],"bounce",moverHitData,this);
         hitCreator.addAudioToHit(bouncyHit,"icicle_fall_hit_01.mp3");
         moverHitData = new MoverHitData();
         moverHitData.acceleration = new Point(0,-2200);
         moverHitData.friction = new Point(600,600);
         hitCreator.createHit(super._hitContainer["dynamicHit3"],"mover",moverHitData,this);
         var movingHitData:MovingHitData = new MovingHitData();
         movingHitData.loop = true;
         movingHitData.velocity = 200;
         movingHitData.points = [new Point(360,420),new Point(360,180)];
         hitCreator.createHit(super._hitContainer["dynamicHit4"],"movingPlatform",movingHitData,this);
         movingHitData = new MovingHitData();
         movingHitData.loop = true;
         movingHitData.velocity = 50;
         movingHitData.points = [new Point(820,140),new Point(820,300)];
         var hitEntity:Entity = hitCreator.createHit(super._hitContainer["dynamicHit5"],"movingPlatform",movingHitData,this);
         hitCreator.makeHit(hitEntity,"bounce");
         var hazardHitData:HazardHitData = new HazardHitData();
         hazardHitData.knockBackCoolDown = 0.75;
         hazardHitData.knockBackVelocity = new Point(400,400);
         hazardHitData.velocityByHitAngle = true;
         var hazHitEntity:Entity = hitCreator.createHit(super._hitContainer["dynamicHazHit"],"hazard",hazardHitData,this);
         hitCreator.addAudioToHit(hazHitEntity,"icicle_fall_hit_01.mp3");
      }
      
      private function configureZones() : void
      {
         super._hitContainer["light1"].gotoAndStop("off");
         super._hitContainer["light2"].gotoAndStop("off");
         var entity:Entity = super.getEntityById("zone1");
         var zone:Zone = entity.get(Zone);
         zone.pointHit = true;
         zone.entered.add(handleZoneEntered);
         zone.exitted.add(handleZoneExitted);
         zone.inside.add(handleZoneInside);
         entity = super.getEntityById("zone2");
         zone = entity.get(Zone);
         zone.pointHit = true;
         zone.entered.add(handleZoneEntered);
         zone.exitted.add(handleZoneExitted);
         zone.inside.add(handleZoneInside);
      }
      
      private function handleZoneEntered(zoneId:String, characterId:String) : void
      {
         switch(zoneId)
         {
            case "zone1":
               super._hitContainer["light1"].gotoAndStop("on");
               break;
            case "zone2":
               super._hitContainer["light2"].gotoAndStop("on");
         }
      }
      
      private function handleZoneExitted(zoneId:String, characterId:String) : void
      {
         switch(zoneId)
         {
            case "zone1":
               super._hitContainer["light1"].gotoAndStop("off");
               break;
            case "zone2":
               super._hitContainer["light2"].gotoAndStop("off");
         }
      }
      
      private function handleZoneInside(zoneId:String, characterId:String) : void
      {
         switch(zoneId)
         {
            case "zone1":
               super._hitContainer["light1"].label.text = Number(super._hitContainer["light1"].label.text) + 1;
               break;
            case "zone2":
               super._hitContainer["light2"].label.text = Number(super._hitContainer["light2"].label.text) + 1;
         }
      }
   }
}

