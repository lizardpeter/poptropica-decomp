package game.data.animation
{
   import engine.ShellApi;
   import flash.utils.Dictionary;
   import game.data.animation.entity.RigAnimationParser;
   import game.data.animation.entity.character.Default;
   
   public class AnimationLibrary
   {
      
      public static const APE:String = "ape";
      
      public static const BIPED:String = "biped";
      
      public static const CHARACTER:String = "character";
      
      public static const CREATURE:String = "creature";
      
      private var _shellApi:ShellApi;
      
      private var _animations:Dictionary;
      
      private var _animationLibraries:Dictionary;
      
      private var _parser:RigAnimationParser;
      
      public function AnimationLibrary(param1:ShellApi)
      {
         super();
         _shellApi = param1;
         _animationLibraries = new Dictionary(true);
         _parser = new RigAnimationParser();
      }
      
      public function destroy() : void
      {
         for each(var _loc1_:Dictionary in _animationLibraries)
         {
            _loc1_ = null;
         }
         _animationLibraries = null;
         _shellApi = null;
      }
      
      public function getAnimation(param1:Class, param2:String = "character") : *
      {
         var _loc3_:Animation = getLibrary(param2)[param1];
         if(_loc3_)
         {
            if(_loc3_.dataLoaded)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function add(param1:Class, param2:String = "character") : void
      {
         var _loc3_:* = undefined;
         var _loc4_:String = null;
         _animations = getLibrary(param2);
         if(!_animations[param1])
         {
            _loc3_ = new param1();
            _shellApi.injector.injectInto(_loc3_);
            _animations[param1] = _loc3_;
            _loc4_ = _shellApi.dataPrefix + getXmlPath(_animations[param1],param2);
            _shellApi.loadFile(_loc4_,onXMLLoaded,_animations[param1]);
         }
      }
      
      private function onXMLLoaded(param1:XML, param2:Animation) : void
      {
         if(param1 != null)
         {
            param2.init(_parser.parse(XML(param1)));
         }
         else
         {
            trace("Error :: AnimationLibrary :: xml not found for animation : " + param2);
         }
      }
      
      private function getLibrary(param1:String) : Dictionary
      {
         var _loc2_:Dictionary = null;
         if(!_animationLibraries[param1])
         {
            _loc2_ = new Dictionary();
            _animationLibraries[param1] = _loc2_;
            return _animationLibraries[param1];
         }
         return _animationLibraries[param1];
      }
      
      private function getXmlPath(param1:Default, param2:String) : String
      {
         var _loc3_:String = null;
         switch(param2)
         {
            case "character":
               _loc3_ = param1.characterXmlPath;
               break;
            case "creature":
               _loc3_ = param1.creatureXmlPath ? param1.creatureXmlPath : param1.characterXmlPath;
               break;
            case "ape":
               _loc3_ = param1.apeXmlPath ? param1.apeXmlPath : param1.characterXmlPath;
               break;
            case "biped":
               _loc3_ = param1.bipedXmlPath ? param1.bipedXmlPath : param1.characterXmlPath;
               break;
            default:
               trace("AnimationLibrary :: getXmlPath :: Error : There is no xml of type " + param2);
         }
         return _loc3_;
      }
   }
}

