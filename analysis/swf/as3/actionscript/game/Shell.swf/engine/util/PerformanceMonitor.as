package engine.util
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.system.System;
   import flash.text.StyleSheet;
   import flash.text.TextField;
   import flash.utils.getTimer;
   
   public class PerformanceMonitor extends Sprite
   {
      
      private var xml:XML;
      
      private var theText:TextField;
      
      private var fps:int = 0;
      
      private var ms:uint;
      
      private var lastTimeCheck:uint;
      
      private var maxMemory:Number = 0;
      
      private var fpsVector:Vector.<Number> = new Vector.<Number>();
      
      private var childrenCount:int;
      
      public function PerformanceMonitor()
      {
         super();
         xml = <xml>
			<sectionTitle>FPS MONITOR</sectionTitle>
			<sectionLabel>FPS: </sectionLabel>
			<framesPerSecond>-</framesPerSecond>
			<sectionLabel>Minute average: </sectionLabel>
			<averageFPS>-</averageFPS>
			<sectionLabel>ms per frame: </sectionLabel>
			<msFrame>-</msFrame>
			<sectionTitle>MEMORY MONITOR</sectionTitle>
			<sectionLabel>Direct: </sectionLabel>
			<directMemory>-</directMemory>
			<sectionLabel>Max direct: </sectionLabel>
			<directMemoryMax>-</directMemoryMax>
			<sectionLabel>Total: </sectionLabel>
			<veryTotalMemory>-</veryTotalMemory>
			<sectionLabel>Garbage: </sectionLabel>
			<garbageMemory>-</garbageMemory>
			<sectionTitle>STAGE MONITOR</sectionTitle>
			<sectionLabel>Width: </sectionLabel>
			<widthPx>-</widthPx>
			<sectionLabel>Height: </sectionLabel>
			<heightPx>-</heightPx>
			<sectionLabel>Children: </sectionLabel>
			<nChildren>-</nChildren>
			</xml>;
         var _loc1_:StyleSheet = new StyleSheet();
         _loc1_.setStyle("xml",{
            "fontSize":"9px",
            "fontFamily":"arial"
         });
         _loc1_.setStyle("sectionTitle",{"color":"#FFAA00"});
         _loc1_.setStyle("sectionLabel",{
            "color":"#CCCCCC",
            "display":"inline"
         });
         _loc1_.setStyle("framesPerSecond",{"color":"#FFFFFF"});
         _loc1_.setStyle("msFrame",{"color":"#FFFFFF"});
         _loc1_.setStyle("averageFPS",{"color":"#FFFFFF"});
         _loc1_.setStyle("directMemory",{"color":"#FFFFFF"});
         _loc1_.setStyle("veryTotalMemory",{"color":"#FFFFFF"});
         _loc1_.setStyle("garbageMemory",{"color":"#FFFFFF"});
         _loc1_.setStyle("directMemoryMax",{"color":"#FFFFFF"});
         _loc1_.setStyle("widthPx",{"color":"#FFFFFF"});
         _loc1_.setStyle("heightPx",{"color":"#FFFFFF"});
         _loc1_.setStyle("nChildren",{"color":"#FFFFFF"});
         theText = new TextField();
         theText.alpha = 0.8;
         theText.autoSize = "left";
         theText.styleSheet = _loc1_;
         theText.condenseWhite = true;
         theText.selectable = false;
         theText.mouseEnabled = false;
         theText.background = true;
         theText.backgroundColor = 0;
         addChild(theText);
         addEventListener("enterFrame",update);
      }
      
      public function destroy() : void
      {
         removeEventListener("enterFrame",update);
      }
      
      private function update(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc2_:int = getTimer();
         if(_loc2_ - 1000 > lastTimeCheck)
         {
            _loc4_ = int(fpsVector.push(fps));
            if(_loc4_ > 60)
            {
               fpsVector.shift();
            }
            _loc3_ = 0;
            _loc5_ = 0;
            while(_loc5_ < fpsVector.length)
            {
               _loc3_ += fpsVector[_loc5_];
               _loc5_++;
            }
            _loc3_ /= fpsVector.length;
            xml.averageFPS = Math.round(_loc3_);
            _loc6_ = System.totalMemory;
            maxMemory = Math.max(_loc6_,maxMemory);
            xml.directMemory = (_loc6_ / 1048576).toFixed(3);
            xml.directMemoryMax = (maxMemory / 1048576).toFixed(3);
            xml.veryTotalMemory = (System.privateMemory / 1048576).toFixed(3);
            xml.garbageMemory = (System.freeMemory / 1048576).toFixed(3);
            xml.framesPerSecond = fps + " / " + stage.frameRate;
            xml.widthPx = stage.width + " / " + stage.stageWidth;
            xml.heightPx = stage.height + " / " + stage.stageHeight;
            childrenCount = 0;
            countDisplayList(stage);
            xml.nChildren = childrenCount;
            fps = 0;
            lastTimeCheck = _loc2_;
         }
         fps = fps + 1;
         xml.msFrame = _loc2_ - ms;
         ms = _loc2_;
         theText.htmlText = xml;
      }
      
      private function countDisplayList(param1:DisplayObjectContainer) : void
      {
         var _loc2_:uint = 0;
         childrenCount += param1.numChildren;
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            if(param1.getChildAt(_loc2_) is DisplayObjectContainer)
            {
               countDisplayList(DisplayObjectContainer(param1.getChildAt(_loc2_)));
            }
            _loc2_++;
         }
      }
   }
}

