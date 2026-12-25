package com.poptropica.shellSteps.shared
{
   import com.poptropica.Assert;
   import flash.events.UncaughtErrorEvent;
   import game.proxy.FENErrorLogger;
   
   public class SetupErrorHandling extends ShellStep
   {
      
      public function SetupErrorHandling()
      {
         super();
      }
      
      override protected function build() : void
      {
         Assert.errorThrown.add(handleErrorThrown);
         super.shell.loaderInfo.uncaughtErrorEvents.addEventListener("uncaughtError",uncaughtErrorHandler);
         shellApi.errorLogger = new FENErrorLogger();
         super.built();
      }
      
      private function uncaughtErrorHandler(param1:UncaughtErrorEvent) : void
      {
         var _loc2_:String = null;
         trace("SetupErrorHandling::uncaughtErrorHandler()",param1);
         if(param1.error)
         {
            trace("enclosed error",param1.error);
            _loc2_ = param1.error.getStackTrace();
            if(_loc2_)
            {
               shellApi.errorLogger.log(_loc2_);
            }
            else
            {
               trace("no stacktrace");
            }
         }
         else
         {
            trace("no error in event");
         }
      }
      
      protected function handleErrorThrown(param1:String, param2:String = null) : void
      {
         if(param2 != null)
         {
            super.shellApi.track("ErrorThrown",param1,param2);
         }
      }
   }
}

