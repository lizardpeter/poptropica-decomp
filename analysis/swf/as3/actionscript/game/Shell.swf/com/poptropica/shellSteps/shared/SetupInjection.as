package com.poptropica.shellSteps.shared
{
   import engine.ShellApi;
   import flash.display.Stage;
   import org.swiftsuspenders.Injector;
   
   public class SetupInjection extends ShellStep
   {
      
      public function SetupInjection()
      {
         super();
      }
      
      override protected function build() : void
      {
         shellApi.injector = new Injector();
         shellApi.injector.map(Injector).toValue(shellApi.injector);
         shellApi.injector.injectInto(shellApi);
         shellApi.injector.map(ShellApi).toValue(shellApi);
         shellApi.injector.map(Stage).toValue(this.shell.stage);
         built();
      }
   }
}

