class CreatorClipLoader extends TemplateLoader
{
   var _bgImageContainer;
   var _bgImageLocation;
   var _bgImageLocationExists;
   var _detailedText;
   var _detailedTextExists;
   var _displayContainer;
   var _externalLink;
   var _externalLinkExists;
   var _fgImageContainer;
   var _fgImageLocation;
   var _fgImageLocationExists;
   var _fillInTheBlankAnswers;
   var _fillInTheBlankAnswersExists;
   var _imageContainer;
   var _imageContainer2;
   var _imageLocation;
   var _imageLocation2;
   var _imageLocation2Exists;
   var _imageLocationExists;
   var _imageSizeTarget;
   var _imageSizeTarget2;
   var _layoutType;
   var _layoutTypeExists;
   var _loadArrow;
   var _muteButton;
   var _parentContainer;
   var _popupLoader;
   var _popupText;
   var _popupTextExists;
   var _popup_mc;
   var _sound;
   var _soundMuted;
   var _spLoader;
   var _spLoaderListener;
   var _templatePath;
   var _templateType;
   var _templateUtils;
   var _titleText;
   var _titleTextExists;
   var _unparsedLayoutType;
   var _useVideo;
   var _useVideoSound;
   var _useVideoSoundExists;
   var _versusRound1;
   var _versusRound2;
   var _versusRound3;
   var _versusWinner;
   var _videoClipDuration;
   var _videoClipNS;
   var _videoIsPlaying;
   var _videoLocation;
   var _videoLocationExists;
   var _videoNC;
   static var _TEMPLATE_PATH = "templatePath";
   static var _TEMPLATE_TYPE = "type";
   static var _PROPERTY_TITLE = "title";
   static var _PROPERTY_LAYOUT_TYPE = "layoutType";
   static var _PROPERTY_BACKGROUND_IMAGE_LOCATION = "bgImageLocation";
   static var _PROPERTY_FOREGROUND_IMAGE_LOCATION = "fgImageLocation";
   static var _PROPERTY_IMAGE_LOCATION = "imageLocation";
   static var _PROPERTY_IMAGE_LOCATION2 = "imageLocation2";
   static var _PROPERTY_IMAGE_ROLLOVER = "imageRollOver";
   static var _PROPERTY_IMAGE_ROLLOVER2 = "imageRollOver2";
   static var _PROPERTY_DETAILED_TEXT = "detailedText";
   static var _PROPERTY_POPUP_TEXT = "popupText";
   static var _PROPERTY_EXTERNAL_LINK = "externalLink";
   static var _PROPERTY_EXTERNAL_LINK_WARNING_TEXT = "warningText";
   static var _EXTERNAL_LINK_TEXT = "Leave this site?";
   static var _PROPERTY_VERSES_TEXT_ROUND1 = "round1";
   static var _PROPERTY_VERSES_TEXT_ROUND2 = "round2";
   static var _PROPERTY_VERSES_TEXT_ROUND3 = "round3";
   static var _PROPERTY_VERSES_TEXT_WINNER = "winner";
   static var _PROPERTY_FILL_IN_THE_BLANK_ANSWERS = "answers";
   static var _IMAGE_ROLLOVER_TEXT = "Learn More";
   static var _POPUP_ASSET_PATH = "creatorClips//sharedAssets//popupWindow.swf";
   static var _AMOUNT_OF_LAYOUT_TYPES = 2;
   var _imageRollOver = _IMAGE_ROLLOVER_TEXT;
   var _imageRollOver2 = _IMAGE_ROLLOVER_TEXT;
   var _externalLinkText = _EXTERNAL_LINK_TEXT;
   var _totalLoadingImages = 0;
   static var _PROPERTY_VIDEO_LOCATION = "videoLocation";
   static var _PROPERTY_USE_VIDEO_SOUND = "useSound";
   static var _VIDEO_BUFFERING_LENGTH = 5;
   function CreatorClipLoader(parentContainer, xmlInfo, templateType, templateFile)
   {
      super();
      trace("CreatorClipLoader :: new( parentContainer : " + parentContainer + " templateType : " + templateType + " xmlInfo : " + xmlInfo + " )");
      this._parentContainer = parentContainer;
      this._templateType = templateType;
      this._templatePath = templateFile;
      this._titleText = "";
      this._unparsedLayoutType = "";
      this._bgImageLocation = "";
      this._imageLocation = "";
      this._detailedText = "";
      this._popupText = "";
      this._externalLink = "";
      if(this.isVideoBased())
      {
         this._useVideo = true;
      }
      else
      {
         this._useVideo = false;
      }
      if(this._templateType == XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_ULTIMATESHOWDOWN || this._templateType == XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_FILLINTHEBLANK || this._templateType == XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_RANDOMPHOTO || this._templateType == XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_CHECKTHISOUT)
      {
         this._detailedTextExists = true;
      }
      var _loc3_ = 0;
      var _loc5_;
      while(_loc3_ < xmlInfo.length)
      {
         switch(xmlInfo[_loc3_].attributes.name)
         {
            case _TEMPLATE_PATH:
               this._templatePath = xmlInfo[_loc3_].firstChild.toString();
               break;
            case _PROPERTY_TITLE:
               this._titleText = xmlInfo[_loc3_].firstChild.toString();
               this._titleTextExists = true;
               break;
            case _PROPERTY_LAYOUT_TYPE:
               this._unparsedLayoutType = xmlInfo[_loc3_].firstChild.toString();
               this._layoutType = parseInt(xmlInfo[_loc3_].firstChild.toString());
               this._layoutTypeExists = true;
               break;
            case _PROPERTY_BACKGROUND_IMAGE_LOCATION:
               this._bgImageLocation = xmlInfo[_loc3_].firstChild.toString();
               this._bgImageLocationExists = true;
               break;
            case _PROPERTY_FOREGROUND_IMAGE_LOCATION:
               this._fgImageLocation = xmlInfo[_loc3_].firstChild.toString();
               this._fgImageLocationExists = true;
               break;
            case _PROPERTY_IMAGE_LOCATION:
               this._imageLocation = xmlInfo[_loc3_].firstChild.toString();
               this._imageLocationExists = true;
               break;
            case _PROPERTY_IMAGE_LOCATION2:
               this._imageLocation2 = xmlInfo[_loc3_].firstChild.toString();
               this._imageLocation2Exists = true;
               break;
            case _PROPERTY_IMAGE_ROLLOVER:
               this._imageRollOver = StringFix.fixString(xmlInfo[_loc3_].firstChild.toString());
               break;
            case _PROPERTY_IMAGE_ROLLOVER2:
               this._imageRollOver2 = StringFix.fixString(xmlInfo[_loc3_].firstChild.toString());
               break;
            case _PROPERTY_DETAILED_TEXT:
               this._detailedText = StringFix.fixString(xmlInfo[_loc3_].firstChild.toString());
               this._detailedTextExists = true;
               break;
            case _PROPERTY_POPUP_TEXT:
               this._popupText = StringFix.fixString(xmlInfo[_loc3_].firstChild.toString());
               this._popupTextExists = true;
               break;
            case _PROPERTY_EXTERNAL_LINK:
               this._externalLink = StringFix.fixString(xmlInfo[_loc3_].firstChild.toString());
               this._externalLinkExists = true;
               break;
            case _PROPERTY_EXTERNAL_LINK:
               this._externalLinkText = StringFix.fixString(xmlInfo[_loc3_].firstChild.toString());
               break;
            case _PROPERTY_EXTERNAL_LINK_WARNING_TEXT:
               this._externalLinkText = StringFix.fixString(xmlInfo[_loc3_].firstChild.toString());
               break;
            case _PROPERTY_VERSES_TEXT_ROUND1:
               this._versusRound1 = StringFix.convertToArray(xmlInfo[_loc3_].firstChild.toString());
               break;
            case _PROPERTY_VERSES_TEXT_ROUND2:
               this._versusRound2 = StringFix.convertToArray(xmlInfo[_loc3_].firstChild.toString());
               break;
            case _PROPERTY_VERSES_TEXT_ROUND3:
               this._versusRound3 = StringFix.convertToArray(xmlInfo[_loc3_].firstChild.toString());
               break;
            case _PROPERTY_VERSES_TEXT_WINNER:
               this._versusWinner = StringFix.fixString(xmlInfo[_loc3_].firstChild.toString());
               break;
            case _PROPERTY_FILL_IN_THE_BLANK_ANSWERS:
               this._fillInTheBlankAnswersExists = true;
               this._fillInTheBlankAnswers = StringFix.convertToArray(xmlInfo[_loc3_].firstChild.toString());
               break;
            case _PROPERTY_VIDEO_LOCATION:
               this._videoLocation = xmlInfo[_loc3_].firstChild.toString();
               this._videoLocationExists = true;
               break;
            case _PROPERTY_USE_VIDEO_SOUND:
               _loc5_ = xmlInfo[_loc3_].firstChild.toString();
               this._useVideoSoundExists = true;
               if("yes" == _loc5_.toLowerCase())
               {
                  this._useVideoSound = true;
               }
               else if("no" == _loc5_.toLowerCase())
               {
                  this._useVideoSound = false;
               }
         }
         _loc3_ = _loc3_ + 1;
      }
      try
      {
         if(!this._titleTextExists)
         {
            throw new Error("titleText is not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"titleText\">");
         }
         if(undefined == this._titleText)
         {
            throw new Error("titleText exists in XML file, but has no value");
         }
         if(!this._layoutTypeExists)
         {
            throw new Error("layout type is not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"layoutType\">");
         }
         if(undefined == this._unparsedLayoutType)
         {
            throw new Error("layout type exists in XML file, but has no value");
         }
         if(isNaN(this._layoutType) || !this.stringIsNumber(this._unparsedLayoutType,this._layoutType))
         {
            if(_AMOUNT_OF_LAYOUT_TYPES > 1)
            {
               throw new Error("specified layout type (\"" + this._unparsedLayoutType + "\") is not an integer\n\nPlease use an integer from 1 to " + _AMOUNT_OF_LAYOUT_TYPES);
            }
            throw new Error("specified layout type (\"" + this._unparsedLayoutType + "\") is not an integer\n\nPlease use the integer 1");
         }
         if(this._layoutType < 1 || this._layoutType > _AMOUNT_OF_LAYOUT_TYPES)
         {
            if(_AMOUNT_OF_LAYOUT_TYPES > 1)
            {
               throw new Error(this._layoutType + " is not a valid layout type\n\nPlease use an integer from 1 to " + _AMOUNT_OF_LAYOUT_TYPES);
            }
            throw new Error(this._layoutType + " is not a valid layout type\n\nPlease use the integer 1");
         }
         if(!this._bgImageLocationExists)
         {
            throw new Error("bgImageLocation is not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"bgImageLocation\">");
         }
         if(undefined == this._bgImageLocation)
         {
            throw new Error("bgImageLocation exists in XML file, but has no value");
         }
         if(!this._imageLocationExists)
         {
            throw new Error("imageLocation is not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"imageLocation\">");
         }
         if(undefined == this._imageLocation)
         {
            throw new Error("imageLocation exists in XML file, but has no value");
         }
         if(!this._imageLocation2Exists)
         {
            throw new Error("imageLocation2 is not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"imageLocation2\">");
         }
         if(undefined == this._imageLocation2)
         {
            throw new Error("imageLocation2 exists in XML file, but has no value");
         }
         if(this._templateType != XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_CHECKTHISOUT && this._templateType != XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_FILLINTHEBLANK && !this._detailedTextExists)
         {
            throw new Error("detailedText is not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"detailedText\">");
         }
         if(this._templateType != XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_CHECKTHISOUT && undefined == this._detailedText)
         {
            throw new Error("detailedText exists in XML file, but has no value");
         }
         if(!this._popupTextExists)
         {
            throw new Error("popupText is not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"detailedText\">");
         }
         if(undefined == this._popupText)
         {
            throw new Error("popupText exists in XML file, but has no value");
         }
         if(this._templateType == XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_ULTIMATESHOWDOWN)
         {
            if(undefined == this._versusRound1)
            {
               throw new Error("versusRound1 is not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"round1\">");
            }
            if(undefined == this._versusRound2)
            {
               throw new Error("versusRound2 is not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"round2\">");
            }
            if(undefined == this._versusRound3)
            {
               throw new Error("versusRound3 is not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"round3\">");
            }
            if(undefined == this._versusWinner)
            {
               throw new Error("versusWinner is not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"winner\">");
            }
         }
         else if(this._templateType == XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_FILLINTHEBLANK)
         {
            if(!this._fillInTheBlankAnswersExists)
            {
               throw new Error("fill in the blank answers are not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"answers\">");
            }
            if(undefined == this._fillInTheBlankAnswers)
            {
               throw new Error("answers exists in XML file, but has no value");
            }
         }
         else if(this._templateType == XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_RANDOMPHOTO)
         {
            if(!this._fgImageLocationExists)
            {
               throw new Error("fgImageLocation not specified\n\nCheck for existence and spelling / syntax of\n<property name=\"fgImageLocation\">");
            }
            if(undefined == this._fgImageLocation)
            {
               throw new Error("fgImageLocation exists in XML file, but has no value");
            }
         }
         else if(this.isVideoBased())
         {
            if(!this._videoLocationExists)
            {
               throw new Error("What the heck? This Creator Clip has been accdientally clipped out. Try again later.");
            }
            if(undefined == this._videoLocation)
            {
               throw new Error("This Creator Clip has been accdientally clipped out (I can\'t find a video name). Try again later.");
            }
            if(!this._useVideoSoundExists)
            {
               throw new Error("Is this supposed to be on? Looks like this Creator Clip has been accdientally clipped out. Try again later.");
            }
            if(undefined == this._useVideoSound)
            {
               throw new Error("Looks like someone forgot to turn on the sound for this Creator Clip! Try again later.");
            }
         }
         this._spLoader = new MovieClipLoader();
         this._spLoaderListener = new Object();
         this._spLoaderListener.onLoadInit = Delegate.create(this,this.swfLoaded);
         this._spLoader.addListener(this._spLoaderListener);
         this._displayContainer = this._parentContainer.createEmptyMovieClip("displayContainerMC",this._parentContainer.getNextHighestDepth());
         this._displayContainer._alpha = 0;
         trace("CreatorClipLoader :: Loading template : " + this._templatePath);
         this._spLoader.loadClip(this._templatePath,this._displayContainer);
      }
      catch(error:Error)
      {
         ErrorOutput.displayError(this._parentContainer,"Error:  " + error.toString());
      }
   }
   function stringIsNumber(numberAsString, stringAsNumber)
   {
      if(stringAsNumber < 0)
      {
         return false;
      }
      var _loc2_ = 0;
      do
      {
         _loc2_ = _loc2_ + 1;
         stringAsNumber /= 10;
      }
      while(stringAsNumber >= 1);
      if(numberAsString.length == _loc2_)
      {
         return true;
      }
      return false;
   }
   function swfLoaded()
   {
      this._displayContainer.videoContainerMC._visible = false;
      this._displayContainer.loadingVideoMessageMC._visible = false;
      this._displayContainer.replayVideoButtonMC._visible = false;
      this._displayContainer.loadingVideoMessageMC.gotoAndStop(1);
      var _loc0_;
      switch(this._layoutType)
      {
         case 2:
            var _temp_3 = this._displayContainer.titleTF;
            var _temp_2 = this._displayContainer.detailedTextTF;
            var _temp_1 = this._displayContainer._Popup_mc.popupTextTF;
            this._displayContainer.externalLink._x = _loc0_ = 0;
            _temp_1._x = _loc0_;
            _temp_2._x = _loc0_;
            _temp_3._x = _loc0_;
            this._displayContainer.imageHolderMC._x = 0;
            this._displayContainer.imageHolder2MC._x = 0;
            break;
         case 1:
      }
      this._displayContainer.titleTF.text = this._titleText;
      var _loc6_;
      var _loc5_;
      var _loc3_;
      var _loc2_;
      var _loc4_;
      if(this.isVideoBased())
      {
         this._videoClipDuration = 0;
         this._videoNC = new NetConnection();
         this._videoNC.connect(null);
         this._videoClipNS = new NetStream(this._videoNC);
         this._videoClipNS.onMetaData = Delegate.create(this,this.videoFound);
         this._videoClipNS.onStatus = Delegate.create(this,this.videoEventListener);
         this._displayContainer.videoContainerMC.attachAudio(this._videoClipNS);
         this._sound = new Sound(this._displayContainer.videoContainerMC);
         if(this._useVideoSound)
         {
            this._sound.setVolume(100);
            this._soundMuted = false;
            this._muteButton.gotoAndStop("_unmuted");
         }
         else
         {
            this._sound.setVolume(0);
            this._soundMuted = true;
            this._muteButton.gotoAndStop("_muted");
         }
         this._displayContainer.fgImageHolderMC._visible = false;
         this._displayContainer.videoContainerMC.videoHolder._visible = false;
      }
      else
      {
         this._displayContainer.detailedTextTF.text = this._detailedText;
         this._displayContainer._Popup_mc.popupTextTF.text = this._popupText;
         if(this._templateType == XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_ULTIMATESHOWDOWN)
         {
            _loc6_ = 3;
            _loc3_ = 0;
            while(_loc3_ < _loc6_)
            {
               _loc5_ = this["_versusRound" + (_loc3_ + 1)];
               _loc2_ = 0;
               while(_loc2_ < _loc5_.length)
               {
                  this.setTextFieldTextToBottom(this._displayContainer["versusText" + _loc3_ + "_" + _loc2_ + "TF"],_loc5_[_loc2_]);
                  _loc2_ = _loc2_ + 1;
               }
               _loc3_ = _loc3_ + 1;
            }
            this._displayContainer.versusTextWinnerTF.text = this._versusWinner;
         }
         if(this._templateType == XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_FILLINTHEBLANK)
         {
            _loc4_ = 0;
            while(_loc4_ < this._fillInTheBlankAnswers.length)
            {
               this.setTextFieldTextToBottom(this._displayContainer["answer" + _loc4_ + "TF"].text,this._fillInTheBlankAnswers[_loc4_]);
               _loc4_ = _loc4_ + 1;
            }
         }
      }
      this._imageSizeTarget = this._displayContainer.imageSizeTarget;
      this._imageSizeTarget2 = this._displayContainer.imageSizeTarget2;
      this._bgImageContainer = this.loadImage(this._bgImageLocation,this._displayContainer.bgImageHolderMC);
      this._imageContainer = this.loadImage(this._imageLocation,this._displayContainer.imageHolderMC);
      this._imageContainer2 = this.loadImage(this._imageLocation2,this._displayContainer.imageHolder2MC);
      if(this._fgImageLocation)
      {
         this._fgImageContainer = this.loadImage(this._fgImageLocation,this._displayContainer.fgImageHolderMC);
      }
      this._templateUtils = new TemplateUtils(this._parentContainer);
      this._templateUtils.createFloatingLabel("Learn More","LabelClip",this._displayContainer);
      this._displayContainer.onEnterFrame = Delegate.create(this,this.enterFrameEvent);
      this.setupButton(this._displayContainer.imageSizeTarget,this._imageRollOver);
      this.setupButton(this._displayContainer.imageSizeTarget2,this._imageRollOver2);
   }
   function setupButton(clip, label)
   {
      clip.onRollOver = Delegate.create(this,this.buttonRollOver,clip,label);
      clip.onRollOut = Delegate.create(this,this.buttonRollOut,clip);
      clip.onRelease = Delegate.create(this,this.buttonRelease,clip);
   }
   function buttonRollOver(clip, label)
   {
      this._templateUtils.setFloatingLabel(label);
      this._templateUtils.fadeInFloatingLabel();
   }
   function buttonRollOut(clip)
   {
      this._templateUtils.fadeOutFloatingLabel();
   }
   function buttonRelease(clip)
   {
      trace("CreatorClipLoader :: Button Pressed : " + clip);
      switch(clip._name)
      {
         case "imageSizeTarget":
            this.openPopup(true);
            break;
         case "imageSizeTarget2":
            this.openPopup(false);
         default:
            return;
      }
   }
   function openPopup(oneButton)
   {
      var _loc2_ = new Object();
      this._popup_mc.removeMovieClip();
      this._popup_mc = this._displayContainer.createEmptyMovieClip("popup",this._displayContainer.getNextHighestDepth());
      if(oneButton)
      {
         _loc2_.onLoadInit = Delegate.create(this,this.setupOneButtonPopup);
      }
      else
      {
         _loc2_.onLoadInit = Delegate.create(this,this.setupPopup);
      }
      _loc2_.onLoadError = Delegate.create(this,this.popupLoadError);
      this._popupLoader = new MovieClipLoader();
      this._popupLoader.addListener(_loc2_);
      this._popupLoader.loadClip(_POPUP_ASSET_PATH,this._popup_mc);
   }
   function setupPopup(clip)
   {
      clip.bg_mc.onRelease = null;
      clip.bg_mc.useHandCursor = false;
      this.setTextFieldTextToBottom(clip.popupTF,this._externalLinkText);
      clip.ok_mc.onRelease = Delegate.create(this,this.gotoURL,this._externalLink);
      clip.back_mc.onRelease = Delegate.create(this,this.closePopup);
      clip.close_label._visible = false;
      clip.close_mc._visible = false;
   }
   function setupOneButtonPopup(clip)
   {
      clip.bg_mc.onRelease = null;
      clip.bg_mc.useHandCursor = false;
      this.setTextFieldTextToBottom(clip.popupTF,this._popupText);
      clip.close_mc.onRelease = Delegate.create(this,this.closePopup);
      clip.back_label._visible = false;
      clip.back_mc._visible = false;
      clip.ok_label._visible = false;
      clip.ok_mc._visible = false;
   }
   function popupLoadError(clip)
   {
      trace("CreatorClipLoader :: Popup load error : " + clip);
   }
   function enterFrameEvent()
   {
      this._templateUtils.updateFloatingLabel(this._parentContainer._xmouse,this._parentContainer._ymouse);
   }
   function closePopup()
   {
      this._popup_mc.removeMovieClip();
   }
   function gotoURL(url)
   {
      getURL(url,"_blank");
   }
   function loadImage(image, target)
   {
      delete this._spLoaderListener.onLoadInit;
      delete this._spLoaderListener.onLoadError;
      this._spLoaderListener.onLoadInit = Delegate.create(this,this.imageLoaded);
      this._spLoaderListener.onLoadError = Delegate.create(this,this.imageLoadFailed);
      this._spLoader.loadClip(image,target);
      this._totalLoadingImages++;
      return target;
   }
   function fitImage(clip, target)
   {
      trace("fitting image loaded : " + clip + " : " + target);
      clip._x = target._x;
      clip._y = target._y;
      clip._rotation = target._rotation;
   }
   function imageLoaded(clip)
   {
      this._totalLoadingImages--;
      clip.forceSmoothing = true;
      if(this._totalLoadingImages < 1)
      {
         this._displayContainer._alpha = 100;
         this.fitImage(this._imageContainer,this._imageSizeTarget);
         this.fitImage(this._imageContainer2,this._imageSizeTarget2);
         if(this.isVideoBased())
         {
            this._displayContainer.videoContainerMC._visible = true;
            this._displayContainer.videoContainerMC.videoHolder.attachVideo(this._videoClipNS);
            this._videoClipNS.play(this._videoLocation);
            this._displayContainer.loadingVideoMessageMC.gotoAndPlay(1);
            this._displayContainer.loadingVideoMessageMC._visible = true;
         }
      }
   }
   function imageLoadFailed()
   {
      ErrorOutput.displayError(this._parentContainer,"Error:  unable to load image\n" + this._imageLocation2);
   }
   function setTextFieldTextToBottom(tf, message)
   {
      tf._visible = false;
      var _loc4_ = true;
      var _loc3_ = 0;
      tf.text = message + "\n";
      while(_loc4_)
      {
         tf.text += "L\n";
         if(tf.textHeight >= tf._height)
         {
            _loc4_ = false;
         }
         else
         {
            _loc3_ = _loc3_ + 1;
         }
      }
      tf.text = "";
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         tf.text += "\n";
         _loc2_ = _loc2_ + 1;
      }
      tf.text += message;
      tf._visible = true;
   }
   function toggleSound()
   {
      this._soundMuted = !this._soundMuted;
      if(this._soundMuted)
      {
         this._sound.setVolume(0);
         this._muteButton.gotoAndStop("_muted");
      }
      else
      {
         this._sound.setVolume(100);
         this._muteButton.gotoAndStop("_unmuted");
      }
   }
   function videoFound(infoObject)
   {
      delete this._videoClipNS.onMetaData;
      this._displayContainer.videoContainerMC.videoHolder._x = this._displayContainer.videoContainerMC.videoHolder._x + this._displayContainer.videoContainerMC.videoHolder._width / 2 - infoObject.width / 2;
      this._displayContainer.videoContainerMC.videoHolder._y = this._displayContainer.videoContainerMC.videoHolder._y + this._displayContainer.videoContainerMC.videoHolder._height / 2 - infoObject.height / 2;
      this._displayContainer.videoContainerMC.videoHolder._width = infoObject.width;
      this._displayContainer.videoContainerMC.videoHolder._height = infoObject.height;
      this._displayContainer.loadingVideoMessageMC._visible = false;
      this._displayContainer.loadingVideoMessageMC.gotoAndStop(1);
      this._muteButton = this._parentContainer.attachMovie("MuteButton","muteButtonMC",this._parentContainer.getNextHighestDepth());
      if(this._useVideoSound)
      {
         this._muteButton._x = 737;
         this._muteButton._y = 393;
         this._muteButton.onRelease = Delegate.create(this,this.toggleSound);
      }
      else
      {
         this._muteButton._visible = false;
      }
      this._displayContainer.videoContainerMC.videoHolder._visible = true;
      this._videoClipDuration = infoObject.duration;
   }
   function videoEventListener(infoObject)
   {
      switch(infoObject.code)
      {
         case "NetStream.Play.StreamNotFound":
            removeMovieClip(this._loadArrow);
            throw new Error("Rats! This Sneak Peek has sneaked away. Try again later.");
         case "NetStream.Play.Start":
            removeMovieClip(this._loadArrow);
            this._displayContainer._alpha = 100;
            this._videoIsPlaying = true;
            this._videoClipNS.setBufferTime(_VIDEO_BUFFERING_LENGTH);
            break;
         case "NetStream.Play.Stop":
            this._videoIsPlaying = false;
            this._displayContainer.loadingVideoMessageMC._visible = false;
            this._displayContainer.loadingVideoMessageMC.gotoAndStop(1);
            this._displayContainer.replayVideoButtonMC._visible = true;
            this._displayContainer.replayVideoButtonMC.onRelease = Delegate.create(this,this.replayVideo);
            break;
         case "NetStream.Buffer.Empty":
            if(this._videoClipNS.time < Math.floor(this._videoClipDuration))
            {
               this._displayContainer.loadingVideoMessageMC.gotoAndPlay(1);
               this._displayContainer.loadingVideoMessageMC._visible = true;
            }
            break;
         case "NetStream.Buffer.Full":
            this._displayContainer.loadingVideoMessageMC._visible = false;
            this._displayContainer.loadingVideoMessageMC.gotoAndStop(1);
         default:
            return;
      }
   }
   function replayVideo()
   {
      delete this._displayContainer.replayVideoButtonMC.onRelease;
      this._displayContainer.replayVideoButtonMC._visible = false;
      this._videoClipNS.seek(0);
      this._videoIsPlaying = true;
   }
   function stopVideo()
   {
      if(this._videoIsPlaying)
      {
         this._videoClipNS.pause();
      }
   }
   function isVideoBased()
   {
      if(this._templateType == XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_CHECKTHISOUT)
      {
         return true;
      }
      return false;
   }
}
