package game.data.specialAbility.character
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.net.URLRequest;
   import game.components.entity.Dialog;
   import game.components.motion.TargetSpatial;
   import game.components.specialAbility.character.Follower;
   import game.components.timeline.Timeline;
   import game.components.timeline.TimelineClip;
   import game.creators.entity.EmitterCreator;
   import game.creators.ui.ToolTipCreator;
   import game.data.specialAbility.SpecialAbility;
   import game.data.specialAbility.SpecialAbilityData;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.particles.emitter.specialAbility.ColoredSmoke;
   import game.systems.specialAbility.character.FollowerSystem;
   import game.ui.hud.Hud;
   import game.util.CharUtils;
   import game.util.TimelineUtils;
   import org.flintparticles.common.counters.Counter;
   import org.flintparticles.common.counters.Random;
   import org.flintparticles.common.counters.Steady;
   import org.flintparticles.twoD.emitters.Emitter2D;
   import org.osflash.signals.Signal;
   
   public dynamic class AddFollower extends SpecialAbility
   {
      
      public var required:Array = ["swfPath"];
      
      public var _swfPath:String;
      
      public var _disableFlip:Boolean = false;
      
      public var _clickableAnimation:Boolean;
      
      public var _flipClip:String;
      
      public var _swapClip:String;
      
      public var _clickableAudioPath:String;
      
      public var _clickableTextsCycle:Boolean = false;
      
      public var _clickableText1:String;
      
      public var _clickableText2:String;
      
      public var _clickableText3:String;
      
      public var _clickableText4:String;
      
      public var _playerTransparent:Boolean = false;
      
      public var _followerTransparent:Boolean = false;
      
      public var _transparencyAmount:Number = 1;
      
      public var _headTransparencyAmount:Number = 1;
      
      public var _useSpecialActionBtn:Boolean = false;
      
      public var _addParticles:Boolean = false;
      
      public var _particleColor:Number = 0;
      
      public var _particleSpeedY:Number = 10;
      
      public var _particleSpeedX:Number = 10;
      
      public var _particleSize:Number = 10;
      
      public var _particleLife:Number = 3;
      
      public var _particleRadiusX:Number = 3;
      
      public var _particleRadiusY:Number = 3;
      
      public var _particleAlpha:Number = 0.5;
      
      public var _particleCount:Number;
      
      public var _particleDriftX:Number = 100;
      
      public var _particleDriftY:Number = 100;
      
      public var _particleClass:Class;
      
      private var _isPlayerTransparent:Boolean = false;
      
      private var _currentFollowerTransparency:Number = 1;
      
      private var followerEntity:Entity;
      
      private var _dialog:Dialog;
      
      private var _clickable:Boolean = false;
      
      private var _followerTimelineEntity:Entity;
      
      private var _followerTimeline:Timeline;
      
      private var _clickableAudio:Boolean = false;
      
      private var _clickableAudioFileRequest:URLRequest;
      
      private var _clickableAudioSound:Sound;
      
      private var _clickableAudioSoundChannel:SoundChannel;
      
      private var _clickableAudioSoundLoaded:Boolean = false;
      
      private var _clickableText:Boolean = false;
      
      private var _clickableTexts:Array;
      
      private var _clickableTextsIndex:int = -1;
      
      private var _clickLockForAudio:Boolean = false;
      
      private var _clickLockForText:Boolean = false;
      
      private var _node:SpecialAbilityNode;
      
      private var _loaded:Boolean = false;
      
      private var _emitter:Object;
      
      private var _emitterEntity:Entity;
      
      public function AddFollower()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var clickableTextIndex:int = 0;
         _node = node;
         specialClassLoaded = new Signal(SpecialAbilityData);
         if(!_loaded)
         {
            super.loadAsset(_swfPath,loadComplete);
            if(_clickableText1)
            {
               _clickableText = true;
               _clickableTexts = [];
               clickableTextIndex = 1;
               while(this["_clickableText" + clickableTextIndex])
               {
                  _clickableTexts.push(this["_clickableText" + clickableTextIndex]);
                  clickableTextIndex++;
               }
            }
            if(_clickableAudioPath)
            {
               _clickableAudio = true;
               _clickableAudioFileRequest = new URLRequest(super.shellApi.assetPrefix + _clickableAudioPath);
               _clickableAudioSound = new Sound(_clickableAudioFileRequest);
               _clickableAudioSound.addEventListener("complete",clickableAudioSoundLoaded);
            }
            if(_clickableAnimation || _clickableAudio || _clickableText)
            {
               _clickable = true;
            }
         }
         else if(_useSpecialActionBtn)
         {
            followerTrigger();
         }
      }
      
      private function followerTrigger(... args) : void
      {
         var i:int = 0;
         var partEntity:Entity = null;
         var partEntity4:Entity = null;
         var y:int = 0;
         var partEntity2:Entity = null;
         var partEntity3:Entity = null;
         var partsToColor:Vector.<String> = new <String>["shirt","pants","facial","marks","pack","hair","item","overpants","overshirt","bodySkin","leg1","leg2","arm2","arm1","hand2","hand1","foot2","foot1"];
         if(_followerTransparent)
         {
            if(followerEntity.get(Display).alpha < 1)
            {
               followerEntity.get(Display).alpha = 1;
            }
            else
            {
               followerEntity.get(Display).alpha = _transparencyAmount;
            }
         }
         if(_playerTransparent)
         {
            if(_isPlayerTransparent)
            {
               for(i = 0; i < partsToColor.length; )
               {
                  partEntity = CharUtils.getPart(_node.entity,partsToColor[i]);
                  if(partEntity)
                  {
                     partEntity.get(Display).alpha = 1;
                  }
                  partEntity4 = CharUtils.getPart(_node.entity,"headSkin");
                  partEntity4.get(Display).alpha = 1;
                  i++;
               }
               _isPlayerTransparent = false;
            }
            else
            {
               y = 0;
               while(y < partsToColor.length)
               {
                  partEntity2 = CharUtils.getPart(_node.entity,partsToColor[y]);
                  if(partEntity2)
                  {
                     partEntity2.get(Display).alpha = _transparencyAmount;
                  }
                  partEntity3 = CharUtils.getPart(_node.entity,"headSkin");
                  partEntity3.get(Display).alpha = _headTransparencyAmount;
                  y++;
               }
               _isPlayerTransparent = true;
            }
         }
      }
      
      override public function update(node:SpecialAbilityNode, time:Number) : void
      {
         if(super.group.getSystem(FollowerSystem) == null)
         {
            super.group.addSystem(new FollowerSystem());
         }
      }
      
      private function loadComplete(clip:MovieClip) : void
      {
         var entity:Entity = null;
         var interaction:Interaction = null;
         var hud:Hud = null;
         if(clip == null)
         {
            return;
         }
         super.setActive(true);
         if(super.group.getSystem(FollowerSystem) == null)
         {
            super.group.addSystem(new FollowerSystem());
         }
         followerEntity = new Entity();
         followerEntity.add(new Display(clip,super.entity.get(Display).container));
         var follower:Follower = new Follower();
         follower.flipDisabled = _disableFlip;
         if(clip.content != null && clip.content.totalFrames > 1)
         {
            _followerTimelineEntity = TimelineUtils.convertAllClips(clip.content,null,super.group);
            _followerTimeline = _followerTimelineEntity.get(Timeline);
            if(_flipClip)
            {
               follower.flipClip = _followerTimelineEntity.get(TimelineClip).mc[_flipClip];
            }
         }
         else if(clip.shape)
         {
            clip.shape.gotoAndStop(0);
            _clickableAnimation = false;
         }
         if(_swapClip)
         {
            entity = TimelineUtils.convertClip(clip.content[_swapClip],super.group);
            follower.swapTimeline = entity.get(Timeline);
            follower.swapTimeline.gotoAndStop(0);
         }
         followerEntity.add(follower);
         var charSpatial:Spatial = super.entity.get(Spatial);
         var xPos:Number = charSpatial.x - 4;
         var yPos:Number = charSpatial.y - 110;
         followerEntity.add(new Spatial(xPos,yPos));
         followerEntity.add(new TargetSpatial(super.entity.get(Spatial)));
         super.group.addEntity(followerEntity);
         if(_clickable)
         {
            InteractionCreator.addToEntity(followerEntity,["click"]);
            ToolTipCreator.addToEntity(followerEntity);
            interaction = followerEntity.get(Interaction);
            interaction.click.add(processClick);
            if(_clickableText)
            {
               followerEntity.add(new Dialog());
            }
         }
         if(_useSpecialActionBtn && AppConfig.mobile)
         {
            hud = super.group.getGroupById("hud") as Hud;
            if(hud)
            {
               hud.removeActionButtonHandler(_node.specialControl.onTrigger);
               hud.addActionButtonHandler(followerTrigger);
            }
         }
         else if(_useSpecialActionBtn && !AppConfig.mobile)
         {
            this.data.triggerable = true;
         }
         if(_addParticles)
         {
            addEmitter();
         }
         this.data.entity = followerEntity;
         _loaded = true;
         specialClassLoaded.dispatch(data);
      }
      
      private function addEmitter() : void
      {
         if(_emitter)
         {
            _emitterEntity = null;
            _emitter = null;
         }
         if(!_particleClass)
         {
            _particleClass = ColoredSmoke;
         }
         var counter:Counter = new Random(10,25);
         if(_particleCount)
         {
            counter = new Steady(_particleCount);
         }
         _emitter = new _particleClass();
         _emitter.init(counter,_particleColor,_particleSpeedX,_particleSpeedY,_particleSize,_particleLife,_particleRadiusX,_particleRadiusY,_particleAlpha,_particleDriftX,_particleDriftY);
         var container:DisplayObjectContainer = followerEntity.get(Display).displayObject;
         _emitterEntity = EmitterCreator.create(group,container,_emitter as Emitter2D,0,0);
      }
      
      private function processClick(entity:Entity) : void
      {
         var clickableTextIndex:int = 0;
         if(_clickableAudio && !_clickableAudioSoundLoaded)
         {
            return;
         }
         if(!(checkAnimationFinished() && checkAudioFinished() && checkDialogFinished()))
         {
            return;
         }
         if(_clickableAnimation)
         {
            _followerTimeline.gotoAndPlay("animate");
         }
         if(_clickableAudio && _clickableAudioSoundLoaded)
         {
            _clickableAudioSoundChannel = _clickableAudioSound.play();
            _clickableAudioSoundChannel.addEventListener("soundComplete",clickableAudioSoundComplete);
            _clickLockForAudio = true;
         }
         if(_clickableText)
         {
            _dialog = entity.get(Dialog);
            if(_clickableTextsCycle)
            {
               _clickableTextsIndex++;
               if(_clickableTextsIndex == _clickableTexts.length)
               {
                  _clickableTextsIndex = 0;
               }
            }
            else if(_clickableTexts.length == 1)
            {
               _clickableTextsIndex = 0;
            }
            else
            {
               _clickableTextsIndex = randomTextPos();
            }
            _dialog.say(_clickableTexts[_clickableTextsIndex]);
         }
      }
      
      private function randomTextPos() : int
      {
         var index:int = 0;
         do
         {
            index = Math.floor(Math.random() * _clickableTexts.length);
         }
         while(index == _clickableTextsIndex);
         return index;
      }
      
      private function checkAnimationFinished() : Boolean
      {
         return _clickableAnimation ? _followerTimeline.currentFrameData.index == 0 : true;
      }
      
      private function checkAudioFinished() : Boolean
      {
         return _clickableAudio ? !_clickLockForAudio : true;
      }
      
      private function checkDialogFinished() : Boolean
      {
         if(!_clickableText || !_dialog)
         {
            return true;
         }
         return !_dialog.speaking;
      }
      
      private function clickableAudioSoundLoaded(event:Event) : void
      {
         _clickableAudioSoundLoaded = true;
      }
      
      private function clickableAudioSoundComplete(event:Event) : void
      {
         _clickLockForAudio = false;
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         var hud:Hud = null;
         super.group.removeEntity(followerEntity);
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
   }
}

