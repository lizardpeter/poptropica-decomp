package com.poptropica.shellLoader
{
   import flash.display.*;
   import flash.events.*;
   import flash.net.*;
   
   public class SWFIndicator extends Sprite implements IShellLoaderIndicator
   {
      
      public static const CONFIG_FILE_NAME:String = "shellLoaderConfig.xml";
      
      private var configLoader:URLLoader = new URLLoader();
      
      private var swfLoader:Loader = new Loader();
      
      public function SWFIndicator()
      {
         super();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         this.configLoader.addEventListener(Event.COMPLETE,this.onConfigLoaded);
         this.configLoader.load(new URLRequest(CONFIG_FILE_NAME));
      }
      
      private function onConfigLoaded(param1:Event) : void
      {
         var configData:XML = null;
         var swfURL:String = null;
         var animationRequest:URLRequest = null;
         var e:Event = param1;
         e.currentTarget.removeEventListener(Event.COMPLETE,this.onConfigLoaded);
         trace(e.target.data);
         configData = XML(this.configLoader.data);
         swfURL = configData.url.(@id == "animationPath")[0];
         animationRequest = new URLRequest(swfURL);
         this.loadAnimation(animationRequest);
      }
      
      private function loadAnimation(param1:URLRequest) : void
      {
         this.swfLoader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onLoadingComplete);
         this.swfLoader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.onLoadingError);
         this.swfLoader.load(param1);
      }
      
      private function onLoadingComplete(param1:Event) : void
      {
         param1.currentTarget.removeEventListener(Event.COMPLETE,this.onLoadingComplete);
         param1.currentTarget.removeEventListener(IOErrorEvent.IO_ERROR,this.onLoadingError);
         addChild(this.swfLoader);
      }
      
      private function onLoadingError(param1:IOErrorEvent) : void
      {
         param1.currentTarget.removeEventListener(Event.COMPLETE,this.onLoadingComplete);
         param1.currentTarget.removeEventListener(IOErrorEvent.IO_ERROR,this.onLoadingError);
         trace("loading error:",param1);
      }
      
      private function onHTTPStatus(param1:HTTPStatusEvent) : void
      {
         trace("STATUS!",param1);
      }
      
      private function randInRange(param1:Number, param2:Number) : int
      {
         return Math.floor(param1) + Math.floor(Math.random() * (param2 + 1 - param1));
      }
      
      public function start() : void
      {
      }
      
      public function stop() : void
      {
      }
      
      public function showPercent(param1:Number) : void
      {
      }
   }
}

