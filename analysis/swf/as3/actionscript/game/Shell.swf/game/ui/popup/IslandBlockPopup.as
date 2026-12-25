package game.ui.popup
{
   import ash.core.Entity;
   import engine.ShellApi;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import game.creators.ui.ButtonCreator;
   import game.data.display.AssetData;
   import game.data.dlc.DLCContentData;
   import game.data.text.TextData;
   import game.data.text.TextStyleData;
   import game.data.ui.ButtonData;
   import game.data.ui.TransitionData;
   import game.ui.elements.PoptropicaYouTubePlayer;
   import game.ui.hud.HudPopBrowser;
   import game.util.DataUtils;
   import game.util.PlatformUtils;
   import game.util.TextUtils;
   
   public class IslandBlockPopup extends Popup
   {
      
      protected var _queryString:String = "";
      
      private const ASSET_PATH:String = "ui/popups/island_blocker.swf";
      
      private const DATA_FILE:String = "blocker.xml";
      
      private const TITLE:String = "title";
      
      private const DESCRIPTION:String = "description";
      
      private const PUBLIC_ACCESS:String = "public_access";
      
      private const BTN_BUY:String = "buy";
      
      private const BTN_MEMBER:String = "membership";
      
      private var _content:MovieClip;
      
      private var _videoId:String;
      
      private var _videoRect:Rectangle = new Rectangle(-196,-66.5,400,225);
      
      private var _youTubePlayer:PoptropicaYouTubePlayer;
      
      private var _currentElement:int = 0;
      
      private var _assetsData:Vector.<AssetData> = new Vector.<AssetData>();
      
      private var _buttonData:Vector.<ButtonData> = new Vector.<ButtonData>();
      
      private var _textData:Vector.<TextData> = new Vector.<TextData>();
      
      public function IslandBlockPopup(groupPrefix:String, container:DisplayObjectContainer = null)
      {
         super(container);
         super.groupPrefix = groupPrefix;
         this.pauseParent = true;
         this.darkenBackground = true;
      }
      
      public static function checkIslandBlock(shellApi:ShellApi) : Boolean
      {
         var dlcContent:DLCContentData = null;
         if(PlatformUtils.isMobileOS)
         {
            dlcContent = shellApi.dlcManager.getDLCContentData(shellApi.island);
            if(dlcContent != null && !dlcContent.purchased)
            {
               return true;
            }
         }
         else if(PlatformUtils.inBrowser)
         {
            if(shellApi.islandEvents.earlyAccess && !shellApi.currentProfile.isMember)
            {
               return true;
            }
         }
         return false;
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.shellApi.track("Demo","DemoBlock","Impressions",shellApi.island);
         transitionIn = new TransitionData();
         transitionIn.duration = 0.5;
         transitionIn.startPos = new Point(super.shellApi.viewportWidth / 2,-super.shellApi.viewportHeight / 2);
         transitionIn.endPos = new Point(super.shellApi.viewportWidth / 2,super.shellApi.viewportHeight / 2);
         transitionOut = transitionIn.duplicateSwitch();
         super.init(container);
         this.load();
      }
      
      override public function load() : void
      {
         var assets:Array = [];
         assets.push("ui/popups/island_blocker.swf");
         assets.push(super.groupPrefix + "blocker.xml");
         super.loadFiles(assets,true,true,this.loaded);
      }
      
      override public function loaded() : void
      {
         super.screen = super.getAsset("ui/popups/island_blocker.swf",true,true,true) as MovieClip;
         _content = MovieClip(super.screen)["content"];
         preparePopup();
         super.screen.x = super.shellApi.viewportWidth / 2;
         super.screen.y = super.shellApi.viewportHeight / 2;
         super.loadCloseButton("",this.shellApi.viewportWidth / 2 + 50,-this.shellApi.viewportHeight / 2 + 50);
         var blockerXML:XML = super.getData("blocker.xml",true);
         setupContent(blockerXML);
      }
      
      private function assetLoadingComplete() : void
      {
         var btnClip:MovieClip = null;
         var entity:Entity = null;
         if(PlatformUtils.isMobileOS)
         {
            _content.removeChild(_content.membership_btn);
            btnClip = _content.buy_btn;
            ButtonCreator.createButtonEntity(btnClip,this,onPurchaseBtn);
            setButtonText(btnClip.text_mc.tf,"buy");
         }
         else
         {
            _content.removeChild(_content.buy_btn);
            btnClip = _content.membership_btn;
            entity = ButtonCreator.createButtonEntity(btnClip,this,onMembershipBtn);
            setButtonText(btnClip.tf,"membership");
            if(PlatformUtils.inBrowser)
            {
               setupVideo();
            }
         }
         super.groupReady();
      }
      
      private function setupVideo() : void
      {
         _youTubePlayer = new PoptropicaYouTubePlayer();
         screen.addChild(_youTubePlayer);
         _youTubePlayer.size = _videoRect;
         _youTubePlayer.videoID = _videoId;
         _youTubePlayer.playerReady.addOnce(onYouTubeReady);
      }
      
      private function onYouTubeReady() : void
      {
         trace("IslandBlockPopup :: yutoob",_youTubePlayer.percentLoaded,"percent loaded");
      }
      
      private function onMembershipBtn(entity:Entity) : void
      {
         if(_youTubePlayer)
         {
            _youTubePlayer.pausePlayer(true);
         }
         super.shellApi.track("Demo","DemoBlock","Clicks",shellApi.island);
         HudPopBrowser.buyMembership(_queryString);
      }
      
      private function onPurchaseBtn(entity:Entity) : void
      {
      }
      
      override protected function handleCloseClicked(... args) : void
      {
         super.shellApi.loadScene(super.shellApi.sceneManager.gameData.mapClass);
      }
      
      private function setupContent(xml:XML) : void
      {
         var u:uint = 0;
         var xAssets:XMLList = null;
         var xButtons:XMLList = null;
         var xTexts:XMLList = null;
         this._videoId = DataUtils.getString(xml.videoId);
         this._queryString = DataUtils.useString(xml.queryString,"");
         if(xml.hasOwnProperty("assets"))
         {
            xAssets = xml.assets.asset;
            if(xAssets)
            {
               for(u = 0; u < xAssets.length(); )
               {
                  _assetsData.push(new AssetData(xAssets[u]));
                  u++;
               }
            }
         }
         if(xml.hasOwnProperty("buttons"))
         {
            xButtons = xml.buttons.btn;
            if(xButtons)
            {
               for(u = 0; u < xButtons.length(); )
               {
                  _buttonData.push(new ButtonData(xButtons[u]));
                  u++;
               }
            }
         }
         if(xml.hasOwnProperty("textfields"))
         {
            xTexts = XMLList(xml.textfields.text);
            if(xTexts)
            {
               for(u = 0; u < xTexts.length(); )
               {
                  _textData.push(new TextData(xTexts[u]));
                  u++;
               }
            }
         }
         loadAssets();
      }
      
      private function loadAssets() : void
      {
         var assetData:AssetData = null;
         var path:String = null;
         if(_currentElement < _assetsData.length)
         {
            assetData = _assetsData[_currentElement];
            path = assetData.assetPath;
            if(DataUtils.validString(path))
            {
               super.shellApi.loadFile(shellApi.assetPrefix + path,assetLoaded,assetData);
            }
         }
         else
         {
            createText();
         }
      }
      
      private function assetLoaded(displayObject:DisplayObjectContainer, assetData:AssetData) : void
      {
         if(assetData.effectData)
         {
            if(assetData.effectData.filters.length > 0)
            {
               displayObject.filters = assetData.effectData.filters;
            }
         }
         _content.imageContainer.addChild(displayObject);
         _currentElement++;
         loadAssets();
      }
      
      public function createText() : void
      {
         var textData:TextData = null;
         var tf:TextField = null;
         var textFormat:* = null;
         var styleFamily:String = null;
         var styleId:String = null;
         var styleData:TextStyleData = null;
         var i:int = 0;
         for(i = 0; i < _textData.length; )
         {
            textData = _textData[i];
            tf = new TextField();
            tf.embedFonts = true;
            tf.wordWrap = true;
            tf.antiAliasType = "normal";
            tf.text = textData.value;
            tf.mouseEnabled = false;
            if(textData.effectData != null)
            {
               tf.filters = textData.effectData.filters;
            }
            tf.height = !isNaN(textData.height) ? textData.height : super.screen.height;
            tf.width = !isNaN(textData.width) ? textData.width : super.screen.width * 0.9;
            _content.base.text_container.addChild(tf);
            tf.x = !isNaN(textData.xPos) ? textData.xPos : (super.screen.width - tf.width) * 0.5;
            if(!isNaN(textData.yPos))
            {
               tf.y = textData.yPos;
            }
            else
            {
               switch(textData.id)
               {
                  case "title":
                     tf.y = 3;
                     break;
                  case "description":
                     tf.y = 55;
                     break;
                  case "public_access":
                     tf.y = 408;
               }
            }
            styleFamily = DataUtils.validString(textData.styleFamily) ? textData.styleId : "popup";
            styleId = DataUtils.validString(textData.styleId) ? textData.styleId : textData.id;
            styleData = super.shellApi.textManager.getStyleData(styleFamily,styleId);
            if(styleData != null)
            {
               TextUtils.applyStyle(styleData,tf);
            }
            i++;
         }
         assetLoadingComplete();
      }
      
      private function setButtonText(tf:TextField, id:String) : void
      {
         var buttonData:ButtonData = null;
         var styleData:TextStyleData = null;
         var i:int = 0;
         for(i = 0; i < _buttonData.length; )
         {
            buttonData = _buttonData[i];
            if(buttonData.id == "buy")
            {
               styleData = super.shellApi.textManager.getStyleData("popup",buttonData.styleId);
               if(styleData != null)
               {
                  TextUtils.applyStyle(styleData,tf);
               }
            }
            i++;
         }
      }
   }
}

