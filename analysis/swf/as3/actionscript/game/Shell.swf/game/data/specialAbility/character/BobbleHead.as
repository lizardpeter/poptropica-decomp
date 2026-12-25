package game.data.specialAbility.character
{
   import engine.components.Spatial;
   import game.components.entity.character.part.SkinPart;
   import game.components.motion.Spring;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.util.CharUtils;
   import game.util.SkinUtils;
   
   public class BobbleHead extends SpecialAbility
   {
      
      public var _facial:String;
      
      private var bActive:Boolean = false;
      
      private var startScaleX:Number;
      
      private var startScaleY:Number;
      
      private var startOffsetY:Number;
      
      private var startDamp:Number;
      
      private var startSpring:Number;
      
      private var startFacial:SkinPart;
      
      private var useFacial:Boolean = false;
      
      public function BobbleHead()
      {
         super();
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var lookAspect:LookAspectData = null;
         var lookData:LookData = null;
         var spring:Spring = null;
         if(!this.data.isActive)
         {
            startFacial = SkinUtils.getSkinPart(super.entity,"facial");
            if(_facial)
            {
               useFacial = true;
               lookAspect = new LookAspectData("facial",_facial);
               lookData = new LookData();
               lookData.applyAspect(lookAspect);
               if(SkinUtils.getLook(super.entity) != null)
               {
                  SkinUtils.applyLook(super.entity,lookData,false);
               }
            }
            trace("BobbleHead :: activate");
            startScaleX = CharUtils.getPart(super.entity,"headSkin").get(Spatial).scaleX;
            startScaleY = CharUtils.getPart(super.entity,"headSkin").get(Spatial).scaleY;
            CharUtils.getPart(super.entity,"headSkin").get(Spatial).scaleX = CharUtils.getPart(super.entity,"headSkin").get(Spatial).scaleY = 1.4;
            spring = CharUtils.getJoint(super.entity,"head").get(Spring);
            startOffsetY = spring.offsetYOffset;
            startDamp = spring.damp;
            startSpring = spring.spring;
            spring.offsetYOffset = -30;
            spring.damp = 0.9;
            spring.spring = 0.1;
            spring.threshold = 1;
            bActive = true;
         }
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         CharUtils.getPart(super.entity,"headSkin").get(Spatial).scaleX = startScaleX;
         CharUtils.getPart(super.entity,"headSkin").get(Spatial).scaleY = startScaleY;
         var spring:Spring = CharUtils.getJoint(super.entity,"head").get(Spring);
         spring.offsetYOffset = startOffsetY;
         spring.damp = startDamp;
         spring.spring = startSpring;
         if(useFacial)
         {
            startFacial.remove(true);
         }
         super.shellApi.specialAbilityManager.removeSpecialAbility(super.shellApi.player,super.data.id);
         bActive = false;
         super.setActive(false);
      }
   }
}

