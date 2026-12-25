package game.scenes.survival2.shared.flippingRocks
{
   import ash.core.Entity;
   import engine.components.Audio;
   import engine.components.AudioRange;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.SpatialOffset;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.animation.FSMControl;
   import game.components.entity.Children;
   import game.components.entity.FollowClipInTimeline;
   import game.components.hit.Platform;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.animation.entity.character.FlipObject;
   import game.systems.entity.FollowClipInTimelineSystem;
   import game.util.BitmapUtils;
   import game.util.CharUtils;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PlatformUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class FlipGroup extends Group
   {
      
      private var scene:Group;
      
      private var container:DisplayObjectContainer;
      
      private const LIFT_SOUND:String = "lift_heavy_object_from_dirt_01.mp3";
      
      private const LAND_SOUND:String = "snow_large_impact_01.mp3";
      
      private var audioRange:AudioRange;
      
      public function FlipGroup(scene:Group, container:DisplayObjectContainer)
      {
         super();
         this.scene = scene;
         this.container = container;
         this.scene.addSystem(new FollowClipInTimelineSystem());
         audioRange = new AudioRange(500,0,1);
      }
      
      public function createFlippingEntity(clip:MovieClip, objectName:String, flips:int, startPosition:int, makePlatforms:Boolean = true, assetFrame:int = 1, top:Boolean = false) : Entity
      {
         var object:MovieClip = null;
         var bounds:Rectangle = null;
         var offsetHeight:Number = NaN;
         var platClip:Sprite = null;
         var rockPlatform:Entity = null;
         if(PlatformUtils.isMobileOS)
         {
            BitmapUtils.convertContainer(clip);
         }
         MovieClip(clip[objectName]).gotoAndStop(assetFrame);
         var rock:Entity = EntityUtils.createSpatialEntity(scene,clip,container);
         TimelineUtils.convertClip(clip,scene,rock,null,false);
         rock.add(new FlippableRock(rock.get(Timeline),flips,startPosition,0,top)).add(new SceneInteraction()).add(new Id(clip.name)).add(new Audio()).add(audioRange);
         var interact:Interaction = InteractionCreator.addToEntity(rock,["click"],clip);
         interact.click.add(clickRock);
         var interaction:SceneInteraction = rock.get(SceneInteraction);
         interaction.minTargetDelta.x = 50;
         interaction.minTargetDelta.y = 150;
         interaction.autoSwitchOffsets = false;
         interaction.offsetDirection = true;
         interaction.validCharStates = new <String>["stand"];
         interaction.reached.add(Command.create(flipRock));
         ToolTipCreator.addToEntity(rock);
         var flip:FlippableRock = rock.get(FlippableRock);
         flip.objectName = objectName;
         flip.flipped.add(Command.create(flipped,rock));
         var extraPlatformLength:Number = 25;
         if(makePlatforms)
         {
            object = clip[flip.objectName];
            bounds = object.getBounds(object);
            offsetHeight = 0;
            if(top)
            {
               offsetHeight = -bounds.height / 2;
               extraPlatformLength = 0;
            }
            platClip = new Sprite();
            platClip.mouseEnabled = false;
            platClip.graphics.beginFill(0,0);
            platClip.graphics.drawRect(bounds.x - extraPlatformLength,bounds.y,bounds.width + extraPlatformLength * 2,bounds.height);
            platClip.mouseEnabled = false;
            rockPlatform = EntityUtils.createSpatialEntity(scene,platClip,container);
            rockPlatform.add(new Platform()).add(new FollowClipInTimeline(object,new Point(0,offsetHeight),rock.get(Spatial),true)).add(new Id(clip.name + "_platform"));
            DisplayUtils.moveToOverUnder(platClip,clip,false);
            if(top)
            {
               platClip = new Sprite();
               platClip.mouseEnabled = false;
               platClip.graphics.beginFill(0,0);
               platClip.graphics.drawRect(bounds.x - extraPlatformLength,bounds.y,bounds.width + extraPlatformLength * 2,bounds.height);
               platClip.mouseEnabled;
               rockPlatform = EntityUtils.createSpatialEntity(scene,platClip,container);
               rockPlatform.add(new Platform()).add(new FollowClipInTimeline(object,new Point(0,offsetHeight),rock.get(Spatial),true,180)).add(new Id(clip.name + "_platform2"));
               DisplayUtils.moveToOverUnder(platClip,clip,false);
            }
         }
         shellApi.getUserField(shellApi.sceneName + "_" + clip.name,shellApi.island,Command.create(gotRockPosition,startPosition,rock));
         return rock;
      }
      
      private function gotRockPosition(currentPosition:*, startPosition:int, rock:Entity) : void
      {
         var position:uint = 0;
         if(!DataUtils.isNull(currentPosition))
         {
            position = DataUtils.getUint(currentPosition);
         }
         else
         {
            position = uint(startPosition);
         }
         var flippableRock:FlippableRock = rock.get(FlippableRock);
         flippableRock.currentPosition = position;
         Timeline(rock.get(Timeline)).gotoAndStop("position" + position);
         flipped(rock);
      }
      
      private function clickRock(rock:Entity) : void
      {
         var playerSpatial:Spatial = scene.shellApi.player.get(Spatial);
         var rockSpatial:Spatial = rock.get(Spatial);
         var interaction:SceneInteraction = rock.get(SceneInteraction);
         var flip:FlippableRock = rock.get(FlippableRock);
         var clip:MovieClip = Display(rock.get(Display)).displayObject as MovieClip;
         var rockClip:MovieClip = clip[flip.objectName];
         if(playerSpatial.x < rockSpatial.x + rockClip.x)
         {
            flip.flippingForward = true;
            if(flip.canFlip())
            {
               interaction.offsetX = rockClip.x - rockClip.width / 4;
            }
         }
         else
         {
            flip.flippingForward = false;
            if(flip.canFlip())
            {
               interaction.offsetX = rockClip.x + rockClip.width / 4;
            }
         }
      }
      
      private function flipped(rock:Entity) : void
      {
         FSMControl(scene.shellApi.player.get(FSMControl)).active = true;
         var interaction:SceneInteraction = rock.get(SceneInteraction);
         var clip:MovieClip = Display(rock.get(Display)).displayObject as MovieClip;
         var flip:FlippableRock = rock.get(FlippableRock);
         var rockClip:MovieClip = clip[flip.objectName];
         interaction.offsetX = rockClip.x;
         interaction.offsetY = rockClip.y;
         var platform:Entity = scene.getEntityById(rock.get(Id).id + "_platform");
         if(platform != null)
         {
            platform.add(new Platform());
            if(flip.top)
            {
               platform = scene.getEntityById(rock.get(Id).id + "_platform2");
               platform.add(new Platform());
            }
         }
         var toolTip:Entity = Children(rock.get(Children)).children[0];
         var offSet:SpatialOffset = toolTip.get(SpatialOffset);
         offSet.x = interaction.offsetX;
         offSet.y = interaction.offsetY;
         var saveDestination:String = scene.shellApi.sceneName + "_" + rock.get(Id).id;
         shellApi.setUserField(saveDestination,flip.currentPosition,shellApi.island);
         Audio(rock.get(Audio)).play("effects/" + "snow_large_impact_01.mp3",false,"position");
         SceneUtil.lockInput(this,false);
      }
      
      private function flipRock(player:Entity, rock:Entity) : void
      {
         SceneUtil.lockInput(this);
         var flipRock:FlippableRock = rock.get(FlippableRock);
         CharUtils.setAnim(player,FlipObject);
         if(!flipRock.canFlip())
         {
            SceneUtil.lockInput(this,false);
            return;
         }
         Timeline(player.get(Timeline)).handleLabel("flip",Command.create(flip,player,rock));
         var platform:Entity = scene.getEntityById(rock.get(Id).id + "_platform");
         if(platform != null)
         {
            platform.remove(Platform);
            if(flipRock.top)
            {
               platform = scene.getEntityById(rock.get(Id).id + "_platform2");
               platform.remove(Platform);
            }
         }
         Audio(rock.get(Audio)).play("effects/" + "lift_heavy_object_from_dirt_01.mp3",false,"position");
         CharUtils.setDirection(player,flipRock.flippingForward);
      }
      
      private function flip(player:Entity, rock:Entity) : void
      {
         var flipRock:FlippableRock = rock.get(FlippableRock);
         flipRock.flip(flipRock.flippingForward);
      }
   }
}

