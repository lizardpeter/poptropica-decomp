package game.systems.entity.character
{
   import ash.core.Engine;
   import ash.core.Entity;
   import com.greensock.easing.Bounce;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialOffset;
   import engine.group.Group;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.components.entity.Dialog;
   import game.components.entity.character.CharacterWander;
   import game.components.motion.Edge;
   import game.components.motion.GroupSpatialOffset;
   import game.components.ui.FloatingToolTip;
   import game.components.ui.WordBalloon;
   import game.creators.ui.ToolTipCreator;
   import game.creators.ui.WordBalloonCreator;
   import game.data.scene.characterDialog.Conversation;
   import game.data.scene.characterDialog.DialogData;
   import game.data.scene.characterDialog.Exchange;
   import game.nodes.entity.DialogNode;
   import game.systems.GameSystem;
   import game.util.AudioUtils;
   import game.util.EntityUtils;
   import game.util.GeomUtils;
   import game.util.SceneUtil;
   import game.util.TweenUtils;
   import org.osflash.signals.Signal;
   
   public class CharacterDialogSystem extends GameSystem
   {
      
      public static const QUESTION_OFFSET:Number = 50;
      
      public var defaultDialogContainer:DisplayObjectContainer;
      
      public var cameraLimits:Rectangle;
      
      private var _balloonCreated:Signal = new Signal();
      
      private var _wordBalloonCreator:WordBalloonCreator = new WordBalloonCreator();
      
      private const CHOICE_BALLOON_PATH:String = "ui/elements/characterDialogChoiceBalloon.swf";
      
      private const BALLOON_PATH:String = "ui/elements/wordBalloon.swf";
      
      private const BALLOON_TWEEN_DURATION:Number = 0.4;
      
      [Inject]
      public var _shellApi:ShellApi;
      
      public function CharacterDialogSystem()
      {
         super(DialogNode,updateNode);
      }
      
      public function updateNode(param1:DialogNode, param2:Number) : void
      {
         var _loc3_:CharacterWander = null;
         if(param1.dialog._sayCurrent)
         {
            displayDialog(param1,param1.dialog.current);
            param1.dialog._sayCurrent = false;
         }
         else if(param1.dialog._manualSay != null)
         {
            displayDialog(param1,param1.dialog._manualSay);
            param1.dialog._manualSay = null;
         }
         else if(!param1.dialog.speaking && !param1.dialog.initiated && param1.dialog.stoppedToListen)
         {
            param1.dialog.stoppedToListen = false;
            _loc3_ = param1.entity.get(CharacterWander);
            if(_loc3_ && _loc3_.pause)
            {
               _loc3_.pause = false;
            }
         }
      }
      
      private function displayDialog(param1:DialogNode, param2:*) : void
      {
         var _loc3_:String = null;
         var _loc4_:Entity = null;
         var _loc7_:Spatial = null;
         var _loc5_:Spatial = null;
         var _loc6_:Number = NaN;
         if(param2 != null)
         {
            if(typeof param2 == "string")
            {
               _loc3_ = param2;
               param2 = param1.dialog.getDialog(_loc3_);
               if(param2 == null)
               {
                  param2 = new DialogData();
                  DialogData(param2).dialog = _loc3_;
                  DialogData(param2).type = "statement";
                  DialogData(param2).showDialog = true;
               }
            }
            else if(param2 is DialogData && param2.dialogSet != null)
            {
               param2 = param2.dialogSet[GeomUtils.randomInt(0,param2.dialogSet.length - 1)];
            }
            if(param2 is Conversation)
            {
               _loc4_ = param2.forceSpeaker ? param1.owningGroup.group.getEntityById(param2.entityId) : _shellApi.player;
            }
            else
            {
               _loc4_ = _shellApi.player;
            }
            if(param1.dialog.faceSpeaker && _loc4_)
            {
               if(_loc4_ != param1.entity)
               {
                  _loc7_ = _loc4_.get(Spatial);
                  _loc5_ = param1.entity.get(Spatial);
                  _loc6_ = _loc5_.scale;
                  if(_loc5_.x < _loc7_.x)
                  {
                     _loc6_ = -_loc5_.scale;
                  }
                  _loc5_.scaleX = _loc6_;
               }
            }
            if(param2 is DialogData)
            {
               if(!param1.dialog.speaking || param1.dialog.allowOverwrite)
               {
                  param1.dialog.speaking = true;
                  param1.dialog.initiated = false;
                  this.displayStatement(param1.entity,param2);
               }
            }
            else if(param2 is Conversation)
            {
               if(!Dialog(_loc4_.get(Dialog)).speaking)
               {
                  if(checkMotionLimit(_loc4_))
                  {
                     Dialog(_loc4_.get(Dialog)).speaking = true;
                     Dialog(_loc4_.get(Dialog)).initiated = false;
                     this.displayQuestions(param1.entity,_loc4_,param2);
                  }
               }
            }
         }
      }
      
      public function displayStatement(param1:Entity, param2:DialogData) : void
      {
         Dialog(param1.get(Dialog)).speaking = true;
         Dialog(param1.get(Dialog)).initiated = false;
         if(Dialog(param1.get(Dialog)).allowOverwrite)
         {
            EntityUtils.removeAllWordBalloons(param1.group,param1);
         }
         loadWordBalloon(param1,param2);
      }
      
      public function displayQuestions(param1:Entity, param2:Entity, param3:Conversation) : void
      {
         var _loc4_:Function = null;
         if(param3.questions.length == 1)
         {
            _loc4_ = Command.create(handleChosenQuestionBubbleRemoved,Exchange(param3.questions[0]).answer,param1);
            _balloonCreated.addOnce(Command.create(handleChosenBalloonCreated,_loc4_));
            displayStatement(param2,Exchange(param3.questions[0]).question);
            return;
         }
         this.group.shellApi.loadFile(this.group.shellApi.assetPrefix + "ui/elements/characterDialogChoiceBalloon.swf",createQuestionBalloon,param2,param1,param3,0);
      }
      
      private function createQuestionBalloon(param1:DisplayObjectContainer, param2:Entity, param3:Entity, param4:Conversation, param5:int, param6:Vector.<Entity> = null) : void
      {
         var _loc8_:* = null;
         var _loc14_:Entity = null;
         var _loc9_:GroupSpatialOffset = null;
         var _loc13_:Exchange = param4.questions[param5];
         var _loc7_:Point = getBalloonOffset(param2);
         var _loc10_:Dialog = param2.get(Dialog);
         var _loc11_:DisplayObjectContainer = defaultDialogContainer;
         _loc14_ = _wordBalloonCreator.createEntity(_loc11_.addChild(param1) as MovieClip,param2,_loc13_.question,_loc7_,param3,_loc13_.answer,this.group.shellApi.profileManager.active.dialogSpeed,true,cameraLimits);
         param1["bg"].stop();
         EntityUtils.visible(_loc14_,false,true);
         if(param6 == null)
         {
            param6 = new Vector.<Entity>();
            _loc9_ = new GroupSpatialOffset();
            _loc14_.add(_loc9_);
         }
         else
         {
            _loc9_ = param6[0].get(GroupSpatialOffset);
            if(_loc9_ != null)
            {
               _loc14_.add(_loc9_);
            }
         }
         if(_loc9_ != null)
         {
            _loc9_.offsets.push(_loc14_.get(SpatialOffset));
         }
         var _loc12_:Interaction = _loc14_.get(Interaction);
         _loc12_.down.addOnce(Command.create(handleQuestionDown,param2,param6));
         _loc12_.up.addOnce(handleQuestionUp);
         _loc12_.over.add(handleQuestionOver);
         _loc12_.out.add(handleQuestionOut);
         param6.push(_loc14_);
         if(param5 < param4.questions.length - 1)
         {
            this.group.shellApi.loadFile(this.group.shellApi.assetPrefix + "ui/elements/characterDialogChoiceBalloon.swf",createQuestionBalloon,param2,param3,param4,param5 + 1,param6);
         }
         else
         {
            allQuestionBalloonsLoaded(_loc7_,param6,param2.group);
         }
      }
      
      private function allQuestionBalloonsLoaded(param1:Point, param2:Vector.<Entity>, param3:Group) : void
      {
         var _loc12_:Entity = null;
         var _loc13_:Spatial = null;
         var _loc10_:SpatialOffset = null;
         var _loc5_:Display = null;
         var _loc8_:Spatial = null;
         var _loc7_:SpatialOffset = null;
         var _loc4_:Display = null;
         var _loc9_:* = null;
         var _loc6_:int = 0;
         var _loc11_:Number = NaN;
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            _loc12_ = param2[_loc6_];
            _loc13_ = _loc12_.get(Spatial) as Spatial;
            _loc10_ = _loc12_.get(SpatialOffset) as SpatialOffset;
            _loc5_ = _loc12_.get(Display) as Display;
            if(_loc6_ == 0)
            {
               _loc10_.y -= 50;
            }
            else
            {
               _loc5_.displayObject["line"].visible = false;
               _loc10_.y = _loc7_.y - _loc4_.displayObject["bg"].height - 5;
               _loc10_.x = _loc7_.x;
            }
            _loc13_.scaleX = _loc13_.scaleY = 0.3;
            _loc11_ = _loc6_ * 0.1;
            TweenUtils.entityTo(_loc12_,Spatial,0.4,{
               "scaleX":1,
               "scaleY":1,
               "ease":Bounce.easeOut
            },"",_loc11_);
            SceneUtil.delay(param3,_loc11_,Command.create(EntityUtils.visible,_loc12_,true));
            param3.addEntity(_loc12_);
            ToolTipCreator.addToEntity(_loc12_);
            EntityUtils.getChildById(_loc12_,"tooltip",false).remove(FloatingToolTip);
            _loc8_ = _loc13_;
            _loc7_ = _loc10_;
            _loc4_ = _loc5_;
            _loc6_++;
         }
      }
      
      private function handleQuestionUp(param1:Entity) : void
      {
      }
      
      private function handleQuestionDown(param1:Entity, param2:Entity, param3:Vector.<Entity>) : void
      {
         var _loc5_:Display = param1.get(Display) as Display;
         _loc5_.displayObject["bg"].gotoAndStop(1);
         AudioUtils.play(this.group.shellApi.sceneManager.currentScene,"effects/npc_click_01.mp3");
         var _loc6_:WordBalloon = param1.get(WordBalloon) as WordBalloon;
         var _loc4_:Function = Command.create(handleChosenQuestionBubbleRemoved,_loc6_.answer,_loc6_.answerTarget);
         _balloonCreated.addOnce(Command.create(handleChosenBalloonCreated,_loc4_));
         displayStatement(param2,_loc6_.dialogData);
         removeQuestions(param3);
      }
      
      private function handleQuestionOver(param1:Entity) : void
      {
         var _loc2_:Display = param1.get(Display) as Display;
         _loc2_.displayObject["bg"].gotoAndStop(2);
      }
      
      private function handleQuestionOut(param1:Entity) : void
      {
         var _loc2_:Display = param1.get(Display) as Display;
         _loc2_.displayObject["bg"].gotoAndStop(1);
      }
      
      private function handleChosenBalloonCreated(param1:Entity, param2:Function) : void
      {
         var _loc3_:WordBalloon = param1.get(WordBalloon) as WordBalloon;
         _loc3_.removed.addOnce(param2);
      }
      
      private function handleChosenQuestionBubbleRemoved(param1:WordBalloon, param2:DialogData, param3:Entity) : void
      {
         if(param2 != null)
         {
            loadWordBalloon(param3,param2);
            Dialog(param3.get(Dialog)).speaking = true;
            Dialog(param3.get(Dialog)).initiated = false;
         }
      }
      
      private function removeQuestions(param1:Vector.<Entity>) : void
      {
         var _loc4_:Entity = null;
         var _loc2_:WordBalloon = null;
         var _loc3_:int = 0;
         if(param1 != null)
         {
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               _loc4_ = param1[_loc3_];
               _loc2_ = _loc4_.get(WordBalloon);
               if(_loc2_)
               {
                  _loc2_.removed.removeAll();
                  _loc2_.suppressEventTrigger = true;
                  _loc2_.lifespan = 0;
               }
               _loc3_++;
            }
            param1 = null;
         }
      }
      
      private function loadWordBalloon(param1:Entity, param2:DialogData) : void
      {
         this.group.shellApi.loadFile(this.group.shellApi.assetPrefix + Dialog(param1.get(Dialog)).balloonPath,createWordBalloon,param1,param2);
      }
      
      private function createWordBalloon(param1:DisplayObjectContainer, param2:Entity, param3:DialogData) : void
      {
         var _loc5_:Point = getBalloonOffset(param2);
         var _loc6_:DisplayObjectContainer = this.defaultDialogContainer;
         var _loc4_:Dialog = param2.get(Dialog);
         if(_loc4_ && _loc4_.container)
         {
            _loc6_ = _loc4_.container;
         }
         var _loc7_:Entity = _wordBalloonCreator.createEntity(_loc6_.addChild(param1) as MovieClip,param2,param3,_loc5_,null,null,this.group.shellApi.profileManager.active.dialogSpeed,false,cameraLimits);
         param2.group.addEntity(_loc7_);
         _balloonCreated.dispatch(_loc7_);
      }
      
      private function getBalloonOffset(param1:Entity) : Point
      {
         var _loc4_:Point = new Point();
         var _loc2_:Dialog = param1.get(Dialog);
         var _loc3_:Edge = param1.get(Edge);
         if(_loc2_ && _loc3_)
         {
            if(_loc2_.dialogPositionPercents)
            {
               _loc4_.x = _loc3_.rectangle.width * _loc2_.dialogPositionPercents.x;
               _loc4_.y = _loc3_.rectangle.height * -_loc2_.dialogPositionPercents.y;
            }
         }
         return _loc4_;
      }
      
      private function checkMotionLimit(param1:Entity) : Boolean
      {
         var _loc2_:Motion = param1.get(Motion);
         if(_loc2_ != null)
         {
            if(Math.abs(_loc2_.velocity.x) > 100)
            {
               return false;
            }
         }
         return true;
      }
      
      override public function removeFromEngine(param1:Engine) : void
      {
         if(_balloonCreated != null)
         {
            _balloonCreated.removeAll();
         }
         super.removeFromEngine(param1);
      }
   }
}

