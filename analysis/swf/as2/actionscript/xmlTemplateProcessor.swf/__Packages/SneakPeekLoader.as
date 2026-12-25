class SneakPeekLoader extends TemplateLoader
{
   var _detailedText;
   var _detailedTextExists;
   var _displayContainer;
   var _fgImageChildContainer;
   var _fgImageContainer;
   var _fgImageLocation;
   var _fgImageLocationExists;
   var _loadArrow;
   var _muteButton;
   var _parentContainer;
   var _sound;
   var _soundMuted;
   var _spLoader;
   var _spLoaderListener;
   var _titleText;
   var _titleTextExists;
   var _useVideo;
   var _useVideoSound;
   var _useVideoSoundExists;
   var _videoClipDuration;
   var _videoClipNS;
   var _videoIsPlaying;
   var _videoLocation;
   var _videoLocationExists;
   var _videoNC;
   static var _PATH_SNEAK_PEEKS_SWF = "creatorClips/templates/SneakPeeks.swf";
   static var _PROPERTY_TITLE_TEXT = "title";
   static var _PROPERTY_DETAILED_TEXT = "detailedText";
   static var _PROPERTY_FOREGROUND_IMAGE_LOCATION = "fgImageLocation";
   static var _PROPERTY_VIDEO_LOCATION = "videoLocation";
   static var _PROPERTY_USE_VIDEO_SOUND = "useSound";
   static var _VIDEO_BUFFERING_LENGTH = 5;
   static var _TEMPLATE_WIDTH = 764;
   static var _TEMPLATE_HEIGHT = 420;
   function SneakPeekLoader(parentContainer, xmlInfo, useVideo)
   {
      super();
      this._parentContainer = parentContainer;
      this._titleTextExists = this._detailedTextExists = false;
      this._titleText = "";
      this._detailedText = "";
      this._useVideoSoundExists = this._fgImageLocationExists = this._videoLocationExists = false;
      this._fgImageLocation = "";
      this._videoLocation = "";
      if(undefined == useVideo)
      {
         this._useVideo = false;
      }
      else
      {
         this._useVideo = useVideo;
      }
      this._videoIsPlaying = false;
      this._loadArrow = this._parentContainer.attachMovie("LoadArrow","loadArrowMC",this._parentContainer.getNextHighestDepth());
      this._loadArrow._x = _TEMPLATE_WIDTH / 2;
      this._loadArrow._y = _TEMPLATE_HEIGHT / 2;
      var _loc3_ = 0;
      var _loc5_;
      while(_loc3_ < xmlInfo.length)
      {
         switch(xmlInfo[_loc3_].attributes.name)
         {
            case _PROPERTY_TITLE_TEXT:
               this._titleText = xmlInfo[_loc3_].firstChild.toString();
               this._titleTextExists = true;
               break;
            case _PROPERTY_DETAILED_TEXT:
               this._detailedText = StringFix.fixString(xmlInfo[_loc3_].firstChild.toString());
               this._detailedTextExists = true;
               break;
            case _PROPERTY_FOREGROUND_IMAGE_LOCATION:
               this._fgImageLocation = xmlInfo[_loc3_].firstChild.toString();
               this._fgImageLocationExists = true;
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
            throw new Error("Oops! This Sneak Peek has sneaked away. Try again later.");
         }
         if(undefined == this._titleText)
         {
            throw new Error("Whoops! This Sneak Peek has sneaked away. Try again later.");
         }
         if(!this._detailedTextExists)
         {
            throw new Error("Uh-oh! This Sneak Peek has sneaked away. Try again later.");
         }
         if(undefined == this._detailedText)
         {
            throw new Error("Oh no! This Sneak Peek has sneaked away. Try again later.");
         }
         if(!this._useVideo)
         {
            if(!this._fgImageLocationExists)
            {
               throw new Error("Darn it. This Sneak Peek has sneaked away. Try again later.");
            }
            if(undefined == this._fgImageLocation)
            {
               throw new Error("Well, shoot. This Sneak Peek has sneaked away. Try again later.");
            }
         }
         else
         {
            if(!this._videoLocationExists)
            {
               throw new Error("What the heck? This Sneak Peek has sneaked away. Try again later.");
            }
            if(undefined == this._videoLocation)
            {
               throw new Error("Hmm... this Sneak Peek has sneaked away. Try again later.");
            }
            if(!this._useVideoSoundExists)
            {
               throw new Error("Drat! This Sneak Peek has sneaked away. Try again later.");
            }
            if(undefined == this._useVideoSound)
            {
               throw new Error("Zounds! This Sneak Peek has sneaked away. Try again later.");
            }
         }
         this._spLoader = new MovieClipLoader();
         this._spLoaderListener = new Object();
         this._spLoaderListener.onLoadInit = mx.utils.Delegate.create(this,this.swfLoaded);
         this._spLoader.addListener(this._spLoaderListener);
         this._displayContainer = this._parentContainer.createEmptyMovieClip("displayContainerMC",this._parentContainer.getNextHighestDepth());
         this._displayContainer._alpha = 0;
         this._spLoader.loadClip(_PATH_SNEAK_PEEKS_SWF,this._displayContainer);
      }
      catch(error:Error)
      {
         removeMovieClip(this._loadArrow);
         ErrorOutput.displayError(this._parentContainer,error.toString());
      }
   }
   function swfLoaded()
   {
      this._displayContainer.titleTF.text = this._titleText;
      this._displayContainer.detailedTextTF.text = this._detailedText;
      this._displayContainer.loadingVideoMessageMC.gotoAndStop(1);
      this._displayContainer.videoContainerMC._visible = false;
      this._displayContainer.loadingVideoMessageMC._visible = false;
      this._displayContainer.replayVideoButtonMC._visible = false;
      delete this._spLoaderListener.onLoadInit;
      delete this._spLoaderListener.onLoadError;
      this._displayContainer._x = _TEMPLATE_WIDTH / 2 - this._displayContainer._width / 2;
      if(!this._useVideo)
      {
         this._fgImageContainer = this._displayContainer.fgImageHolderMC;
         this._fgImageChildContainer = this._fgImageContainer.createEmptyMovieClip("fgImageChildContainerMC",this._fgImageContainer.getNextHighestDepth());
         this._spLoaderListener.onLoadInit = mx.utils.Delegate.create(this,this.fgImageLoaded);
         this._spLoaderListener.onLoadError = mx.utils.Delegate.create(this,this.fgImageLoadFailed);
         this._displayContainer.fgImageHolderMC._visible = true;
         this._spLoader.loadClip(this._fgImageLocation,this._fgImageChildContainer);
      }
      else
      {
         this._videoClipDuration = 0;
         this._videoNC = new NetConnection();
         this._videoNC.connect(null);
         this._videoClipNS = new NetStream(this._videoNC);
         this._videoClipNS.onMetaData = mx.utils.Delegate.create(this,this.videoFound);
         this._videoClipNS.onStatus = mx.utils.Delegate.create(this,this.videoEventListener);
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
         this._displayContainer.videoContainerMC._visible = true;
         this._displayContainer.videoContainerMC.videoHolder.attachVideo(this._videoClipNS);
         this._videoClipNS.play(this._videoLocation);
         this._displayContainer.loadingVideoMessageMC.gotoAndPlay(1);
         this._displayContainer.loadingVideoMessageMC._visible = true;
      }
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
         this._muteButton._x = 552;
         this._muteButton._y = 400;
         this._muteButton.onRelease = mx.utils.Delegate.create(this,this.toggleSound);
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
            this._displayContainer.replayVideoButtonMC.onRelease = mx.utils.Delegate.create(this,this.replayVideo);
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
   function fgImageLoaded()
   {
      this._fgImageChildContainer._x = this._fgImageContainer._width / 2 - this._fgImageChildContainer._width / 2;
      this._fgImageChildContainer._y = this._fgImageContainer._height / 2 - this._fgImageChildContainer._height / 2;
      removeMovieClip(this._loadArrow);
      this._displayContainer._alpha = 100;
   }
   function fgImageLoadFailed()
   {
      removeMovieClip(this._loadArrow);
      throw new Error("Dagnabit. This Sneak Peek has sneaked away. Try again later.");
   }
}
