package game.scenes.hub.starLink
{
   import ash.core.Entity;
   import com.smartfoxserver.v2.SmartFox;
   import com.smartfoxserver.v2.core.SFSEvent;
   import com.smartfoxserver.v2.entities.data.ISFSArray;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.data.SFSObject;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.group.Group;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import game.components.timeline.Timeline;
   import game.creators.ui.ButtonCreator;
   import game.scenes.hub.starLink.components.StarLinkBox;
   import game.scenes.hub.starLink.components.StarLinkLine;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   
   public class StarLinkGroup extends Group
   {
      
      private const ROW_NUM:uint = 3;
      
      private const COL_NUM:uint = 4;
      
      private var _lines:Vector.<Entity> = new Vector.<Entity>();
      
      private var _boxes:Vector.<Entity> = new Vector.<Entity>();
      
      private var _lastOver:Entity;
      
      private var _linesDict:Dictionary = new Dictionary();
      
      private var _boxesDict:Dictionary = new Dictionary();
      
      private var _scene:StarLink;
      
      private var _container:DisplayObjectContainer;
      
      private var _smartFox:SmartFox;
      
      private var _whosTurn:int = 0;
      
      private var _exitButton:Entity;
      
      public function StarLinkGroup(scene:StarLink, container:DisplayObjectContainer, smartFox:SmartFox)
      {
         super();
         _scene = scene;
         _container = container;
         _smartFox = smartFox;
      }
      
      override public function added() : void
      {
         setupLines();
         setupBoxes();
         setupSmartFox();
         MovieClip(_container["stars"]).mouseEnabled = false;
         MovieClip(_container["stars"]).mouseChildren = false;
      }
      
      override public function destroy() : void
      {
         _smartFox.removeEventListener("extensionResponse",onSFSExtension);
         _smartFox = null;
         super.destroy();
      }
      
      private function setupSmartFox() : void
      {
         _smartFox.addEventListener("extensionResponse",onSFSExtension);
      }
      
      protected function onSFSExtension($event:SFSEvent) : void
      {
         var _loc2_:* = $event.params.cmd;
         if("markLine" === _loc2_)
         {
            parseMarkObject($event.params.params);
         }
      }
      
      private function parseMarkObject($sfsObject:ISFSObject) : void
      {
         var lineEntity:Entity = null;
         var c:int = 0;
         var boxSFS:ISFSObject = null;
         var boxEntity:Entity = null;
         var lineSFS:ISFSObject = $sfsObject.getSFSObject("line");
         if(lineSFS)
         {
            lineEntity = _linesDict[lineSFS.getUtfString("id")];
            Timeline(lineEntity.get(Timeline)).gotoAndStop(lineSFS.getInt("playerId") + 2);
            StarLinkLine(lineEntity.get(StarLinkLine)).playerId = lineSFS.getInt("playerId");
            AudioUtils.play(this,"effects/retro_ping_05.mp3");
            var boxesSFS:ISFSArray = $sfsObject.getSFSArray("boxes");
            if(boxesSFS)
            {
               for(c = 0; c < boxesSFS.size(); )
               {
                  boxSFS = boxesSFS.getSFSObject(c);
                  boxEntity = _boxesDict[boxSFS.getUtfString("id")];
                  Timeline(boxEntity.get(Timeline)).gotoAndStop(boxSFS.getInt("playerId"));
                  StarLinkBox(boxEntity.get(StarLinkBox)).playerId = boxSFS.getInt("playerId");
                  _scene.score(boxSFS.getInt("playerId"));
                  c++;
               }
               AudioUtils.play(this,"effects/achievement_02.mp3");
            }
            playerTurn($sfsObject.getInt("whosTurn"));
            return;
         }
         throw new Error("No line object recieved in mark Extension!");
      }
      
      public function playerTurn($playerId:int) : void
      {
         _scene.playerTurn($playerId);
         if(_smartFox.mySelf.playerId == $playerId)
         {
            startTurn();
         }
         _whosTurn = $playerId;
      }
      
      private function setupLines() : void
      {
         var cc:int = 0;
         var c:int = 0;
         for(cc = "a".charCodeAt(0); cc <= "a".charCodeAt(0) + 3; )
         {
            for(c = 1; c <= 4 + 1; )
            {
               createStarLine(_container["line_" + String.fromCharCode(cc) + c + "h"]);
               createStarLine(_container["line_" + String.fromCharCode(cc) + c + "v"]);
               c++;
            }
            cc++;
         }
         disableLines();
      }
      
      private function createStarLine($lineClip:MovieClip) : Entity
      {
         var line:Entity = null;
         var interaction:Interaction = null;
         if($lineClip)
         {
            line = EntityUtils.createSpatialEntity(this,$lineClip,_container);
            TimelineUtils.convertClip($lineClip,this,line,null,false);
            line.add(new Id($lineClip.name));
            line.add(new StarLinkLine());
            ButtonCreator.assignButtonEntity(line,$lineClip as DisplayObjectContainer,this,onLineClick,_container,["click","over","out"],null,true,true);
            interaction = line.get(Interaction);
            interaction.click.add(onLineClick);
            interaction.over.add(onLineOver);
            interaction.out.add(onLineOut);
            _lines.push(line);
            _linesDict[$lineClip.name.slice(5)] = line;
            return line;
         }
         return null;
      }
      
      private function setupBoxes() : void
      {
         var cc:int = 0;
         var c:int = 0;
         for(cc = "a".charCodeAt(0); cc < "a".charCodeAt(0) + 3; )
         {
            for(c = 1; c <= 4; )
            {
               createStarBox(_container["box_" + String.fromCharCode(cc) + c]);
               c++;
            }
            cc++;
         }
      }
      
      private function createStarBox($boxClip:DisplayObject) : Entity
      {
         var box:Entity = EntityUtils.createSpatialEntity(this,$boxClip,_container);
         TimelineUtils.convertClip($boxClip as MovieClip,this,box,null,false);
         box.add(new Id($boxClip.name));
         box.add(new StarLinkBox());
         _boxes.push(box);
         _boxesDict[$boxClip.name.slice(4)] = box;
         return box;
      }
      
      public function startTurn() : void
      {
         enableLines();
      }
      
      public function endTurn() : void
      {
         disableLines();
      }
      
      public function endGame() : void
      {
         _container.visible = false;
         _container.mouseEnabled = false;
         _container.mouseChildren = false;
         disableLines();
         reset();
      }
      
      public function reset() : void
      {
         for each(var line:Entity in _lines)
         {
            StarLinkLine(line.get(StarLinkLine)).playerId = 0;
            Timeline(line.get(Timeline)).gotoAndStop(0);
         }
         for each(var box:Entity in _boxes)
         {
            StarLinkBox(box.get(StarLinkBox)).playerId = 0;
            Timeline(box.get(Timeline)).gotoAndStop(0);
         }
         _whosTurn = 0;
      }
      
      private function disableLines() : void
      {
         for each(var line:Entity in _lines)
         {
            Interaction(line.get(Interaction)).lock = true;
         }
      }
      
      private function enableLines() : void
      {
         for each(var line:Entity in _lines)
         {
            if(StarLinkLine(line.get(StarLinkLine)).playerId == 0)
            {
               Interaction(line.get(Interaction)).lock = false;
            }
         }
      }
      
      private function onLineClick($line:Entity) : void
      {
         var sfsObject:ISFSObject = null;
         if(_whosTurn == _smartFox.mySelf.playerId)
         {
            sfsObject = new SFSObject();
            sfsObject.putUtfString("lineId",Id($line.get(Id)).id.slice(5));
            if(shellApi.smartFoxManager.isInRoom)
            {
               _smartFox.send(new ExtensionRequest("markLine",sfsObject,_smartFox.lastJoinedRoom));
               endTurn();
            }
         }
      }
      
      private function onLineOver($line:Entity) : void
      {
         Timeline($line.get(Timeline)).gotoAndStop(_smartFox.mySelf.playerId);
         _lastOver = $line;
      }
      
      private function onLineOut($line:Entity) : void
      {
         Timeline($line.get(Timeline)).gotoAndStop(0);
      }
      
      public function get container() : DisplayObjectContainer
      {
         return _container;
      }
   }
}

