class game.util.Camera extends MovieClip
{
   static var delayEndFunc;
   static var endFunc;
   static var target;
   static var time;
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
      endFunc = $endFuncName;
      _root.takeClick._visible = true;
      _root.camera.scene.char.Static = true;
      if(savedAvatarOEF == null && savedCharOEF == null)
      {
         savedCharOEF = _root.camera.scene.char.onEnterFrame;
         savedAvatarOEF = _root.camera.scene.char.avatar.onEnterFrame;
      }
      _root.camera.scene.char.onEnterFrame = null;
      _root.camera.scene.panChar = $target;
      timeCount = 0;
      timeTotal = Math.round($time * 30);
      if(_root.char.avatar.checkEvent("LSSword1") || game.gui.SwordSelection.checkItem(3245,"Store"))
      {
         game.Controls.KillKeys();
      }
      _root.camera.scene.onEnterFrame = mx.utils.Delegate.create($target,HoldCamera);
   }
   static function DelayedFocusCamera($target, $time, $delay, $endFuncName, $delayEndFuncName)
   {
      target = $target;
      time = $time;
      endFunc = $endFuncName;
      delayEndFunc = $delayEndFuncName;
      _root.takeClick._visible = true;
      _root.camera.scene.char.Static = true;
      savedCharOEF = _root.camera.scene.char.onEnterFrame;
      savedAvatarOEF = _root.camera.scene.char.avatar.onEnterFrame;
      timeCount = 0;
      timeTotal = Math.round($delay * 30);
      _root.camera.scene.onEnterFrame = mx.utils.Delegate.create($target,DelayCamera);
   }
   static function HoldCamera()
   {
      timeCount++;
      if(timeCount >= timeTotal)
      {
         _root.takeClick._visible = false;
         _root.camera.scene.char.Static = false;
         _root.camera.scene.char.onEnterFrame = savedCharOEF;
         _root.camera.scene.char.avatar.onEnterFrame = savedAvatarOEF;
         savedAvatarOEF = null;
         savedCharOEF = null;
         _root.camera.scene.panChar = _root.camera.scene.char;
         _root.camera.scene.onEnterFrame = null;
         if(_root.char.avatar.checkEvent("LSSword1") || game.gui.SwordSelection.checkItem(3245,"Store"))
         {
            game.Controls.keyListener = {};
            game.Controls.InitKeys();
         }
         if(_root.camera.scene.char.avatar.checkEvent("LSSword1"))
         {
            _root.camera.scene.ResetSword();
         }
         if(endFunc != "")
         {
            _root.camera.scene[endFunc]();
         }
      }
   }
   static function DelayCamera()
   {
      timeCount++;
      if(timeCount >= timeTotal)
      {
         if(delayEndFunc != "")
         {
            _root.camera.scene[delayEndFunc]();
         }
         FocusCamera(target,time,endFunc);
      }
   }
}
