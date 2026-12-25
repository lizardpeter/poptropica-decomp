package game.scenes.arab3.vizierRoom.popups
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialAddition;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.components.motion.ShakeMotion;
   import game.components.timeline.BitmapSequence;
   import game.components.timeline.Timeline;
   import game.creators.entity.BitmapTimelineCreator;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.WaveMotionData;
   import game.data.ui.TransitionData;
   import game.particles.emitter.specialAbility.FlameBlast;
   import game.scenes.arab3.Arab3Events;
   import game.systems.motion.ShakeMotionSystem;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.BitmapUtils;
   import game.util.EntityUtils;
   import game.util.MotionUtils;
   import game.util.PerformanceUtils;
   import game.util.SceneUtil;
   import game.util.TweenUtils;
   import org.flintparticles.common.actions.Age;
   import org.flintparticles.common.actions.Fade;
   import org.flintparticles.common.counters.Blast;
   import org.flintparticles.common.displayObjects.Blob;
   import org.flintparticles.common.initializers.BitmapImage;
   import org.flintparticles.common.initializers.Lifetime;
   import org.flintparticles.twoD.actions.Move;
   import org.flintparticles.twoD.actions.RotateToDirection;
   import org.flintparticles.twoD.initializers.Position;
   import org.flintparticles.twoD.initializers.Velocity;
   import org.flintparticles.twoD.zones.DiscSectorZone;
   import org.flintparticles.twoD.zones.DiscZone;
   import org.flintparticles.twoD.zones.RectangleZone;
   import org.osflash.signals.Signal;
   
   public class AlchemyTable2 extends Popup
   {
      
      private const FUZE_SOUND:String = "effects/lit_fuse_01_L.mp3";
      
      private const PUFF_SOUND:String = "effects/poof_02.mp3";
      
      private const GRIND_SOUND:String = "effects/grinding_stone_01.mp3";
      
      private const CLEAR_SOUND:String = "effects/trip_01.mp3";
      
      private const COMBINE_SOUND:String = "effects/majong_slide_01.mp3";
      
      private const OIL_SOUND:String = "effects/ls_mud_slide_01.mp3";
      
      private const BONE_MEAL_SOUND:String = "effects/sand_impact_01.mp3";
      
      private const BURLAP_SOUND:String = "effects/scissor_cut_01.mp3";
      
      private const MOONSTONE_SOUND:String = "effects/sand_impact_02.mp3";
      
      private const FEATHER_SOUND:String = "effects/put_misc_item_down_01.mp3";
      
      private const BOOK:String = "effects/falling_paper_01.mp3";
      
      public const BONE_MEAL:String = "bone";
      
      public const MOONSTONE:String = "moon";
      
      public const BURLAP_SACK:String = "sack";
      
      public const SESAME_OIL:String = "oil";
      
      public const ROC_FEATHER:String = "roc";
      
      private var bonemeal:Entity;
      
      private var moonstone:Entity;
      
      private var burlap:Entity;
      
      private var sesameoil:Entity;
      
      private var rocfeather:Entity;
      
      private var mixer:Entity;
      
      private var divination:Entity;
      
      private var levitation:Entity;
      
      private var recipeDivine:Dictionary;
      
      private var recipeLevitation:Dictionary;
      
      private var ingredientSamples:Array;
      
      private var currentIndex:int = 0;
      
      private var bonemealTotal:int = 2;
      
      private var moonstoneTotal:int = 3;
      
      private var burlapTotal:int = 1;
      
      private var sesameoilTotal:int = 0;
      
      private var rocfeatherTotal:int = 0;
      
      private var bonemealCount:int = 0;
      
      private var moonstoneCount:int = 0;
      
      private var burlapCount:int = 0;
      
      private var sesameoilCount:int = 0;
      
      private var rocfeatherCount:int = 0;
      
      private var _events:Arab3Events;
      
      public var completeSignal:Signal;
      
      private var product:String;
      
      private var book:Entity;
      
      public function AlchemyTable2(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.transitionIn = new TransitionData();
         super.transitionIn.duration = 0.3;
         super.transitionIn.startPos = new Point(0,-super.shellApi.viewportHeight);
         super.transitionOut = super.transitionIn.duplicateSwitch();
         super.darkenBackground = true;
         super.groupPrefix = "scenes/arab3/vizierRoom/popups/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(["vizierAlchemyTable.swf"]);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("vizierAlchemyTable.swf",true) as MovieClip;
         this.letterbox(super.screen.content);
         this.darkenAlpha = 0.85;
         super.loadCloseButton();
         super.loaded();
         addSystem(new ShakeMotionSystem());
         setupPuzzle();
      }
      
      private function setupPuzzle() : void
      {
         var sharedPieceTL:BitmapSequence = null;
         var piece:Entity = null;
         var i:int = 0;
         recipeDivine = new Dictionary();
         recipeDivine["bone"] = 2;
         recipeDivine["moon"] = 3;
         recipeDivine["sack"] = 1;
         recipeDivine["oil"] = 0;
         recipeDivine["roc"] = 0;
         recipeLevitation = new Dictionary();
         recipeLevitation["bone"] = 0;
         recipeLevitation["moon"] = 2;
         recipeLevitation["sack"] = 0;
         recipeLevitation["oil"] = 3;
         recipeLevitation["roc"] = 1;
         if(PerformanceUtils.qualityLevel < 60)
         {
            BitmapUtils.convertContainer(screen.content["BG"],PerformanceUtils.defaultBitmapQuality);
            BitmapUtils.convertContainer(screen.content["bone"],PerformanceUtils.defaultBitmapQuality);
            BitmapUtils.convertContainer(screen.content["moon"],PerformanceUtils.defaultBitmapQuality);
            BitmapUtils.convertContainer(screen.content["sack"],PerformanceUtils.defaultBitmapQuality);
            BitmapUtils.convertContainer(screen.content["oil"],PerformanceUtils.defaultBitmapQuality);
            BitmapUtils.convertContainer(screen.content["roc"],PerformanceUtils.defaultBitmapQuality);
            BitmapUtils.convertContainer(screen.content["book"],PerformanceUtils.defaultBitmapQuality);
            BitmapUtils.convertContainer(screen.content["mixer"],PerformanceUtils.defaultBitmapQuality);
            sharedPieceTL = BitmapTimelineCreator.createSequence(screen.content["piece0"]);
         }
         bonemeal = EntityUtils.createSpatialEntity(this,screen.content["bone"],screen.content);
         moonstone = EntityUtils.createSpatialEntity(this,screen.content["moon"],screen.content);
         burlap = EntityUtils.createSpatialEntity(this,screen.content["sack"],screen.content);
         sesameoil = EntityUtils.createSpatialEntity(this,screen.content["oil"],screen.content);
         rocfeather = EntityUtils.createSpatialEntity(this,screen.content["roc"],screen.content);
         book = EntityUtils.createSpatialEntity(this,screen.content["book"],screen.content);
         var inter:Interaction = InteractionCreator.addToEntity(bonemeal,["click"]);
         inter.click.add(Command.create(placeIngredient,"bone"));
         ToolTipCreator.addToEntity(bonemeal);
         inter = InteractionCreator.addToEntity(moonstone,["click"]);
         inter.click.add(Command.create(placeIngredient,"moon"));
         ToolTipCreator.addToEntity(moonstone);
         inter = InteractionCreator.addToEntity(burlap,["click"]);
         inter.click.add(Command.create(placeIngredient,"sack"));
         ToolTipCreator.addToEntity(burlap);
         inter = InteractionCreator.addToEntity(sesameoil,["click"]);
         inter.click.add(Command.create(placeIngredient,"oil"));
         ToolTipCreator.addToEntity(sesameoil);
         inter = InteractionCreator.addToEntity(rocfeather,["click"]);
         inter.click.add(Command.create(placeIngredient,"roc"));
         ToolTipCreator.addToEntity(rocfeather);
         inter = InteractionCreator.addToEntity(book,["click"]);
         inter.click.add(Command.create(openBook));
         ToolTipCreator.addToEntity(book);
         mixer = EntityUtils.createSpatialEntity(this,screen.content["mixer"],screen.content);
         inter = InteractionCreator.addToEntity(mixer,["click"]);
         inter.click.add(Command.create(combineIngredients));
         ToolTipCreator.addToEntity(mixer);
         if(!shellApi.checkHasItem("burlap_sack"))
         {
            removeEntity(burlap);
         }
         if(!shellApi.checkHasItem("moon_dust"))
         {
            removeEntity(moonstone);
         }
         if(!shellApi.checkHasItem("bone_meal"))
         {
            removeEntity(bonemeal);
         }
         if(!shellApi.checkHasItem("sesame_oil"))
         {
            removeEntity(sesameoil);
         }
         if(!shellApi.checkHasItem("roc_feather"))
         {
            removeEntity(rocfeather);
         }
         if(!shellApi.checkHasItem("magic_book"))
         {
            removeEntity(book);
            product = "noBook";
            SceneUtil.lockInput(this,true);
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,deliverResult));
         }
         divination = EntityUtils.createSpatialEntity(this,screen.content["divination"],screen.content);
         levitation = EntityUtils.createSpatialEntity(this,screen.content["levitation"],screen.content);
         divination.get(Display).visible = false;
         levitation.get(Display).visible = false;
         ingredientSamples = [];
         var clip:MovieClip = screen.content["piece0"];
         for(i = 0; i < 6; )
         {
            clip = screen.content["piece" + i];
            if(sharedPieceTL)
            {
               piece = BitmapTimelineCreator.createBitmapTimeline(clip,true,true,sharedPieceTL,PerformanceUtils.defaultBitmapQuality);
               addEntity(piece);
            }
            else
            {
               piece = EntityUtils.createMovingTimelineEntity(this,clip,screen.content);
            }
            inter = InteractionCreator.addToEntity(piece,["click"]);
            inter.click.add(clearIngredients);
            ToolTipCreator.addToEntity(piece);
            Timeline(piece.get(Timeline)).gotoAndStop("empty");
            ingredientSamples.push(piece);
            i++;
         }
         var center:MovieClip = screen.content["center"];
         center.mouseChildren = false;
         center.mouseEnabled = false;
         center = screen.content["center2"];
         center.mouseChildren = false;
         center.mouseEnabled = false;
      }
      
      private function openBook(... p) : void
      {
         AudioUtils.play(this,"effects/falling_paper_01.mp3");
         var popup:MagicBookPopup = this.addChildGroup(new MagicBookPopup(this.container)) as MagicBookPopup;
      }
      
      private function clearIngredients(ent:*) : void
      {
         for each(var piece:Entity in ingredientSamples)
         {
            Timeline(piece.get(Timeline)).gotoAndStop("empty");
         }
         bonemealCount = 0;
         moonstoneCount = 0;
         burlapCount = 0;
         sesameoilCount = 0;
         rocfeatherCount = 0;
         currentIndex = 0;
         AudioUtils.play(this,"effects/trip_01.mp3",1,false,null,null,1.5);
      }
      
      private function combineIngredients(... p) : void
      {
         SceneUtil.lockInput(this,true);
         var center:MovieClip = screen.content["center"];
         center.mouseChildren = false;
         center.mouseEnabled = false;
         for each(var piece:Entity in ingredientSamples)
         {
            TweenUtils.entityTo(piece,Spatial,0.5,{
               "x":center.x,
               "y":center.y
            });
         }
         TweenUtils.entityTo(mixer,Spatial,1,{
            "x":center.x,
            "y":center.y - 50,
            "onComplete":smash
         });
         AudioUtils.play(this,"effects/majong_slide_01.mp3",1,false,null,null,1.5);
      }
      
      private function smash() : void
      {
         AudioUtils.play(this,"effects/grinding_stone_01.mp3",1,false,null,null,1.1);
         mixer.add(new ShakeMotion(new RectangleZone(-7,-7,7,7)));
         mixer.add(new SpatialAddition());
         SceneUtil.addTimedEvent(this,new TimedEvent(1.5,1,checkResult));
      }
      
      private function checkResult() : void
      {
         var label:String = null;
         var tl:Timeline = null;
         var center2:MovieClip = screen.content["center2"];
         center2.mouseChildren = false;
         center2.mouseEnabled = false;
         TweenUtils.entityTo(mixer,Spatial,0.4,{
            "x":center2.x,
            "y":center2.y
         });
         mixer.remove(ShakeMotion);
         AudioUtils.stop(this,"effects/grinding_stone_01.mp3");
         for each(var piece:Entity in ingredientSamples)
         {
            tl = Timeline(piece.get(Timeline));
            tl.gotoAndStop("empty");
            label = tl.data.getFrame(tl.currentIndex).label;
            if(label == "bone")
            {
               bonemealCount++;
            }
            else if(label == "moon")
            {
               moonstoneCount++;
            }
            else if(label == "sack")
            {
               burlapCount++;
            }
            else if(label == "oil")
            {
               sesameoilCount++;
            }
            else if(label == "roc")
            {
               rocfeatherCount++;
            }
         }
         product = getProduct();
         var center:MovieClip = screen.content["center"];
         makePoof(center.x,center.y);
         SceneUtil.addTimedEvent(this,new TimedEvent(1.6,1,deliverResult));
      }
      
      private function getProduct() : String
      {
         var product:String = "NOTHING";
         var success:Boolean = bonemealCount == recipeDivine["bone"] && moonstoneCount == recipeDivine["moon"] && burlapCount == recipeDivine["sack"] && sesameoilCount == recipeDivine["oil"] && rocfeatherCount == recipeDivine["roc"];
         if(success)
         {
            product = "divination_dust";
            divination.get(Display).visible = true;
         }
         else
         {
            success = bonemealCount == recipeLevitation["bone"] && moonstoneCount == recipeLevitation["moon"] && burlapCount == recipeLevitation["sack"] && sesameoilCount == recipeLevitation["oil"] && rocfeatherCount == recipeLevitation["roc"];
            if(success)
            {
               product = "magic_carpet";
               floatPotion();
            }
         }
         return product;
      }
      
      private function floatPotion() : void
      {
         levitation.get(Display).visible = true;
         MotionUtils.addWaveMotion(levitation,new WaveMotionData("y",0.5,0.05,"sin"));
      }
      
      private function deliverResult() : void
      {
         SceneUtil.lockInput(this,false);
         this.popupRemoved.add(Command.create(completeSignal.dispatch,product));
         close(true);
      }
      
      private function makePoof(x:Number, y:Number) : void
      {
         var bitmapData:BitmapData = BitmapUtils.createBitmapData(new Blob(30,16777215));
         var puff:FlameBlast = new FlameBlast();
         puff.counter = new Blast(25);
         puff.addInitializer(new Lifetime(0.2,0.35));
         puff.addInitializer(new Velocity(new DiscSectorZone(new Point(0,0),300,200,-3.141592653589793,3.141592653589793)));
         puff.addInitializer(new Position(new DiscZone(new Point(0,0),18)));
         puff.addInitializer(new BitmapImage(bitmapData,true,6));
         puff.addAction(new Age());
         puff.addAction(new Move());
         puff.addAction(new RotateToDirection());
         puff.addAction(new Fade(0.95,0));
         EmitterCreator.create(this,screen.content,puff,x,y);
         AudioUtils.play(this,"effects/poof_02.mp3",1,false,null,null,1.5);
      }
      
      private function placeIngredient(x:*, ingredient:String) : void
      {
         Timeline(ingredientSamples[currentIndex].get(Timeline)).gotoAndStop(ingredient);
         currentIndex++;
         if(currentIndex > ingredientSamples.length - 1)
         {
            currentIndex = 0;
         }
         placeSound(ingredient);
      }
      
      private function placeSound(ingredient:String) : void
      {
         switch(ingredient)
         {
            case "bone":
               AudioUtils.play(this,"effects/sand_impact_01.mp3",1,false,null,null,1);
               break;
            case "moon":
               AudioUtils.play(this,"effects/sand_impact_02.mp3",1,false,null,null,1);
               break;
            case "sack":
               AudioUtils.play(this,"effects/scissor_cut_01.mp3",1,false,null,null,0.9);
               break;
            case "oil":
               AudioUtils.play(this,"effects/ls_mud_slide_01.mp3",1,false,null,null,0.9);
               break;
            case "roc":
               AudioUtils.play(this,"effects/put_misc_item_down_01.mp3",1.2,false,null,null,1);
               break;
            default:
               AudioUtils.play(this,"effects/sand_impact_01.mp3",1,false,null,null,1);
         }
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         super.close(removeOnClose,onCloseHandler);
      }
   }
}

