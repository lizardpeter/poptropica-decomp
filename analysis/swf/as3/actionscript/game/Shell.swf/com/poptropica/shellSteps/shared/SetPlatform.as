package com.poptropica.shellSteps.shared
{
   import com.poptropica.AppConfig;
   import com.poptropica.platformSpecific.Platform;
   
   public class SetPlatform extends ShellStep
   {
      
      public function SetPlatform()
      {
         super();
      }
      
      override protected function build() : void
      {
         AppConfig.mobile = false;
         this.shellApi.platform = new Platform();
         built();
      }
   }
}

