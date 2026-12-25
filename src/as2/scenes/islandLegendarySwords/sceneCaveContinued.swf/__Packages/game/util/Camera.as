class game.util.Camera extends MovieClip
{
   static var timeCount = 0;
   static var timeTotal = 0;
   static var savedCharOEF = null;
   static var savedAvatarOEF = null;
   function Camera()
   {
      super();
   }
   static function FocusCamera($target, $time, $endFuncName)
   {
      game.util.Camera.endFunc = $endFuncName;
      _root.takeClick._visible = true;
      _root.camera.scene.char.Static = true;
      if(game.util.Camera.savedAvatarOEF == null && game.util.Camera.savedCharOEF == null)
      {
         game.util.Camera.savedCharOEF = _root.camera.scene.char.onEnterFrame;
         game.util.Camera.savedAvatarOEF = _root.camera.scene.char.avatar.onEnterFrame;
      }
      _root.camera.scene.char.onEnterFrame = null;
      _root.camera.scene.panChar = $target;
      game.util.Camera.timeCount = 0;
      game.util.Camera.timeTotal = Math.round($time * 30);
      if(_root.char.avatar.checkEvent("LSSword1") || game.gui.SwordSelection.checkItem(3245, "Store"))
      {
         game.Controls.KillKeys();
      }
      _root.camera.scene.onEnterFrame = mx.utils.Delegate.create($target, game.util.Camera.HoldCamera);
   }
   static function DelayedFocusCamera($target, $time, $delay, $endFuncName, $delayEndFuncName) /*: 7 2 5 3 6 4 */
   {
      game.util.Camera.target = $target;
      game.util.Camera.time = $time;
      game.util.Camera.endFunc = $endFuncName;
      game.util.Camera.delayEndFunc = $delayEndFuncName;
      _root.takeClick._visible = true;
      _root.camera.scene.char.Static = true;
      game.util.Camera.savedCharOEF = _root.camera.scene.char.onEnterFrame;
      game.util.Camera.savedAvatarOEF = _root.camera.scene.char.avatar.onEnterFrame;
      game.util.Camera.timeCount = 0;
      game.util.Camera.timeTotal = Math.round($delay * 30);
      _root.camera.scene.onEnterFrame = mx.utils.Delegate.create($target, game.util.Camera.DelayCamera);
   }
   static function HoldCamera()
   {
      game.util.Camera.timeCount++;
      if(game.util.Camera.timeCount >= game.util.Camera.timeTotal)
      {
         _root.takeClick._visible = false;
         _root.camera.scene.char.Static = false;
         _root.camera.scene.char.onEnterFrame = game.util.Camera.savedCharOEF;
         _root.camera.scene.char.avatar.onEnterFrame = game.util.Camera.savedAvatarOEF;
         game.util.Camera.savedAvatarOEF = null;
         game.util.Camera.savedCharOEF = null;
         _root.camera.scene.panChar = _root.camera.scene.char;
         _root.camera.scene.onEnterFrame = null;
         if(_root.char.avatar.checkEvent("LSSword1") || game.gui.SwordSelection.checkItem(3245, "Store"))
         {
            game.Controls.keyListener = {};
            game.Controls.InitKeys();
         }
         if(_root.camera.scene.char.avatar.checkEvent("LSSword1"))
         {
            _root.camera.scene.ResetSword();
         }
         if(game.util.Camera.endFunc != "")
         {
            _root.camera.scene[game.util.Camera.endFunc]();
         }
      }
   }
   static function DelayCamera()
   {
      game.util.Camera.timeCount++;
      if(game.util.Camera.timeCount >= game.util.Camera.timeTotal)
      {
         if(game.util.Camera.delayEndFunc != "")
         {
            _root.camera.scene[game.util.Camera.delayEndFunc]();
         }
         game.util.Camera.FocusCamera(game.util.Camera.target, game.util.Camera.time, game.util.Camera.endFunc);
      }
   }
}
