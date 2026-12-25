package com.poptropica.shellLoader
{
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.ProgressEvent;
   import flash.net.*;
   
   [SWF(width="960",height="640",backgroundColor="#999999",frameRate="60")]
   public class ShellLoader extends Sprite
   {
      
      private var loadingIndicator:IShellLoaderIndicator;
      
      private var gameLoader:Loader;
      
      private var indicators:Vector.<IShellLoaderIndicator>;
      
      public function ShellLoader(param1:IShellLoaderIndicator = null)
      {
         super();
         var _loc2_:String = "";
         if(root.loaderInfo.parameters.hasOwnProperty("shellURL"))
         {
            _loc2_ = root.loaderInfo.parameters["shellURL"];
         }
         this.gameLoader = new Loader();
         this.gameLoader.name = "gameloaderfromshellloader";
         this.gameLoader.contentLoaderInfo.addEventListener(ProgressEvent.PROGRESS,this.onLoadingProgress);
         this.gameLoader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onLoadingComplete);
         this.gameLoader.load(new URLRequest(_loc2_));
         this.addIndicator(new SWFIndicator());
         this.addIndicator(new ProgressIndicator());
         var _loc3_:int = 0;
         while(_loc3_ < this.indicators.length)
         {
            addChild(this.indicators[_loc3_] as DisplayObject);
            this.indicators[_loc3_].start();
            _loc3_++;
         }
      }
      
      public function addIndicator(param1:IShellLoaderIndicator) : void
      {
         if(!this.indicators)
         {
            this.indicators = new Vector.<IShellLoaderIndicator>(0);
         }
         this.indicators.push(param1);
      }
      
      private function onLoadingProgress(param1:ProgressEvent) : void
      {
         var _loc2_:int = param1.bytesTotal - param1.bytesLoaded;
         var _loc3_:Number = param1.bytesLoaded / param1.bytesTotal;
         var _loc4_:int = 0;
         while(_loc4_ < this.indicators.length)
         {
            this.indicators[_loc4_].showPercent(100 * _loc3_);
            _loc4_++;
         }
      }
      
      private function onLoadingComplete(param1:Event) : void
      {
         param1.currentTarget.removeEventListener(ProgressEvent.PROGRESS,this.onLoadingProgress);
         param1.currentTarget.removeEventListener(Event.COMPLETE,this.onLoadingComplete);
         var _loc2_:int = 0;
         while(_loc2_ < this.indicators.length)
         {
            removeChild(this.indicators[_loc2_] as DisplayObject);
            _loc2_++;
         }
         this.indicators = null;
         addChild(this.gameLoader);
      }
   }
}

