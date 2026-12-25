package game.data.specialAbility.character
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.GameScene;
   import game.systems.actionChain.ActionChain;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class PlayPopupAnim extends SpecialAbility
   {
      
      public var required:Array = ["swfPath","swfPaths"];
      
      public var _swfPath:String;
      
      public var _swfPaths:Array;
      
      public var _alignToPlayer:Boolean = false;
      
      public var _moveToBack:Boolean = false;
      
      public var _lockInput:Boolean = true;
      
      public var _standingOnly:Boolean = false;
      
      public var _flipPopup:Boolean = false;
      
      public var _alignToPart:String;
      
      protected var _popupClipEntity:Entity;
      
      protected var _popupClip:MovieClip;
      
      protected var _timeline:Entity;
      
      private var _container:DisplayObjectContainer;
      
      private var _action:Class;
      
      private var _label:String;
      
      private var _isMobile:Boolean;
      
      public var _useRandomBG:Boolean = false;
      
      public var _numBGs:Number = 1;
      
      public function PlayPopupAnim()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var allowActivate:Boolean = !_standingOnly || _standingOnly && CharUtils.getStateType(entity) == "stand";
         if(_swfPath && _swfPaths == null)
         {
            _swfPaths = [_swfPath];
         }
         if(!super.data.isActive && allowActivate)
         {
            doActivate();
         }
      }
      
      protected function doActivate() : void
      {
         super.setActive(true);
         if(_lockInput)
         {
            SceneUtil.lockInput(super.group,true);
         }
         loadPopup();
      }
      
      protected function loadPopup() : void
      {
         var scene:GameScene = GameScene(super.shellApi.sceneManager.currentScene);
         if(_alignToPlayer || _alignToPart)
         {
            _container = scene.hitContainer;
         }
         else
         {
            _container = scene.overlayContainer;
         }
         var filePath:String = _swfPaths[Math.floor(_swfPaths.length * Math.random())];
         trace("BasePlayPopupAnim: load popup " + filePath);
         super.loadAsset(filePath,loadPopupComplete);
      }
      
      protected function loadPopupComplete(clip:MovieClip) : void
      {
         var clipSpatial:Spatial = null;
         var partSpatial:Spatial = null;
         var direction:String = null;
         var targetProportions:Number = NaN;
         var destProportions:Number = NaN;
         var scale:Number = NaN;
         var x:Number = NaN;
         var y:Number = NaN;
         if(clip == null)
         {
            return;
         }
         trace("BasePlayPopupAnim: Popup loaded");
         _popupClip = clip;
         clip.mouseChildren = clip.mouseEnabled = false;
         _container.addChild(clip);
         _popupClipEntity = new Entity();
         _popupClipEntity.add(new Display(clip,_container));
         var playerSpatial:Spatial = super.entity.get(Spatial);
         if(_alignToPlayer || _alignToPart)
         {
            clipSpatial = new Spatial(playerSpatial.x,playerSpatial.y);
            if(_alignToPart)
            {
               partSpatial = CharUtils.getJoint(super.entity,_alignToPart).get(Spatial);
               direction = playerSpatial.scaleX > 0 ? "left" : "right";
               clipSpatial.y = playerSpatial.y + partSpatial.y * playerSpatial.scale;
               if(direction == "left")
               {
                  clipSpatial.x = playerSpatial.x + partSpatial.x * playerSpatial.scale;
               }
               else
               {
                  clipSpatial.x = playerSpatial.x - partSpatial.x * playerSpatial.scale;
               }
            }
         }
         else
         {
            targetProportions = super.shellApi.viewportWidth / super.shellApi.viewportHeight;
            destProportions = 1.5;
            if(destProportions >= targetProportions)
            {
               scale = super.shellApi.viewportWidth / 960;
            }
            else
            {
               scale = super.shellApi.viewportHeight / 640;
            }
            x = super.shellApi.viewportWidth / 2 - 960 * scale / 2;
            y = super.shellApi.viewportHeight / 2 - 640 * scale / 2;
            clipSpatial = new Spatial(x,y);
            clipSpatial.scaleX = clipSpatial.scaleY = scale;
         }
         if(_flipPopup && playerSpatial.scaleX > 0)
         {
            clip.content.scaleX *= -1;
            clipSpatial.scaleX *= -1;
         }
         _popupClipEntity.add(clipSpatial);
         super.group.addEntity(_popupClipEntity);
         _timeline = TimelineUtils.convertClip(clip.content,super.group);
         TimelineUtils.onLabel(_timeline,"ending",endPopupAnim);
         if(_moveToBack)
         {
            DisplayUtils.moveToBack(clip);
         }
         if(_useRandomBG)
         {
            _popupClip.content.bgClip.gotoAndStop(randomRange(1,_numBGs));
         }
         actionCall("now_actions");
      }
      
      private function randomRange(minNum:Number, maxNum:Number) : Number
      {
         return Math.floor(Math.random() * (maxNum - minNum + 1)) + minNum;
      }
      
      protected function endPopupAnim() : void
      {
         if(_popupClip)
         {
            removePopup();
            if(!actionCall("after_actions",null,endAbility))
            {
               endAbility();
            }
         }
      }
      
      private function removePopup() : void
      {
         _container.removeChild(_popupClip);
         super.group.removeEntity(_popupClipEntity);
         _popupClip = null;
         _popupClipEntity = null;
      }
      
      private function endAbility(action:ActionChain = null) : void
      {
         SceneUtil.lockInput(super.group,false);
         super.setActive(false);
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         if(_popupClip)
         {
            removePopup();
         }
      }
   }
}

