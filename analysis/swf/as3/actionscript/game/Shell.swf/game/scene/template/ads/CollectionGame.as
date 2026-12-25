package game.scene.template.ads
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.getTimer;
   import game.components.entity.Dialog;
   import game.components.hit.Zone;
   import game.components.timeline.Timeline;
   import game.creators.scene.HitCreator;
   import game.data.TimedEvent;
   import game.data.scene.hit.HazardHitData;
   import game.data.scene.hit.MoverHitData;
   import game.data.scene.hit.MovingHitData;
   import game.scene.template.AudioGroup;
   import game.scene.template.PlatformerGameScene;
   import game.scene.template.ads.shared.ItemManager;
   import game.scenes.custom.questGame.QuestGame;
   import game.util.CharUtils;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   
   public class CollectionGame extends DisplayGroup
   {
      
      private var _winPhrase:String;
      
      private var _winNPC:String;
      
      private var _winNPCPhrase:String;
      
      private var _winDelay:int;
      
      private var _NPCSpeakDelay:int;
      
      private var _avatarSpeakDelay:int;
      
      private var _scene:Group;
      
      private var _itemArray:Array;
      
      private var _islandName:Array;
      
      private var _itemManager:ItemManager;
      
      private var _itemName:String;
      
      private var _sceneName:String;
      
      private var _returnX:Number;
      
      private var _returnY:Number;
      
      private var _introPopup:String;
      
      private var _homingObject:String;
      
      private var _hasHUD:Boolean = false;
      
      private var _HUD:MovieClip;
      
      private var _endMessage:MovieClip;
      
      private var _hasEndMessage:Boolean = false;
      
      private var _loadWin:Boolean = true;
      
      private var _showTimer:Boolean = false;
      
      private var _textField:TextField;
      
      private var _time:Number;
      
      private var _TIMEOUT:Number = 120;
      
      private var _secs:Number;
      
      private var _triggeredLose:Boolean = false;
      
      private var _fontX:Number;
      
      private var _fontY:Number;
      
      private var _fontName:String;
      
      private var _fontColor:String;
      
      private var _fontSize:Number;
      
      private var _canThrowObject:Boolean = true;
      
      private var _thrownObject:Entity;
      
      private var _thrownObjectClip:MovieClip;
      
      private var _hazardEmitter:Entity;
      
      private var _Emitters:Array = [];
      
      private var _EmitterEntities:Array = [];
      
      private var _animatedEmitters:Boolean = false;
      
      private var _thrownObjects:Array = [];
      
      private var _numEmitters:Number = 1;
      
      private var _thrownNum:Number = 0;
      
      private var _numThrownObjects:Number = 0;
      
      private var _throwSpeed:Number;
      
      private var _throwDelay:Number = 0.85;
      
      private var _endPopup:String;
      
      public function CollectionGame(container:DisplayObjectContainer = null)
      {
         super(container);
         this.id = "CollectionGame";
      }
      
      override public function destroy() : void
      {
         super.groupContainer = null;
         super.destroy();
      }
      
      public function setupGame(group:DisplayGroup, xml:XML, hitContainer:DisplayObjectContainer) : void
      {
         var textFormat:TextFormat = null;
         var _textContainer:Sprite = null;
         _scene = group;
         this.groupPrefix = group.groupPrefix;
         this.container = group.container;
         this.groupContainer = hitContainer;
         parseXML(xml);
         _itemManager = new ItemManager(_scene,_sceneName,_itemName,this,_HUD);
         _itemManager.setItemName(_itemName);
         _itemManager.setWinPhrase(_winPhrase);
         _itemManager.addItems(this.groupContainer);
         _itemArray = [];
         if(_showTimer)
         {
            textFormat = new TextFormat(_fontName,_fontSize,_fontColor,false,false,false,null,null,"left",null,0,null,0);
            _textField = new TextField();
            _textField.embedFonts = true;
            _textField.wordWrap = false;
            _textField.defaultTextFormat = textFormat;
            _textField.width = 175;
            _textField.text = "null";
            _textField.x = _fontX;
            _textField.y = _fontY;
            _textContainer = new Sprite();
            _textContainer.addChild(_textField);
            group.container.addChild(_textContainer);
            startTimer();
            _textField.addEventListener("enterFrame",fnTimer);
         }
      }
      
      public function stopTimer() : void
      {
         if(_textField)
         {
            _textField.removeEventListener("enterFrame",fnTimer);
         }
      }
      
      public function removeHUD() : void
      {
         if(_HUD)
         {
            _HUD.removeEventListener("enterFrame",updateHUD);
         }
      }
      
      public function removeEndMessage() : void
      {
         if(_endMessage)
         {
            _endMessage.removeEventListener("enterFrame",updateEndMessage);
         }
      }
      
      private function fnTimer(e:Event) : void
      {
         var vSecs:Number = Math.floor(_TIMEOUT - (getTimer() - _time) / 1000);
         if(vSecs != _secs)
         {
            if(vSecs < 0)
            {
               vSecs = 0;
            }
            _secs = vSecs;
            fnShowTime();
            if(vSecs == 0 && !_triggeredLose)
            {
               removeHUD();
               removeEndMessage();
               triggerLose();
            }
         }
      }
      
      private function fnShowTime() : void
      {
         var vMins:Number = Math.floor(_secs / 60);
         var vLeft:Number = _secs - vMins * 60;
         var vDigits:String = "0";
         if(vLeft < 10)
         {
            vDigits += String(vLeft);
         }
         else
         {
            vDigits = String(vLeft);
         }
         _textField.text = String(vMins) + ":" + vDigits;
      }
      
      private function startTimer() : void
      {
         _time = getTimer();
         _secs = _TIMEOUT / 1000;
      }
      
      private function parseXML(xml:XML) : void
      {
         var i:int = 0;
         var child:DisplayObjectContainer = null;
         var clip:MovieClip = null;
         var pos:int = 0;
         var id:String = null;
         var xpos:int = 0;
         var hitCreator:HitCreator = null;
         var audioGroup:AudioGroup = null;
         var velocity:Number = NaN;
         var moverHitData:MoverHitData = null;
         var bouncyHit:Entity = null;
         var platformHit:Entity = null;
         var movingHitData:MovingHitData = null;
         var hazardHit:Entity = null;
         var hazardHitData:HazardHitData = null;
         var endentity:Entity = null;
         var endzone:Zone = null;
         var entity:Entity = null;
         var zone:Zone = null;
         var thrownEnt:Entity = null;
         var hazardHitData2:HazardHitData = null;
         _itemName = xml.itemName;
         _sceneName = xml.sceneName;
         _winPhrase = xml.winPhrase;
         if(xml.showTimer)
         {
            _showTimer = xml.showTimer;
         }
         if(xml.homingObject)
         {
            _homingObject = xml.homingObject;
         }
         if(xml.fontX)
         {
            _fontX = xml.fontX;
         }
         if(xml.fontY)
         {
            _fontY = xml.fontY;
         }
         if(xml.fontSize)
         {
            _fontSize = xml.fontSize;
         }
         if(xml.fontName)
         {
            _fontName = xml.fontName;
         }
         if(xml.fontColor)
         {
            _fontColor = xml.fontColor;
         }
         if(xml.timeout)
         {
            _TIMEOUT = xml.timeout;
         }
         if(xml.throwSpeed)
         {
            _throwSpeed = xml.throwSpeed;
         }
         else
         {
            _throwSpeed = 500;
         }
         if(xml.throwDelay)
         {
            _throwDelay = xml.throwDelay;
         }
         if(xml.returnX)
         {
            _returnX = xml.returnX;
         }
         if(xml.returnY)
         {
            _returnY = xml.returnY;
         }
         if(xml.throwDelay)
         {
            _throwDelay = xml.throwDelay;
         }
         if(xml.endPopup)
         {
            _endPopup = xml.endPopup;
         }
         var hitContainer:MovieClip = MovieClip(PlatformerGameScene(_scene).hitContainer);
         for(i = hitContainer.numChildren - 1; i != -1; )
         {
            child = DisplayObjectContainer(hitContainer.getChildAt(i));
            if(child is MovieClip)
            {
               clip = MovieClip(child);
               pos = clip.name.indexOf("_");
               if(pos != -1)
               {
                  id = clip.name.substr(pos + 1);
                  xpos = id.indexOf("x");
                  if(xpos != -1)
                  {
                     clip.x = Number(id.substr(0,xpos));
                     clip.y = Number(id.substr(xpos + 1));
                  }
                  hitCreator = new HitCreator();
                  hitCreator.showHits = true;
                  audioGroup = _scene.getGroupById("audioGroup") as AudioGroup;
                  if(clip.name.substr(0,1) == "b")
                  {
                     velocity = Number(clip.name.substr(1,pos - 1));
                     moverHitData = new MoverHitData();
                     moverHitData.velocity = new Point(0,-velocity);
                     if(clip.totalFrames != 1)
                     {
                        moverHitData.animate = true;
                        moverHitData.timeline = TimelineUtils.convertClip(clip,_scene);
                     }
                     bouncyHit = hitCreator.createHit(clip,"bounce",moverHitData,_scene);
                     bouncyHit.add(new Id("bouncehit"));
                     hitCreator.addHitSoundsToEntity(bouncyHit,audioGroup.audioData,_scene.shellApi);
                  }
                  else if(clip.name.substr(0,7) == "animate")
                  {
                     if(clip.totalFrames > 1)
                     {
                        TimelineUtils.convertClip(clip,_scene);
                     }
                  }
                  else if(clip.name.substr(0,3) == "obs")
                  {
                     platformHit = hitCreator.createHit(clip,"platformTop",null,_scene);
                     platformHit.add(new Id("platformhit"));
                     hitCreator.createHit(clip,"wall",null,_scene);
                     hitCreator.addHitSoundsToEntity(platformHit,audioGroup.audioData,_scene.shellApi);
                  }
                  else if(clip.name.substr(0,7) != "collect")
                  {
                     if(clip.name.substr(0,10) == "movingPlat")
                     {
                        movingHitData = new MovingHitData();
                        movingHitData.loop = true;
                        movingHitData.velocity = 200;
                        movingHitData.points = [new Point(360,420),new Point(360,180)];
                        hitCreator.createHit(clip,"movingPlatform",movingHitData,_scene);
                     }
                     else if(clip.name.substr(0,9) == "homingObs")
                     {
                        hazardHit = new Entity();
                        hazardHitData = new HazardHitData();
                        hazardHitData.knockBackVelocity = new Point(400,400);
                        hazardHitData.knockBackCoolDown = 0.75;
                        hazardHitData.velocityByHitAngle = true;
                        hazardHit = hitCreator.createHit(clip,"hazard",hazardHitData,_scene);
                        hazardHit.add(new Id("homingObs_" + _numEmitters));
                        hitCreator.addHitSoundsToEntity(hazardHit,audioGroup.audioData,_scene.shellApi);
                        _hazardEmitter = hazardHit;
                        clip.gotoAndStop(1);
                        _Emitters.push(clip);
                        if(clip.totalFrames > 1)
                        {
                           TimelineUtils.convertClip(clip,this,hazardHit);
                           _EmitterEntities.push(hazardHit);
                           _animatedEmitters = true;
                        }
                        _numEmitters++;
                     }
                     else if(clip.name.substr(0,7) == "endZone")
                     {
                        endentity = _scene.getEntityById(clip.name);
                        endzone = endentity.get(Zone);
                        endzone.pointHit = true;
                        endzone.inside.add(triggerEnd);
                     }
                     else if(clip.name.substr(0,9) == "throwZone")
                     {
                        entity = _scene.getEntityById(clip.name);
                        zone = entity.get(Zone);
                        zone.pointHit = true;
                        zone.inside.add(triggerThrow2);
                     }
                     else if(clip.name.substr(0,12) == "homingHazard")
                     {
                        thrownEnt = new Entity();
                        hazardHitData2 = new HazardHitData();
                        hazardHitData2.knockBackVelocity = new Point(800,800);
                        hazardHitData2.knockBackCoolDown = 0.75;
                        hazardHitData2.velocityByHitAngle = true;
                        thrownEnt = hitCreator.createHit(clip,"hazard",hazardHitData2,_scene);
                        thrownEnt.add(new Motion());
                        thrownEnt.get(Display).visible = false;
                        thrownEnt.get(Spatial).x = -5;
                        _thrownObjects.push(thrownEnt);
                        _numThrownObjects++;
                     }
                     else if(clip.name.substr(0,3) == "hud")
                     {
                        _hasHUD = true;
                        _HUD = clip;
                        _HUD.addEventListener("enterFrame",updateHUD);
                     }
                     else if(clip.name.substr(0,10) == "endMessage")
                     {
                        _hasEndMessage = true;
                        _endMessage = clip;
                        _endMessage.visible = false;
                        _endMessage.addEventListener("enterFrame",updateEndMessage);
                     }
                  }
               }
            }
            i--;
         }
      }
      
      private function updateHUD(e:Event) : void
      {
         if(_scene.shellApi.camera)
         {
            _HUD.y = -_scene.shellApi.camera.y - 320;
            _HUD.x = -_scene.shellApi.camera.x - 317;
         }
      }
      
      private function updateEndMessage(e:Event) : void
      {
         if(_scene.shellApi.camera)
         {
            _endMessage.y = -_scene.shellApi.camera.y - 220;
            _endMessage.x = -_scene.shellApi.camera.x - 300;
         }
      }
      
      private function triggerEnd(zoneId:String, characterId:String) : void
      {
         if(_endMessage.visible && _loadWin == true)
         {
            triggerWin();
            _loadWin = false;
         }
      }
      
      private function triggerThrow2(zoneId:String, characterId:String) : void
      {
         var hitCreator:HitCreator = null;
         var hitContainer:MovieClip = null;
         var x:Number = NaN;
         var motion:Motion = null;
         var spatial:Spatial = null;
         var j:Number = NaN;
         var ent2:Entity = null;
         var spat2:Spatial = null;
         var id:Number = NaN;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var Radians:Number = NaN;
         var speed:Number = NaN;
         if(_canThrowObject)
         {
            hitCreator = new HitCreator();
            hitCreator.showHits = true;
            hitContainer = MovieClip(PlatformerGameScene(_scene).hitContainer);
            for(x = 0; x < _thrownObjects.length; )
            {
               motion = _thrownObjects[x].get(Motion);
               spatial = _thrownObjects[x].get(Spatial);
               if(_thrownObjects[x].get(Spatial).x > _scene.shellApi.player.get(Spatial).x + 500 || _thrownObjects[x].get(Spatial).x < _scene.shellApi.player.get(Spatial).x - 500 || _thrownObjects[x].get(Spatial).y > _scene.shellApi.player.get(Spatial).y + 260 || _thrownObjects[x].get(Spatial).y < _scene.shellApi.player.get(Spatial).y - 260)
               {
                  for(j = 0; j < _EmitterEntities.length; )
                  {
                     if(zoneId.substr(10,1) == _Emitters[j].name.substr(10,1))
                     {
                        ent2 = _scene.getEntityById(_Emitters[j].name);
                        spat2 = ent2.get(Spatial);
                        spatial.x = spat2.x;
                        spatial.y = spat2.y - 50;
                        if(_animatedEmitters)
                        {
                           id = Number(zoneId.substr(10,1));
                           _EmitterEntities[id - 1].get(Timeline).gotoAndPlay("start");
                        }
                     }
                     j++;
                  }
                  _thrownObjects[x].get(Display).visible = true;
                  dx = _thrownObjects[x].get(Spatial).x - _scene.shellApi.player.get(Spatial).x;
                  dy = _thrownObjects[x].get(Spatial).y - _scene.shellApi.player.get(Spatial).y;
                  Radians = Math.atan2(dy,dx);
                  speed = 500;
                  _thrownObjects[x].get(Motion).velocity.x = -Math.cos(Radians) * speed;
                  _thrownObjects[x].get(Motion).velocity.y = -Math.sin(Radians) * speed;
                  _thrownObjects[x].get(Spatial).rotation = 180 * Radians / 3.141592653589793 + 90;
                  _canThrowObject = false;
                  SceneUtil.addTimedEvent(_scene,new TimedEvent(_throwDelay,1,removeObj));
                  break;
               }
               x++;
            }
         }
      }
      
      private function removeObj() : void
      {
         _canThrowObject = true;
      }
      
      private function triggerWin() : void
      {
         var timedEvent:TimedEvent = null;
         if(_winPhrase != null)
         {
            if(_avatarSpeakDelay == 0)
            {
               playerSpeak();
            }
            else
            {
               SceneUtil.addTimedEvent(_scene,new TimedEvent(_avatarSpeakDelay,1,playerSpeak));
            }
         }
         if(_winNPCPhrase != null)
         {
            if(_NPCSpeakDelay == 0)
            {
               npcSpeak();
            }
            else
            {
               SceneUtil.addTimedEvent(_scene,new TimedEvent(_NPCSpeakDelay,1,npcSpeak));
            }
         }
         stopAllCharacters();
         removeHUD();
         stopTimer();
         removeEndMessage();
         if(_endPopup)
         {
            QuestGame(_scene).loadAnimPopup(_endPopup,QuestGame(_scene).loadWinPopup);
         }
         else
         {
            timedEvent = new TimedEvent(_winDelay,1,QuestGame(_scene).loadWinPopup);
            SceneUtil.addTimedEvent(_scene,timedEvent);
         }
      }
      
      private function npcSpeak() : void
      {
         _scene.getEntityById(_winNPC).get(Dialog).say(_winNPCPhrase);
      }
      
      private function playerSpeak() : void
      {
         _scene.shellApi.player.get(Dialog).say(_winPhrase);
      }
      
      private function triggerLose() : void
      {
         QuestGame(_scene).loadLosePopup();
         _triggeredLose = true;
      }
      
      private function stopAllCharacters() : void
      {
         CharUtils.lockControls(_scene.shellApi.player);
      }
      
      public function triggerEndMessage() : void
      {
         _endMessage.visible = true;
      }
      
      public function hasEndMessage() : Boolean
      {
         return _hasEndMessage;
      }
   }
}

