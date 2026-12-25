package com.poptropica.shellSteps.shared
{
   import game.managers.ProfileManager;
   import game.managers.SceneManager;
   import game.util.ClassUtils;
   import game.util.DataUtils;
   
   public class GetFirstScene extends ShellStep
   {
      
      public function GetFirstScene()
      {
         super();
      }
      
      override protected function build() : void
      {
         checkActiveScene();
         built();
      }
      
      protected function checkActiveScene() : void
      {
         var _loc1_:ProfileManager = ProfileManager(this.shellApi.getManager(ProfileManager));
         var _loc2_:SceneManager = SceneManager(this.shellApi.getManager(SceneManager));
         if(DataUtils.validString(_loc2_.gameData.overrideScene))
         {
            trace("GetFirstScene Step :: gamedata overrides scene",_loc1_.active.scene,"with",_loc2_.gameData.overrideScene);
            _loc1_.active.scene = _loc2_.gameData.overrideScene;
            checkActiveSceneValid();
            _loc1_.save();
         }
         else if(!checkActiveSceneValid())
         {
            _loc1_.save();
         }
      }
      
      protected function checkActiveSceneValid() : Boolean
      {
         var _loc4_:String = null;
         var _loc3_:Class = null;
         var _loc1_:ProfileManager = ProfileManager(this.shellApi.getManager(ProfileManager));
         var _loc2_:SceneManager = SceneManager(this.shellApi.getManager(SceneManager));
         if(!DataUtils.validString(_loc1_.active.scene) || _loc1_.active.scene.indexOf(".") < 0)
         {
            trace("GetFirstScene Step :: active scene string is not valid: " + _loc1_.active.scene);
            trace("GetFirstScene Step :: reverting to default scene: " + _loc2_.gameData.defaultScene);
            _loc1_.active.scene = _loc2_.gameData.defaultScene;
            return false;
         }
         _loc4_ = _loc1_.active.scene.split("|")[0];
         _loc3_ = ClassUtils.getClassByName(_loc4_);
         if(!_loc3_)
         {
            trace("ERROR :: GetFirstScene Step :: profile\'s active scene does not relate to a valid class: " + _loc4_);
            trace("GetFirstScene Step : reverting to default scene: " + _loc2_.gameData.defaultScene);
            _loc1_.active.scene = _loc2_.gameData.defaultScene;
            return false;
         }
         return true;
      }
   }
}

