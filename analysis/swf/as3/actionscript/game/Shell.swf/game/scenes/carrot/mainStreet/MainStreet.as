package game.scenes.carrot.mainStreet
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.components.Tween;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.entity.Dialog;
   import game.components.entity.OriginPoint;
   import game.components.entity.character.animation.RigAnimation;
   import game.components.motion.Threshold;
   import game.components.motion.WaveMotion;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.animation.Animation;
   import game.data.animation.entity.character.Proud;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.comm.PopResponse;
   import game.scene.template.CharacterGroup;
   import game.scene.template.ItemGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.carrot.CarrotEvents;
   import game.systems.motion.ThresholdSystem;
   import game.systems.motion.WaveMotionSystem;
   import game.ui.popup.IslandEndingPopup;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public class MainStreet extends PlatformerGameScene
   {
      
      private var _events:CarrotEvents;
      
      private var _leaves:Vector.<Entity>;
      
      public function MainStreet()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carrot/mainStreet/";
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
         var lookAspectData:LookAspectData = null;
         var lookData:LookData = null;
         _events = super.events as CarrotEvents;
         super.addSystem(new ThresholdSystem());
         super.addSystem(new WaveMotionSystem());
         if(shellApi.checkEvent("cat_following"))
         {
            cat = super.getEntityById("cat");
            ToolTipCreator.removeFromEntity(cat);
            cat.get(Spatial).x = shellApi.player.get(Spatial).x;
            cat.get(Spatial).y = shellApi.player.get(Spatial).y;
            charGroup = super.getGroupById("characterGroup") as CharacterGroup;
            charGroup.addFSM(cat);
            CharUtils.followEntity(cat,shellApi.player,new Point(300,200));
         }
         if(shellApi.checkEvent("destroyed_rabbot"))
         {
            setupButterflies();
            if(!super.shellApi.checkEvent("gotItem_" + "medalCarrot"))
            {
               awardMedalSequence();
            }
         }
         else
         {
            hideButterflies();
            MovieClip(super._hitContainer["hole"]).visible = false;
         }
         if(!shellApi.checkEvent("gotItem_" + "droneEars"))
         {
            lookAspectData = SkinUtils.getLookAspect(player,"facial");
            if(lookAspectData)
            {
               lookData = new LookData();
               lookData.applyAspect(lookAspectData);
               if(lookAspectData.value == "rabbitcon2")
               {
                  SkinUtils.removeLook(player,lookData);
               }
            }
         }
         setupLeaves();
         super.loaded();
      }
      
      private function awardMedalSequence() : void
      {
         var spatial:Spatial = super.player.get(Spatial);
         spatial.x = 850;
         spatial.y = 940;
         CharUtils.setDirection(super.player,false);
         SceneUtil.lockInput(this,true,false);
         super.shellApi.eventTriggered.add(onEventTriggered);
         Dialog(super.getEntityById("char1").get(Dialog)).sayById("destroyed_rabbot");
      }
      
      private function onEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "award_medal")
         {
            super.shellApi.eventTriggered.remove(onEventTriggered);
            super.shellApi.getItem("medalCarrot");
            ItemGroup(super.getGroupById("itemGroup")).showItem("medalCarrot","",null,onMedalReceived);
            super.shellApi.triggerEvent("victory",true);
         }
      }
      
      private function onMedalReceived() : void
      {
         CharUtils.setAnim(super.player,Proud);
         RigAnimation(CharUtils.getRigAnim(super.player)).ended.add(onCelebrateEnd);
      }
      
      private function onCelebrateEnd(anim:Animation = null) : void
      {
         RigAnimation(CharUtils.getRigAnim(super.player)).ended.remove(onCelebrateEnd);
         shellApi.completedIsland("",onCompletions);
      }
      
      private function onCompletions(response:PopResponse) : void
      {
         SceneUtil.lockInput(this,false,false);
         var islandEndPopup:IslandEndingPopup = new IslandEndingPopup(this.overlayContainer);
         islandEndPopup.closeButtonInclude = true;
         this.addChildGroup(islandEndPopup);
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
         var origin:OriginPoint = butterfly.get(OriginPoint);
         var wave:WaveMotion = new WaveMotion();
         wave.add(new WaveMotionData("x",Math.random() * 10,Math.random() / 10));
         wave.add(new WaveMotionData("y",Math.random() * 10,Math.random() / 10));
         goalX = Math.random() * 200 + origin.x - 100;
         goalY = Math.random() * 200 + origin.y - 100;
         duration = Math.random() * 3 + 8;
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
         var spatial:Spatial = null;
         var rotation:Number = NaN;
         var motion:* = null;
         var i:int = 0;
         _leaves = new Vector.<Entity>();
         for(i = 0; i < 2; )
         {
            leaf = EntityUtils.createMovingEntity(this,super._hitContainer["leaf" + (i + 1)]);
            spatial = leaf.get(Spatial);
            rotation = spatial.rotation;
            leaf.add(new OriginPoint(spatial.x,spatial.y,rotation));
            _leaves.push(leaf);
            i++;
         }
         dropLeaf();
      }
      
      private function dropLeaf() : void
      {
         var number:int = Math.round(Math.random());
         var leaf:Entity = _leaves[number];
         var motion:Motion = leaf.get(Motion);
         var spatial:Spatial = leaf.get(Spatial);
         var spatialAddition:SpatialAddition = new SpatialAddition();
         motion.acceleration.y = 12;
         motion.maxVelocity = new Point(5,40);
         var wave:WaveMotion = new WaveMotion();
         wave.add(new WaveMotionData("x",15,0.05));
         wave.add(new WaveMotionData("rotation",-30,0.05));
         var threshold:Threshold = new Threshold("y",">");
         threshold.threshold = 917;
         threshold.entered.addOnce(Command.create(leafWait,leaf));
         leaf.add(threshold).add(spatialAddition).add(wave);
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

