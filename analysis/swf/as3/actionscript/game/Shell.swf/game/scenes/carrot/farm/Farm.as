package game.scenes.carrot.farm
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.entity.OriginPoint;
   import game.components.motion.Threshold;
   import game.components.motion.WaveMotion;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.scene.template.AudioGroup;
   import game.scene.template.CharacterGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carrot.CarrotEvents;
   import game.scenes.carrot.farm.components.Carrot;
   import game.scenes.carrot.farm.systems.CarrotSystem;
   import game.systems.motion.ThresholdSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.timeline.TimelineClipSystem;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class Farm extends PlatformerGameScene
   {
      
      private var _events:CarrotEvents;
      
      private var _carrots:Vector.<Entity>;
      
      private var _leaves:Vector.<Entity>;
      
      public function Farm()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carrot/farm/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         var cat:Entity = null;
         var charGroup:CharacterGroup = null;
         super.loaded();
         super.addSystem(new ThresholdSystem());
         super.addSystem(new WaveMotionSystem());
         super.addSystem(new TimelineClipSystem());
         super.addSystem(new CarrotSystem());
         var carrotSystem:CarrotSystem = super.getSystem(CarrotSystem) as CarrotSystem;
         carrotSystem._pulled.add(carrotHandler);
         _events = super.events as CarrotEvents;
         if(super.shellApi.checkEvent("cat_following"))
         {
            cat = super.groupManager.getEntityById("cat",this);
            cat.get(Spatial).x = shellApi.player.get(Spatial).x;
            cat.get(Spatial).y = shellApi.player.get(Spatial).y;
            ToolTipCreator.removeFromEntity(cat);
            charGroup = super.getGroupById("characterGroup") as CharacterGroup;
            charGroup.addFSM(cat);
            CharUtils.followEntity(cat,shellApi.player,new Point(200,200));
         }
         _carrots = new Vector.<Entity>();
         if(super.shellApi.checkEvent("destroyed_rabbot"))
         {
            setupCarrots("finale");
            setupButterflies();
         }
         else
         {
            setupCarrots("start");
            hideButterflies();
         }
         setupLeaves();
      }
      
      private function carrotHandler(carrotID:String) : void
      {
         switch(carrotID)
         {
            case "carrot1":
               super.shellApi.triggerEvent("carrot_disappear_" + 1);
               break;
            case "carrot2":
               super.shellApi.triggerEvent("carrot_disappear_" + 2);
         }
      }
      
      private function setupCarrots(label:String) : void
      {
         var carrot:Entity = null;
         var carrotComp:Carrot = null;
         var mc:MovieClip = null;
         var sprite:Sprite = null;
         var timeline:Timeline = null;
         var i:int = 0;
         var j:int = 0;
         var audioGroup:AudioGroup = null;
         var k:int = 0;
         if(label == "finale")
         {
            for(i = 0; i < 2; )
            {
               carrot = EntityUtils.createSpatialEntity(this,super._hitContainer["carrot" + (i + 1)]);
               super.removeEntity(carrot);
               i++;
            }
         }
         else if(label == "start")
         {
            for(j = 0; j < 2; )
            {
               carrotComp = new Carrot();
               carrotComp.playing = false;
               carrot = EntityUtils.createSpatialEntity(this,super._hitContainer["carrot" + (j + 1)]);
               carrot.add(new Id("carrot" + (j + 1)));
               audioGroup = super.getGroupById("audioGroup") as AudioGroup;
               audioGroup.addAudioToEntity(carrot);
               mc = EntityUtils.getDisplayObject(carrot) as MovieClip;
               TimelineUtils.convertClip(MovieClip(mc),this,carrot);
               timeline = carrot.get(Timeline);
               timeline.looped = false;
               carrot.add(carrotComp);
               j++;
            }
            for(k = 0; k < 6; )
            {
               sprite = new Sprite();
               sprite = Sprite(super._hitContainer["sCarrot" + (k + 1)]);
               sprite.visible = false;
               k++;
            }
         }
      }
      
      private function hideCarrots() : void
      {
         var sprite:Sprite = null;
         var j:int = 0;
         for(j = 0; j < 6; )
         {
            sprite = new Sprite();
            sprite = Sprite(super._hitContainer["sCarrot" + (j + 1)]);
            sprite.visible = false;
            j++;
         }
      }
      
      private function setupButterflies() : void
      {
         var butterfly:Entity = null;
         var spatial:Spatial = null;
         var i:int = 0;
         var tween:Tween = new Tween();
         for(i = 0; i < 2; )
         {
            butterfly = EntityUtils.createMovingEntity(this,super._hitContainer["butterfly" + (i + 1)]);
            spatial = butterfly.get(Spatial);
            butterfly.add(tween).add(new OriginPoint(spatial.x,spatial.y)).add(new SpatialAddition());
            moveButterfly(butterfly);
            i++;
         }
      }
      
      private function hideButterflies() : void
      {
         var butterfly:Entity = null;
         var display:Display = null;
         var i:int = 0;
         for(i = 0; i < 2; )
         {
            butterfly = EntityUtils.createSpatialEntity(this,super._hitContainer["butterfly" + (i + 1)]);
            display = butterfly.get(Display);
            display.visible = false;
            i++;
         }
      }
      
      private function moveButterfly(butterfly:Entity) : void
      {
         var goalX:Number = NaN;
         var goalY:Number = NaN;
         var duration:Number = NaN;
         var spatial:Spatial = butterfly.get(Spatial);
         var motion:Motion = butterfly.get(Motion);
         var start:OriginPoint = butterfly.get(OriginPoint);
         var wave:WaveMotion = new WaveMotion();
         wave.add(new WaveMotionData("x",Math.random() * 10,Math.random() / 10));
         wave.add(new WaveMotionData("y",Math.random() * 10,Math.random() / 10));
         goalX = Math.random() * 200 + start.x - 100;
         goalY = Math.random() * 200 + start.y - 100;
         duration = Math.random() * 3 + 8;
         butterfly.remove(WaveMotion);
         butterfly.add(wave);
         var tween:Tween = butterfly.get(Tween);
         tween.to(spatial,duration,{
            "x":goalX,
            "y":goalY,
            "ease":Sine.easeInOut,
            "onComplete":moveButterfly,
            "onCompleteParams":[butterfly]
         });
      }
      
      private function setupLeaves() : void
      {
         var leaf:Entity = null;
         var start:Point = null;
         var spatial:Spatial = null;
         var rotation:Number = NaN;
         var i:int = 0;
         _leaves = new Vector.<Entity>();
         for(i = 0; i < 3; )
         {
            leaf = EntityUtils.createMovingEntity(this,super._hitContainer["leaf" + (i + 1)]);
            spatial = leaf.get(Spatial);
            rotation = spatial.rotation;
            start = new Point(spatial.x,spatial.y);
            leaf.add(new OriginPoint(start.x,start.y,rotation));
            _leaves.push(leaf);
            i++;
         }
         dropLeaf();
      }
      
      private function dropLeaf() : void
      {
         var number:int = Math.round(Math.random() * 2);
         var leaf:Entity = _leaves[number];
         var motion:Motion = leaf.get(Motion);
         var spatial:Spatial = leaf.get(Spatial);
         motion.acceleration.y = 12;
         motion.maxVelocity = new Point(5,40);
         var wave:WaveMotion = new WaveMotion();
         wave.add(new WaveMotionData("x",15,0.05));
         wave.add(new WaveMotionData("rotation",-30,0.05));
         var threshold:Threshold = new Threshold("y",">");
         threshold.threshold = 1074;
         threshold.entered.addOnce(Command.create(leafWait,leaf));
         leaf.add(threshold).add(new SpatialAddition()).add(wave);
      }
      
      private function leafWait(leaf:Entity) : void
      {
         var motion:Motion = leaf.get(Motion);
         motion.velocity.y = 0;
         motion.acceleration.y = 0;
         motion.rotationAcceleration = 0;
         motion.rotationVelocity = 0;
         var tween:Tween = new Tween();
         var display:Display = leaf.get(Display);
         tween.to(display,3,{"alpha":0});
         leaf.remove(WaveMotion);
         leaf.add(tween);
         SceneUtil.addTimedEvent(this,new TimedEvent(3,1,Command.create(resetLeaf,leaf)));
      }
      
      private function resetLeaf(leaf:Entity) : void
      {
         leaf.remove(SpatialAddition);
         var spatial:Spatial = leaf.get(Spatial);
         var origin:OriginPoint = leaf.get(OriginPoint);
         spatial.x = origin.x;
         spatial.y = origin.y;
         spatial.rotation = origin.rotation;
         var tween:Tween = leaf.get(Tween);
         var display:Display = leaf.get(Display);
         tween.to(display,1,{"alpha":100});
         SceneUtil.addTimedEvent(this,new TimedEvent(3,1,dropLeaf));
      }
   }
}

