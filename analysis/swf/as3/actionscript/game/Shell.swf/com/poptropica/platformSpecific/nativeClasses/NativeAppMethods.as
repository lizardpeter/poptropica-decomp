package com.poptropica.platformSpecific.nativeClasses
{
   import com.poptropica.interfaces.INativeAppMethods;
   import engine.util.Command;
   import flash.desktop.NativeApplication;
   import flash.display.BitmapData;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.events.InvokeEvent;
   import flash.media.CameraRoll;
   
   public class NativeAppMethods implements INativeAppMethods
   {
      
      private var invoked:Boolean;
      
      private var _invokeURLArgs:Array = [];
      
      private var cameraRoll:CameraRoll;
      
      public function NativeAppMethods()
      {
         super();
         NativeApplication.nativeApplication.addEventListener("invoke",onInvocation);
         NativeApplication.nativeApplication.addEventListener("activate",onActivated);
         NativeApplication.nativeApplication.addEventListener("deactivate",onDeactivated);
         NativeApplication.nativeApplication.addEventListener("exiting",onExited);
      }
      
      protected function onInvocation(param1:InvokeEvent) : void
      {
         invoked = true;
         var _loc2_:* = param1.reason;
         if("openUrl" !== _loc2_)
         {
            trace("This app has been invoked. The reason?",param1.reason);
         }
         else
         {
            trace("This app has been invoked by a Custom URI Scheme",param1.arguments[0]);
            _invokeURLArgs = param1.arguments.concat();
         }
      }
      
      protected function onActivated(param1:Event) : void
      {
         trace("App activated");
      }
      
      protected function onDeactivated(param1:Event) : void
      {
         trace("App deactivated");
      }
      
      protected function onExited(param1:Event) : void
      {
         trace("App exiting");
      }
      
      private function onImageExported(param1:Event, param2:Function = null) : void
      {
         cameraRoll.removeEventListener("complete",onImageExported);
         trace("Image was successfully exported to the Camera Roll");
         if(Boolean(param2))
         {
            param2();
         }
      }
      
      private function onCameraRollError(param1:ErrorEvent, param2:Function = null) : void
      {
         cameraRoll.removeEventListener("error",onCameraRollError);
         trace("Image failed to export to the Camera Roll:",param1.text);
         if(Boolean(param2))
         {
            param2();
         }
      }
      
      public function get invokeURLArgs() : Array
      {
         return invoked ? _invokeURLArgs : null;
      }
      
      public function get canExportToCameraRoll() : Boolean
      {
         return CameraRoll.supportsAddBitmapData;
      }
      
      public function exportToCameraRoll(param1:BitmapData, param2:Function = null, param3:Function = null) : Boolean
      {
         if(!canExportToCameraRoll)
         {
            if(Boolean(param3))
            {
               param3();
            }
            return false;
         }
         if(null == cameraRoll)
         {
            cameraRoll = new CameraRoll();
         }
         cameraRoll.addEventListener("complete",Command.create(onImageExported,param2));
         cameraRoll.addEventListener("error",Command.create(onCameraRollError,param3));
         cameraRoll.addBitmapData(param1);
         return true;
      }
   }
}

