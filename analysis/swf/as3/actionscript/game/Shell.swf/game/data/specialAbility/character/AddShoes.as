package game.data.specialAbility.character
{
   import ash.core.Entity;
   import com.poptropica.AppConfig;
   import engine.components.Display;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.components.entity.character.Skin;
   import game.components.specialAbility.character.MotionBlur;
   import game.data.specialAbility.SpecialAbility;
   import game.nodes.specialAbility.SpecialAbilityNode;
   import game.systems.specialAbility.character.MotionBlurSystem;
   import game.util.BitmapUtils;
   import game.util.EntityUtils;
   import game.util.SkinUtils;
   
   public class AddShoes extends SpecialAbility
   {
      
      public var _shoePath:String = "";
      
      public var _showBlur:Boolean = false;
      
      public var _lifeTime:Number = 0.5;
      
      public var _blursPerSecond:Number = 10;
      
      public var _quality:Number = 1;
      
      public var _color:Number = NaN;
      
      public var _alpha:Number = 1;
      
      private var _foot1Shoe:Entity;
      
      private var _foot2Shoe:Entity;
      
      public function AddShoes()
      {
         super();
      }
      
      override public function init(node:SpecialAbilityNode) : void
      {
         super.init(node);
      }
      
      override public function activate(node:SpecialAbilityNode) : void
      {
         var blur:MotionBlur = null;
         if(_shoePath == null || _shoePath == "")
         {
            _shoePath = "specialAbility/object/shoes/sneaker.swf";
         }
         this.loadAsset(_shoePath,loadComplete);
         if(_showBlur)
         {
            if(AppConfig.mobile)
            {
               _blursPerSecond *= 0.5;
               _lifeTime *= 2;
               _quality *= 0.5;
            }
            blur = new MotionBlur(_lifeTime,_blursPerSecond,_quality,_color,_alpha);
            super.entity.add(blur);
            if(!group.getSystem(MotionBlurSystem))
            {
               group.addSystem(new MotionBlurSystem());
            }
         }
      }
      
      private function loadComplete(shoeClip:MovieClip) : void
      {
         if(!shoeClip || !entity.has(Skin))
         {
            return;
         }
         shoeClip.x = 0;
         shoeClip.y = 0;
         var bitmapData:BitmapData = BitmapUtils.createBitmapData(shoeClip);
         var foot1ShoeSprite:Sprite = BitmapUtils.createBitmapSprite(shoeClip,1,null,true,0,bitmapData);
         var foot2ShoeSprite:Sprite = BitmapUtils.createBitmapSprite(shoeClip,1,null,true,0,bitmapData);
         var foot1Display:Display = SkinUtils.getSkinPartEntity(entity,"foot1").get(Display);
         var foot2Display:Display = SkinUtils.getSkinPartEntity(entity,"foot2").get(Display);
         _foot1Shoe = EntityUtils.createSpatialEntity(this,foot1ShoeSprite,foot1Display.displayObject);
         _foot2Shoe = EntityUtils.createSpatialEntity(this,foot2ShoeSprite,foot2Display.displayObject);
         this.setActive(true);
      }
      
      override public function deactivate(node:SpecialAbilityNode) : void
      {
         this.entity.remove(MotionBlur);
         removeEntity(_foot1Shoe);
         removeEntity(_foot2Shoe);
         super.deactivate(node);
      }
   }
}

