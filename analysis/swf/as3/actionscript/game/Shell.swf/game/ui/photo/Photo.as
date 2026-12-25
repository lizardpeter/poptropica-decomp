package game.ui.photo
{
   import ash.core.Entity;
   import engine.components.Spatial;
   import engine.group.UIView;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import game.components.entity.Sleep;
   import game.creators.ui.ToolTipCreator;
   import game.data.character.LookConverter;
   import game.data.character.LookData;
   import game.scene.template.CharacterGroup;
   import game.util.CharUtils;
   import org.osflash.signals.Signal;
   
   public class Photo extends UIView
   {
      
      private const CHARACTER_PORTRAIT:String = "characterPortrait";
      
      private var charGroup:CharacterGroup;
      
      private var charsLoaded:uint = 0;
      
      private var characters:uint = 0;
      
      public var lookConverter:LookConverter = new LookConverter();
      
      public var characterLoadded:Signal = new Signal(Entity,Boolean);
      
      public function Photo(param1:DisplayObjectContainer = null)
      {
         super(param1);
      }
      
      public function configData(param1:String, param2:String) : void
      {
         groupPrefix = param2;
         screenAsset = param1;
      }
      
      override public function init(param1:DisplayObjectContainer = null) : void
      {
         super.init(param1);
         super.load();
      }
      
      override public function loaded() : void
      {
         super.loaded();
      }
      
      public function addCharacterPose(param1:DisplayObjectContainer, param2:LookData, param3:Function = null, param4:Boolean = false) : void
      {
         if(param1.name.indexOf("pose") == -1)
         {
            trace("Photo :: did not pass in the proper container");
            return;
         }
         var _loc5_:CharacterPoseData = new CharacterPoseData(param1,param4);
         if(_loc5_.eyeState != null)
         {
            param2.setValue("eyeState",_loc5_.eyeState);
         }
         if(_loc5_.mouthState != null)
         {
            param2.setValue("mouth",_loc5_.mouthState);
         }
         addCharacterPortrait(param1,param2,Command.create(setUpCharacterForPhoto,_loc5_,param3),"left");
      }
      
      private function addCharacterPortrait(param1:DisplayObjectContainer, param2:LookData, param3:Function = null, param4:String = "right", param5:Number = 1, param6:Point = null) : void
      {
         if(charGroup == null)
         {
            charGroup = new CharacterGroup();
            charGroup.setupGroup(this,this.container);
            characters = 0;
            charsLoaded = 0;
         }
         characters = characters + 1;
         var _loc7_:Entity = charGroup.createDummy("characterPortrait" + characters,param2,param4,"",param1,null,onCharacterLoaded,true,param5,"portrait",param6);
         if(param3 != null)
         {
            characterLoadded.addOnce(param3);
         }
      }
      
      private function onCharacterLoaded(param1:Entity) : void
      {
         param1.remove(Sleep);
         ToolTipCreator.removeFromEntity(param1);
         charsLoaded = charsLoaded + 1;
         var _loc2_:Boolean = false;
         if(charsLoaded >= characters)
         {
            _loc2_ = true;
         }
         var _loc3_:Spatial = param1.get(Spatial);
         _loc3_.x = _loc3_.y = 0;
         characterLoadded.dispatch(param1,_loc2_);
      }
      
      private function setUpCharacterForPhoto(param1:Entity, param2:Boolean, param3:CharacterPoseData, param4:Function) : void
      {
         CharUtils.poseCharacter(param1,param3);
         param4(param1,param2);
      }
      
      public function getPlayerLook() : LookData
      {
         return lookConverter.lookDataFromPlayerLook(shellApi.profileManager.active.look);
      }
   }
}

