package game.scenes.virusHunter.gym
{
   import ash.core.Entity;
   import com.greensock.easing.Quad;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.motion.Destination;
   import game.components.motion.Edge;
   import game.components.motion.WaveMotion;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ButtonCreator;
   import game.data.WaveMotionData;
   import game.data.animation.entity.character.PointItem;
   import game.data.animation.entity.character.WeightLifting;
   import game.data.scene.characterDialog.DialogData;
   import game.scene.template.PlatformerGameScene;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.systems.motion.WaveMotionSystem;
   import game.systems.timeline.BitmapSequenceSystem;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.util.Utils;
   
   public class Gym extends PlatformerGameScene
   {
      
      private var _events:VirusHunterEvents;
      
      private var band:Entity;
      
      private var weight:Sprite;
      
      private var weightIndex:int;
      
      public function Gym()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/virusHunter/gym/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         _events = this.events as VirusHunterEvents;
         this.addSystem(new BitmapSequenceSystem());
         setupMusic();
         setupTreadmills();
         setupWeight();
         setupBuoys();
         setupBubblers();
         setupLockers();
         setupBand();
      }
      
      private function setupMusic() : void
      {
         var music:Entity = new Entity();
         this.addEntity(music);
         music.add(new Spatial(708,240));
         music.add(new AudioRange(2400,0,1,Quad.easeIn));
         music.add(new Id("technoMusic"));
         var audio:Audio = new Audio();
         audio.play("music/Techno_Jam_Filtered.mp3",true,["position","music"]);
         music.add(audio);
      }
      
      private function setupTreadmills() : void
      {
         var i:uint = 0;
         var treadmill:Entity = null;
         var audio:Audio = null;
         for(i = 1; i <= 2; )
         {
            treadmill = new Entity();
            this.addEntity(treadmill);
            treadmill.add(new Id("treadmill" + i));
            treadmill.add(new AudioRange(400,0,0.5));
            switch(int(i) - 1)
            {
               case 0:
                  treadmill.add(new Spatial(360,465));
                  break;
               case 1:
                  treadmill.add(new Spatial(570,465));
            }
            audio = new Audio();
            audio.play("effects/treadmill_servo_01_L.mp3",true,["position","effects"]);
            treadmill.add(audio);
            i++;
         }
      }
      
      private function setupWeight() : void
      {
         this.weight = this.convertToBitmapSprite(this._hitContainer["weight"]).sprite;
         this.weightIndex = this.weight.parent.getChildIndex(this.weight);
         SceneInteraction(this.getEntityById("interaction2").get(SceneInteraction)).reached.add(handleWeightClick);
      }
      
      private function handleWeightClick(player:Entity, weight:Entity) : void
      {
         var audio:Audio = this.player.get(Audio);
         audio.play("effects/lift_up_01.mp3",false,"effects");
         CharUtils.setAnim(this.player,WeightLifting);
         var hand:Entity = CharUtils.getPart(this.shellApi.player,"hand1");
         var display:Display = hand.get(Display);
         display.displayObject.addChildAt(this.weight,0);
         this.weight.x = -40;
         this.weight.y = 0;
         this.weight.scaleX = this.weight.scaleY = 2.7;
         var timeline:Timeline = this.player.get(Timeline);
         timeline.handleLabel("end",handleLift);
      }
      
      private function handleLift() : void
      {
         var audio:Audio = this.player.get(Audio);
         audio.play("effects/lift_up_01.mp3",false,"effects");
         this.weight.x = 737.9;
         this.weight.y = 492.1;
         this.weight.scaleX = this.weight.scaleY = 1;
         this._hitContainer.addChildAt(this.weight,this.weightIndex);
      }
      
      private function setupBuoys() : void
      {
         var i:uint = 0;
         var sprite:Sprite = null;
         var buoy:Entity = null;
         var wave:WaveMotion = null;
         var waveData:WaveMotionData = null;
         this.addSystem(new WaveMotionSystem());
         for(i = 1; i <= 5; )
         {
            sprite = this.convertToBitmapSprite(this._hitContainer["buoy" + i]).sprite;
            buoy = EntityUtils.createSpatialEntity(this,sprite);
            wave = new WaveMotion();
            waveData = new WaveMotionData();
            waveData.property = "y";
            waveData.magnitude = 3;
            waveData.rate = Utils.randNumInRange(0.05,0.075);
            wave.data.push(waveData);
            buoy.add(wave);
            buoy.add(new SpatialAddition());
            i++;
         }
      }
      
      private function setupBubblers() : void
      {
         var i:uint = 0;
         var clip:MovieClip = null;
         var bubbler:Entity = null;
         var bubblerEmitter:Bubbler = null;
         var spout:Entity = null;
         var emitter:Emitter = null;
         var interaction:Interaction = null;
         for(i = 1; i <= 2; )
         {
            clip = this._hitContainer["bubbler" + i];
            bubbler = ButtonCreator.createButtonEntity(clip,this,null,null,["down","up","out"]);
            bubblerEmitter = new Bubbler();
            spout = EmitterCreator.create(this,clip,bubblerEmitter,13,8,null,"spout" + i,null,false);
            emitter = spout.get(Emitter);
            interaction = bubbler.get(Interaction);
            interaction.down.add(Command.create(bubblerDown,emitter));
            interaction.up.add(Command.create(bubblerUp,emitter));
            interaction.out.add(Command.create(bubblerUp,emitter));
            i++;
         }
      }
      
      private function bubblerDown(bubbler:Entity, emitter:Emitter) : void
      {
         emitter.start = true;
         emitter.emitter.counter.resume();
         AudioUtils.play(this,"effects/water_fountain_01_L.mp3",1,true,"effects");
      }
      
      private function bubblerUp(bubbler:Entity, emitter:Emitter) : void
      {
         emitter.emitter.counter.stop();
         AudioUtils.stop(this,"effects/water_fountain_01_L.mp3");
      }
      
      private function setupLockers() : void
      {
         var i:uint = 0;
         var locker:Entity = null;
         var sleep:Sleep = null;
         var interaction:SceneInteraction = null;
         var clip:MovieClip = null;
         for(i = 3; i <= 11; )
         {
            locker = this.getEntityById("interaction" + i);
            sleep = locker.get(Sleep);
            sleep.sleeping = true;
            sleep.useEdgeForBounds = true;
            locker.add(new Edge(100,100,100,100));
            interaction = locker.get(SceneInteraction);
            interaction.approach = false;
            interaction.triggered.add(handleLockerClick);
            locker.add(new Audio());
            clip = this._hitContainer["interaction" + i];
            TimelineUtils.convertClip(clip,this,locker);
            Timeline(locker.get(Timeline)).gotoAndStop("begin");
            i++;
         }
      }
      
      private function handleLockerClick(player:Entity, locker:Entity) : void
      {
         locker.get(Audio).play("effects/metal_panel_open_0" + Utils.randInRange(1,3) + ".mp3",false,"effects");
         locker.get(Timeline).gotoAndPlay("begin");
      }
      
      private function setupBand() : void
      {
         this.band = BitmapTimelineCreator.createBitmapTimeline(this._hitContainer["band"]);
         this.band.get(Display).moveToBack();
         this.addEntity(this.band);
         if(!this.shellApi.checkEvent("gotItem_" + "resistanceBand"))
         {
            this.band.add(new Audio());
            this.band.add(new Id("band"));
            this.band.get(Timeline).gotoAndStop("begin");
            SceneInteraction(super.getEntityById("interaction1").get(SceneInteraction)).reached.addOnce(handleBandClick);
         }
         else
         {
            this.removeEntity(this.getEntityById("interaction1"));
            this.band.get(Timeline).gotoAndStop("removed");
         }
      }
      
      private function handleBandClick(character:Entity, interaction:Entity) : void
      {
         this.removeEntity(interaction);
         this.band.get(Audio).play("effects/rope_strain_04.mp3",false,"effects");
         SceneUtil.lockInput(this);
         CharUtils.setAnim(this.player,PointItem);
         var timeline:Timeline = this.band.get(Timeline);
         timeline.gotoAndPlay("begin");
         timeline.handleLabel("break",handleBandBreak);
         timeline.handleLabel("end",handleBandEnd);
      }
      
      private function handleBandBreak() : void
      {
         var audio:Audio = this.band.get(Audio);
         audio.play("effects/rope_snap_01.mp3",false,"effects");
      }
      
      private function handleBandEnd() : void
      {
         var employee:Entity = this.getEntityById("employee");
         Sleep(employee.get(Sleep)).ignoreOffscreenSleep = true;
         Sleep(employee.get(Sleep)).sleeping = false;
         var spatial:Spatial = player.get(Spatial);
         var destination:Destination = CharUtils.followEntity(employee,this.player,new Point(250,50));
         destination.nextReachAsFinal = true;
         destination.onFinalReached.addOnce(handlePath);
         Display(employee.get(Display)).moveToFront();
      }
      
      private function handlePath(employee:Entity) : void
      {
         CharUtils.setDirection(this.shellApi.player,true);
         var dialog:Dialog = employee.get(Dialog);
         dialog.sayById("band");
         dialog.complete.addOnce(handleBandDialog);
      }
      
      private function handleBandDialog(dialog:DialogData) : void
      {
         this.band.get(Timeline).gotoAndStop("removed");
         SceneUtil.lockInput(this,false);
         CharUtils.stopFollowEntity(this.getEntityById("employee"));
         this.shellApi.getItem("resistanceBand");
      }
   }
}

