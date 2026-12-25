package game.scenes.custom
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Interaction;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.systems.AudioSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   import game.components.ui.CardItem;
   import game.creators.ui.ToolTipCreator;
   import game.data.ads.CampaignData;
   import game.managers.ads.AdManager;
   import game.scene.template.ui.CardGroup;
   import game.scenes.custom.twitchcomponents.TwitchDragItem;
   import game.scenes.custom.twitchsystems.TwitchDragSystem;
   import game.ui.card.CardView;
   import game.ui.popup.Popup;
   import game.util.AudioUtils;
   import game.util.TextUtils;
   import game.util.TimelineUtils;
   import game.utils.AdUtils;
   
   public class TwitchGamePower extends Popup
   {
      
      public var loadedCloseButton:Boolean = false;
      
      private var text:TextField;
      
      private var _scaleLimit:Number;
      
      private var _scaleRateMin:Number;
      
      private var _scaleRateMax:Number;
      
      private var _fastScaleRate:Number;
      
      private var _decayRate:Number;
      
      private var _soundEffect:String;
      
      private var _winSound:String;
      
      private var _loseSound:String;
      
      private var _bgMusic:String;
      
      private var _audioSystem:AudioSystem;
      
      private var _fontName:String;
      
      private var _fontGameColor:String;
      
      private var _fontEndColor:String;
      
      private var _fontSize:Number;
      
      private var _fontX:Number;
      
      private var _fontY:Number;
      
      private var _text:TextField;
      
      private var _textFormat:TextFormat;
      
      private var _replayButton:Entity;
      
      private var _closeButton:Entity;
      
      private var _startButton:Entity;
      
      private var _yMin:Number;
      
      private var _yMax:Number;
      
      private var _bounce:Boolean;
      
      private var _timer:Timer;
      
      private var _allowClick:Boolean = true;
      
      private var _campaignName:String;
      
      private var _clickURL:String;
      
      private var _clickURLButton:Entity;
      
      private var _isReplay:Boolean;
      
      private var _timeout:Number;
      
      private var _STATE:String = "Started";
      
      private var _cardView1:CardView;
      
      private var _cardView2:CardView;
      
      private var _cardGroup:CardGroup;
      
      public function TwitchGamePower()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.darkenBackground = true;
         super.groupPrefix = "limited/";
         super.init(container);
         load();
      }
      
      override public function load() : void
      {
         _isReplay = false;
         var path:String = super.shellApi.dataPrefix + "limited" + "/" + super.data.param1;
         super.shellApi.loadFile(path,gameXMLLoaded);
         super.shellApi.fileLoadComplete.addOnce(loaded);
         super.loadFiles(new Array(super.data.swfPath));
         trace(super.data.swfPath);
      }
      
      private function gameXMLLoaded(gameXML:XML) : void
      {
         if(gameXML != null)
         {
            if(gameXML.scaleRateMin)
            {
               _scaleRateMin = gameXML.scaleRateMin;
            }
            else
            {
               _scaleRateMin = 0.005;
            }
            if(gameXML.scaleRateMax)
            {
               _scaleRateMax = gameXML.scaleRateMax;
            }
            else
            {
               _scaleRateMax = 0.005;
            }
            if(gameXML.fastScaleRate)
            {
               _fastScaleRate = gameXML.fastScaleRate;
            }
            else
            {
               _fastScaleRate = 0.005;
            }
            if(gameXML.decayRate)
            {
               _decayRate = gameXML.decayRate;
            }
            else
            {
               _decayRate = 0.05;
            }
            if(gameXML.scaleLimit)
            {
               _scaleLimit = gameXML.scaleLimit;
            }
            else
            {
               _scaleLimit = 5;
            }
            if(gameXML.campaign)
            {
               _campaignName = gameXML.campaign;
            }
            else
            {
               _campaignName = null;
            }
            if(gameXML.clickURL)
            {
               _clickURL = gameXML.clickURL;
            }
            else
            {
               _clickURL = null;
            }
            if(gameXML.soundEffect)
            {
               _soundEffect = gameXML.soundEffect;
            }
            else
            {
               _soundEffect = null;
            }
            if(gameXML.winSound)
            {
               _winSound = gameXML.winSound;
            }
            else
            {
               _winSound = null;
            }
            if(gameXML.loseSound)
            {
               _loseSound = gameXML.loseSound;
            }
            else
            {
               _loseSound = null;
            }
            if(gameXML.bgMusic)
            {
               _bgMusic = gameXML.bgMusic;
            }
            else
            {
               _bgMusic = null;
            }
            if(gameXML.fontName)
            {
               _fontName = gameXML.fontName;
            }
            if(gameXML.fontGameColor)
            {
               _fontGameColor = gameXML.fontGameColor;
            }
            if(gameXML.fontEndColor)
            {
               _fontEndColor = gameXML.fontEndColor;
            }
            if(gameXML.fontSize)
            {
               _fontSize = gameXML.fontSize;
            }
            if(gameXML.ymin)
            {
               _yMin = gameXML.ymin;
            }
            else
            {
               _yMin = 0;
            }
            if(gameXML.ymax)
            {
               _yMax = gameXML.ymax;
            }
            else
            {
               _yMax = 0;
            }
            if(gameXML.timeout)
            {
               _timeout = gameXML.timeout;
            }
            else
            {
               _timeout = 0;
            }
            if(gameXML.bounce)
            {
               if(gameXML.bounce == "true")
               {
                  _bounce = true;
               }
               else
               {
                  _bounce = false;
               }
            }
            else
            {
               _bounce = false;
            }
            _textFormat = new TextFormat(_fontName,_fontSize,_fontGameColor,false,false,false,null,null,"left",null,0,null,0);
            trace("===================== GAMEXMLLOADED =============");
         }
         else
         {
            trace("===================== GAMEXMLERROR =============");
         }
      }
      
      public function loadClose(score:Number, win:Boolean, replay:Boolean) : void
      {
         var campaignData:CampaignData = null;
         _isReplay = replay;
         _allowClick = false;
         _timer = new Timer(1000,1);
         _timer.addEventListener("timerComplete",allowClick);
         _timer.start();
         if(_bgMusic != null)
         {
            AudioUtils.stop(this.groupEntity.group);
         }
         text = new TextField();
         if(win)
         {
            _STATE = "Win";
            text.x = super.screen.content.gameWinScreen.scoretext.x;
            text.y = super.screen.content.gameWinScreen.scoretext.y;
            _textFormat.color = _fontEndColor;
            setupButton(super.screen.content.gameWinScreen["clickURL"],visitSponsorSite,"win","clickurl");
            setupButton(super.screen.content.gameWinScreen["closeButton"],onCloseClicked,"win","close");
            setupButton(super.screen.content.gameWinScreen["replayButton"],onReplayClicked,"win","replay");
            if(_winSound != null)
            {
               AudioUtils.play(this.groupEntity.group,"effects/" + _winSound,1.5,false);
            }
            if(super.screen.content.gameWinScreen)
            {
               super.screen.content.gameWinScreen.visible = true;
            }
            _cardGroup = super.getGroupById("cardGroup") as CardGroup;
            if(!_cardGroup)
            {
               _cardGroup = super.addChildGroup(new shellApi.itemManager.cardGroupClass()) as CardGroup;
            }
            campaignData = AdManager(this.shellApi.adManager).getActiveCampaign(_campaignName);
            if(campaignData == null)
            {
               trace("Can\'t find data among active campaigns for campaign " + _campaignName);
            }
            else
            {
               trace("AdWinPopup: Getting campaign data for " + _campaignName);
               switch(super.shellApi.profileManager.active.gender)
               {
                  case "male":
                  case null:
                     loadCards(campaignData.boycards);
                     break;
                  case "female":
                     loadCards(campaignData.girlcards);
               }
            }
         }
         else
         {
            _STATE = "Lose";
            text.x = super.screen.content.gameOverScreen.scoretext.x;
            text.y = super.screen.content.gameOverScreen.scoretext.y;
            setupButton(super.screen.content.gameOverScreen["clickURL"],visitSponsorSite,"lose","clickurl");
            if(super.screen.content.gameOverScreen)
            {
               super.screen.content.gameOverScreen.visible = true;
            }
            if(_loseSound != null)
            {
               AudioUtils.play(this.groupEntity.group,"effects/" + _loseSound,1.5,false);
            }
            setupButton(super.screen.content.gameOverScreen["closeButton"],onCloseClicked,"lose","close");
            setupButton(super.screen.content.gameOverScreen["replayButton"],onReplayClicked,"lose","replay");
         }
         text.embedFonts = true;
         text.selectable = false;
         AdManager(this.shellApi.adManager).track(_campaignName,_STATE);
         text.defaultTextFormat = _textFormat;
         text.text = score.toString();
         text.width = 500;
         text = TextUtils.refreshText(text,_fontName);
         super.screen.content.addChild(text);
         loadedCloseButton = true;
      }
      
      private function allowClick(e:Event) : void
      {
         _allowClick = true;
         _timer.removeEventListener("timerComplete",allowClick);
      }
      
      private function loadCards(cardData:Vector.<String>) : void
      {
         var i:int = 0;
         var vClip:MovieClip = null;
         var cardNum:String = null;
         var cardID:String = null;
         var spatial:Spatial = null;
         var containerClip:MovieClip = null;
         for(i = 1; i != 3; )
         {
            vClip = super.screen.content.gameWinScreen["card" + i];
            if(vClip != null)
            {
               vClip.visible = false;
               if(cardData != null)
               {
                  if(cardData.length >= i)
                  {
                     cardNum = cardData[i - 1];
                     super.shellApi.getItem(cardNum,"custom",false);
                     cardID = "item" + cardNum;
                     if(i == 1)
                     {
                        containerClip = super.screen.content.gameWinScreen["card1"];
                        _cardView1 = _cardGroup.createCardViewByItem(this,super.screen,cardID,"custom",null,onCardLoaded1);
                        spatial = _cardView1.cardEntity.get(Spatial);
                        spatial.x = containerClip.x;
                        spatial.y = containerClip.y;
                        spatial.scaleX = spatial.scaleY = containerClip.scaleX;
                        spatial.rotation = containerClip.rotation;
                     }
                     else if(i == 2)
                     {
                        containerClip = super.screen.content.gameWinScreen["card2"];
                        _cardView2 = _cardGroup.createCardViewByItem(this,super.screen,cardID,"custom",null,onCardLoaded2);
                        spatial = _cardView2.cardEntity.get(Spatial);
                        spatial.x = containerClip.x;
                        spatial.y = containerClip.y;
                        spatial.scaleX = spatial.scaleY = containerClip.scaleX;
                        spatial.rotation = containerClip.rotation;
                     }
                  }
               }
            }
            i++;
         }
      }
      
      private function onCardLoaded1(cardItem:CardItem = null) : void
      {
         _cardView1.bitmapCardAll(2);
         _cardView1.hide(false);
      }
      
      private function onCardLoaded2(cardItem:CardItem = null) : void
      {
         _cardView2.bitmapCardAll(2);
         _cardView2.hide(false);
      }
      
      private function removeText() : void
      {
         super.container.removeChild(text);
      }
      
      private function onStartClicked(entity:Entity) : void
      {
         if(!_isReplay && super.screen.content.gameWinScreen.visible == false && super.screen.content.gameOverScreen.visible == false)
         {
            AdManager(this.shellApi.adManager).track(_campaignName,"Start");
         }
         super.screen.content.gameStartScreen.visible = false;
         this.removeEntity(_clickURLButton);
         this.removeEntity(_closeButton);
         this.removeEntity(_startButton);
         loadGame();
      }
      
      private function onReplayClicked(entity:Entity) : void
      {
         if(_allowClick)
         {
            AdManager(this.shellApi.adManager).track(_campaignName,"Replay");
            this.removeEntity(_replayButton);
            this.removeEntity(_closeButton);
            this.removeEntity(_clickURLButton);
            super.shellApi.loadFile("assets/limited/" + super.data.swfPath,loadGame);
            _textFormat.color = _fontGameColor;
            if(_cardView1 != null)
            {
               _cardView1.removeEntity(_cardView1.cardEntity);
            }
            if(_cardView2 != null)
            {
               _cardView2.removeEntity(_cardView2.cardEntity);
            }
            super.screen.content.removeChild(text);
         }
      }
      
      private function onCloseClicked(entity:Entity) : void
      {
         if(_allowClick)
         {
            if(!_isReplay && super.screen.content.gameWinScreen.visible == false && super.screen.content.gameOverScreen.visible == false)
            {
               AdManager(this.shellApi.adManager).track(_campaignName,"Quit");
            }
            if(!super.screen.content.gameStartScreen.visible && _bgMusic != null)
            {
               _audioSystem.unMuteSounds();
            }
            super.remove();
         }
      }
      
      private function loadGame(swf:MovieClip = null) : void
      {
         var hitContainer:MovieClip = null;
         var i:int = 0;
         var child:DisplayObjectContainer = null;
         var clip:MovieClip = null;
         var pos:int = 0;
         var id:String = null;
         var xpos:int = 0;
         var dragItem:TwitchDragItem = null;
         if(this.getSystem(TwitchDragSystem) == null)
         {
            this.addSystem(new TwitchDragSystem(_scaleLimit,_scaleRateMin,_scaleRateMax,_decayRate,_yMin,_yMax,_bounce,_timeout,_textFormat,_soundEffect,this),2);
            hitContainer = super.screen.content;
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
                     if(clip.name.substr(0,12) == "scaledObject")
                     {
                        dragItem = new TwitchDragItem(this,clip);
                        InteractionCreator.addToEntity(dragItem.entity,["down","up","releaseOutside"]);
                        if(clip.totalFrames != 1)
                        {
                           TimelineUtils.convertClip(clip,this);
                        }
                        dragItem.draggable.bounds = new Rectangle(super.screen.content.bounds.x,super.screen.content.bounds.y,super.screen.content.bounds.width,super.screen.content.bounds.height);
                        dragItem.draggable.shouldShow = false;
                        dragItem.draggable.scaleRate = randomMinMax(_scaleRateMin,_scaleRateMax);
                        if(clip.name.substr(12,4) == "Fast")
                        {
                           dragItem.draggable.scaleRate = _fastScaleRate;
                           dragItem.draggable.speedy = true;
                        }
                        if(clip.name.substr(12,4) == "Jump")
                        {
                           dragItem.draggable.jumper = true;
                        }
                     }
                  }
               }
               i--;
            }
            playMusic();
            trace("===================== GAMELOADED =============");
         }
         else
         {
            this.removeSystemByClass(TwitchDragSystem);
            this.addSystem(new TwitchDragSystem(_scaleLimit,_scaleRateMin,_scaleRateMax,_decayRate,_yMin,_yMax,_bounce,_timeout,_textFormat,_soundEffect,this,true),2);
            playMusic();
         }
      }
      
      private function playMusic() : void
      {
         if(_audioSystem == null)
         {
            _audioSystem = AudioSystem(this.groupEntity.group.getSystem(AudioSystem));
         }
         if(_bgMusic != null)
         {
            _audioSystem.setVolume(0.01,"music");
            _audioSystem.setVolume(0,"ambient");
            AudioUtils.play(this.groupEntity.group,"music/" + _bgMusic,15,false);
         }
      }
      
      override public function loaded() : void
      {
         var i:int = 0;
         var child:DisplayObjectContainer = null;
         var clip:MovieClip = null;
         var pos:int = 0;
         var id:String = null;
         var xpos:int = 0;
         trace("===================== LOADSTART =============");
         super.screen = super.getAsset(super.data.swfPath,true) as MovieClip;
         if(super.screen.content.gameOverScreen)
         {
            super.screen.content.gameOverScreen.visible = false;
         }
         if(super.screen.content.gameWinScreen)
         {
            super.screen.content.gameWinScreen.visible = false;
         }
         if(super.screen.content.gameStartScreen)
         {
            setupButton(super.screen.content.gameStartScreen["startButton"],onStartClicked,"start","start");
            setupButton(super.screen.content.gameStartScreen["closeButton"],onCloseClicked,"start","close");
            setupButton(super.screen.content.gameStartScreen["clickURL"],visitSponsorSite,"start","clickurl");
         }
         if(super.screen.content.popEffect)
         {
            super.screen.content.popEffect.visible = false;
         }
         centerPopupToDeviceContent();
         super.screen.content.x = super.shellApi.camera.center.x;
         super.screen.content.y = super.shellApi.camera.center.y;
         var hitContainer:MovieClip = super.screen.content;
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
               }
            }
            i--;
         }
         super.loaded();
         trace("===================== LOADED =============");
      }
      
      private function randomMinMax(min:Number, max:Number) : Number
      {
         return min + (max - min) * Math.random();
      }
      
      private function setupButton(button:MovieClip, action:Function, screen:String, type:String) : void
      {
         var buttonEntity:Entity = null;
         var interaction:Interaction = null;
         if(button == null)
         {
            trace("null button");
         }
         else
         {
            button.alpha = 0;
            buttonEntity = new Entity();
            buttonEntity.add(new Spatial(button.x,button.y));
            buttonEntity.add(new Display(button));
            buttonEntity.get(Display).alpha = 0;
            if(screen == "start")
            {
               if(button.parent != super.screen.content.gameStartScreen)
               {
                  super.screen.content.gameStartScreen.addChild(button);
               }
            }
            if(screen == "lose")
            {
               if(button.parent != super.screen.content.gameOverScreen)
               {
                  super.screen.content.gameOverScreen.addChild(button);
               }
            }
            if(screen == "win")
            {
               if(button.parent != super.screen.content.gameWinScreen)
               {
                  super.screen.content.gameWinScreen.addChild(button);
               }
            }
            if(type == "clickurl")
            {
               _clickURLButton = buttonEntity;
            }
            if(type == "replay")
            {
               _replayButton = buttonEntity;
            }
            if(type == "close")
            {
               _closeButton = buttonEntity;
            }
            if(type == "start")
            {
               _startButton = buttonEntity;
            }
            super.addEntity(buttonEntity);
            ToolTipCreator.addToEntity(buttonEntity);
            interaction = InteractionCreator.addToEntity(buttonEntity,["click"],button);
            interaction.click.add(action);
         }
      }
      
      private function visitSponsorSite(button:Entity) : void
      {
         if(_allowClick && _clickURL)
         {
            AdManager.visitSponsorSite(super.shellApi,_campaignName,triggerSponsorSite);
         }
      }
      
      private function triggerSponsorSite() : void
      {
         AdManager(this.shellApi.adManager).track(_campaignName,"ClickToSponsor",_STATE,"TwitchGame");
         AdUtils.openSponsorURL(super.shellApi,_clickURL);
      }
      
      public function centerPopupToDeviceContent() : void
      {
         var scale:Number = NaN;
         var targetProportions:Number = super.shellApi.viewportWidth / super.shellApi.viewportHeight;
         var destProportions:Number = 1.5;
         if(destProportions >= targetProportions)
         {
            scale = super.shellApi.viewportWidth / 960;
         }
         else
         {
            scale = super.shellApi.viewportHeight / 640;
         }
         super.screen.content.scaleX = super.screen.content.scaleY = scale;
      }
   }
}

