package game.scenes.virusHunter.stomach.systems
{
   import ash.core.Entity;
   import ash.tools.ListIteratingSystem;
   import engine.components.Audio;
   import engine.components.Display;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.util.Command;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.components.entity.Sleep;
   import game.components.hit.Mover;
   import game.components.motion.WaveMotion;
   import game.components.timeline.Timeline;
   import game.data.WaveMotionData;
   import game.scenes.virusHunter.VirusHunterEvents;
   import game.scenes.virusHunter.stomach.Stomach;
   import game.scenes.virusHunter.stomach.components.Food;
   import game.scenes.virusHunter.stomach.nodes.FoodNode;
   import game.util.Utils;
   import org.flintparticles.common.counters.Steady;
   
   public class FoodSystem extends ListIteratingSystem
   {
      
      private static const MIN_WAIT_TIME:uint = 1;
      
      private static const MAX_WAIT_TIME:uint = 1;
      
      private static const FLOAT_HEIGHT:uint = 2300;
      
      private static const IDLE_STATE:String = "idle_state";
      
      private static const FALLING_STATE:String = "falling_state";
      
      private static const FLOATING_STATE:String = "floating_state";
      
      private static const DIGESTING_STATE:String = "digesting_state";
      
      private var state:String;
      
      private var waitTime:Number;
      
      private var elapsedTime:Number;
      
      private var numComplete:uint;
      
      private var emitter:Emitter;
      
      private var scene:Stomach;
      
      private var events:VirusHunterEvents;
      
      public function FoodSystem(scene:Stomach, events:VirusHunterEvents, acid:Entity)
      {
         super(FoodNode,updateNode);
         this.state = "idle_state";
         this.numComplete = 0;
         this.elapsedTime = 0;
         this.waitTime = Utils.randNumInRange(1,1);
         this.emitter = acid.get(Emitter);
         this.scene = scene;
         this.events = events;
      }
      
      private function updateNode(node:FoodNode, time:Number) : void
      {
         var mover:Mover = null;
         var timeline:Timeline = null;
         var audio:Audio = null;
         var audioSplash:Audio = null;
         var sound:String = null;
         var wave:WaveMotion = null;
         var waveData:WaveMotionData = null;
         var audioAcid:Audio = null;
         var soundAcid:String = null;
         var display:Display = node.display;
         var spatial:Spatial = node.spatial;
         var motion:Motion = node.motion;
         var food:Food = node.food;
         switch(this.state)
         {
            case "idle_state":
               this.elapsedTime += time;
               if(this.elapsedTime >= this.waitTime)
               {
                  this.elapsedTime = 0;
                  if(this.group.shellApi.checkEvent("splinter_removed"))
                  {
                     timeline = this.scene.mouth.get(Timeline);
                     timeline.gotoAndPlay("open");
                     timeline.reverse = false;
                     timeline.handleLabel("close",Command.create(handleLabel,timeline,"close"));
                     audio = this.scene.mouth.get(Audio);
                     audio.play("effects/contract_expand_muscle_0" + Utils.randInRange(1,2) + ".mp3",false,"position");
                     this.group.getEntityById("muscle1").remove(Mover);
                     if(this.group.shellApi.checkEvent("splinter_removed"))
                     {
                        this.group.getEntityById("doorMouth").add(new Sleep(false,true));
                     }
                  }
                  this.state = "falling_state";
               }
               break;
            case "falling_state":
               switch(food.state)
               {
                  case "idle_state":
                     timeline = node.entity.get(Timeline);
                     if(Math.random() > 0.2)
                     {
                        timeline.gotoAndStop(3);
                     }
                     else
                     {
                        timeline.gotoAndStop(Utils.randInRange(0,2));
                        spatial.scale = Utils.randNumInRange(0.5,1);
                        if(Math.random() > 0.5)
                        {
                           spatial.scaleX *= -1;
                        }
                     }
                     spatial.x = 920;
                     spatial.y = 120;
                     motion.velocity.x = Utils.randNumInRange(700,1200);
                     motion.velocity.y = 50;
                     motion.friction.x = 400;
                     motion.rotationFriction = 0;
                     motion.rotationVelocity = Utils.randNumInRange(-200,200);
                     motion.acceleration.y = 600;
                     food.state = "spawning_state";
                     break;
                  case "spawning_state":
                     if(Math.random() < 0.03)
                     {
                        display.alpha = 1;
                        motion.pause = false;
                        food.state = "falling_state";
                     }
                     break;
                  case "falling_state":
                     if(spatial.y >= 2300)
                     {
                        audioSplash = node.entity.get(Audio);
                        sound = "acid_splash_0" + Utils.randInRange(1,3) + ".mp3";
                        audioSplash.play("effects/" + sound,false,"position");
                        motion.velocity = new Point();
                        motion.rotationFriction = 50;
                        motion.acceleration.y = 0;
                        food.emitter.emitter.start();
                        food.state = "surfacing_state";
                     }
                     break;
                  case "surfacing_state":
                     motion.acceleration.y = -5 - (spatial.y - 2300) * 5;
                     if(spatial.y <= 2300)
                     {
                        this.numComplete++;
                        spatial.y = 2300;
                        motion.velocity = new Point();
                        motion.acceleration = new Point();
                        motion.previousAcceleration = new Point();
                        wave = new WaveMotion();
                        waveData = new WaveMotionData();
                        waveData.property = "rotation";
                        waveData.magnitude = 5;
                        waveData.rate = 0.08;
                        waveData.radians = Utils.randNumInRange(3.141592653589793 / 2,3.141592653589793);
                        wave.data.push(waveData);
                        waveData = new WaveMotionData();
                        waveData.property = "y";
                        waveData.magnitude = 4;
                        waveData.rate = Utils.randNumInRange(0.05,0.075);
                        wave.data.push(waveData);
                        node.entity.add(wave);
                        node.entity.add(new SpatialAddition());
                        food.state = "floating_state";
                     }
               }
               if(this.numComplete >= Stomach(this.group).numChunks)
               {
                  this.numComplete = 0;
                  this.waitTime = Utils.randNumInRange(1,1);
                  if(this.group.shellApi.checkEvent("splinter_removed"))
                  {
                     timeline = this.scene.mouth.get(Timeline);
                     timeline.gotoAndPlay("close");
                     timeline.reverse = true;
                     timeline.handleLabel("open",Command.create(handleLabel,timeline,"open"));
                     audio = this.scene.mouth.get(Audio);
                     audio.play("effects/contract_expand_muscle_0" + Utils.randInRange(1,2) + ".mp3",false,"position");
                     mover = new Mover();
                     mover.acceleration = new Point(1200,1200);
                     this.group.getEntityById("muscle1").add(mover);
                     this.group.getEntityById("doorMouth").add(new Sleep(true,true));
                  }
                  this.state = "floating_state";
               }
               break;
            case "floating_state":
               this.elapsedTime += time;
               if(this.elapsedTime >= this.waitTime)
               {
                  this.elapsedTime = 0;
                  this.emitter.start = true;
                  this.emitter.emitter.counter.resume();
                  if(this.group.shellApi.checkEvent("got_shield") && this.group.shellApi.checkEvent("splinter_removed"))
                  {
                     timeline = this.scene.intestine.get(Timeline);
                     timeline.gotoAndPlay("open");
                     timeline.reverse = false;
                     timeline.handleLabel("close",Command.create(handleLabel,timeline,"close"));
                     audio = this.scene.intestine.get(Audio);
                     audio.play("effects/contract_expand_muscle_0" + Utils.randInRange(1,2) + ".mp3",false,"position");
                     this.group.getEntityById("muscle2").remove(Mover);
                     this.group.getEntityById("doorIntestine").add(new Sleep(false,true));
                  }
                  this.state = "digesting_state";
               }
               break;
            case "digesting_state":
               switch(food.state)
               {
                  case "floating_state":
                     motion.friction.y = Utils.randNumInRange(10,30);
                     motion.acceleration.y = Utils.randNumInRange(20,70);
                     food.alphaRate = Utils.randNumInRange(0.005,0.03);
                     food.scaleRate = Utils.randNumInRange(0.005,0.01);
                     food.state = "digesting_state";
                     break;
                  case "digesting_state":
                     display.alpha -= food.alphaRate;
                     if(Math.abs(spatial.scaleX) - food.scaleRate > 0)
                     {
                        if(spatial.scaleX > 0)
                        {
                           spatial.scaleX -= food.scaleRate;
                           spatial.scaleY -= food.scaleRate;
                        }
                        else
                        {
                           spatial.scaleX += food.scaleRate;
                           spatial.scaleY -= food.scaleRate;
                        }
                     }
                     else
                     {
                        spatial.scale = 0;
                     }
                     if(display.alpha <= 0)
                     {
                        this.numComplete++;
                        motion.pause = true;
                        display.alpha = 0;
                        spatial.scaleX = 1;
                        spatial.scaleY = 1;
                        node.entity.remove(WaveMotion);
                        node.entity.remove(SpatialAddition);
                        food.state = "idle_state";
                     }
               }
               if(Math.random() < 0.01)
               {
                  audioAcid = this.group.getEntityById("acidSound").get(Audio);
                  soundAcid = "dissolve_bubbling_01.mp3";
                  audioAcid.play("effects/" + soundAcid,false,"position");
               }
               Steady(this.emitter.emitter.counter).rate = 15 + 10 * this.numComplete;
               if(this.numComplete >= Stomach(this.group).numChunks)
               {
                  this.numComplete = 0;
                  this.waitTime = Utils.randNumInRange(1,1);
                  this.emitter.emitter.counter.stop();
                  if(this.group.shellApi.checkEvent("got_shield") && this.group.shellApi.checkEvent("splinter_removed"))
                  {
                     timeline = this.scene.intestine.get(Timeline);
                     timeline.gotoAndPlay("close");
                     timeline.reverse = true;
                     timeline.handleLabel("open",Command.create(handleLabel,timeline,"open"));
                     audio = this.scene.intestine.get(Audio);
                     audio.play("effects/contract_expand_muscle_0" + Utils.randInRange(1,2) + ".mp3",false,"position");
                     mover = new Mover();
                     mover.acceleration = new Point(0,-1500);
                     this.group.getEntityById("muscle2").add(mover);
                     this.group.getEntityById("doorIntestine").add(new Sleep(true,true));
                  }
                  this.state = "idle_state";
               }
         }
      }
      
      private function handleLabel(timeline:Timeline, label:String) : void
      {
         timeline.gotoAndStop(label);
      }
   }
}

