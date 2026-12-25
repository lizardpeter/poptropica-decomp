package game.scenes.hub.balloons
{
   import ash.core.Entity;
   import com.smartfoxserver.v2.SmartFox;
   import com.smartfoxserver.v2.core.SFSEvent;
   import com.smartfoxserver.v2.entities.data.ISFSArray;
   import com.smartfoxserver.v2.entities.data.ISFSObject;
   import com.smartfoxserver.v2.entities.data.SFSObject;
   import com.smartfoxserver.v2.requests.ExtensionRequest;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Group;
   import engine.util.Command;
   import flash.geom.Point;
   import game.components.timeline.Timeline;
   import game.data.TimedEvent;
   import game.scenes.hub.balloons.components.BalloonCell;
   import game.scenes.hub.balloons.components.BalloonsGrid;
   import game.util.AudioUtils;
   import game.util.DisplayUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class BalloonsGroup extends Group
   {
      
      public static const GROUP_ID:String = "balloonsGroup";
      
      public static const CMD_FILL_BALLOON:String = "FB";
      
      public static const KEY_BALLOON_COL:String = "B_C";
      
      public static const KEY_BALLOON_ROW:String = "B_R";
      
      public static const KEY_PLAYER_ID:String = "PID";
      
      public static const KEY_GRID_CELL:String = "C";
      
      public static const KEY_WON_CELLS:String = "WC";
      
      public static const WHOS_TURN:String = "T";
      
      private var _balloons:Vector.<Entity> = new Vector.<Entity>();
      
      private var _smartFox:SmartFox;
      
      private var _whosTurn:int;
      
      public function BalloonsGroup()
      {
         super();
         super.id = "balloonsGroup";
      }
      
      public function setupGroup(parent:Group) : void
      {
         parent.addChildGroup(this);
         _smartFox = shellApi.smartFoxManager.smartFox;
         _smartFox.addEventListener("extensionResponse",onSFSExtension);
      }
      
      override public function destroy() : void
      {
         _smartFox.removeEventListener("extensionResponse",onSFSExtension);
         _smartFox = null;
         super.destroy();
      }
      
      protected function onSFSExtension($event:SFSEvent) : void
      {
         var isfso:ISFSObject = null;
         var _loc3_:* = $event.params.cmd;
         if("FB" === _loc3_)
         {
            isfso = $event.params.params;
            createBalloon(isfso);
            if(isfso.containsKey("WC"))
            {
               SceneUtil.addTimedEvent(this,new TimedEvent(3,1,Command.create(checkWin,$event.params.params)));
            }
         }
      }
      
      public function playerTurn($playerId:int) : void
      {
         if(_smartFox.mySelf.playerId == $playerId)
         {
            startTurn();
         }
         Balloons(this.parent).playerTurn($playerId);
         _whosTurn = $playerId;
      }
      
      private function startTurn() : void
      {
      }
      
      public function fillBalloon(column:int) : void
      {
         var obj:ISFSObject = new SFSObject();
         obj.putInt("B_C",column);
         _smartFox.send(new ExtensionRequest("FB",obj,_smartFox.lastJoinedRoom));
         _whosTurn = 0;
      }
      
      private function createBalloon($isfso:ISFSObject) : void
      {
         var playerId:int = 0;
         var column:int = 0;
         var row:int = 0;
         var grid:Entity = null;
         var balloonsGrid:BalloonsGrid = null;
         var balloonCell:BalloonCell = null;
         var balloonCreator:BalloonCreator = null;
         if($isfso.containsKey("C"))
         {
            playerId = $isfso.getSFSObject("C").getInt("PID");
            column = $isfso.getSFSObject("C").getInt("B_C");
            row = $isfso.getSFSObject("C").getInt("B_R");
            grid = parent.getEntityById("grid");
            balloonsGrid = grid.get(BalloonsGrid);
            balloonCell = balloonsGrid.data[column - 1][row - 1];
            balloonCell.playerId = playerId;
            balloonCreator = new BalloonCreator();
            _balloons.push(balloonCreator.createBalloon(playerId,column,row,this));
            AudioUtils.play(this,"effects/air_pump_release_01.mp3");
            if($isfso.containsKey("T"))
            {
               playerTurn($isfso.getInt("T"));
            }
         }
      }
      
      public function checkWin($isfso:ISFSObject) : void
      {
         var wonCells:ISFSArray = null;
         var popBalloons:Vector.<Entity> = undefined;
         var balloon:Entity = null;
         var c:int = 0;
         var cell:ISFSObject = null;
         var balloonChild:Entity = null;
         var gold:Entity = null;
         if($isfso.containsKey("WC"))
         {
            wonCells = $isfso.getSFSArray("WC");
            popBalloons = new Vector.<Entity>();
            for each(balloon in _balloons)
            {
               popBalloons.push(balloon);
            }
            for(c = 0; c < wonCells.size(); )
            {
               cell = wonCells.getSFSObject(c);
               balloon = balloonAt(cell.getInt("B_C"),cell.getInt("B_R"));
               balloonChild = TimelineUtils.getChildClip(balloon,"content");
               gold = TimelineUtils.getChildClip(balloonChild,"gold");
               Timeline(gold.get(Timeline)).play();
               removeBalloonFromVector(balloon,popBalloons);
               c++;
            }
            popThemBalloons(popBalloons);
         }
      }
      
      private function removeBalloonFromVector($balloon:Entity, $vector:Vector.<Entity>) : void
      {
         var c:int = 0;
         for(c = 0; c < $vector.length; )
         {
            if($balloon == $vector[c])
            {
               $vector.splice(c,1);
            }
            c++;
         }
      }
      
      private function popThemBalloons($balloons:Vector.<Entity>) : void
      {
         var c:int = 0;
         var balloon:Entity = null;
         for(c = 0; c < $balloons.length; )
         {
            balloon = $balloons[c];
            SceneUtil.addTimedEvent(this,new TimedEvent(c * 0.1,1,Command.create(popBalloon,balloon)));
            c++;
         }
         SceneUtil.addTimedEvent(this,new TimedEvent($balloons.length * 0.1 + 0.5,1,Balloons(this.parent).popLastBalloon));
      }
      
      private function popBalloon($balloon:Entity) : void
      {
         AudioUtils.play(this,"effects/balloon_pop_01.mp3",0.7);
         var balloonChild:Entity = TimelineUtils.getChildClip($balloon,"content");
         Timeline(balloonChild.get(Timeline)).play();
      }
      
      public function getPumpPoint(column:int) : Point
      {
         var point:* = null;
         var pump:Entity = parent.getEntityById("pump" + column);
         var spatial:Spatial = pump.get(Spatial);
         return DisplayUtils.localToLocalPoint(new Point(spatial.x,spatial.y),Display(parent.getEntityById("pumps").get(Display)).displayObject,Balloons(parent).hitContainer);
      }
      
      public function getGridPoint(column:int, row:int) : Point
      {
         var point:* = null;
         var grid:Entity = parent.getEntityById("grid");
         var balloonsGrid:BalloonsGrid = grid.get(BalloonsGrid);
         var balloonCell:BalloonCell = balloonsGrid.data[column - 1][row - 1];
         return balloonCell.coords;
      }
      
      public function balloonAt(column:int, row:int) : Entity
      {
         return parent.getEntityById("balloon_" + column + "_" + row);
      }
      
      public function columnAvailable(column:int) : Boolean
      {
         var r:int = 0;
         var balloonCell:BalloonCell = null;
         var grid:Entity = parent.getEntityById("grid");
         var balloonsGrid:BalloonsGrid = grid.get(BalloonsGrid);
         for(r = 1; r <= 4; )
         {
            balloonCell = balloonsGrid.data[column - 1][r - 1];
            if(balloonCell.playerId == 0)
            {
               return true;
            }
            r++;
         }
         return false;
      }
      
      public function endGame() : void
      {
         var c:int = 0;
         var r:int = 0;
         var balloonCell:BalloonCell = null;
         var grid:Entity = parent.getEntityById("grid");
         var balloonsGrid:BalloonsGrid = grid.get(BalloonsGrid);
         for(c = 1; c <= 5; )
         {
            for(r = 1; r <= 4; )
            {
               balloonCell = balloonsGrid.data[c - 1][r - 1];
               balloonCell.playerId = 0;
               r++;
            }
            c++;
         }
         for each(var balloon:Entity in _balloons)
         {
            balloon.group.removeEntity(balloon);
         }
         _balloons = new Vector.<Entity>();
         _whosTurn = 0;
      }
      
      public function get whosTurn() : int
      {
         return _whosTurn;
      }
   }
}

