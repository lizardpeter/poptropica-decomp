package game.scenes.con2.hallways
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import game.components.entity.Children;
   import game.components.entity.Dialog;
   import game.components.entity.Sleep;
   import game.components.entity.character.Character;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.Timeline;
   import game.components.ui.ToolTipActive;
   import game.creators.entity.BitmapTimelineCreator;
   import game.data.TimedEvent;
   import game.scenes.con2.Con2Events;
   import game.scenes.con2.lobby.Lobby;
   import game.scenes.con2.shared.Poptropicon2Scene;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class Hallways extends Poptropicon2Scene
   {
      
      private var _events:Con2Events;
      
      private var DOOR_SOUND:String = "effects/openDoor_pushBar.mp3";
      
      private var sasha:Entity;
      
      private var doors:Array = null;
      
      private var sashaClones:Array = null;
      
      private var npcPositions:Array = null;
      
      private var doorIndex:int = 0;
      
      private var correctDoorIndex:int = 0;
      
      private var stage:int = 0;
      
      private var stageCount:int = 3;
      
      private var firstVisit:Boolean = true;
      
      private var center:Entity;
      
      public function Hallways()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/con2/hallways/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         setupBGClutter();
         setupDecorativeNpcs();
         setupDoorPuzzle();
         super.loaded();
      }
      
      private function setupDecorativeNpcs() : void
      {
         var char:* = null;
         var i:int = 0;
         var spatial:Spatial = null;
         var positions:Array = shuffleArray([691,520,760,250,420,170]);
         var chars:Array = shuffleArray([getEntityById("person5"),getEntityById("person6"),getEntityById("person7"),getEntityById("person8"),getEntityById("person9"),getEntityById("person10")]);
         var visibleCount:int = GeomUtils.randomInt(2,4);
         for each(var e:Entity in chars)
         {
            hideNpc(e);
         }
         for(i = 0; i < visibleCount; )
         {
            spatial = chars[i].get(Spatial);
            spatial.x = positions[i];
            showNpc(chars[i]);
            i++;
         }
      }
      
      private function setupDoorPuzzle(... p) : void
      {
         var door:Entity = null;
         var anim:Entity = null;
         var i:int = 0;
         center = EntityUtils.createSpatialEntity(this,_hitContainer["center"],_hitContainer);
         SceneUtil.setCameraTarget(this,center);
         SceneUtil.lockInput(this,true);
         doors = shuffleArray([getEntityById("door2"),getEntityById("door3"),getEntityById("door4")]);
         correctDoorIndex = GeomUtils.randomInt(1,doors.length - 1);
         setupNpcs();
         for(i = 2; i <= 4; )
         {
            door = getEntityById("door" + i);
            SceneInteraction(door.get(SceneInteraction)).reached.removeAll();
            anim = getEntityById("animdoor" + i);
            if(!anim)
            {
               anim = TimelineUtils.convertClip(_hitContainer["animdoor" + i],this,null,null,false);
            }
            i++;
         }
         if(shellApi.checkEvent("sasha_left_expo"))
         {
            SceneUtil.addTimedEvent(this,new TimedEvent(1.4,1,runDoorPuzzle));
         }
         else
         {
            runNoPuzzle();
            returnPlayerControl();
            SceneUtil.addTimedEvent(this,new TimedEvent(1,1,sayMazeComment));
         }
      }
      
      private function sayMazeComment() : void
      {
         var comment:int = 0;
         if(firstVisit)
         {
            firstVisit = false;
            comment = 0;
         }
         else
         {
            comment = GeomUtils.randomInt(1,5);
         }
         Dialog(player.get(Dialog)).sayById("maze" + comment);
      }
      
      private function setupBGClutter() : void
      {
         var i:int = 0;
         var entity:Entity = null;
         for(i = 0; i < 5; )
         {
            entity = getEntityById("clutter" + i);
            if(entity == null)
            {
               entity = EntityUtils.createDisplayEntity(this,_hitContainer["clutter" + i],_hitContainer);
               entity = BitmapTimelineCreator.convertToBitmapTimeline(entity);
               entity.add(new Id("clutter" + i));
            }
            Timeline(entity.get(Timeline)).gotoAndStop(GeomUtils.randomInt(0,5));
            i++;
         }
      }
      
      private function setupNpcs() : void
      {
         var ent:Entity = null;
         var i:int = 0;
         npcPositions = shuffleArray([165,455,735]);
         sasha = getEntityById("sasha");
         sasha.add(new LinkedEntity(doors[correctDoorIndex]));
         sashaClones = shuffleArray([getEntityById("person1"),getEntityById("person2"),getEntityById("person3"),getEntityById("person4")]);
         for each(var e:Entity in sashaClones)
         {
            hideNpc(e);
         }
         if(shellApi.checkEvent("sasha_left_expo"))
         {
            if(stage <= stageCount)
            {
               if(stage > 0)
               {
                  if(stage > 2)
                  {
                     sashaClones = sashaClones.slice(0,2);
                  }
                  else
                  {
                     sashaClones = sashaClones.slice(0,stage);
                  }
                  sasha.get(Spatial).x = npcPositions[0];
                  for(i = 0; i < sashaClones.length; )
                  {
                     ent = sashaClones[i];
                     ent.get(Spatial).x = npcPositions[i + 1];
                     if(doorIndex == correctDoorIndex)
                     {
                        doorIndex++;
                     }
                     ent.add(new LinkedEntity(doors[doorIndex]));
                     doorIndex++;
                     showNpc(ent);
                     i++;
                  }
               }
               else
               {
                  sashaClones = [];
               }
            }
         }
         else
         {
            hideNpc(sasha);
         }
      }
      
      private function runDoorPuzzle(... p) : void
      {
         var i:int = 0;
         var j:int = 0;
         for(i = 0; i < doors.length; )
         {
            SceneInteraction(doors[i].get(SceneInteraction)).reached.removeAll();
            if(i == correctDoorIndex)
            {
               SceneInteraction(doors[i].get(SceneInteraction)).reached.add(correctDoorReached);
            }
            else
            {
               SceneInteraction(doors[i].get(SceneInteraction)).reached.add(wrongDoorReached);
            }
            i++;
         }
         sashaClones.splice(GeomUtils.randomInt(0,sashaClones.length - 1),0,sasha);
         for(j = 0; j < sashaClones.length; )
         {
            moveToDoor(sashaClones[j],sashaClones[j].get(LinkedEntity).link,Command.create(npcDoorReached,j));
            j++;
         }
      }
      
      private function runNoPuzzle(... p) : void
      {
         var i:int = 0;
         for(i = 0; i < doors.length; )
         {
            SceneInteraction(doors[i].get(SceneInteraction)).reached.removeAll();
            SceneInteraction(doors[i].get(SceneInteraction)).reached.add(wrongDoorReached);
            i++;
         }
      }
      
      private function npcDoorReached(char:Entity, index:int) : void
      {
         hideNpc(char);
         AudioUtils.play(this,DOOR_SOUND,1);
         var doorAnim:Entity = getEntityById("anim" + char.get(LinkedEntity).link.get(Id).id);
         Timeline(doorAnim.get(Timeline)).play();
         if(++index >= sashaClones.length)
         {
            if(shellApi.checkEvent("hallway_started"))
            {
               shellApi.completeEvent("hallway_started");
            }
            if(stage == 0 && shellApi.checkEvent("sasha_left_expo"))
            {
               Dialog(player.get(Dialog)).sayById("wait");
            }
            returnPlayerControl();
         }
      }
      
      private function moveToDoor(char:Entity, door:Entity, reached:Function) : void
      {
         var doorSpatial:Spatial = door.get(Spatial);
         CharUtils.moveToTarget(char,doorSpatial.x,doorSpatial.y,null,reached);
      }
      
      private function correctDoorReached(door:Entity, char:Entity) : void
      {
         AudioUtils.play(this,DOOR_SOUND,1);
         if(stage < stageCount)
         {
            stage++;
            fadeOut(true);
         }
         else
         {
            loadNextScene();
         }
      }
      
      private function wrongDoorReached(door:Entity, char:Entity) : void
      {
         AudioUtils.play(this,DOOR_SOUND,1);
         fadeOut(false);
      }
      
      private function shuffleArray(arrayToShuffle:Array) : Array
      {
         var shuffledArray:Array = [];
         while(arrayToShuffle.length > 0)
         {
            shuffledArray.push(arrayToShuffle.splice(Math.round(Math.random() * (arrayToShuffle.length - 1)),1)[0]);
         }
         return shuffledArray;
      }
      
      private function returnPlayerControl() : void
      {
         SceneUtil.lockInput(this,false);
         SceneUtil.setCameraTarget(this,player);
      }
      
      private function hideNpc(npc:Entity) : void
      {
         npc.get(Display).visible = false;
         Children(npc.get(Children)).children[0].remove(ToolTipActive);
         npc.add(new Sleep(true));
         Character(npc.get(Character)).costumizable = false;
      }
      
      private function showNpc(npc:Entity) : void
      {
         npc.get(Display).visible = true;
         Children(npc.get(Children)).children[0].add(new ToolTipActive());
         npc.add(new Sleep(false));
         Character(npc.get(Character)).costumizable = true;
      }
      
      private function fadeOut(succeeded:Boolean) : void
      {
         SceneUtil.lockInput(this,true);
         this.screenEffects.fadeToBlack(0.8,Command.create(resetDoorPuzzle,succeeded));
      }
      
      private function resetDoorPuzzle(succeeded:Boolean) : void
      {
         EntityUtils.removeAllWordBalloons(this);
         for each(var i:Entity in sashaClones)
         {
            showNpc(i);
            Display(i.get(Display)).moveToFront();
         }
         doorIndex = 0;
         player.get(Spatial).x = 50;
         this.screenEffects.fadeFromBlack(1,Command.create(progressComment,succeeded));
         setupBGClutter();
         setupDoorPuzzle();
         setupDecorativeNpcs();
      }
      
      private function progressComment(succeeded:Boolean) : void
      {
         if(succeeded)
         {
            Dialog(player.get(Dialog)).sayById("there");
         }
         else if(shellApi.checkEvent("sasha_left_expo"))
         {
            Dialog(player.get(Dialog)).sayById("where");
         }
         else
         {
            randomComment();
         }
      }
      
      private function randomComment() : void
      {
         Dialog(player.get(Dialog)).sayById("maze" + GeomUtils.randomInt(0,5));
      }
      
      private function loadNextScene() : void
      {
         shellApi.completeEvent("hallway_cleared");
         shellApi.loadScene(Lobby);
      }
   }
}

