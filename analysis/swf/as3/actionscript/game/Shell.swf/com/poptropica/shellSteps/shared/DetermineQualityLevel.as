package com.poptropica.shellSteps.shared
{
   import com.poptropica.AppConfig;
   import com.poptropica.platformSpecific.mobile.IDeviceCheck;
   import game.util.PerformanceUtils;
   
   public class DetermineQualityLevel extends ShellStep
   {
      
      public function DetermineQualityLevel()
      {
         super();
         stepDescription = "Setting graphics quality";
      }
      
      override protected function build() : void
      {
         if(super.shellApi.platform != null)
         {
            PerformanceUtils.deviceCheck = super.shellApi.platform.getInstance(IDeviceCheck) as IDeviceCheck;
         }
         var _loc1_:Number = super.shellApi.profileManager.active.qualityOverride;
         if(!isNaN(_loc1_) && _loc1_ > -1)
         {
            PerformanceUtils.qualityLevel = Math.max(AppConfig.minimumQuality,_loc1_);
         }
         else
         {
            PerformanceUtils.qualityLevel = Math.max(AppConfig.minimumQuality,PerformanceUtils.determineQualityLevel());
         }
         PerformanceUtils.determineAndSetVectorQuality();
         PerformanceUtils.determineAndSetDefaultBitmapQuality();
         super.built();
      }
   }
}

