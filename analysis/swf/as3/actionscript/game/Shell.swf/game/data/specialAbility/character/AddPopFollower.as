package game.data.specialAbility.character
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Scene;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.net.URLRequest;
   import game.components.entity.Dialog;
   import game.components.entity.character.ColorSet;
   import game.components.render.Line;
   import game.components.timeline.Timeline;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.scene.template.CharacterGroup;
   import game.ui.hud.Hud;
   import game.util.CharUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.SceneUtil;
   import game.util.SkinUtils;
   
   public dynamic class AddPopFollower extends SpecialAbility
   {
      
      public var _gender:String = "male";
      
      public var _skinColor:uint = 16764006;
      
      public var _hairColor:uint = 0;
      
      public var _eyesFrame:String = "squint";
      
      public var _mouthFrame:String = "1";
      
      public var _marksFrame:String = "";
      
      public var _facialFrame:String = "";
      
      public var _hairFrame:String = "empty";
      
      public var _shirtFrame:String = "";
      
      public var _pantsFrame:String = "";
      
      public var _packFrame:String = "";
      
      public var _itemFrame:String = "";
      
      public var _overshirtFrame:String = "";
      
      public var _overpantsFrame:String = "";
      
      public var _eyeType:String = "eyes";
      
      public var _avatarItemFrame:String;
      
      public var _campaignName:String;
      
      public var _noDarken:Boolean = false;
      
      public var _isTwin:Boolean = false;
      
      public var _variant:String = "";
      
      public var _scaleSize:Number = 0;
      
      public var _hideNPC:String;
      
      public var _autoDialog:String;
      
      public var _randomDialog:Array;
      
      public var _randomClickDialog:Array;
      
      public var _dialogDelay:Number = 0;
      
      public var _lineThickness:Number = 1;
      
      public var _replaceWithClip:String;
      
      public var _animated:Boolean = false;
      
      public var _flippablePart:Boolean;
      
      public var _useSpecialActionBtn:Boolean = false;
      
      private var _npcFollower:Entity;
      
      private var _look:LookData;
      
      private var _followerLoaded:Boolean = false;
      
      private var _npcLocationY:Number;
      
      private var _itemLookData:LookData;
      
      private var _replacedClip:Entity;
      
      private var _clip:MovieClip;
      
      private var _lastRandom:int = -1;
      
      private var _node:SpecialAbilityNode;
      
      public var _audioFile1:String;
      
      private var _useAudio:Boolean = false;
      
      private var _audioFiles:Array;
      
      private var _audioFilesLoaded:int;
      
      private var _audioSounds:Array;
      
      private var _audioFileRequest:URLRequest;
      
      private var _audioSoundChannel:SoundChannel;
      
      private var _audioLock:Boolean;
      
      private var _audioInitialPlay:Boolean;
      
      private var _audioIndex:int = -1;
      
      private var _playingAnimation:Boolean = false;
      
      public function AddPopFollower()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
         _node = node;
         if(Scene(super.group).sceneData.sceneType == "cutscene" || Boolean(Scene(super.group).sceneData.suppressFollower))
         {
            trace("AddPopFollower: suppressed");
            super.suppressed = true;
         }
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var currentAudioFile:int = 0;
         var maxFiles:int = 0;
         var charSpatial:Spatial = null;
         var xPos:Number = NaN;
         var yPos:Number = NaN;
         var scaleX:Number = NaN;
         var dir:int = 0;
         var charGroup:CharacterGroup = null;
         var lookAspect:LookAspectData = null;
         if(_npcFollower && _followerLoaded && _useSpecialActionBtn)
         {
            followerTrigger();
            return;
         }
         if(!super.data.isActive)
         {
            if(_isTwin)
            {
               _look = SkinUtils.getPlayerLook(super.group);
            }
            else
            {
               _look = new LookData();
               _look.applyAspect(new LookAspectData("gender",_gender));
               _look.applyAspect(new LookAspectData("hairColor",_hairColor));
               _look.applyAspect(new LookAspectData("skinColor",_skinColor));
               _look.applyAspect(new LookAspectData("facial",_facialFrame));
               _look.applyAspect(new LookAspectData("eyeState",_eyesFrame));
               _look.applyAspect(new LookAspectData("mouth",_mouthFrame));
               _look.applyAspect(new LookAspectData("marks",_marksFrame));
               _look.applyAspect(new LookAspectData("hair",_hairFrame));
               _look.applyAspect(new LookAspectData("pants",_pantsFrame));
               _look.applyAspect(new LookAspectData("shirt",_shirtFrame));
               _look.applyAspect(new LookAspectData("pack",_packFrame));
               _look.applyAspect(new LookAspectData("item",_itemFrame));
               _look.applyAspect(new LookAspectData("overshirt",_overshirtFrame));
               _look.applyAspect(new LookAspectData("overpants",_overpantsFrame));
               _look.applyAspect(new LookAspectData("eyes",_eyeType));
               _look.applyAspect(new LookAspectData("variant"));
            }
            trace("AddPopFollower: create NPC with look: " + _look);
            if(_audioFile1)
            {
               _useAudio = true;
               _audioFiles = [];
               _audioFilesLoaded = 0;
               _audioSounds = [];
               _audioLock = false;
               _audioInitialPlay = false;
               currentAudioFile = 1;
               maxFiles = 4;
               while(this["_audioFile" + currentAudioFile])
               {
                  _audioFiles.push(this["_audioFile" + currentAudioFile]);
                  currentAudioFile++;
               }
               loadNextAudioFile();
            }
            if(_hideNPC && super.group.getEntityById(_hideNPC))
            {
               _npcLocationY = super.group.getEntityById(_hideNPC).get(Spatial).y;
               super.group.getEntityById(_hideNPC).get(Spatial).y = super.group.getEntityById(_hideNPC).get(Spatial).y + 1000;
               EntityUtils.removeAllWordBalloons(super.group,super.group.getEntityById(_hideNPC).get(Entity));
            }
            charSpatial = super.entity.get(Spatial);
            xPos = charSpatial.x;
            yPos = charSpatial.y;
            scaleX = charSpatial.scaleX;
            dir = 1;
            if(scaleX < 0)
            {
               dir = -1;
            }
            charGroup = super.group.getGroupById("characterGroup") as CharacterGroup;
            _npcFollower = charGroup.createNpc("popFollower",_look,xPos + dir * 85,yPos + 40,"left",_variant,null,onFollowerLoaded);
            _npcFollower.get(Display).visible = false;
            _npcFollower.get(Spatial).scaleX = scaleX;
            if(_avatarItemFrame)
            {
               lookAspect = new LookAspectData("item",_avatarItemFrame);
               _itemLookData = new LookData();
               _itemLookData.applyAspect(lookAspect);
               SkinUtils.applyLook(super.shellApi.player,_itemLookData,false);
            }
         }
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         if(_npcFollower && _followerLoaded)
         {
            if(_isTwin && SkinUtils.getLook(_npcFollower) != SkinUtils.getLook(super.shellApi.player))
            {
               _look = SkinUtils.getPlayerLook(super.group);
               SkinUtils.applyLook(_npcFollower,_look);
            }
            if(_replacedClip)
            {
               _replacedClip.get(Spatial).x = _npcFollower.get(Spatial).x;
               _replacedClip.get(Spatial).y = _npcFollower.get(Spatial).y;
               if(_npcFollower.get(Spatial).scaleX > 0)
               {
                  _replacedClip.get(Spatial).scaleX = 1;
                  if(_flippablePart)
                  {
                     _clip.flippable.gotoAndStop(1);
                  }
               }
               else
               {
                  _replacedClip.get(Spatial).scaleX = -1;
                  if(_flippablePart)
                  {
                     _clip.flippable.gotoAndStop(2);
                  }
               }
               if(_animated)
               {
                  if(_npcFollower.get(Motion).velocity.x != 0 && _playingAnimation == false)
                  {
                     Timeline(_replacedClip.get(Timeline)).paused = false;
                     _playingAnimation = true;
                  }
                  if(_playingAnimation == true)
                  {
                     if(Timeline(_replacedClip.get(Timeline)).currentIndex == Timeline(_replacedClip.get(Timeline)).totalFrames - 1)
                     {
                        _playingAnimation = false;
                        Timeline(_replacedClip.get(Timeline)).gotoAndPlay(2);
                     }
                  }
                  if(_npcFollower.get(Motion).velocity.x == 0)
                  {
                     Timeline(_replacedClip.get(Timeline)).paused = true;
                     _playingAnimation = false;
                  }
               }
            }
         }
      }
      
      private function onFollowerLoaded(charEntity:Entity = null) : void
      {
         var interaction:Interaction = null;
         var limbList:Array = null;
         var partEnt:Entity = null;
         var colorSet:ColorSet = null;
         var delay:Number = NaN;
         var hud:Hud = null;
         trace("AddPopFollower: follower loaded");
         _followerLoaded = true;
         super.setActive(true);
         var offset:Number = 120;
         if(_scaleSize > 1)
         {
            offset *= _scaleSize;
         }
         DisplayUtils.moveToOverUnder(charEntity.get(Display).displayObject,shellApi.player.get(Display).displayObject,false);
         CharUtils.followEntity(_npcFollower,super.shellApi.player,new Point(offset,120));
         if(_lineThickness != 1)
         {
            CharUtils.getPart(_npcFollower,"leg1").get(Line).lineWidth = _lineThickness;
            CharUtils.getPart(_npcFollower,"leg2").get(Line).lineWidth = _lineThickness;
            CharUtils.getPart(_npcFollower,"arm1").get(Line).lineWidth = _lineThickness;
            CharUtils.getPart(_npcFollower,"arm2").get(Line).lineWidth = _lineThickness;
         }
         if(_scaleSize != 0)
         {
            CharUtils.setScale(_npcFollower,_scaleSize * 0.36);
         }
         if(_useAudio)
         {
            if(_audioInitialPlay)
            {
               playAudio();
            }
            else
            {
               _audioInitialPlay = true;
            }
         }
         if(_useAudio || _randomClickDialog)
         {
            InteractionCreator.addToEntity(_npcFollower,["click"]);
            ToolTipCreator.addToEntity(_npcFollower);
            interaction = _npcFollower.get(Interaction);
            interaction.click.add(processClick);
         }
         if(_noDarken)
         {
            limbList = ["leg1","leg2","foot1","foot2","arm1","arm2","hand1","hand2"];
            for each(var part:String in limbList)
            {
               partEnt = SkinUtils.getSkinPartEntity(_npcFollower,part);
               colorSet = partEnt.get(ColorSet);
               colorSet.darkenPercent = 0;
               colorSet.invalidate = true;
            }
         }
         if(_dialogDelay != 0)
         {
            delay = _dialogDelay * (1 + Math.random());
            SceneUtil.addTimedEvent(super.group,new TimedEvent(delay,1,doDialog));
         }
         if(_replaceWithClip)
         {
            super.loadAsset(_replaceWithClip,clipLoaded);
         }
         else
         {
            _npcFollower.get(Display).visible = true;
         }
         if(_useSpecialActionBtn)
         {
            if(AppConfig.mobile)
            {
               hud = super.group.getGroupById("hud") as Hud;
               if(hud)
               {
                  hud.removeActionButtonHandler(_node.specialControl.onTrigger);
                  hud.addActionButtonHandler(followerTrigger);
               }
            }
            else
            {
               this.data.triggerable = true;
            }
         }
      }
      
      private function clipLoaded(clip:MovieClip) : void
      {
         if(clip == null)
         {
            return;
         }
         _clip = clip;
         if(_animated)
         {
            _replacedClip = EntityUtils.createMovingTimelineEntity(super.group,clip,entity.get(Display).container,false);
         }
         else
         {
            _replacedClip = EntityUtils.createSpatialEntity(super.group,clip,entity.get(Display).container);
         }
         _replacedClip.get(Spatial).x = _npcFollower.get(Spatial).x;
         _replacedClip.get(Spatial).y = _npcFollower.get(Spatial).y;
      }
      
      private function processClick(entity:Entity = null) : void
      {
         var dialog:Dialog = null;
         var num:int = 0;
         if(_campaignName && entity)
         {
            super.shellApi.adManager.track(_campaignName,"Clicked","Follower");
         }
         if(_useAudio)
         {
            playAudio();
         }
         if(_randomClickDialog)
         {
            dialog = _npcFollower.get(Dialog);
            if(dialog)
            {
               if(_variant == "creature")
               {
                  if(_npcFollower.get(Spatial).scaleX < 0)
                  {
                     dialog.dialogPositionPercents = new Point(1,0.6);
                  }
                  else
                  {
                     dialog.dialogPositionPercents = new Point(-1,0.6);
                  }
               }
               do
               {
                  num = Math.floor(_randomClickDialog.length * Math.random());
               }
               while(num == _lastRandom);
               _lastRandom = num;
               dialog.say(_randomClickDialog[num]);
            }
         }
      }
      
      private function doDialog() : void
      {
         var num:int = 0;
         var delay:Number = NaN;
         var dialog:Dialog = _npcFollower.get(Dialog);
         if(dialog)
         {
            if(_randomDialog)
            {
               if(_variant == "creature")
               {
                  if(_npcFollower.get(Spatial).scaleX < 0)
                  {
                     dialog.dialogPositionPercents = new Point(1,0.6);
                  }
                  else
                  {
                     dialog.dialogPositionPercents = new Point(-1,0.6);
                  }
               }
               do
               {
                  num = Math.floor(_randomDialog.length * Math.random());
               }
               while(num == _lastRandom);
               _lastRandom = num;
               dialog.say(_randomDialog[num]);
            }
            else
            {
               dialog.say(_autoDialog);
            }
            delay = _dialogDelay * (1 + Math.random());
            SceneUtil.addTimedEvent(super.group,new TimedEvent(delay,1,doDialog));
         }
      }
      
      private function followerTrigger(entity:Entity = null) : void
      {
         processClick();
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         var hud:Hud = null;
         if(_npcFollower)
         {
            super.group.removeEntity(_npcFollower);
         }
         if(_hideNPC && super.group.getEntityById(_hideNPC))
         {
            super.group.getEntityById(_hideNPC).get(Spatial).y = super.group.getEntityById(_hideNPC).get(Spatial).y - 1000;
         }
         if(_itemLookData)
         {
            SkinUtils.removeLook(super.shellApi.player,_itemLookData,false);
         }
         if(_replacedClip)
         {
            super.group.removeEntity(_replacedClip);
         }
         if(_useSpecialActionBtn && AppConfig.mobile)
         {
            hud = super.group.getGroupById("hud") as Hud;
            if(hud)
            {
               hud.removeActionButtonHandler(followerTrigger);
               hud.removeActionButton();
            }
         }
      }
      
      private function loadNextAudioFile() : void
      {
         _audioFileRequest = new URLRequest("http://" + super.shellApi.siteProxy.fileHost + "/" + _audioFiles[_audioFilesLoaded]);
         _audioSounds.push(new Sound(_audioFileRequest));
         _audioSounds[_audioSounds.length - 1].addEventListener("complete",audioSoundLoaded);
      }
      
      private function audioSoundLoaded(event:Event) : void
      {
         _audioFilesLoaded++;
         if(_audioFilesLoaded < _audioFiles.length)
         {
            loadNextAudioFile();
         }
         else if(_audioInitialPlay)
         {
            playAudio();
         }
         else
         {
            _audioInitialPlay = true;
         }
      }
      
      private function playAudio() : void
      {
         if(!_useAudio || _audioFilesLoaded < _audioFiles.length || _audioLock)
         {
            return;
         }
         if(_audioFiles.length == 1)
         {
            _audioIndex = 0;
         }
         else
         {
            _audioIndex = randomAudioIndex();
         }
         _audioSoundChannel = _audioSounds[_audioIndex].play();
         _audioSoundChannel.addEventListener("soundComplete",audioSoundComplete);
         _audioLock = true;
      }
      
      private function randomAudioIndex() : int
      {
         var index:int = 0;
         do
         {
            index = Math.floor(Math.random() * _audioFiles.length);
         }
         while(index == _audioIndex);
         return index;
      }
      
      private function audioSoundComplete(event:Event) : void
      {
         _audioLock = false;
      }
   }
}

