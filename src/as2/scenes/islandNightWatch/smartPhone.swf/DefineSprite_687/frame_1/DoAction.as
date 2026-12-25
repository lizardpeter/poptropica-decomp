function dialog($who, $event)
{
   _parent.freezeControls = false;
   npc.coordinates.x = -5;
   npc.coordinates.y = 0;
   npc.localToGlobal(npc.coordinates);
   npc.talkHeight = 130;
   char.coordinates.x = -5;
   char.coordinates.y = 0;
   char.localToGlobal(char.coordinates);
   char.talkHeight = 80;
   delete npc.onPress;
   delete npc.onRelease;
   delete npc.onReleaseOutside;
   delete char.onPress;
   delete char.onRelease;
   delete char.onReleaseOutside;
   _root.sayDepth = _root.popupDepth + 10;
   _root.camera.scene.pausedGame = false;
   _parent.freezeControls = true;
   switch($who)
   {
      case "mallManager":
         switch($event)
         {
            case "call":
               this.enableEndCall();
               if(_parent.mallManager_callNum == 0)
               {
                  _parent.mallManager_callNum++;
                  _root.manualSay(npc, "What time is it?\nI'm getting ready for bed!");
                  npc.sayFunction = function()
                  {
                     _root.manualSay(char, "Oh, never mind.");
                     char.sayFunction = function()
                     {
                        delete char.sayFunction;
                        delete npc.sayFunction;
                        _global.setTimeout(Delegate.create(this, hangUp), 600);
                     };
                  };
               }
               else if(_parent.mallManager_callNum == 1)
               {
                  _parent.mallManager_callNum++;
                  _root.manualSay(npc, "Don't call unless\nthere's an emergency!");
                  npc.sayFunction = function()
                  {
                     delete npc.sayFunction;
                     _global.setTimeout(Delegate.create(this, hangUp), 600);
                  };
               }
               else
               {
                  hangUp();
               }
               break;
         }
         break;
      case "printShopOwner":
         switch($event)
         {
            case "call":
               this.enableEndCall();
               if(_parent.printShopOwner_callNum == 0)
               {
                  _parent.printShopOwner_callNum++;
                  _root.manualSay(npc, "Hey, I'm just sitting\nin my apartment\nwatching the game!");
                  npc.sayFunction = function()
                  {
                     _root.manualSay(char, "Oh, sorry to bother you!\nGood night!");
                     char.sayFunction = function()
                     {
                        delete char.sayFunction;
                        delete npc.sayFunction;
                        _global.setTimeout(Delegate.create(this, hangUp), 600);
                     };
                  };
               }
               else if(_parent.printShopOwner_callNum == 1)
               {
                  _parent.printShopOwner_callNum++;
                  _root.manualSay(npc, "I'll probably fall asleep\nin my chair!");
                  npc.sayFunction = function()
                  {
                     delete npc.sayFunction;
                     _global.setTimeout(Delegate.create(this, hangUp), 600);
                  };
               }
               else
               {
                  hangUp();
               }
               break;
         }
         break;
      case "sportsShopOwner":
         switch($event)
         {
            case "call":
               if(_parent.alertStatus() != 1)
               {
                  this.enableEndCall();
                  if(_parent.sportsShopOwner_callNum == 0)
                  {
                     _parent.sportsShopOwner_callNum++;
                     _root.manualSay(npc, "Is everything in\nmy shop OK?");
                     npc.sayFunction = function()
                     {
                        _root.manualSay(char, "Yes, everything is fine.");
                        char.sayFunction = function()
                        {
                           _root.manualSay(npc, "When was the last time\nyou checked on it?");
                           npc.sayFunction = function()
                           {
                              _root.manualSay(char, "Uhh, not to worry!\n");
                              char.sayFunction = function()
                              {
                                 delete char.sayFunction;
                                 delete npc.sayFunction;
                                 _global.setTimeout(Delegate.create(this, hangUp), 600);
                              };
                           };
                        };
                     };
                  }
                  else if(_parent.sportsShopOwner_callNum == 1)
                  {
                     _parent.sportsShopOwner_callNum++;
                     _root.manualSay(npc, "Call me if there's\na disturbance at my shop!");
                     npc.sayFunction = function()
                     {
                        delete npc.sayFunction;
                        _global.setTimeout(Delegate.create(this, hangUp), 600);
                     };
                  }
                  else
                  {
                     _root.manualSay(npc, "You're calling again?\nHas something happened?");
                     npc.sayFunction = function()
                     {
                        delete npc.sayFunction;
                        _global.setTimeout(Delegate.create(this, hangUp), 600);
                     };
                  }
               }
               else
               {
                  _parent.freezeControls = true;
                  _root.takeClick._visible = true;
                  if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_openedSafe"))
                  {
                     _root.manualSay(npc, "Has there been a\nbreak in?!");
                     npc.sayFunction = function()
                     {
                        _root.manualSay(npc, "Quick, go to the shop and\nsee if my baby is safe.");
                        npc.sayFunction = function()
                        {
                           _root.manualSay(npc, "It's the T206 Honus Wagner,\nthe most valuable baseball\ncard in the world.");
                           npc.sayFunction = function()
                           {
                              _root.manualSay(npc, "I keep it in a safe\nbehind the statue.");
                              npc.sayFunction = function()
                              {
                                 _root.manualSay(npc, "The combination is\n6723");
                                 npc.sayFunction = function()
                                 {
                                    delete npc.sayFunction;
                                    _global.setTimeout(Delegate.create(this, hangUp), 600);
                                 };
                              };
                           };
                        };
                     };
                  }
                  else
                  {
                     _root.manualSay(npc, "Whew!\nI got all worked up\nover nothing.");
                     npc.sayFunction = function()
                     {
                        _root.manualSay(npc, "Since I see that it hasn't\nbeen stolen, you can put\nthe card back in the safe.");
                        npc.sayFunction = function()
                        {
                           delete npc.sayFunction;
                           _global.setTimeout(Delegate.create(this, hangUp), 600);
                        };
                     };
                  }
               }
               break;
            case "openedSafe":
               _parent.freezeControls = true;
               _root.takeClick._visible = true;
               _root.manualSay(npc, "Whew!\nI got all worked up\nover nothing.");
               npc.sayFunction = function()
               {
                  _root.manualSay(npc, "Since I see that it hasn't\nbeen stolen, you can put\nthe card back in the safe.");
                  npc.sayFunction = function()
                  {
                     delete npc.sayFunction;
                     _global.setTimeout(Delegate.create(this, hangUp), 600);
                  };
               };
               break;
            case "leavingWithCard":
               _root.manualSay(npc, "Hey!\nPut that card back!");
               npc.sayFunction = function()
               {
                  delete npc.sayFunction;
                  _global.setTimeout(Delegate.create(this, hangUp), 600);
               };
               break;
         }
         break;
      case "petShopOwner":
         switch($event)
         {
            case "call":
               if(_parent.alertStatus() != 5)
               {
                  this.enableEndCall();
                  if(_parent.petShopOwner_callNum == 0)
                  {
                     _parent.petShopOwner_callNum++;
                     _root.manualSay(npc, "Are my animals OK?");
                     npc.sayFunction = function()
                     {
                        _root.manualSay(char, "Yes, they are fine.");
                        char.sayFunction = function()
                        {
                           _root.manualSay(npc, "You might want to\ncheck on the coral snake.");
                           npc.sayFunction = function()
                           {
                              _root.manualSay(npc, "He gets out of the cage\nnow and then.");
                              npc.sayFunction = function()
                              {
                                 delete char.sayFunction;
                                 delete npc.sayFunction;
                                 _global.setTimeout(Delegate.create(this, hangUp), 600);
                              };
                           };
                        };
                     };
                  }
                  else if(_parent.petShopOwner_callNum == 1)
                  {
                     _parent.petShopOwner_callNum++;
                     _root.manualSay(npc, "I'm in the middle of a\npoker game here!");
                     npc.sayFunction = function()
                     {
                        _root.manualSay(npc, "Only call me if\nthere's an emergency!");
                        npc.sayFunction = function()
                        {
                           delete npc.sayFunction;
                           _global.setTimeout(Delegate.create(this, hangUp), 600);
                        };
                     };
                  }
                  else
                  {
                     _root.manualSay(npc, "You again? You're really\nmessing up my concentration!");
                     npc.sayFunction = function()
                     {
                        delete npc.sayFunction;
                        _global.setTimeout(Delegate.create(this, hangUp), 600);
                     };
                  }
               }
               else
               {
                  _parent.freezeControls = true;
                  _root.takeClick._visible = true;
                  if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_snakeIsMissing"))
                  {
                     _root.manualSay(npc, "Did little Eddie get\nloose again?");
                     npc.sayFunction = function()
                     {
                        _root.manualSay(npc, "He might just be hiding\nbehind his favorite rock.");
                        npc.sayFunction = function()
                        {
                           _root.manualSay(npc, "Go check it out.");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     };
                  }
                  else if(!_root.camera.scene.char.avatar.checkEvent("nightwatch_fedSnake"))
                  {
                     _root.manualSay(npc, "Is Eddie,\nmy snake there?");
                     npc.sayFunction = function()
                     {
                        delete npc.sayFunction;
                        _root.manualSay(char, "He's gone.");
                        char.sayFunction = function()
                        {
                           delete char.sayFunction;
                           _root.manualSay(npc, "He must be hungry.");
                           npc.sayFunction = function()
                           {
                              _root.manualSay(npc, "If you can find one of\nhis favorite snacks, I'm sure\nhe'll come right back to you.");
                              npc.sayFunction = function()
                              {
                                 _root.manualSay(npc, "Just don't use any\nof my birds!");
                                 npc.sayFunction = function()
                                 {
                                    delete npc.sayFunction;
                                    _global.setTimeout(Delegate.create(this, hangUp), 600);
                                 };
                              };
                           };
                        };
                     };
                  }
                  else
                  {
                     _root.manualSay(npc, "Let me guess, he's eaten\nbut you still can't catch him.");
                     npc.sayFunction = function()
                     {
                        _root.manualSay(npc, "Don't worry about it.\nI'm sure he's just looking\nfor a place to nap.");
                        npc.sayFunction = function()
                        {
                           _root.manualSay(npc, "I'll get him in the morning.");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     };
                  }
               }
               break;
            case "snakeGone":
               _parent.freezeControls = true;
               _root.takeClick._visible = true;
               _root.manualSay(npc, "Is Eddie,\nmy snake there?");
               npc.sayFunction = function()
               {
                  delete npc.sayFunction;
                  _root.manualSay(char, "He's gone.");
                  char.sayFunction = function()
                  {
                     delete char.sayFunction;
                     _root.manualSay(npc, "He must be hungry.");
                     npc.sayFunction = function()
                     {
                        _root.manualSay(npc, "If you can find one of\nhis favorite snacks, I'm sure\nhe'll come right back to you.");
                        npc.sayFunction = function()
                        {
                           _root.manualSay(npc, "Just don't use any\nof my birds!");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     };
                  };
               };
               break;
            case "fedSnake":
               _parent.freezeControls = true;
               _root.takeClick._visible = true;
               _root.manualSay(npc, "Let me guess, he's eaten\nbut you still can't catch him.");
               npc.sayFunction = function()
               {
                  _root.manualSay(npc, "Don't worry about it.\nI'm sure he's just looking\nfor a place to nap.");
                  npc.sayFunction = function()
                  {
                     _root.manualSay(npc, "I'll get him in the morning.");
                     npc.sayFunction = function()
                     {
                        delete npc.sayFunction;
                        _global.setTimeout(Delegate.create(this, hangUp), 600);
                     };
                  };
               };
               break;
         }
         break;
      case "securityGuard":
         switch($event)
         {
            case "call":
               switch(_parent.alertStatus())
               {
                  case 0:
                     _root.manualSay(npc, "All quiet, eh?");
                     npc.sayFunction = function()
                     {
                        _root.manualSay(npc, "Give me a call\nif anything strange happens.");
                        npc.sayFunction = function()
                        {
                           delete npc.sayFunction;
                           _global.setTimeout(Delegate.create(this, hangUp), 600);
                        };
                     };
                     break;
                  case 1:
                     if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert1_sp"))
                     {
                        _root.manualSay(char, "Seems that some\nboxes were overturned\nat Slugger's Athletic Keepsakes.");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "Suspicious.");
                           npc.sayFunction = function()
                           {
                              _root.manualSay(npc, "You should call\nthe shop owner and see\nif he knows what's going on.");
                              npc.sayFunction = function()
                              {
                                 delete npc.sayFunction;
                                 _global.setTimeout(Delegate.create(this, hangUp), 600);
                              };
                           };
                        };
                     }
                     else
                     {
                        _root.manualSay(char, "There has been a\nsecurity alert at\nSlugger's Athletic Keepsakes.");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "A security alert?\nTake a look at the security cameras\nto see what's happening.");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     }
                     break;
                  case 2:
                     if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert2_sp"))
                     {
                        _root.manualSay(char, "It's odd that\nthe light is on\nat Giuseppe's Toys.");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "It could just be a glitch.");
                           npc.sayFunction = function()
                           {
                              _root.manualSay(npc, "But you'd better check\nto be sure.");
                              npc.sayFunction = function()
                              {
                                 delete npc.sayFunction;
                                 _global.setTimeout(Delegate.create(this, hangUp), 600);
                              };
                           };
                        };
                     }
                     else
                     {
                        _root.manualSay(char, "There has been a\nsecurity alert at\nGiuseppe's Toys.");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "A security alert?\nTake a look at the security cameras\nto see what's happening.");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     }
                     break;
                  case 3:
                     if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert3_sp"))
                     {
                        _root.manualSay(char, "Yikes, there's smoke\nat Sizzle tanning salon!");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "I think I know what's\ngoing on there.");
                           npc.sayFunction = function()
                           {
                              _root.manualSay(npc, "You won't believe it unless\nyou see it with your own eyes.");
                              npc.sayFunction = function()
                              {
                                 delete npc.sayFunction;
                                 _global.setTimeout(Delegate.create(this, hangUp), 600);
                              };
                           };
                        };
                     }
                     else
                     {
                        _root.manualSay(char, "There has been a\nsecurity alert at\nSizzle tanning salon.");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "A security alert?\nTake a look at the security cameras\nto see what's happening.");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     }
                     break;
                  case 4:
                     if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert4_sp"))
                     {
                        _root.manualSay(char, "The feed cut out\nfrom Good Deals Electronics.");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "Somebody is inside the mall...\nand they don't want you to\nsee what happened there!");
                           npc.sayFunction = function()
                           {
                              _root.manualSay(npc, "Go check it out!");
                              npc.sayFunction = function()
                              {
                                 delete npc.sayFunction;
                                 _global.setTimeout(Delegate.create(this, hangUp), 600);
                              };
                           };
                        };
                     }
                     else
                     {
                        _root.manualSay(char, "There has been a\nsecurity alert at\nGood Deals Electronics.");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "A security alert?\nTake a look at the security cameras\nto see what's happening.");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     }
                     break;
                  case 5:
                     if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert5_sp"))
                     {
                        _root.manualSay(char, "I think the snake\nhas escaped the cage.");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "Yikes! The coral\nsnake is loose!");
                           npc.sayFunction = function()
                           {
                              _root.manualSay(npc, "You should call\nthe pet store owner\nimmediately!");
                              npc.sayFunction = function()
                              {
                                 delete npc.sayFunction;
                                 _global.setTimeout(Delegate.create(this, hangUp), 600);
                              };
                           };
                        };
                     }
                     else
                     {
                        _root.manualSay(char, "There has been a\nsecurity alert at\nCrawlmart pet store.");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "A security alert?\nTake a look at the security cameras\nto see what's happening.");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     }
                     break;
                  case 6:
                     if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert6_sp"))
                     {
                        _root.manualSay(char, "We lost the camera at\nCarnival Costumes!");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "I don't like this one bit.");
                           npc.sayFunction = function()
                           {
                              _root.manualSay(npc, "We've lost two\nsecurity cameras\nin one night!");
                              npc.sayFunction = function()
                              {
                                 delete npc.sayFunction;
                                 _global.setTimeout(Delegate.create(this, hangUp), 600);
                              };
                           };
                        };
                     }
                     else
                     {
                        _root.manualSay(char, "There has been a\nsecurity alert at\nCarnival Costumes.");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "A security alert?\nTake a look at the security cameras\nto see what's happening.");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     }
                     break;
                  case 7:
                     if(_root.camera.scene.char.avatar.checkEvent("nightwatch_alert7_sp"))
                     {
                        _root.manualSay(char, "Just saw the cat\nburglar at Printfax!");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "I knew he was trying\nto keep you from\ninvestigating in there!");
                           npc.sayFunction = function()
                           {
                              _root.manualSay(npc, "I smell a rat.");
                              npc.sayFunction = function()
                              {
                                 delete npc.sayFunction;
                                 _global.setTimeout(Delegate.create(this, hangUp), 600);
                              };
                           };
                        };
                     }
                     else
                     {
                        _root.manualSay(char, "There has been a\nsecurity alert at\nPrintfax.");
                        char.sayFunction = function()
                        {
                           delete char.sayFunciton;
                           _root.manualSay(npc, "A security alert?\nTake a look at the security cameras\nto see what's happening.");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     }
                     break;
               }
               break;
            case "foundPhone":
               _parent.freezeControls = true;
               _root.takeClick._visible = true;
               _root.manualSay(char, "Hello?");
               char.sayFunction = function()
               {
                  _root.manualSay(npc, "Thank goodness you\nfound my phone!");
                  npc.sayFunction = function()
                  {
                     _root.manualSay(npc, "I lost it during\nmy last shift.");
                     npc.sayFunction = function()
                     {
                        _root.manualSay(char, "What should I do with it?");
                        char.sayFunction = function()
                        {
                           _root.manualSay(npc, "If you're the new guard\non the job, you should\nhold on to it.");
                           npc.sayFunction = function()
                           {
                              _root.manualSay(npc, "It may come in handy,\nespecially since there\nare thieves about.");
                              npc.sayFunction = function()
                              {
                                 _root.manualSay(char, "Thieves? I didn't know\nthat this job was\ngoing to be dangerous.");
                                 char.sayFunction = function()
                                 {
                                    _root.manualSay(npc, "Never mind.\nLet me show you how\nto use this phone.");
                                    npc.sayFunction = function()
                                    {
                                       _root.camera.scene.char.avatar.completeEvent("nightwatch_viewedPhone");
                                       delete npc.sayFunction;
                                       delete char.sayFunction;
                                       reset();
                                       _parent.gotoState("home", true);
                                       _parent.homeScreen.showHelp();
                                    };
                                 };
                              };
                           };
                        };
                     };
                  };
               };
               break;
            case "sawSomeone":
               _root.manualSay(npc, "Maybe it's the energy drinks\ntalking, but I could have sworn\nI just saw someone!");
               npc.sayFunction = function()
               {
                  delete npc.sayFunction;
                  _global.setTimeout(Delegate.create(this, hangUp), 600);
               };
               break;
            case "aboutQuickCharger":
               _parent.freezeControls = true;
               _root.takeClick._visible = true;
               _root.manualSay(npc, "Whoever's in the mall is probably\ntrying to steal the new Quickcharger\ngadget before it's released to the public.");
               npc.sayFunction = function()
               {
                  _root.manualSay(npc, "Go to Macguffin's gadget store.");
                  npc.sayFunction = function()
                  {
                     _root.manualSay(npc, "If you stay still and wait\nfor the lights to turn off,\nyou might be able to ambush them!");
                     npc.sayFunction = function()
                     {
                        delete npc.sayFunction;
                        _global.setTimeout(Delegate.create(this, hangUp), 600);
                     };
                  };
               };
               break;
            case "hintWhoopzieCushion":
               _parent.freezeControls = true;
               _root.takeClick._visible = true;
               _root.manualSay(npc, "You're going to need something\nto startle the cat burglar!");
               npc.sayFunction = function()
               {
                  _root.manualSay(npc, "Maybe something funny\nthat makes noise, but has\nno other real purpose.");
                  npc.sayFunction = function()
                  {
                     delete npc.sayFunction;
                     _global.setTimeout(Delegate.create(this, hangUp), 600);
                  };
               };
               break;
            case "discoveredBackRoom":
               _parent.freezeControls = true;
               _root.takeClick._visible = true;
               _root.manualSay(char, "This is odd!");
               char.sayFunction = function()
               {
                  delete char.sayFunction;
                  _root.manualSay(npc, "Yes, very strange indeed.");
                  npc.sayFunction = function()
                  {
                     _root.manualSay(npc, "Someone pretending to be\nwhere they're not!");
                     npc.sayFunction = function()
                     {
                        _root.manualSay(npc, "Didn't the thief's shoes look familiar?");
                        npc.sayFunction = function()
                        {
                           _root.manualSay(npc, "Maybe if you can figure out where\nhe got them, you can catch him!");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     };
                  };
               };
               break;
            case "password":
               _parent.freezeControls = true;
               _root.takeClick._visible = true;
               _root.manualSay(char, "I'll never catch up\nwith him on foot!");
               char.sayFunction = function()
               {
                  delete char.sayFunction;
                  _root.manualSay(npc, "There's a scooter somewhere\nin the Mall Manager's office.");
                  npc.sayFunction = function()
                  {
                     _root.manualSay(npc, "The password is,\num... argh,\nI can never remember!");
                     npc.sayFunction = function()
                     {
                        _root.manualSay(npc, "It's a word,\nbut I always\nforget which word.");
                        npc.sayFunction = function()
                        {
                           _root.manualSay(npc, "Here, I'll send a list\nto your notes app.\nIt's one of these words.");
                           _parent.notePad.words._visible = true;
                           _root.camera.scene.char.avatar.completeEvent("nightwatch_receivedPasswordList");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     };
                  };
               };
               break;
            case "secondStore":
               _parent.freezeControls = true;
               _root.takeClick._visible = true;
               _root.manualSay(npc, "I didn't think much of it before,");
               npc.sayFunction = function()
               {
                  _root.manualSay(npc, "but I remember I started hearing\nthe noises in the walls the day after\nPreston signed the form for the new store.");
                  npc.sayFunction = function()
                  {
                     _root.manualSay(npc, "Maybe there's a clue\nin PrintFax.");
                     npc.sayFunction = function()
                     {
                        delete npc.sayFunction;
                        _global.setTimeout(Delegate.create(this, hangUp), 600);
                     };
                  };
               };
               break;
            case "fooled":
               _parent.freezeControls = true;
               _root.takeClick._visible = true;
               _root.manualSay(char, "I've been fooled!");
               char.sayFunction = function()
               {
                  delete char.sayFunction;
                  _root.manualSay(npc, "It looks like the\nreal thief was using\nthat robot to distract you.");
                  npc.sayFunction = function()
                  {
                     _root.manualSay(npc, "Sheesh, what a mess!\nHope you weren't hoping for\na long career as a security officer!");
                     npc.sayFunction = function()
                     {
                        delete npc.sayFunction;
                        _global.setTimeout(Delegate.create(this, hangUp), 600);
                     };
                  };
               };
               break;
            case "construction":
               _root.manualSay(npc, "That store has been\nunder construction forever!");
               npc.sayFunction = function()
               {
                  delete npc.sayFunction;
                  _global.setTimeout(Delegate.create(this, hangUp), 600);
               };
               break;
            case "photoCopy":
               _parent.freezeControls = true;
               _root.takeClick._visible = true;
               _root.manualSay(npc, "Wow!\nThat card must be\nworth a fortune!");
               npc.sayFunction = function()
               {
                  _root.manualSay(npc, "But what did he do\nwith the original?");
                  npc.sayFunction = function()
                  {
                     delete npc.sayFunction;
                     _global.setTimeout(Delegate.create(this, hangUp), 600);
                  };
               };
               break;
            case "suspectFound":
               _parent.freezeControls = true;
               _root.takeClick._visible = true;
               _root.manualSay(npc, "What is it? What do you see?");
               npc.sayFunction = function()
               {
                  _root.manualSay(char, "The safe is missing!");
                  delete npc.sayFunction;
                  char.sayFunction = function()
                  {
                     _root.manualSay(char, "It's like it\nfell out of the wall\ninto the store below!");
                     char.sayFunction = function()
                     {
                        delete char.sayFunction;
                        _root.manualSay(npc, "You need to break\nthe lock and get in there.");
                        npc.sayFunction = function()
                        {
                           _root.manualSay(npc, "There's a blowtorch behind the\npicture in the manager's office.");
                           npc.sayFunction = function()
                           {
                              delete npc.sayFunction;
                              _global.setTimeout(Delegate.create(this, hangUp), 600);
                           };
                        };
                     };
                  };
               };
         }
         break;
   }
}
function hangUp()
{
   reset();
   if(_parent.lastState == "contacts")
   {
      _parent.gotoState("contacts");
   }
   else
   {
      _parent.gotoState("home");
   }
}
function reset()
{
   delete this.onEnterFrame;
   delete _parent.onEnterFrame;
   _parent.freezeControls = false;
   _root.takeClick._visible = false;
   _root.useArrow();
   gotoAndPlay("reset");
   cD = 0;
   _root["say" + _root.sayDepth].removeMovieClip();
   delete _root.closePopupFunction;
}
function receiveCall($npc, $event)
{
   if(_parent.expanded == false)
   {
      _parent._parent.gotoAndPlay("ring");
   }
   button_accept._visible = false;
   button_cancel._visible = false;
   var _loc3_ = new MovieClipLoader();
   _loc3_.loadClip("char.swf", npc);
   _loc3_.loadClip("char.swf", char);
   updateName($npc);
   this.onEnterFrame = function()
   {
      if(npc.loadingFinished && char.loadingFinished)
      {
         initChars($npc);
         this.onEnterFrame = function()
         {
            cD++;
            if(cD >= 30)
            {
               delete this.onEnterFrame;
               npc.avatar.head.eyes.pupils.gotoAndStop(2);
               button_accept.onPress = function()
               {
                  updateName($npc);
                  delete button_accept.onPress;
                  cD = 0;
                  _parent.onEnterFrame = function()
                  {
                     if(cD >= 10)
                     {
                        delete _parent.onEnterFrame;
                        dialog($npc, $event);
                     }
                     else
                     {
                        cD++;
                     }
                  };
                  gotoAndStop("show");
                  updateName($npc);
               };
               button_accept._visible = true;
               button_cancel._visible = true;
            }
         };
      }
   };
   _parent.gotoState("faceTime");
   _parent.freezeControls = true;
}
function loadCall($npc, $callingYou)
{
   if(_parent.expanded == false)
   {
      _parent._parent.gotoAndPlay("ring");
   }
   if($callingYou == false)
   {
      gotoAndStop(2);
   }
   var _loc4_ = true;
   switch($npc)
   {
      case "mallManager":
         if(_parent.mallManager_callNum >= _parent.mallManager_callMAX || _root.camera.scene.char.avatar.checkItem(1033))
         {
            _loc4_ = false;
         }
         break;
      case "printShopOwner":
         if(_parent.printShopOwner_callNum >= _parent.printShopOwner_callMAX || _root.camera.scene.char.avatar.checkEvent("nightwatch_sawBackRoom") == true || _root.camera.scene.char.avatar.checkItem(1033))
         {
            _loc4_ = false;
         }
         break;
      case "sportsShopOwner":
         if(_parent.sportsShopOwner_callNum >= _parent.sportsShopOwner_callMAX && _parent.alertStatus() != 1 || _root.camera.scene.char.avatar.checkItem(1033))
         {
            _loc4_ = false;
         }
         break;
      case "petShopOwner":
         if(_parent.petShopOwner_callNum >= _parent.petShopOwner_callMAX || _root.camera.scene.char.avatar.checkItem(1033))
         {
            _loc4_ = false;
         }
         break;
      case "securityGuard":
         if(_root.camera.scene.char.avatar.checkItem(1033))
         {
            _loc4_ = false;
         }
         break;
   }
   updateName($npc);
   if(_loc4_ == true)
   {
      _loc5_ = new MovieClipLoader();
      _loc5_.loadClip("char.swf", npc);
      _loc5_.loadClip("char.swf", char);
      this.onEnterFrame = function()
      {
         if(npc.loadingFinished && char.loadingFinished)
         {
            initChars($npc);
            this.onEnterFrame = function()
            {
               cD++;
               if(cD >= 30)
               {
                  delete this.onEnterFrame;
                  npc.avatar.head.eyes.pupils.gotoAndStop(2);
                  if($callingYou == false)
                  {
                     cD = 0;
                     _parent.onEnterFrame = function()
                     {
                        if(cD >= 10)
                        {
                           delete _parent.onEnterFrame;
                           dialog($npc, "call");
                        }
                        else
                        {
                           cD++;
                        }
                     };
                     gotoAndStop("show");
                     updateName($npc);
                  }
               }
            };
         }
      };
   }
   _parent.gotoState("faceTime");
}
function initChars($npc)
{
   switch($npc)
   {
      case "mallManager":
         npc.createNPC(0, 0, 0, 0, "specific", 1, 1, 9531729, 4536617, "squint", 19, "oldsherpa", 1, "nw_manager", "pangel", "pangel", 1, 1, 1, "mthtownie02");
         char.createNPC(0, 0, 0, 0, "specific", 1, 1, 9531729, 4536617, "open", 19, 1, "nw_manager", "sears3", "nw_manager", "nw_manager", 1, 1, 1, 1);
         break;
      case "printShopOwner":
         npc.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 4536617, "casual", 6, "shadow2", 1, "swaziguy2", "mthannie", "birthday_3", 1, 1, "nw_print", 1);
         char.createNPC(0, 0, 0, 0, "specific", 1, 1, 9531729, 4536617, "open", 19, 1, "nw_manager", "sears3", "nw_manager", "nw_manager", 1, 1, 1, 1);
         break;
      case "sportsShopOwner":
         npc.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 13277301, 8150886, 1, 390, "nw_sportsowner", 1, "nw_sportsowner", "nw_sportsowner", 2, 1, 1, "nw_sportsowner", 1);
         char.createNPC(0, 0, 0, 0, "specific", 1, 1, 9531729, 4536617, "open", 19, 1, "nw_manager", "sears3", "nw_manager", "nw_manager", 1, 1, 1, 1);
         break;
      case "petShopOwner":
         npc.createNPC(0, 0, 0, 0, "specific", 1, 1, 16297345, 12956314, 1, 132, "scuffmarks", 1, "nw_petshopowner", "nw_petshopowner", "astrozone", 1, 1, 1, 1);
         char.createNPC(0, 0, 0, 0, "specific", 1, 1, 9531729, 4536617, "open", 19, 1, "nw_manager", "sears3", "nw_manager", "nw_manager", 1, 1, 1, 1);
         break;
      case "securityGuard":
         npc.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 10066329, "open", 17, "wwrough", "tyson", "realityteen", "securityguard1", "securityguard1", 1, 1, "securityguard1", "securityguard1");
         char.createNPC(0, 0, 0, 0, "specific", 1, 1, 9531729, 4536617, "open", 19, 1, "nw_manager", "sears3", "nw_manager", "nw_manager", 1, 1, 1, 1);
         break;
   }
   bg.gotoAndStop($npc);
   npc.avatar.nextFrame();
   npc.nextFrame();
   char.avatar.nextFrame();
   char.nextFrame();
   var _loc3_ = _parent._parent._parent.char.avatar.getLook();
   var _loc4_ = _loc3_.split(",");
   char.avatar.setLook(_loc4_);
   npc.coordinates.x = -5;
   npc.coordinates.y = 0;
   npc.localToGlobal(npc.coordinates);
   npc.talkHeight = 130;
   char.coordinates.x = -5;
   char.coordinates.y = 0;
   char.localToGlobal(char.coordinates);
   char.talkHeight = 80;
   _root.sayDepth = _root.popupDepth + 10;
   _root.camera.scene.pausedGame = false;
}
function updateName($npc)
{
   switch($npc)
   {
      case "mallManager":
         nameTXT.text = "Mall Manager";
         break;
      case "printShopOwner":
         nameTXT.text = "Print Shop Owner";
         break;
      case "sportsShopOwner":
         nameTXT.text = "Slugger's Owner";
         break;
      case "petShopOwner":
         nameTXT.text = "Pet Shop Owner";
         break;
      case "securityGuard":
         nameTXT.text = "Home";
         break;
   }
}
var cD = 0;
stop();
