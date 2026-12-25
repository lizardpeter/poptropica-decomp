package game.data.specialAbility
{
   public dynamic class SpecialAbilityTypes
   {
      
      private const AddBalloon:String = "balloon";
      
      private const AddFollower:String = "follower";
      
      private const AddGum:String = "gum";
      
      private const AddPopFollower:String = "pop_follower";
      
      private const AddStars:String = "stars_circle";
      
      private const BobbleHead:String = "bobblehead";
      
      private const SetHandParts:String = "set_hands";
      
      private const AtomPower:String = "glow_filter";
      
      private const ElectroPower:String = "glow_filter";
      
      private const AddSnow:String = "weather";
      
      private const ColdWindPower:String = "weather";
      
      private const MeteorShower:String = "weather";
      
      private const RainAssets:String = "weather";
      
      private const GlitchPower:String = "screen_anim";
      
      private const PlayPopupAnim:String = "screen_anim";
      
      private const ScreenSwarm:String = "screen_anim";
      
      private const MagicCarpet:String = "flying";
      
      private const SlowFall:String = "flying";
      
      public function SpecialAbilityTypes()
      {
         super();
      }
      
      public function getType(className:String) : String
      {
         return this[className];
      }
   }
}

