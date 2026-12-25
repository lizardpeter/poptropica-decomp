package game.data.specialAbility.character
{
   import com.poptropica.AppConfig;
   import game.components.specialAbility.character.MotionBlur;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.specialAbility.character.MotionBlurSystem;
   
   public class AddMotionBlur extends SpecialAbility
   {
      
      public var _lifeTime:Number = 1;
      
      public var _blursPerSecond:Number = 10;
      
      public var _color:Number = NaN;
      
      public var _quality:Number = 1;
      
      private var blur:MotionBlur;
      
      public function AddMotionBlur()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         if(AppConfig.mobile)
         {
            _blursPerSecond *= 0.5;
            _lifeTime *= 2;
            _quality *= 0.5;
         }
         blur = new MotionBlur(_lifeTime,_blursPerSecond,_quality,_color);
         super.entity.add(blur);
         var motionBlurSystem:MotionBlurSystem = super.group.getSystem(MotionBlurSystem) as MotionBlurSystem;
         if(motionBlurSystem == null)
         {
            super.group.addSystem(new MotionBlurSystem());
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         super.entity.remove(MotionBlur);
      }
   }
}

