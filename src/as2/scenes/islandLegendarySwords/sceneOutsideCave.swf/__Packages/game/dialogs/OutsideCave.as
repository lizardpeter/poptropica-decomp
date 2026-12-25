class game.dialogs.OutsideCave
{
   function OutsideCave()
   {
   }
   static function Dialog1()
   {
      _root.camera.scene.char1.avatar.head.facial.mouth.gotoAndStop("Mouth_nuetral");
      _root.camera.scene.char1.avatar.head.facial.eyes.gotoAndStop("Eyes_nuetral");
      _root.camera.scene.char2.avatar.head.facial.mouth.gotoAndStop("Mouth_nuetral");
      _root.camera.scene.char2.avatar.head.facial.eyes.gotoAndStop("Eyes_nuetral");
      game.util.Camera.FocusCamera(_root.camera.scene.cam1, 15, "RobotsAttack");
      _root.manualSay(_root.camera.scene.char1, "Beep! Boop!\nWe've conquered this planet.\nNow onto Poptropica!");
      _root.camera.scene.char1.avatar.head.facial.mouth.gotoAndStop("Mouth_talk");
      _root.camera.scene.char1.sayFunction = function()
      {
         _root.camera.scene.char1.avatar.head.facial.mouth.gotoAndStop("Mouth_nuetral");
         _root.manualSay(_root.camera.scene.char2, "Boop! Beep!\nOur master, E.Vile\nwill be very happy!");
         _root.camera.scene.char2.avatar.head.facial.mouth.gotoAndStop("Mouth_talk");
         delete _root.camera.scene.char1.sayFunction;
         _root.camera.scene.char2.sayFunction = function()
         {
            _root.camera.scene.char2.avatar.head.facial.mouth.gotoAndStop("Mouth_nuetral");
            delete _root.camera.scene.char2.sayFunction;
            game.entities.EntityManager.EnemyByName("char1").FaceChar();
            _root.camera.scene.char1.action("fightStanceStart");
            _root.camera.scene.char1.avatar.head.facial.eyes.gotoAndStop("Eyes_attackStance");
            _root.camera.scene.char2.action("fightStanceStart");
            _root.camera.scene.char2.avatar.head.facial.eyes.gotoAndStop("Eyes_attackStance");
            _root.manualSay(_root.camera.scene.char1, "Hey! Beep! Boop!\nWho is that!?");
            _root.camera.scene.char1.action("fightStanceStart");
            _root.camera.scene.char1.avatar.head.facial.eyes.gotoAndStop("Eyes_attackStance");
            _root.camera.scene.char1.avatar.head.facial.mouth.gotoAndStop("Mouth_talk");
            _root.camera.scene.char1.sayFunction = function()
            {
               delete _root.camera.scene.char1.sayFunction;
               _root.camera.scene.char1.avatar.head.facial.mouth.gotoAndStop("Mouth_nuetral");
               _root.manualSay(_root.camera.scene.char2, "INTRUDER!\nINTRUDER!\nINTRUDER!");
               _root.camera.scene.char2.action("fightStanceStart");
               _root.camera.scene.char2.avatar.head.facial.eyes.gotoAndStop("Eyes_attackStance");
               _root.camera.scene.char2.avatar.head.facial.mouth.gotoAndStop("Mouth_talk");
               _root.camera.scene.char2.sayFunction = function()
               {
                  _root.camera.scene.char2.avatar.head.facial.mouth.gotoAndStop("Mouth_nuetral");
                  delete _root.camera.scene.char2.sayFunction;
                  game.entities.EntityManager.EnemyByName("char1").AttackPlayer();
                  game.entities.EntityManager.EnemyByName("char2").AttackPlayer();
               };
            };
         };
      };
   }
}
