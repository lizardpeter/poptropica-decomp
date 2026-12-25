package game.scenes.lands.shared.systems.weather
{
   import ash.core.System;
   import flash.display.DisplayObject;
   
   public class WeatherSystemBase extends System
   {
      
      protected var _stopped:Boolean;
      
      protected var weatherClip:DisplayObject;
      
      public function WeatherSystemBase()
      {
         super();
      }
      
      public function fade() : void
      {
      }
      
      public function getWeatherClip() : DisplayObject
      {
         return this.weatherClip;
      }
      
      public function get stopped() : Boolean
      {
         return this._stopped;
      }
      
      public function set stopped(b:Boolean) : void
      {
         this._stopped = b;
      }
   }
}

