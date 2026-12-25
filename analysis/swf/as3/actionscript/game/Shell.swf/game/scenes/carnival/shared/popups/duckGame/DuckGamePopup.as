package game.scenes.carnival.shared.popups.duckGame
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.creators.InteractionCreator;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.motion.FollowTarget;
   import game.data.TimedEvent;
   import game.scenes.carnival.CarnivalEvents;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   
   public class DuckGamePopup extends Popup
   {
      
      private static const CAUGHT_DUCK_X:Number = 110;
      
      private static const CAUGHT_DUCK_Y:Number = 100;
      
      private static const CAUGHT_DUCK_V_SPACING:Number = 100;
      
      private var _events:CarnivalEvents;
      
      private var content:MovieClip;
      
      private var duckStartPositions:Vector.<Point> = new Vector.<Point>();
      
      private var _duckMoverSystem:DuckMoverSystem;
      
      private var _poleHookConnection:PoleHookConnection;
      
      private var _correctSequence:Array = [1,2,3,4];
      
      private var _ducks:Array;
      
      private var _ducksCaught:Array;
      
      private var _gameLost:Boolean;
      
      public function DuckGamePopup(container:DisplayObjectContainer = null)
      {
         super(container);
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/carnival/shared/popups/";
         super.screenAsset = "duckGamePopup.swf";
         super.darkenBackground = true;
         super.init(container);
         load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
         super.shellApi.eventTriggered.add(onEventTriggered);
         setUp();
         super.loadCloseButton();
      }
      
      private function onEventTriggered(event:String, makeCurrent:Boolean = true, init:Boolean = false, removeEvent:String = null) : void
      {
         if(event == "used_black_lightbulb")
         {
            super.shellApi.getItem("flashlight_black",null,true);
            super.shellApi.removeItem("black_lightbulb");
            switchToBlackLight();
         }
      }
      
      private function setUp() : void
      {
         var mc:MovieClip = null;
         var e:Entity = null;
         var i:int = 0;
         var iMax:int = 0;
         var colorNum:int = 0;
         var sp:Spatial = null;
         var cn:ColorNum = null;
         _ducks = [];
         _ducksCaught = [];
         content = screen.content as MovieClip;
         var _duckContainer:MovieClip = content["duckContainer"];
         iMax = _duckContainer.numChildren;
         var mcs:Array = [];
         for(i = 0; i < iMax; )
         {
            mc = MovieClip(_duckContainer.getChildAt(i));
            if(mc)
            {
               mcs.push(mc);
            }
            i++;
         }
         colorNum = 0;
         for(i = 0; i < mcs.length; )
         {
            mc = mcs[i];
            mc.gotoAndStop(colorNum + 1);
            mc.duck.mcTf.mcFormulaPiece.visible = false;
            e = EntityUtils.createSpatialEntity(this,mc,_duckContainer);
            e.add(new Id("duck" + i));
            addDuckMoverComponent(e);
            e.add(new Tween());
            cn = new ColorNum();
            cn.num = colorNum;
            e.add(cn);
            _ducks.push(e);
            i++;
         }
         if(hasBlackLight)
         {
            switchToBlackLight();
         }
         _duckMoverSystem = new DuckMoverSystem();
         addSystem(_duckMoverSystem);
         _duckMoverSystem.duckCaught.add(onDuckCaught);
         mc = content["pole"];
         var poleEntity:Entity = EntityUtils.createMovingEntity(this,mc,content);
         poleEntity.get(Spatial).x = 0;
         sp = super.shellApi.inputEntity.get(Spatial);
         var follow:FollowTarget = new FollowTarget(shellApi.inputEntity.get(Spatial));
         follow.offset = new Point(0,-150);
         poleEntity.add(follow);
         mc = content["cover"];
         e = EntityUtils.createSpatialEntity(this,mc,content);
         var interaction:Interaction = InteractionCreator.addToEntity(e,["down","up","over","out"]);
         interaction.up.add(Command.create(onScreenMouseUp));
         interaction.down.add(Command.create(onScreenMouseDown));
         mc = content["hook"];
         var hookEntity:Entity = EntityUtils.createMovingEntity(this,mc,content);
         hookEntity.get(Spatial).x = 0;
         sp = super.shellApi.inputEntity.get(Spatial);
         follow = new FollowTarget(shellApi.inputEntity.get(Spatial),0.05);
         follow.offset = new Point(50,-80);
         hookEntity.add(follow);
         mc = content["wireContainer"];
         e = EntityUtils.createMovingEntity(this,mc,content);
         _poleHookConnection = new PoleHookConnection();
         _poleHookConnection.entity1 = poleEntity;
         _poleHookConnection.entity2 = hookEntity;
         _poleHookConnection.followOffsetYMin = follow.offset.y;
         _poleHookConnection.followOffsetYMax = 100;
         _poleHookConnection.followOffsetDy = 0;
         e.add(_poleHookConnection);
         _duckMoverSystem.poleHookConnector = e;
         var wcs:PoleHookConnectorSystem = new PoleHookConnectorSystem();
         addSystem(wcs);
         _gameLost = false;
         mc = content["mcSecretMessage"];
         if(!super.shellApi.checkHasItem("secret_message"))
         {
            mc.visible = false;
         }
         AudioUtils.play(this,"effects/small_water_lapping_01_loop.mp3",0.6,true);
      }
      
      private function switchToBlackLight() : void
      {
         var mc:MovieClip = null;
         var e:Entity = null;
         var colorNum:int = 0;
         var i:int = 0;
         var cn:ColorNum = null;
         for(i = 0; i < _ducks.length; )
         {
            e = _ducks[i];
            mc = MovieClip(Display(e.get(Display)).displayObject);
            colorNum = 1 + i % 4;
            mc.gotoAndStop(colorNum + 1);
            cn = new ColorNum();
            cn.num = colorNum;
            e.add(cn);
            i++;
         }
      }
      
      private function get hasBlackLight() : Boolean
      {
         trace("[DuckGamePopup] super.shellApi.checkItem(_events.FlashlightBlack):" + super.shellApi.checkHasItem("flashlight_black"));
         return super.shellApi.checkHasItem("flashlight_black");
      }
      
      private function addDuckMoverComponent(e:Entity) : void
      {
         var sp:Spatial = null;
         var c:DuckMover = null;
         var speed:Number = 1.6 + Math.random() * 0.6;
         sp = e.get(Spatial);
         sp.rotation = Math.random() * 360;
         c = new DuckMover();
         var pt:Point = Point.polar(speed,sp.rotation * 3.141592653589793 / 180);
         c.dx = pt.x;
         c.dy = pt.y;
         e.add(c);
      }
      
      private function onDuckCaught(e:Entity) : void
      {
         var str:String = null;
         var colorNum:int = 0;
         _ducksCaught.push(e);
         var mc:MovieClip = MovieClip(Display(e.get(Display)).displayObject);
         mc.parent.addChild(mc);
         if(hasBlackLight)
         {
            colorNum = int(ColorNum(e.get(ColorNum)).num);
            if(colorNum == _correctSequence[_ducksCaught.length - 1])
            {
               str = "";
               mc.duck.mcTf.mcFormulaPiece.visible = true;
               mc.duck.mcTf.mcFormulaPiece.gotoAndStop(colorNum);
            }
            else
            {
               str = "Oops, wrong order";
               _gameLost = true;
               mc.duck.mcTf.mcFormulaPiece.visible = false;
            }
         }
         else
         {
            str = "Sorry, not a winner.";
            mc.duck.mcTf.mcFormulaPiece.visible = false;
         }
         if(mc["duck"]["mcTf"])
         {
            mc["duck"]["mcTf"].tf.text = str;
         }
         AudioUtils.play(this,"effects/arrow_hit_dirt_01.mp3");
         SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,dropCaughtDuck));
      }
      
      private function dropCaughtDuck() : void
      {
         var duck:Entity = null;
         var mc:MovieClip = null;
         trace("[DuckGamePopup] dropCaughtDuck");
         if(_poleHookConnection.duckOnLine)
         {
            duck = _poleHookConnection.duckOnLine;
            mc = MovieClip(Display(duck.get(Display)).displayObject);
            mc["duck"].gotoAndPlay("submerged");
            duck.remove(FollowTarget);
            SceneUtil.addTimedEvent(this,new TimedEvent(0.5,1,moveCaughtDuckToSide));
            AudioUtils.play(this,"effects/small_splash_0" + (Math.floor(Math.random() * 5) + 1) + ".mp3");
         }
      }
      
      private function moveCaughtDuckToSide() : void
      {
         trace("[DuckGamePopup] moveCaughtDuckToSide");
         raisePole();
         var duck:Entity = _poleHookConnection.duckOnLine;
         var t:Tween = new Tween();
         t.to(duck.get(Spatial),0.7,{
            "x":110,
            "y":100 + _ducksCaught.length * 100,
            "scaleX":2,
            "scaleY":2,
            "rotation":0,
            "onComplete":afterDuckPlaced,
            "ease":Sine.easeOut
         });
         duck.add(t);
      }
      
      private function afterDuckPlaced() : void
      {
         var t:Tween = null;
         var ltr:String = null;
         var str:String = null;
         var d:Entity = null;
         var sp:Spatial = null;
         trace("[DuckGamePopup] afterDuckPlaced");
         AudioUtils.play(this,"effects/put_misc_item_down_01.mp3");
         if(hasBlackLight)
         {
            if(!_gameLost)
            {
               ltr = ["a","b","c","d"][_ducksCaught.length - 1];
               str = "points_ping_01" + ltr + ".mp3";
               AudioUtils.play(this,"effects/" + str);
               d = _ducksCaught[_ducksCaught.length - 1];
               t = new Tween();
               sp = d.get(Spatial);
               t.to(sp,0.3,{
                  "scaleX":sp.scaleX * 1.2,
                  "scaleY":sp.scaleY * 1.2,
                  "yoyo":true,
                  "repeat":1,
                  "ease":Sine.easeInOut
               });
               d.add(t);
            }
         }
         SceneUtil.addTimedEvent(this,new TimedEvent(1,1,checkDuckPlacedResult));
      }
      
      private function checkDuckPlacedResult() : void
      {
         var i:int = 0;
         var t:Tween = null;
         trace("[DuckGamePopup] checkDuckPlacedResult");
         var time:Number = 1;
         var clearDucks:Boolean = false;
         if(hasBlackLight)
         {
            if(!_gameLost)
            {
               if(_ducksCaught.length == 4)
               {
                  winGame();
               }
            }
            else
            {
               clearDucks = true;
               AudioUtils.play(this,"effects/alarm_04.mp3");
            }
         }
         else
         {
            AudioUtils.play(this,"effects/whoosh_09.mp3");
            clearDucks = true;
         }
         if(clearDucks)
         {
            for each(var e:Entity in _ducksCaught)
            {
               t = e.get(Tween);
               t.to(e.get(Spatial),time,{
                  "y":1000,
                  "ease":Sine.easeInOut
               });
            }
            _gameLost = false;
            if(hasBlackLight)
            {
               SceneUtil.addTimedEvent(this,new TimedEvent(time + 0.1,1,putDucksBackInPond));
            }
            else
            {
               _ducksCaught = [];
            }
            SceneUtil.addTimedEvent(this,new TimedEvent(time + 0.11,1,allowCatchDucks));
         }
         else
         {
            allowCatchDucks();
         }
      }
      
      private function allowCatchDucks() : void
      {
         _poleHookConnection.duckOnLine = null;
      }
      
      private function putDucksBackInPond() : void
      {
         var e:Entity = null;
         var sp:Spatial = null;
         var mc:MovieClip = null;
         var pt:Point = null;
         var i:int = 0;
         for(i = 0; i < _ducksCaught.length; )
         {
            e = _ducksCaught[i];
            sp = e.get(Spatial);
            pt = findEmptySpotInPond(e);
            sp.x = pt.x;
            sp.y = pt.y;
            sp.scaleX = 1;
            sp.scaleY = 1;
            addDuckMoverComponent(e);
            mc = MovieClip(Display(e.get(Display)).displayObject);
            mc["duck"].gotoAndPlay(1);
            i++;
         }
         _ducksCaught = [];
      }
      
      private function findEmptySpotInPond(e:Entity) : Point
      {
         var duck:Entity = null;
         var sp2:Spatial = null;
         var pt2:Point = null;
         var duckTooClose:Boolean = false;
         var pt1:Point = new Point();
         var numTriesLeft:int = 500;
         var sp1:Spatial = e.get(Spatial);
         while(numTriesLeft > 0)
         {
            numTriesLeft--;
            pt1.x = 318 + Math.random() * 340;
            pt1.y = 160 + Math.random() * 340;
            duckTooClose = false;
            for each(duck in _ducks)
            {
               if(duck != e)
               {
                  sp2 = duck.get(Spatial);
                  pt2 = new Point(sp2.x,sp2.y);
                  if(Point.distance(pt1,pt2) < 60 * 2.7)
                  {
                     duckTooClose = true;
                  }
               }
            }
            if(!duckTooClose)
            {
               numTriesLeft = 0;
            }
         }
         return pt1;
      }
      
      private function onScreenMouseDown(e:Entity = null) : void
      {
         _poleHookConnection.followOffsetDy = 10;
      }
      
      private function onScreenMouseUp(e:Entity = null) : void
      {
         raisePole();
      }
      
      private function raisePole() : void
      {
         _poleHookConnection.followOffsetDy = -20;
      }
      
      private function winGame() : void
      {
         super.shellApi.getItem("hypnotize_formula",null,true);
         SceneUtil.addTimedEvent(this,new TimedEvent(0.7,1,delayedClose));
      }
      
      private function reset(entity:Entity) : void
      {
      }
      
      private function delayedClose() : void
      {
         super.close();
      }
      
      override public function close(removeOnClose:Boolean = true, onCloseHandler:Function = null) : void
      {
         super.close();
      }
   }
}

