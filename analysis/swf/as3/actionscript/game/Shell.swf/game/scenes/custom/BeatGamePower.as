package game.scenes.custom
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.data.AudioWrapper;
   import engine.systems.AudioSystem;
   import engine.util.Command;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.utils.getTimer;
   import game.components.timeline.Timeline;
   import game.creators.entity.EmitterCreator;
   import game.managers.ads.AdManager;
   import game.scene.template.CharacterGroup;
   import game.scenes.custom.beatGameSystems.BeatGameSystem;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.CharUtils;
   import game.util.ClassUtils;
   import game.util.EntityUtils;
   import game.util.TimelineUtils;
   import game.util.TweenUtils;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class BeatGamePower extends AdBasePopup
   {
      
      public var playing:Boolean = true;
      
      public var bitmaps:Array = [];
      
      public var targetY:Number;
      
      public var barLength:Number = 200;
      
      public var largeDrop:MovieClip;
      
      private var _system:BeatGameSystem;
      
      private var _audioSystem:AudioSystem;
      
      private var _xmlPath:String;
      
      private var _npcPlayer:Entity;
      
      private var _animClass:Class;
      
      private var _needleStatus:int = 0;
      
      private var _numHits:int = 0;
      
      private var _correctHits:int = 0;
      
      private var _totalNotes:int = 0;
      
      private var _flashingTimeline:Timeline;
      
      private var _flashing:Boolean = false;
      
      private var _muted:Boolean = false;
      
      private var _muteBtn:Entity;
      
      private var _unmuteBtn:Entity;
      
      private var _musicWrapperCurVolume:Number;
      
      private var _ambientCurVolume:Number;
      
      private var _musicWrapper:AudioWrapper;
      
      private var _musicFile:String;
      
      private var _musicVolume:Number = 50;
      
      private var _correctSound:String;
      
      private var _incorrectSound:String;
      
      private var _sfxVolume:Number = 1.5;
      
      private var _coords:Array;
      
      private var _scale:Number = 0.36;
      
      private var _item:String;
      
      private var _bpm:Number = 42;
      
      public var _timeout:Number = 30;
      
      public var _speed:Number = 140;
      
      public var _buttonScale:Number = 0;
      
      private var _animClassName:String = "game.data.animation.entity.character.GuitarLoop";
      
      private var _accuracy:Number = 0.75;
      
      private var _overlap:Number = 85;
      
      private var _initialDist:Number = 0;
      
      private var _needleJump:Number = 0;
      
      private var _numLights:Number = 0;
      
      private var _numAnims:Number = 0;
      
      private var _numDrums:Number = 3;
      
      private var _note0:Array;
      
      private var _note1:Array;
      
      private var _note2:Array;
      
      private var _note3:Array;
      
      private var _particleClassName:String;
      
      private var _color1:Array;
      
      private var _color2:Array;
      
      private var _particleRange:Array;
      
      public function BeatGamePower()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         _popupType = "";
         _gameType = "Game";
         super.init(container);
      }
      
      override public function load() : void
      {
         _swfPath = _questName + _swfName;
         _xmlPath = _swfPath.replace(".swf",".xml");
         trace("Loading " + _xmlPath);
         super.loadFile(_xmlPath,loadedXML);
      }
      
      private function loadedXML(gameXML:XML) : void
      {
         parseGameXML(gameXML);
         _animClass = ClassUtils.getClassByName(_animClassName);
         trace("Loading " + _swfPath);
         super.loadFile(_swfPath,loadedSwf);
      }
      
      private function loadedSwf(clip:MovieClip) : void
      {
         super.screen = clip;
         super.loaded();
      }
      
      private function parseGameXML(gameXML:XML) : void
      {
         var items:XMLList = null;
         var i:int = 0;
         var propID:String = null;
         var value:String = null;
         var numberVal:Number = NaN;
         var arr:Array = null;
         var j:int = 0;
         trace("Parsing " + _xmlPath);
         if(gameXML != null)
         {
            items = gameXML.children();
            for(i = items.length() - 1; i != -1; )
            {
               propID = "_" + items[i].name();
               value = items[i].valueOf();
               try
               {
                  numberVal = Number(value);
                  if(value.toLowerCase() == "true")
                  {
                     this[propID] = true;
                  }
                  else if(value.toLowerCase() == "false")
                  {
                     this[propID] = false;
                  }
                  else if(isNaN(numberVal))
                  {
                     if(value.indexOf(",") != -1)
                     {
                        arr = value.split(",");
                        for(j = arr.lenghth - 1; j != -1; )
                        {
                           numberVal = Number(arr[j]);
                           if(!isNaN(numberVal))
                           {
                              arr[j] = numberVal;
                           }
                           j--;
                        }
                        this[propID] = arr;
                     }
                     else
                     {
                        this[propID] = value;
                     }
                  }
                  else
                  {
                     this[propID] = numberVal;
                  }
               }
               catch(e:Error)
               {
                  trace("special ability public property " + propID + " does not exist in class!");
               }
               i--;
            }
         }
         else
         {
            trace("Game XML not loaded");
         }
      }
      
      override protected function setupPopup() : void
      {
         var flashingEntity:Entity = null;
         var i:int = 0;
         var oldItem:String = null;
         trace("BeatGamePower: setupPopup");
         if(super.screen.muteButton)
         {
            _muteBtn = setupButton(super.screen.muteButton,mute,false);
         }
         if(super.screen.soundButton)
         {
            _unmuteBtn = setupButton(super.screen.soundButton,unmute,false);
            _unmuteBtn.get(Display).visible = 0;
         }
         if(super.screen.flashing)
         {
            flashingEntity = TimelineUtils.convertClip(super.screen.flashing,this);
            flashingEntity.add(new Id("flashing"));
            _flashingTimeline = flashingEntity.get(Timeline);
            TimelineUtils.onLabel(flashingEntity,"ending",loopFlashing,false);
         }
         for(i = 0; i != _numDrums; )
         {
            setupButton(super.screen["drum" + i],Command.create(clickDrum,i),false,"down");
            i++;
         }
         for(i = 0; i != _numLights; )
         {
            setupLight(super.screen["light" + i]);
            i++;
         }
         for(i = 0; i != _numAnims; )
         {
            setupAnim(super.screen["anim" + i]);
            i++;
         }
         for(i = 0; i != _numDrums; )
         {
            setupDrop(super.screen["drop" + i]);
            i++;
         }
         if(super.screen.meter)
         {
            barLength = super.screen.meter.bar.height;
            super.screen.meter.bar.height = 0;
         }
         var charGroup:CharacterGroup = new CharacterGroup();
         charGroup.setupGroup(this,super.screen);
         if(_item)
         {
            oldItem = super.shellApi.profileManager.active.look.item;
            super.shellApi.profileManager.active.look.item = _item;
         }
         _npcPlayer = charGroup.createNpcPlayer(onCharLoaded,null,new Point(_coords[0],_coords[1]));
         _npcPlayer.get(Display).visible = false;
         if(oldItem)
         {
            super.shellApi.profileManager.active.look.item = oldItem;
         }
      }
      
      private function onCharLoaded(charEntity:Entity) : void
      {
         var i:int = 0;
         var note:Array = null;
         var j:int = 0;
         _npcPlayer.get(Spatial).scaleX = -_scale;
         _npcPlayer.get(Spatial).scaleY = _scale;
         var clip:MovieClip = charEntity.get(Display).displayObject;
         clip.parent.setChildIndex(clip,clip.parent.getChildIndex(super.screen.foreground));
         super.screen.cover.visible = false;
         _npcPlayer.get(Display).visible = true;
         var multiplier:Number = _speed * 60 / _bpm;
         var notes:Array = [];
         for(i = 0; i != _numDrums; )
         {
            note = this["_note" + i];
            _totalNotes += note.length;
            for(j = note.length - 1; j != -1; )
            {
               var _loc8_:int = j;
               var _loc9_:Number = note[_loc8_] * multiplier;
               note[_loc8_] = _loc9_;
               note[j] += _initialDist;
               j--;
            }
            notes.push(note);
            i++;
         }
         _system = BeatGameSystem(this.addSystem(new BeatGameSystem(this,notes),2));
         if(_audioSystem == null)
         {
            _audioSystem = AudioSystem(this.groupEntity.group.getSystem(AudioSystem));
         }
         if(_musicFile != null)
         {
            _musicWrapperCurVolume = _audioSystem.getVolume("music");
            _ambientCurVolume = _audioSystem.getVolume("ambient");
            _audioSystem.setVolume(0.01,"music");
            _audioSystem.setVolume(0,"ambient");
            _musicWrapper = AudioUtils.play(this,"music/" + _musicFile,_musicVolume,true);
         }
         if(_animClass)
         {
            CharUtils.setAnim(_npcPlayer,_animClass);
         }
         else
         {
            trace("Class is not found: " + _animClassName);
         }
      }
      
      private function loopFlashing() : void
      {
         _flashingTimeline.gotoAndPlay("loop");
      }
      
      private function clickDrum(button:Entity, num:int) : void
      {
         var emitterClass:Class = null;
         var emitterObj:Object = null;
         var spatial:Spatial = null;
         if(_system.checkDrum(num,_overlap))
         {
            _numHits++;
            _correctHits++;
            _needleStatus++;
            checkAccuracy();
            if(_buttonScale != 0)
            {
               largeDrop = super.screen["drop" + num];
               largeDrop.start = getTimer();
            }
            emitterClass = ClassUtils.getClassByName(_particleClassName);
            if(emitterClass)
            {
               emitterObj = new emitterClass();
               emitterObj.init(_color1[num],_color2[num],_particleRange[0] + _correctHits / _totalNotes * (_particleRange[1] - _particleRange[0]));
               spatial = button.get(Spatial);
               EmitterCreator.create(this,super.screen,Emitter2D(emitterObj),spatial.x,spatial.y);
            }
            if(!_muted && _correctSound)
            {
               AudioUtils.play(this,"effects/" + _correctSound,_sfxVolume,false);
            }
         }
         else if(!_muted && _incorrectSound)
         {
            AudioUtils.play(this,"effects/" + _incorrectSound,_sfxVolume,false);
         }
      }
      
      public function missHit() : void
      {
         _numHits++;
         _needleStatus--;
         checkAccuracy();
      }
      
      private function checkAccuracy() : void
      {
         if(_needleJump != 0)
         {
            super.screen.needle.rotation = _needleJump * _needleStatus;
         }
         var percent:Number = _correctHits / _numHits;
         trace("accuracy: " + percent);
         if(_flashingTimeline)
         {
            if(percent < _accuracy && _numHits > 1)
            {
               if(!_flashing)
               {
                  _flashing = true;
                  loopFlashing();
               }
            }
            else if(_flashing)
            {
               _flashing = false;
               _flashingTimeline.gotoAndPlay(0);
            }
         }
      }
      
      private function setupLight(light:MovieClip) : void
      {
         var entity:Entity = null;
         if(light)
         {
            entity = EntityUtils.createSpatialEntity(this,light,super.screen);
            rotateLight(entity);
         }
      }
      
      private function rotateLight(light:Entity) : void
      {
         var target:Number = getRandomNumber(15,35);
         if(light.get(Spatial).rotation > 0)
         {
            target = -target;
         }
         TweenUtils.entityTo(light,Spatial,getRandomNumber(1,4),{
            "rotation":target,
            "repeat":0,
            "onComplete":Command.create(rotateLight,light)
         });
      }
      
      private function setupAnim(anim:MovieClip) : void
      {
         if(anim)
         {
            TimelineUtils.convertClip(anim,this);
         }
      }
      
      private function setupDrop(clip:MovieClip) : void
      {
         var bitmapData:BitmapData = null;
         var drop:Object = null;
         if(clip)
         {
            targetY = clip.y;
            clip.centerX = clip.x + clip.width / 2;
            clip.centerY = clip.y + clip.height / 2;
            clip.time = 1000;
            bitmapData = new BitmapData(clip.width,clip.height,true,0);
            bitmapData.draw(clip);
            drop = {
               "bd":bitmapData,
               "x":clip.x
            };
            bitmaps.push(drop);
         }
      }
      
      private function mute(button:Entity) : void
      {
         _muteBtn.get(Display).visible = false;
         _unmuteBtn.get(Display).visible = true;
         updateVolume(0);
         _muted = true;
      }
      
      private function unmute(button:Entity) : void
      {
         _muteBtn.get(Display).visible = true;
         _unmuteBtn.get(Display).visible = false;
         updateVolume(_musicVolume);
         _muted = false;
      }
      
      private function updateVolume(volume:Number) : void
      {
         var currentLevel:Number = NaN;
         _musicWrapper.volumeModifiers["base"] = volume;
         var finalVolume:Number = 1;
         for each(currentLevel in _musicWrapper.volumeModifiers)
         {
            finalVolume *= currentLevel;
         }
         _musicWrapper.transform.volume = finalVolume;
         _musicWrapper.channel.soundTransform = _musicWrapper.transform;
      }
      
      public function endGame() : void
      {
         var i:int = 0;
         var drop:Object = null;
         var popupClass:Class = null;
         playing = false;
         for(i = bitmaps.length - 1; i != -1; )
         {
            drop = bitmaps[i];
            drop.bd.dispose();
            bitmaps.splice(i,1);
            i--;
         }
         updateVolume(0);
         _audioSystem.setVolume(_musicWrapperCurVolume,"music");
         _audioSystem.setVolume(_ambientCurVolume,"ambient");
         var percent:Number = _correctHits / _numHits;
         if(percent >= _accuracy)
         {
            popupClass = Class(AdWinGamePopup);
         }
         else
         {
            popupClass = Class(AdLoseGamePopup);
         }
         var popup:Popup = super.shellApi.sceneManager.currentScene.addChildGroup(new popupClass()) as Popup;
         popup.campaignData = super.campaignData;
         popup.init(super.shellApi.sceneManager.currentScene.overlayContainer);
      }
      
      override protected function closePopup(button:Entity) : void
      {
         AdManager(super.shellApi.adManager).track(super.campaignData.campaignId,"Close Game Popup",_trackingChoice);
         _correctHits = 0;
         endGame();
      }
      
      private function getRandomNumber(start:Number, end:Number) : Number
      {
         return start + Math.random() * (end - start);
      }
   }
}

