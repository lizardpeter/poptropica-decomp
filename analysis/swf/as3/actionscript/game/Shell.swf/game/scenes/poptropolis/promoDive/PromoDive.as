package game.scenes.poptropolis.promoDive
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.components.hit.MovieClipHit;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.creators.scene.HitCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.animation.entity.character.Pickaxe;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.profile.TribeData;
   import game.data.scene.hit.HazardHitData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.poptropolis.PoptropolisEvents;
   import game.scenes.poptropolis.promoDive.components.Fish;
   import game.scenes.poptropolis.promoDive.components.Jelly;
   import game.scenes.poptropolis.promoDive.components.Shark;
   import game.scenes.poptropolis.promoDive.particles.BubbleStream;
   import game.scenes.poptropolis.promoDive.particles.SandStream;
   import game.scenes.poptropolis.promoDive.systems.PromoDiveSystem;
   import game.scenes.poptropolis.promoPlatform.PromoPlatform;
   import game.systems.hit.MovieClipHitSystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   import game.util.TimelineUtils;
   import game.util.TribeUtils;
   import game.util.Utils;
   
   public class PromoDive extends PlatformerGameScene
   {
      
      private var fish1:Entity;
      
      private var fish2:Entity;
      
      private var fish3:Entity;
      
      private var fish4:Entity;
      
      private var fish5:Entity;
      
      private var fish6:Entity;
      
      private var fish7:Entity;
      
      private var fish8:Entity;
      
      private var fish9:Entity;
      
      private var fish10:Entity;
      
      private var fishInitializers:Array = [];
      
      private var jellyInitializers:Array = [];
      
      private var sharkInitializers:Array = [];
      
      private var _hitCreator:HitCreator;
      
      public var _interaction:Interaction;
      
      private var digTarget:Entity;
      
      private var popEvents:PoptropolisEvents;
      
      private var _bubbleEmitter:BubbleStream;
      
      private var _bubbleEntity:Entity;
      
      private var sandEmitter:SandStream;
      
      private var sandEntity:Entity;
      
      private var caveFishLayer:Entity;
      
      private var caveFishContainer:DisplayObjectContainer;
      
      public var playerStop:Number = 0;
      
      public function PromoDive()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/poptropolis/promoDive/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         popEvents = super.events as PoptropolisEvents;
         setupPlayerLook();
         setupFish();
         setupJellies();
         setupSharks();
         setupCaveFish();
         digTarget = ButtonCreator.createButtonEntity(MovieClip(_hitContainer["sand"]),this);
         _interaction = digTarget.get(Interaction);
         _interaction.downNative.add(Command.create(onDigDown));
         _bubbleEmitter = new BubbleStream();
         _bubbleEntity = EmitterCreator.create(this,super._hitContainer,_bubbleEmitter,0,-30,player,"bubbleEntity",player.get(Spatial));
         _bubbleEmitter.init();
         if(super.shellApi.checkEvent("promo_dive_finished"))
         {
            super.shellApi.removeEvent("promo_dive_finished");
         }
         if(!super.shellApi.checkEvent("promo_dive_started"))
         {
            super.shellApi.completeEvent("promo_dive_started");
         }
         super.addSystem(new PromoDiveSystem());
         this.addSystem(new MovieClipHitSystem());
         this.player.add(new MovieClipHit("player","fish","jelly","shark"));
      }
      
      private function onDigDown(event:Event) : void
      {
         var tribeData:TribeData = null;
         var xPos:Number = NaN;
         var sandTimer:Timer = null;
         var _startTimer:Timer = null;
         CharUtils.lockControls(super.player);
         var item:Entity = CharUtils.getPart(player,"item");
         var state:String = CharUtils.getStateType(player);
         if(state != "diving" && state != "hurt")
         {
            playerStop = player.get(Spatial).x;
            player.get(Spatial).y = 5000;
            player.get(Spatial).rotation = 0;
            CharUtils.setAnim(player,Pickaxe,false);
            player.get(Timeline).handleLabel("loop",makePickSound,false);
            super.shellApi.removeEvent("promo_dive_started");
            super.shellApi.completeEvent("promo_dive_finished");
            if(!super.shellApi.checkEvent("dug_in_promo"))
            {
               super.shellApi.completeEvent("dug_in_promo");
            }
            tribeData = TribeUtils.getTribeOfPlayer(super.shellApi);
            if(tribeData)
            {
               super.shellApi.track("DugGround",tribeData.name,null,"PoptropolisPromo");
            }
            if(player.get(Spatial).scaleX > 0)
            {
               xPos = -35;
            }
            else
            {
               xPos = 35;
            }
            sandEmitter = new SandStream();
            sandEntity = EmitterCreator.create(this,super._hitContainer,sandEmitter,xPos,40,player,"sandEntity",player.get(Spatial));
            sandTimer = new Timer(500,1);
            sandTimer.addEventListener("timerComplete",startSand);
            sandTimer.start();
            _startTimer = new Timer(3000,1);
            _startTimer.addEventListener("timerComplete",backToPlatform);
            _startTimer.start();
         }
      }
      
      protected function startSand(event:TimerEvent) : void
      {
         sandEmitter.init();
      }
      
      protected function backToPlatform(event:TimerEvent) : void
      {
         super.shellApi.loadScene(PromoPlatform,1534,929);
      }
      
      private function setupPlayerLook() : void
      {
         var lookData:LookData = new LookData();
         lookData.applyAspect(new LookAspectData("facial","pg_divesuit"));
         lookData.applyAspect(new LookAspectData("marks","pg_divesuit"));
         lookData.applyAspect(new LookAspectData("overshirt","pg_divesuit"));
         lookData.applyAspect(new LookAspectData("item","pick"));
         lookData.applyAspect(new LookAspectData("pack","pfirefighter1"));
         SkinUtils.applyLook(player,lookData,false);
      }
      
      private function setupSharks() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var s:Entity = null;
         var spatial:Spatial = null;
         sharkInitializers[0] = [Utils.randInRange(3,5),-200,1150,false];
         sharkInitializers[1] = [Utils.randInRange(3,5),-200,1150,false];
         for(i = 1; i <= 2; )
         {
            clip = _hitContainer["shark" + i];
            s = new Entity();
            s = TimelineUtils.convertClip(clip,this,s);
            spatial = new Spatial();
            spatial.x = clip.x;
            spatial.y = clip.y;
            s.add(spatial);
            s.add(new Display(clip));
            s.add(new Shark(sharkInitializers[i - 1][0],sharkInitializers[i - 1][1],sharkInitializers[i - 1][2],sharkInitializers[i - 1][3]));
            s.add(new MovieClipHit("shark","player"));
            super.addEntity(s);
            s.get(Display).displayObject["head"].gotoAndStop(1);
            addHit(s);
            i++;
         }
      }
      
      private function setupJellies() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var j:Entity = null;
         var spatial:Spatial = null;
         jellyInitializers[0] = [1.5,3007,3210];
         jellyInitializers[1] = [0.8,3471,3650];
         jellyInitializers[2] = [1.5,3468,3660];
         for(i = 1; i <= 3; )
         {
            clip = _hitContainer["j" + i];
            j = new Entity();
            spatial = new Spatial();
            spatial.x = clip.x;
            spatial.y = clip.y;
            j.add(spatial);
            j.add(new Display(clip));
            j.add(new Jelly(jellyInitializers[i - 1][0],jellyInitializers[i - 1][1],jellyInitializers[i - 1][2]));
            j.add(new MovieClipHit("jelly","player"));
            super.addEntity(j);
            addHit(j);
            i++;
         }
      }
      
      private function setupFish() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var f:Entity = null;
         var spatial:Spatial = null;
         fishInitializers[0] = [Utils.randInRange(3,5),-100,1050,true,Utils.randInRange(1,7)];
         fishInitializers[1] = [Utils.randInRange(3,5),-100,1050,true,Utils.randInRange(1,7)];
         fishInitializers[2] = [2,480,1100,true,Utils.randInRange(1,7)];
         fishInitializers[3] = [3,-150,480,true,Utils.randInRange(1,7)];
         fishInitializers[4] = [3,480,1100,true,Utils.randInRange(1,7)];
         fishInitializers[5] = [3,-100,1050,true,Utils.randInRange(1,7)];
         fishInitializers[6] = [3,-150,480,true,Utils.randInRange(1,7)];
         fishInitializers[7] = [3,-150,400,true,Utils.randInRange(1,7)];
         fishInitializers[8] = [3,-150,735,true,Utils.randInRange(1,7)];
         fishInitializers[9] = [3,-150,1150,true,Utils.randInRange(1,7)];
         for(i = 1; i <= 10; )
         {
            clip = _hitContainer["fish" + i];
            f = this["fish" + i];
            f = new Entity();
            spatial = new Spatial();
            spatial.x = clip.x;
            spatial.y = clip.y;
            f.add(spatial);
            f.add(new Display(clip));
            f.add(new Fish(fishInitializers[i - 1][0],fishInitializers[i - 1][1],fishInitializers[i - 1][2],fishInitializers[i - 1][3],clip.y));
            f.add(new MovieClipHit("fish","player"));
            super.addEntity(f);
            f.get(Display).displayObject.gotoAndStop(fishInitializers[i - 1][4]);
            addHit(f);
            i++;
         }
      }
      
      private function setupCaveFish() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var f:Entity = null;
         var spatial:Spatial = null;
         caveFishLayer = super.getEntityById("caveFish");
         caveFishContainer = Display(caveFishLayer.get(Display)).displayObject;
         for(i = 1; i <= 13; )
         {
            clip = MovieClip(caveFishContainer)["f" + i];
            clip.fish.gotoAndPlay(Utils.randInRange(1,600));
            if(i < 6)
            {
               clip.fish.fish.gotoAndStop(1);
            }
            else if(i >= 6 && i < 11)
            {
               clip.fish.fish.gotoAndStop(2);
            }
            else if(i == 11)
            {
               clip.fish.fish.gotoAndStop(1);
            }
            else
            {
               clip.fish.fish.gotoAndStop(2);
            }
            clip.mouseEnabled = false;
            clip.mouseChildren = false;
            f = new Entity();
            spatial = new Spatial();
            spatial.x = clip.x;
            spatial.y = clip.y;
            f.add(spatial);
            f.add(new Display(clip));
            super.addEntity(f);
            i++;
         }
      }
      
      public function playSharkAttack() : void
      {
         AudioUtils.play(this,"effects/bear_growl_01.mp3");
      }
      
      private function makePickSound() : void
      {
         super.shellApi.triggerEvent("startPick");
      }
      
      public function makeBiteSound() : void
      {
         super.shellApi.triggerEvent("sharkBite");
      }
      
      private function addHit(entity:Entity, coolDown:Number = 0.75, interval:Number = 0.75, velocity:Number = 300) : void
      {
         if(!_hitCreator)
         {
            _hitCreator = new HitCreator();
         }
         var hazardHitData:HazardHitData = new HazardHitData();
         hazardHitData.knockBackCoolDown = coolDown;
         hazardHitData.knockBackInterval = interval;
         hazardHitData.velocityByHitAngle = true;
         hazardHitData.knockBackVelocity = new Point(0,velocity);
         _hitCreator.makeHit(entity,"hazard",hazardHitData,this);
      }
   }
}

