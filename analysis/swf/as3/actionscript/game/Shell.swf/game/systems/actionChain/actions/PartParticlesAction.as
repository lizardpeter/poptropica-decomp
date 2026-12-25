package game.systems.actionChain.actions
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.Group;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import game.creators.entity.EmitterCreator;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.actionChain.ActionCommand;
   import game.util.CharUtils;
   import game.util.ClassUtils;
   import org.flintparticles.common.initializers.ColorInit;
   import org.flintparticles.common.initializers.ExternalImage;
   import org.flintparticles.common.initializers.ScaleImageInit;
   import org.flintparticles.twoD.emitters.Emitter2D;
   
   public class PartParticlesAction extends ActionCommand
   {
      
      private var particleClass:Class;
      
      private var part:String;
      
      private var startColor:Number;
      
      private var endColor:Number;
      
      private var offsetX:Number;
      
      private var offsetY:Number;
      
      private var filePath:String;
      
      private var scale:Number = 0;
      
      private var _id:String;
      
      public function PartParticlesAction(param1:Class, param2:String = "hand1", param3:Number = -1, param4:Number = -1, param5:Number = 0, param6:Number = 0, param7:String = "", param8:Number = 0)
      {
         super();
         _id = ClassUtils.getNameByObject(param1);
         _id = _id.substr(_id.indexOf("::") + 2);
         this.particleClass = param1;
         this.part = param2;
         this.startColor = param3;
         this.endColor = param4;
         this.offsetX = param5;
         this.offsetY = param6;
         this.filePath = param7;
         this.scale = param8;
      }
      
      override public function preExecute(param1:Function, param2:Group, param3:SpecialAbilityNode = null) : void
      {
         var _loc8_:int = 0;
         if(param3 == null)
         {
            return;
         }
         var _loc4_:Entity = param3.entity;
         var _loc13_:String = _loc4_.get(Spatial).scaleX > 0 ? "left" : "right";
         var _loc10_:Object = new particleClass();
         if(_loc13_ == "left")
         {
            _loc8_ = -1;
         }
         else
         {
            _loc8_ = 1;
         }
         _loc10_.init(_loc8_);
         if(filePath != "")
         {
            _loc10_.addInitializer(new ExternalImage(filePath,true));
         }
         if(scale != 0)
         {
            _loc10_.addInitializer(new ScaleImageInit(scale,scale));
         }
         if(startColor != -1)
         {
            if(endColor == -1)
            {
               endColor = startColor;
            }
            _loc10_.addInitializer(new ColorInit(startColor,endColor));
         }
         var _loc9_:DisplayObject = Display(_loc4_.get(Display)).displayObject;
         var _loc12_:Sprite = new Sprite();
         _loc9_.parent.addChildAt(_loc12_,_loc9_.parent.getChildIndex(_loc9_));
         var _loc6_:Spatial = CharUtils.getJoint(_loc4_,part).get(Spatial);
         var _loc11_:Spatial = _loc4_.get(Spatial);
         var _loc7_:Number = -(_loc6_.x * _loc11_.scale) + offsetX;
         var _loc5_:Number = _loc6_.y * _loc11_.scale + offsetY;
         EmitterCreator.create(param2,_loc12_,_loc10_ as Emitter2D,_loc7_,_loc5_,null,_id,_loc11_,true,true);
         param1();
      }
      
      override public function revert(param1:Group) : void
      {
         var _loc2_:Entity = param1.getEntityById(_id);
         if(_loc2_)
         {
            param1.removeEntity(_loc2_);
         }
      }
   }
}

