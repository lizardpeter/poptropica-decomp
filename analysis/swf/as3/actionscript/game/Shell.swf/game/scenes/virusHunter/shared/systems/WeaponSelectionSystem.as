package game.scenes.virusHunter.shared.systems
{
   import ash.core.Engine;
   import ash.core.Entity;
   import ash.core.NodeList;
   import ash.tools.ListIteratingSystem;
   import engine.components.Audio;
   import flash.utils.Dictionary;
   import game.components.entity.character.Player;
   import game.components.motion.RotateControl;
   import game.data.sound.SoundData;
   import game.scenes.virusHunter.shared.components.Weapon;
   import game.scenes.virusHunter.shared.components.WeaponControl;
   import game.scenes.virusHunter.shared.nodes.ShipMotionNode;
   import game.scenes.virusHunter.shared.nodes.WeaponInputControlNode;
   import game.scenes.virusHunter.shared.nodes.WeaponSelectionNode;
   
   public class WeaponSelectionSystem extends ListIteratingSystem
   {
      
      private var closeCount:uint;
      
      private var _weaponInputControlNodes:NodeList;
      
      private var _shipMotionNode:NodeList;
      
      private var _allWeapons:NodeList;
      
      private var _closeSelection:Boolean = false;
      
      public function WeaponSelectionSystem()
      {
         super(WeaponSelectionNode,updateNode,nodeAdded,nodeRemoved);
      }
      
      override public function addToEngine(systemManager:Engine) : void
      {
         super.addToEngine(systemManager);
         _shipMotionNode = systemManager.getNodeList(ShipMotionNode);
         _weaponInputControlNodes = systemManager.getNodeList(WeaponInputControlNode);
         _allWeapons = systemManager.getNodeList(WeaponSelectionNode);
      }
      
      private function nodeAdded(node:WeaponSelectionNode) : void
      {
         closeCount++;
         node.interaction.down.add(weaponTriggered);
      }
      
      private function weaponTriggered(entity:Entity) : void
      {
         var weaponControl:WeaponControl = entity.get(WeaponControl);
         weaponControl.weaponTriggered = true;
      }
      
      private function nodeRemoved(node:WeaponSelectionNode) : void
      {
         closeCount--;
         node.interaction.down.remove(weaponTriggered);
      }
      
      private function updateNode(node:WeaponSelectionNode, time:Number) : void
      {
         var deltaX:Number = NaN;
         var deltaY:Number = NaN;
         var totalWeapons:uint = 0;
         var currentWeapon:WeaponSelectionNode = null;
         var currentRotateControl:RotateControl = null;
         var activeWeapons:int = 0;
         var activeWeapon:String = null;
         var inputControlNode:WeaponInputControlNode = _weaponInputControlNodes.head;
         var shipNode:ShipMotionNode = _shipMotionNode.head;
         var weapon:Weapon = node.weapon;
         if(!_closeSelection)
         {
            if(inputControlNode.motion.acceleration.length > 0)
            {
               inputControlNode.weaponSlots.active.get(Weapon).state = "active";
               _closeSelection = true;
               totalWeapons = 0;
               currentWeapon = _allWeapons.head;
               do
               {
                  totalWeapons++;
               }
               while(currentWeapon = currentWeapon.next, currentWeapon);
               if(totalWeapons == 1)
               {
                  shipNode.ship.unlock = true;
                  playAudio(inputControlNode.entity,"weaponSelected");
                  node.rotateControl.manualTargetRotation = NaN;
               }
            }
         }
         if(inputControlNode.weaponControlInput.triggerWeaponSelection)
         {
            _closeSelection = false;
            shipNode.ship.locked = true;
            inputControlNode.weaponSlots.shut = 0;
            if(weapon.state == "inactive")
            {
               weapon.state = "expand";
            }
            else if(weapon.state == "active")
            {
               node.rotateControl.manualTargetRotation = weapon.selectionRotation;
               weapon.state = "selection";
            }
            playAudio(inputControlNode.entity,"weaponSelect");
         }
         if(node.weaponControl.weaponTriggered)
         {
            inputControlNode.weaponControlInput.triggerWeaponSelection = false;
            node.weaponControl.weaponTriggered = false;
            weapon.state = "active";
            inputControlNode.weaponSlots.active = node.entity;
            node.rotateControl.manualTargetRotation = NaN;
            if(!_closeSelection)
            {
               playAudio(inputControlNode.entity,"weaponSelected");
            }
            _closeSelection = true;
            if(weapon.type == "scalpel")
            {
               playAudio(node.entity,"weaponFire",true);
            }
            if(inputControlNode.entity.get(Player) && shipNode.ship.locked)
            {
               group.shellApi.setUserField("activeWeapon",weapon.type,group.shellApi.island);
               totalWeapons = 0;
               currentWeapon = _allWeapons.head;
               do
               {
                  totalWeapons++;
               }
               while(currentWeapon = currentWeapon.next, currentWeapon);
               if(totalWeapons == 1)
               {
                  shipNode.ship.unlock = true;
               }
            }
         }
         switch(weapon.state)
         {
            case "selection":
               if(_closeSelection)
               {
                  weapon.state = "retract";
                  totalWeapons = 0;
                  currentWeapon = _allWeapons.head;
                  do
                  {
                     totalWeapons++;
                  }
                  while(currentWeapon = currentWeapon.next, currentWeapon);
                  if(totalWeapons == 1)
                  {
                     weapon.state = "active";
                  }
               }
               break;
            case "expand":
               node.sleep.sleeping = false;
               node.display.visible = true;
               deltaX = weapon.activeX - node.display.displayObject["body"].x;
               deltaY = weapon.activeY - node.display.displayObject["body"].y;
               node.display.displayObject["body"].x += deltaX * 0.2;
               node.display.displayObject["body"].y += deltaY * 0.2;
               if(Math.abs(deltaX) <= 0.3)
               {
                  node.display.displayObject["body"].x = weapon.activeX;
                  node.display.displayObject["body"].y = weapon.activeY;
                  weapon.state = "selection";
               }
               break;
            case "retract":
               deltaX = -8 - node.display.displayObject["body"].x;
               deltaY = -node.display.displayObject["body"].y;
               node.display.displayObject["body"].x += deltaX * 0.2;
               node.display.displayObject["body"].y += deltaY * 0.2;
               if(Math.abs(deltaX) <= 0.3)
               {
                  node.display.displayObject["body"].x = 0;
                  node.display.displayObject["body"].y = 0;
                  node.display.visible = false;
                  weapon.state = "inactive";
                  node.sleep.sleeping = true;
                  inputControlNode.weaponSlots.shut++;
                  if(inputControlNode.weaponSlots.shut == closeCount - 1)
                  {
                     shipNode.ship.unlock = true;
                  }
               }
               if(weapon.type == "scalpel")
               {
                  stopAudio(node.entity,"weaponFire");
               }
               break;
            case "active":
               if(shipNode.ship.unlock)
               {
                  currentRotateControl = inputControlNode.weaponSlots.active.get(RotateControl);
                  currentRotateControl.manualTargetRotation = NaN;
                  currentWeapon = _allWeapons.head;
                  activeWeapons = 0;
                  do
                  {
                     if(currentWeapon.weapon.state == "active")
                     {
                        activeWeapons++;
                     }
                     totalWeapons++;
                  }
                  while(currentWeapon = currentWeapon.next, currentWeapon);
                  if(activeWeapons > 1)
                  {
                     currentWeapon = _allWeapons.head;
                     activeWeapon = group.shellApi.getUserField("activeWeapon",group.shellApi.island);
                     do
                     {
                        if(activeWeapon != weapon.type)
                        {
                           weapon.state = "retract";
                        }
                     }
                     while(currentWeapon = currentWeapon.next, currentWeapon);
                  }
                  if(inputControlNode.weaponSlots.shut == closeCount - 1 || totalWeapons == 1)
                  {
                     shipNode.ship.unlock = false;
                     shipNode.ship.locked = false;
                  }
               }
         }
      }
      
      private function playAudio(entity:Entity, action:String, loop:Boolean = false) : void
      {
         var actions:Dictionary = null;
         var soundData:SoundData = null;
         var audio:Audio = entity.get(Audio);
         if(audio)
         {
            actions = audio.currentActions;
            soundData = actions[action];
            if(soundData != null)
            {
               audio.play(soundData.asset,loop,["effects","position"]);
            }
         }
      }
      
      private function stopAudio(entity:Entity, action:String) : void
      {
         var actions:Dictionary = null;
         var soundData:SoundData = null;
         var audio:Audio = entity.get(Audio);
         if(audio)
         {
            actions = audio.currentActions;
            soundData = actions[action];
            if(soundData != null)
            {
               audio.stop(soundData.asset);
            }
         }
      }
      
      override public function removeFromEngine(systemManager:Engine) : void
      {
         systemManager.releaseNodeList(WeaponSelectionNode);
         systemManager.releaseNodeList(ShipMotionNode);
         _weaponInputControlNodes = null;
         _shipMotionNode = null;
         _allWeapons = null;
         super.removeFromEngine(systemManager);
      }
   }
}

