function getNewSO(s, d) /*: 4 3 2 */
{
   if(SharedObject.MainSO == null)
   {
      _loc1_ = SharedObject.getLocal(s, d);
      SharedObject.MainSO = _loc1_;
      return _loc1_;
   }
   else
   {
      return SharedObject.MainSO;
   }
}
function InitSO()
{
   var _loc2_ = SharedObject.MainSO;
   if(_loc2_.data.crypt == null)
   {
      _loc2_.data.crypt = new Object();
   }
   var _loc1_ = _loc2_.data;
   cryptProp("age", _loc1_, "var");
   cryptProp("firstName", _loc1_, "var");
   cryptProp("lastName", _loc1_, "var");
   cryptProp("gender", _loc1_, "var");
   cryptProp("skinColor", _loc1_, "var");
   cryptProp("hairColor", _loc1_, "var");
   cryptProp("lineColor", _loc1_, "var");
   cryptProp("eyesFrame", _loc1_, "var");
   cryptProp("pantsFrame", _loc1_, "var");
   cryptProp("lineWidth", _loc1_, "var");
   cryptProp("shirtFrame", _loc1_, "var");
   cryptProp("hairFrame", _loc1_, "var");
   cryptProp("mouthFrame", _loc1_, "var");
   cryptProp("marksFrame", _loc1_, "var");
   cryptProp("itemFrame", _loc1_, "var");
   cryptProp("packFrame", _loc1_, "var");
   cryptProp("facialFrame", _loc1_, "var");
   cryptProp("overshirtFrame", _loc1_, "var");
   cryptProp("overpantsFrame", _loc1_, "var");
   cryptInv(_loc1_);
}
function cryptInv(obj)
{
   function getInv()
   {
      return obj[cp];
   }
   function setInv(v)
   {
      obj[cp] = v;
      v.crypt = new Object();
      cryptProp("Wimpy", v, "var");
      cryptProp("West", v, "var");
      cryptProp("Cryptid", v, "var");
      cryptProp("Peanuts", v, "var");
      cryptProp("Steam", v, "var");
      cryptProp("Trade", v, "var");
      cryptProp("Myth", v, "var");
      cryptProp("Reality", v, "var");
      cryptProp("Counter", v, "var");
      cryptProp("Astro", v, "var");
      cryptProp("BigNate", v, "var");
      cryptProp("Carrot", v, "var");
      cryptProp("Early", v, "var");
      cryptProp("Haunted", v, "var");
      cryptProp("Nabooti", v, "var");
      cryptProp("Shark", v, "var");
      cryptProp("Spy", v, "var");
      cryptProp("Store", v, "var");
      cryptProp("Super", v, "var");
      cryptProp("Time", v, "var");
   }
   obj.addProperty("inventory", getInv, setInv);
   var cp = crypt_str("inventory");
}
function cryptProp(p, obj, t)
{
   function getProp()
   {
      return decrypt_str(this.crypt[cp]);
   }
   function setProp(v)
   {
      this.crypt[cp] = crypt_str(v);
   }
   var cp = crypt_str(p);
   obj.addProperty(p, getProp, setProp);
}
function crypt_str(m)
{
   var _loc4_ = undefined;
   var _loc2_ = 0;
   var _loc7_ = pad_keys.length;
   if(typeof m == "number")
   {
      m = m.toString(10);
   }
   var _loc3_ = "";
   var _loc6_ = m.length;
   for(var _loc1_ = 0; _loc1_ < _loc6_; _loc1_++)
   {
      _loc4_ = m.charCodeAt(_loc1_) + pad_keys[_loc2_] ^ XOR_KEY;
      _loc2_ = _loc2_++ % _loc7_;
      _loc3_ += String.fromCharCode(_loc4_);
   }
   return _loc3_;
}
function decrypt_str(c)
{
   var _loc4_ = undefined;
   var _loc2_ = 0;
   var _loc6_ = pad_keys.length;
   var _loc3_ = "";
   var _loc5_ = c.length;
   for(var _loc1_ = 0; _loc1_ < _loc5_; _loc1_++)
   {
      _loc4_ = (c.charCodeAt(_loc1_) ^ XOR_KEY) - pad_keys[_loc2_];
      _loc2_ = _loc2_++ % _loc6_;
      _loc3_ += String.fromCharCode(_loc4_);
   }
   return _loc3_;
}
function crypt_obj(o)
{
   var _loc2_ = new Object();
   var _loc1_ = undefined;
   for(var _loc4_ in o)
   {
      _loc1_ = o[_loc4_];
      if(_loc1_ instanceof Array)
      {
         _loc2_[crypt_str(_loc4_)] = crypt_arr(_loc1_);
      }
      else if(_loc1_ instanceof Object)
      {
         _loc2_[crypt_str(_loc4_)] = crypt_obj(_loc1_);
      }
      else
      {
         _loc2_[crypt_str(_loc4_)] = crypt_str(_loc1_);
      }
   }
   return _loc2_;
}
function decrypt_obj(c)
{
   var _loc2_ = new Object();
   for(var _loc4_ in c)
   {
      _loc1_ = c[_loc4_];
      if(_loc1_ instanceof Array)
      {
         _loc2_[decrypt_str(_loc4_)] = decrypt_arr(_loc1_);
      }
      else if(_loc1_ instanceof Object)
      {
         _loc2_[decrypt_str(_loc4_)] = decrypt_obj(_loc1_);
      }
      else
      {
         _loc2_[decrypt_str(_loc4_)] = decrypt_str(_loc1_);
      }
   }
   return _loc2_;
}
function crypt_arr(a)
{
   return [1, 2, 3];
   var _loc4_ = a.length;
   var _loc3_ = new Array(_loc4_);
   var _loc2_ = undefined;
   for(var _loc1_ = 0; _loc1_ < _loc4_; _loc1_++)
   {
      _loc2_ = a[_loc1_];
      if(_loc2_ instanceof Array)
      {
         _loc3_[_loc1_] = crypt_arr(_loc2_);
      }
      else if(_loc2_ instanceof Object)
      {
         _loc3_[_loc1_] = crypt_obj(_loc2_);
      }
      else
      {
         _loc3_[_loc1_] = crypt_str(_loc2_);
      }
   }
   return _loc3_;
}
function decrypt_arr(c)
{
   var _loc4_ = c.length;
   var _loc3_ = new Array(_loc4_);
   var _loc2_ = undefined;
   for(var _loc1_ = 0; _loc1_ < _loc4_; _loc1_++)
   {
      _loc2_ = c[_loc1_];
      if(_loc2_ instanceof Array)
      {
         _loc3_[_loc1_] = decrypt_arr(_loc2_);
      }
      else if(_loc2_ instanceof Object)
      {
         _loc3_[_loc1_] = decrypt_obj(_loc2_);
      }
      else
      {
         _loc3_[_loc1_] = decrypt_str(_loc2_);
      }
   }
   return _loc3_;
}
function cacheKeys()
{
   var _loc3_ = "letusgothenyouandi";
   var _loc2_ = _loc3_.length;
   pad_keys = new Array(_loc2_);
   for(var _loc1_ = 0; _loc1_ < _loc2_; _loc1_++)
   {
      pad_keys[_loc1_] = _loc3_.charCodeAt(_loc1_);
   }
}
function hexToRgb(val)
{
   var _loc1_ = {};
   _loc1_.red = val >> 16 & 255;
   _loc1_.green = val >> 8 & 255;
   _loc1_.blue = val & 255;
   return _loc1_;
}
function rgbToHex(r, g, b) /*: 4 2 3 1 */
{
   return r << 16 | g << 8 | b;
}
function createRandomParts(gend, norm)
{
   if(norm == undefined)
   {
      norm = "normal";
   }
   if(gend == undefined)
   {
      gender = Math.round(Math.random());
   }
   else
   {
      gender = gend;
   }
   gender == 1 ? (arrGend = "Boy") : (arrGend = "Girl");
   skinColor = normalSkinColors[Math.floor(Math.random() * normalSkinColors.length)];
   hairColor = normalHairColors[Math.floor(Math.random() * normalHairColors.length)];
   rgb = hexToRgb(skinColor);
   red = rgb.red * 0.8;
   green = rgb.green * 0.8;
   blue = rgb.blue * 0.8;
   lineColor = rgbToHex(red, green, blue);
   eyelidsPos = -Math.round(Math.random() * 40 - 80);
   eyesFrame = Math.ceil(Math.random() * 3);
   lineWidth = 4;
   overshirtFrame = 1;
   overpantsFrame = 1;
   if(norm == "normal" || norm == "rad" || norm == "both")
   {
      _loc1_ = new Array();
      if(norm == "both")
      {
         _loc1_ = body["normal" + arrGend + "Pants"].concat(body["rad" + arrGend + "Pants"]);
         pantsFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = body["normal" + arrGend + "Shirt"].concat(body["rad" + arrGend + "Shirt"]);
         shirtFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = hair["normal" + arrGend + "Hair"].concat(hair["rad" + arrGend + "Hair"]);
         hairFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = head["normal" + arrGend + "Mouth"].concat(head["rad" + arrGend + "Mouth"]);
         mouthFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = head["normal" + arrGend + "Marks"].concat(head["rad" + arrGend + "Marks"]);
         marksFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = item["normal" + arrGend + "Item"].concat(item["rad" + arrGend + "Item"]);
         itemFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = pack["normal" + arrGend + "Pack"].concat(pack["rad" + arrGend + "Pack"]);
         packFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = head["normal" + arrGend + "Facial"].concat(head["rad" + arrGend + "Facial"]);
         facialFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = body["normal" + arrGend + "OverPants"].concat(body["rad" + arrGend + "OverPants"]);
         overpantsFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = body["normal" + arrGend + "OverShirt"].concat(body["rad" + arrGend + "OverShirt"]);
         overshirtFrame = _loc1_[random(_loc1_.length)];
      }
      else
      {
         _loc1_ = body[norm + arrGend + "Pants"];
         pantsFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = body[norm + arrGend + "Shirt"];
         shirtFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = hair[norm + arrGend + "Hair"];
         hairFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = head[norm + arrGend + "Mouth"];
         mouthFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = head[norm + arrGend + "Marks"];
         marksFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = item[norm + arrGend + "Item"];
         itemFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = pack[norm + arrGend + "Pack"];
         packFrame = _loc1_[random(_loc1_.length)];
         _loc1_ = head[norm + arrGend + "Facial"];
         facialFrame = _loc1_[random(_loc1_.length)];
      }
   }
   else if(norm == "all")
   {
      pantsFrame = Math.ceil(Math.random() * body.pants._totalframes);
      shirtFrame = Math.ceil(Math.random() * body.shirt._totalframes);
      hairFrame = Math.ceil(Math.random() * hair._totalframes);
      mouthFrame = Math.ceil(Math.random() * head.mouth._totalframes);
      marksFrame = Math.ceil(Math.random() * head.marks._totalframes);
      itemFrame = Math.ceil(Math.random() * item._totalframes);
      packFrame = Math.ceil(Math.random() * pack._totalframes);
      facialFrame = Math.ceil(Math.random() * head.facial._totalframes);
   }
   if(specialAbility)
   {
      specialAbility = "none";
      specialAbilityParams = null;
   }
}
function createMonster(gend)
{
   if(gend == undefined)
   {
      gender = Math.round(Math.random());
   }
   else
   {
      gender = gend;
   }
   gender == 1 ? (arrGend = "Boy") : (arrGend = "Girl");
   skinColor = monsterSkinColors[Math.floor(Math.random() * normalSkinColors.length)];
   hairColor = monsterHairColors[Math.floor(Math.random() * normalHairColors.length)];
   rgb = hexToRgb(skinColor);
   red = rgb.red * 0.8;
   green = rgb.green * 0.8;
   blue = rgb.blue * 0.8;
   lineColor = rgbToHex(red, green, blue);
   eyelidsPos = -Math.round(Math.random() * 40 - 80);
   eyesFrame = Math.ceil(Math.random() * 3);
   lineWidth = 4;
   overshirtFrame = 1;
   overpantsFrame = 1;
   itemFrame = 1;
   facialFrame = 1;
   pantsFrame = body.monsterPants[random(body.monsterPants.length)];
   shirtFrame = body.monsterShirts[random(body.monsterShirts.length)];
   hairFrame = hair.monsterHair[random(hair.monsterHair.length)];
   mouthFrame = head.monsterMouths[random(head.monsterMouths.length)];
   marksFrame = head.monsterMarks[random(head.monsterMarks.length)];
   packFrame = pack.monsterPacks[random(pack.monsterPacks.length)];
}
function createSpecificParts(gend, norm, skinCol, hairCol, eyesF, mouthF, marksF, facialF, hairF, shirtF, pantsF, packF, itemF, overshirtF, overpantsF) /*: 15 1 0 4 14 2 6 9 3 5 7 13 11 10 12 8 */
{
   if(gend == undefined)
   {
      gender = Math.round(Math.random());
   }
   else
   {
      gender = gend;
   }
   gender == 1 ? (arrGend = "Boy") : (arrGend = "Girl");
   skinColor = skinCol;
   hairColor = hairCol;
   rgb = hexToRgb(skinColor);
   red = rgb.red * 0.8;
   green = rgb.green * 0.8;
   blue = rgb.blue * 0.8;
   lineColor = rgbToHex(red, green, blue);
   lineWidth = 4;
   eyelidsPos = -Math.round(Math.random() * 40 - 80);
   eyesFrame = eyesF;
   pantsFrame = pantsF;
   shirtFrame = shirtF;
   hairFrame = hairF;
   mouthFrame = mouthF;
   marksFrame = marksF;
   itemFrame = itemF;
   packFrame = packF;
   facialFrame = facialF;
   overshirtFrame = overshirtF;
   overpantsFrame = overpantsF;
}
function savePartsToSO()
{
   FunBrain_so.data.gender = gender;
   FunBrain_so.data.skinColor = skinColor;
   FunBrain_so.data.hairColor = hairColor;
   FunBrain_so.data.lineColor = lineColor;
   FunBrain_so.data.eyelidsPos = eyelidsPos;
   FunBrain_so.data.eyesFrame = eyesFrame;
   FunBrain_so.data.pantsFrame = pantsFrame;
   FunBrain_so.data.lineWidth = lineWidth;
   FunBrain_so.data.shirtFrame = shirtFrame;
   FunBrain_so.data.hairFrame = hairFrame;
   FunBrain_so.data.mouthFrame = mouthFrame;
   FunBrain_so.data.marksFrame = marksFrame;
   FunBrain_so.data.itemFrame = itemFrame;
   FunBrain_so.data.packFrame = packFrame;
   FunBrain_so.data.facialFrame = facialFrame;
   FunBrain_so.data.overshirtFrame = overshirtFrame;
   FunBrain_so.data.overpantsFrame = overpantsFrame;
   FunBrain_so.data.specialAbility = specialAbility;
   FunBrain_so.data.specialAbilityParams = specialAbilityParams;
   checkLSOStoreResult(FunBrain_so.flush(), "SaveParts");
   _root.saveChangedLook();
}
function checkLSOStoreResult(result, type)
{
   trace("FunBrain_so.getSize() : " + FunBrain_so.getSize() + " type : " + type);
   if(result != true)
   {
      _loc2_ = Utils.roundToKiloBytes(FunBrain_so.getSize());
      trace("LSO write failed for part save : " + result + " : " + _loc2_);
      if(result == "" || result == null)
      {
         result = false;
      }
      sendLSOStoreResultTracking(result, type, _loc2_);
   }
}
function sendLSOStoreResultTracking(result, type, size)
{
   if(type != undefined)
   {
      trace("tracking LSO store event : " + arguments);
      _root.trackCampaign("Debugging", "LSO Write fail in " + type, result, size);
   }
}
function loadPartsFromSO()
{
   gender = FunBrain_so.data.gender;
   skinColor = FunBrain_so.data.skinColor;
   hairColor = FunBrain_so.data.hairColor;
   lineColor = FunBrain_so.data.lineColor;
   eyelidsPos = FunBrain_so.data.eyelidsPos;
   eyesFrame = FunBrain_so.data.eyesFrame;
   marksFrame = FunBrain_so.data.marksFrame;
   pantsFrame = FunBrain_so.data.pantsFrame;
   lineWidth = FunBrain_so.data.lineWidth;
   shirtFrame = FunBrain_so.data.shirtFrame;
   hairFrame = FunBrain_so.data.hairFrame;
   mouthFrame = FunBrain_so.data.mouthFrame;
   itemFrame = FunBrain_so.data.itemFrame;
   packFrame = FunBrain_so.data.packFrame;
   facialFrame = FunBrain_so.data.facialFrame;
   overshirtFrame = FunBrain_so.data.overshirtFrame;
   overpantsFrame = FunBrain_so.data.overpantsFrame;
   specialAbility = FunBrain_so.data.specialAbility == undefined ? "none" : FunBrain_so.data.specialAbility;
   specialAbilityParams = FunBrain_so.data.specialAbilityParams;
   if(mouthFrame == "undefined" || mouthFrame == undefined)
   {
      mouthFrame = 5;
      savePartsToSO();
   }
}
function resetFace()
{
   head.eyes.gotoAndStop(eyesFrame);
   head.headSkin.red._alpha = 0;
   head.eyes.eyelids.red._alpha = 0;
   head.eyelashes.gotoAndStop(1);
   if(!_parent.talking)
   {
      head.mouth.gotoAndStop(mouthFrame);
      head.eyes.pupils.gotoAndStop(1);
   }
}
function setParts()
{
   if(_parent.isChar)
   {
      if(packFrame == "jet" && _root.island != "Early")
      {
         packFrame = 1;
         savePartsToSO();
      }
      if(packFrame == "glider" && _root.island != "Time")
      {
         packFrame = 1;
         savePartsToSO();
      }
      if(overshirtFrame == "grappleTie" && _root.island != "Spy")
      {
         overshirtFrame = 1;
         savePartsToSO();
      }
      if(facialFrame == "chameleon" && _root.island != "Spy")
      {
         facialFrame = 1;
         overpantsFrame = 1;
         savePartsToSO();
      }
   }
   if(packFrame == "jet")
   {
      _parent.flying = true;
   }
   else
   {
      _parent.flying = false;
   }
   if(packFrame == "glider")
   {
      _parent.gliding = true;
   }
   else
   {
      _parent.gliding = false;
   }
   if(facialFrame == "sponsorAJ")
   {
      _parent.speedFactor = 1.3;
   }
   else if(_parent.speeding)
   {
   }
   else
   {
      _parent.speedFactor = 1;
   }
   if(_parent.isChar)
   {
      if(overshirtFrame == "grappleTie" && _root.island == "Spy" && !_root.camera.scene.common)
      {
         _root.navBar.btnGrapple._visible = true;
      }
      else
      {
         _root.navBar.btnGrapple._visible = false;
      }
   }
   if(facialFrame == "chameleon" && overpantsFrame != "chameleon")
   {
      facialFrame = 1;
   }
   else if(overpantsFrame == "chameleon" && facialFrame != "chameleon")
   {
      overpantsFrame = 1;
   }
   hair._visible = true;
   body.shirt._visible = true;
   body.pants._visible = true;
   leg1._visible = leg2._visible = true;
   foot1._visible = foot1._visible = true;
   if(shirtFrame.indexOf("fm") > -1)
   {
      body.bellyDots._visible = false;
   }
   if(facialFrame == "chameleon")
   {
      head.eyes.eyelids.overlay._visible = true;
   }
   else
   {
      head.eyes.eyelids.overlay._visible = false;
   }
   if(eyesFrame == "mannequin")
   {
      _parent.interaction = "costume";
      body.bellyDots.nextFrame();
      head.headSkin.nextFrame();
      head.mouth._visible = false;
      arm1._visible = arm2._visible = hand1._visible = hand2._visible = leg1._visible = leg2._visible = foot1._visible = foot2._visible = false;
      gotoAndStop("mannequin");
      _parent.charState = "action";
   }
   head.marks.gotoAndStop(1);
   body.shirt.gotoAndStop(1);
   body.pants.gotoAndStop(1);
   head.facial.gotoAndStop(1);
   body.overshirt.gotoAndStop(1);
   body.overpants.gotoAndStop(1);
   if(!_parent.talking)
   {
      head.mouth.gotoAndStop(mouthFrame);
   }
   hair.gotoAndStop(hairFrame);
   head.eyes.gotoAndStop(eyesFrame);
   head.marks.gotoAndStop(marksFrame);
   body.shirt.gotoAndStop(shirtFrame);
   body.pants.gotoAndStop(pantsFrame);
   if(gender == 1)
   {
      head.eyelashes._visible = false;
   }
   else
   {
      head.eyelashes._visible = true;
      head.eyelashes.gotoAndStop(1);
   }
   head.headSkin.red._alpha = 0;
   head.eyes.eyelids.red._alpha = 0;
   item.gotoAndStop(itemFrame);
   pack.gotoAndStop(packFrame);
   head.facial.gotoAndStop(facialFrame);
   body.overshirt.gotoAndStop(overshirtFrame);
   body.overpants.gotoAndStop(overpantsFrame);
   setColors();
   if(activeAbilities.length > 0)
   {
      removeActiveSpecialAbilities();
   }
   activeAbilities = [];
   for(var _loc3_ = 0; _loc3_ < specialAbility.length; _loc3_++)
   {
      activeAbilities.push(specialAbility[_loc3_]);
      switch(specialAbility[_loc3_])
      {
         case "electrified":
            _parent.electrify(specialAbilityParams[_loc3_][0]);
            break;
         case "phantomed":
            _parent.phantom(specialAbilityParams[_loc3_][0]);
            break;
         case "ballooned":
            _parent.showBalloon(specialAbilityParams[_loc3_][0]);
            break;
         case "torched":
            _parent.torch();
            break;
         case "followed":
            _parent.showFollower(specialAbilityParams[_loc3_][0]);
            break;
         case "shrunk":
            _parent.shrink();
            break;
         case "bobbled":
            _parent.bobbleHead();
            break;
         case "heartPotion":
            _parent.heartPotion(specialAbilityParams[_loc3_][0]);
            break;
         case "cheeseTouch":
            removeSpecialAbility("cheeseTouch");
            break;
         case "atomPower":
            _parent.atomPower();
            break;
         case "grow":
            _parent.grow();
            break;
         default:
            break;
      }
   }
   if(_root.island == "Counter" && _parent._name == "char" && _parent._parent._name == "scene" && FunBrain_so.data.counterBalloonFrame)
   {
      _parent.showCounterBalloon();
   }
}
function removeAllSpecialAbilities()
{
   _parent.unElectrify();
   _parent.unPhantom();
   _parent.hideBalloon();
   _parent.unTorch();
   _parent.hideFollower();
   _parent.unShrink();
   _parent.unBobbleHead();
   _parent.unHeartPotion();
   _parent.unCheeseTouch();
   _parent.unAtomPower();
}
function removeActiveSpecialAbilities()
{
   for(var _loc2_ = 0; _loc2_ < activeAbilities.length; _loc2_++)
   {
      switch(activeAbilities[_loc2_])
      {
         case "electrified":
            _parent.unElectrify();
            break;
         case "phantomed":
            _parent.unPhantom();
            break;
         case "ballooned":
            _parent.hideBalloon();
            break;
         case "torched":
            _parent.unTorch();
            break;
         case "followed":
            _parent.hideFollower();
            break;
         case "shrunk":
            _parent.unShrink();
            break;
         case "bobbled":
            _parent.unBobbleHead();
            break;
         case "heartPotion":
            _parent.unHeartPotion();
            break;
         case "cheeseTouch":
            _parent.unCheeseTouch();
            break;
         case "atomPower":
            _parent.unAtomPower();
            break;
         case "grow":
            _parent.unGrow();
            break;
         default:
            break;
      }
   }
}
function addSpecialAbility(abilityName, abilityParams)
{
   removeSpecialAbility(abilityName);
   if(specialAbility == "none" || !specialAbility || typeof specialAbility == "string")
   {
      specialAbility = new Array();
      specialAbilityParams = new Array();
   }
   specialAbility.push(abilityName);
   specialAbilityParams.push(abilityParams);
}
function removeSpecialAbility(abilityName)
{
   if(specialAbility != "none" && specialAbility)
   {
      for(_loc1_ = 0; _loc1_ < specialAbility.length; _loc1_++)
      {
         if(specialAbility[_loc1_] == abilityName)
         {
            specialAbility.splice(_loc1_, 1);
            specialAbilityParams.splice(_loc1_, 1);
         }
      }
   }
}
function checkSpecialAbility(abilityName)
{
   for(var _loc1_ = 0; _loc1_ < specialAbility.length; _loc1_++)
   {
      if(specialAbility[_loc1_] == abilityName)
      {
         return true;
      }
   }
   return false;
}
function doColors()
{
   colorSkin(hand1);
   colorSkin(hand2);
   colorSkin(foot1.inner);
   colorSkin(foot2.inner);
   colorSkin(head.headSkin);
   colorSkin(body);
   colorSkin(body.shirt);
   colorSkin(body.overshirt);
   colorHair(pack);
   colorSkin(pack);
   colorSkin(head.eyes.eyelids);
   colorHair(hair);
   colorSkin(hair);
   colorHair(head.marks);
   colorSkin(head.marks);
   colorHair(head.facial);
   colorSkin(head.facial);
   colorHair(body.pants);
   if(body.pants.pantsColor != null && body.pants._visible)
   {
      colorPants = true;
      pantsColor = body.pants.pantsColor;
   }
   else if(overpantsFrame == "chameleon")
   {
      colorPants = true;
      pantsColor = 3355443;
   }
   else
   {
      colorPants = false;
   }
}
function setColors()
{
   if(skinColor == undefined || skinColor == null)
   {
      skinColor = lineColor = 16777215;
   }
   doColors();
   colorSetter.onEnterFrame = function()
   {
      doColors();
      delete this.onEnterFrame;
   };
}
function colorSkin(clip)
{
   setColor = new Color(clip.skinShape);
   setColor.setRGB(skinColor);
}
function colorHair(clip)
{
   setColor = new Color(clip.hairShape);
   setColor.setRGB(hairColor);
}
function follow(clip, target, delX, delY, k, damp, doRotation) /*: 3 2 0 0 0 0 0 0 */
{
   clip.vx = 0;
   clip.vy = 0;
   clip.ax = 0;
   clip.ay = 0;
   clip.doRotation = doRotation;
   clip.onEnterFrame = function()
   {
      this.ax = (target._x + delX - this._x) * k;
      this.ay = (target._y + delY - this._y) * k;
      this.vx += this.ax;
      this.vy += this.ay;
      this.vx *= damp;
      this.vy *= damp;
      this._x += this.vx;
      this._y += this.vy;
      if(this == pack)
      {
         this._rotation += (target._rotation - this._rotation) / 2;
      }
      else if(this.doRotation)
      {
         this._rotation = this.vy / 2;
      }
      else
      {
         this._rotation = 180 + target.radians2 * 180 / 3.141592653589793 * 0.8;
      }
   };
}
function swing(clip, joint)
{
   clip.onEnterFrame = function()
   {
      clip.delX = clip._x - joint._x;
      clip.delY = clip._y - joint._y;
      clip.radians2 = Math.atan(clip.delY / clip.delX);
      if(clip.delX < 0)
      {
         clip.radians2 = 6.283185307179586 + clip.radians2;
      }
      else
      {
         clip.radians2 = 3.141592653589793 + clip.radians2;
      }
      clip.distance = Math.sqrt(clip.delX * clip.delX + clip.delY * clip.delY);
      if(_parent.isCreature)
      {
         clip.maxD = 60;
      }
      else
      {
         clip.maxD = 80;
      }
      if(clip.distance < clip.maxD)
      {
         clip.radians2 += -1.5707963267948966 * ((clip.maxD - clip.distance) / clip.maxD);
      }
      clip.bendX = -40 * Math.cos(clip.radians2);
      clip.bendY = -40 * Math.sin(clip.radians2);
      joint.clear();
      joint.lineStyle(lineWidth, lineColor, lineAlpha);
      joint.moveTo(0, 0);
      joint.curveTo(clip.bendX, clip.bendY, clip.delX, clip.delY);
   };
}
function walk(clip, joint)
{
   clip.onEnterFrame = function()
   {
      clip.delX = clip._x - joint._x;
      clip.delY = clip._y - joint._y;
      clip.radians2 = Math.atan(clip.delY / clip.delX);
      if(clip.delX < 0)
      {
         clip.radians2 = 6.283185307179586 + clip.radians2;
      }
      else
      {
         clip.radians2 = 3.141592653589793 + clip.radians2;
      }
      clip.distance = Math.sqrt(clip.delX * clip.delX + clip.delY * clip.delY);
      if(_parent.isCreature)
      {
         clip.maxD = 60;
      }
      else
      {
         clip.maxD = 80;
      }
      if(clip.distance < clip.maxD)
      {
         clip.radians2 += 1.5707963267948966 * ((clip.maxD - clip.distance) / clip.maxD);
      }
      clip.bendX = -40 * Math.cos(clip.radians2);
      clip.bendY = -40 * Math.sin(clip.radians2);
      joint.clear();
      if(colorPants)
      {
         joint.lineStyle(lineWidth, pantsColor, lineAlpha);
      }
      else
      {
         joint.lineStyle(lineWidth, lineColor, lineAlpha);
      }
      joint.moveTo(0, 0);
      joint.curveTo(clip.bendX, clip.bendY, clip.delX, clip.delY);
   };
}
function particles(clip, xOffset, yOffset, xVel1, xVel2, yVel1, yVel2, alphaStart, alphaStep, scaleStart, scaleStep, gravity, damp) /*: 12 3 11 10 4 6 5 8 7 0 9 0 0 0 */
{
   var _loc2_ = clip.attachMovie("Particle", "particle" + clip.getNextHighestDepth(), clip.getNextHighestDepth());
   _loc2_.xVel = Math.random() * (xVel2 - xVel1) + xVel1;
   _loc2_.yVel = Math.random() * (yVel2 - yVel1) + yVel1;
   _loc2_._x = xOffset;
   _loc2_._y = yOffset;
   _loc2_._alpha = alphaStart;
   _loc2_._xscale = _loc2_._yscale = scaleStart;
   _loc2_.onEnterFrame = function()
   {
      this.yVel += gravity;
      this.xVel *= damp;
      this.yVel *= damp;
      this._x += this.xVel;
      this._y += this.yVel;
      this._alpha -= alphaStep;
      this._xscale = this._yscale += scaleStep;
      if(this._y > 300 || this._alpha < 0)
      {
         this.removeMovieClip();
      }
   };
}
function saveGames(games)
{
   FunBrain_so.data.games = games;
   if(FunBrain_so.data.games.charAt(0) == ",")
   {
      FunBrain_so.data.games = FunBrain_so.data.games.substr(1, FunBrain_so.data.games.length);
   }
   if(FunBrain_so.data.games == undefined)
   {
      FunBrain_so.data.games = "";
   }
}
function loadGames()
{
   return FunBrain_so.data.games;
}
function getGame(game)
{
   var _loc2_ = FunBrain_so.data.games;
   if(_loc2_ == undefined)
   {
      _loc2_ = "";
   }
   var _loc4_ = _loc2_.split(",");
   _loc2_ = "," + _loc2_ + ",";
   if(_loc2_.indexOf("," + game.toString() + ",") == -1)
   {
      _loc4_.push(game.toString());
      saveGames(_loc4_.toString());
      if(FunBrain_so.data.login != "" && FunBrain_so.data.Registred)
      {
         _loc3_ = new LoadVars();
         _loc5_ = new LoadVars();
         _loc5_.onLoad = function(success)
         {
         };
         _loc3_.name = FunBrain_so.data.login;
         _loc3_.pass_hash = FunBrain_so.data.password;
         _loc3_.dbid = FunBrain_so.data.dbid;
         _loc3_.games = FunBrain_so.data.games;
         _loc3_.sendAndLoad(_root.getPrefix() + "/save_games.php", _loc5_, "POST");
      }
   }
}
function getItem(item, island, onlyLocal) /*: 8 6 5 7 */
{
   if(!FunBrain_so.data.inventory)
   {
      FunBrain_so.data.inventory = new Array();
   }
   if(!island)
   {
      island = _root.island;
   }
   arr = FunBrain_so.data.inventory[island].split(",");
   if(arr == undefined)
   {
      arr = new Array();
   }
   if(arr[0] == "")
   {
      arr[0] = item;
   }
   else
   {
      arr.push(item);
   }
   FunBrain_so.data.inventory[island] = arr.join(",");
   if(!onlyLocal)
   {
      _loc3_ = new LoadVars();
      _loc4_ = new LoadVars();
      _loc4_.onLoad = function(success)
      {
         _root.trackCampaign("", "ObjectCollected", this.desc);
      };
      if(FunBrain_so.data.login != "" && FunBrain_so.data.Registred)
      {
         _loc3_.name = FunBrain_so.data.login;
         _loc3_.pass_hash = FunBrain_so.data.password;
         _loc3_.dbid = FunBrain_so.data.dbid;
         _loc3_.item_id = item;
         _loc3_.sendAndLoad(_root.getPrefix() + "/add_item.php", _loc4_, "POST");
      }
      else
      {
         _loc3_.item_id = item;
         _loc3_.sendAndLoad(_root.getPrefix() + "/get_item_desc.php", _loc4_, "POST");
      }
   }
   _root.sendSceneVisit();
}
function sendFinishedIsland(island)
{
   trace(" sending finished islands : " + FunBrain_so.data.login + " : " + FunBrain_so.data.Registred + " island: " + island);
   if(FunBrain_so.data.login != "" && FunBrain_so.data.Registred)
   {
      trace("Sending finished island : " + island);
      _loc2_ = new LoadVars();
      _loc2_.login = FunBrain_so.data.login;
      _loc2_.pass_hash = FunBrain_so.data.password;
      _loc2_.dbid = FunBrain_so.data.dbid;
      _loc2_.island = island;
      _loc2_.sendAndLoad(_root.getPrefix() + "/finished_island.php", {}, "POST");
   }
}
function sendStartedIsland(island)
{
   if(FunBrain_so.data.login != "" && FunBrain_so.data.Registred)
   {
      trace("Sending started island : " + island);
      _loc2_ = new LoadVars();
      _loc2_.login = FunBrain_so.data.login;
      _loc2_.pass_hash = FunBrain_so.data.password;
      _loc2_.dbid = FunBrain_so.data.dbid;
      _loc2_.island = island;
      _loc2_.sendAndLoad(_root.getPrefix() + "/started_island.php", {}, "POST");
   }
}
function rentItem(item)
{
   if(!FunBrain_so.data.inventory)
   {
      FunBrain_so.data.inventory = new Array();
   }
   island = "Rental";
   arr = FunBrain_so.data.inventory[island].split(",");
   if(arr == undefined)
   {
      arr = new Array();
   }
   if(arr[0] == "")
   {
      arr[0] = item;
   }
   else
   {
      arr.push(item);
   }
   FunBrain_so.data.inventory[island] = arr.join(",");
   var _loc2_ = new LoadVars();
   var _loc4_ = new LoadVars();
   if(FunBrain_so.data.login != "" && FunBrain_so.data.Registred)
   {
      _loc2_.login = FunBrain_so.data.login;
      _loc2_.pass_hash = FunBrain_so.data.password;
      _loc2_.dbid = FunBrain_so.data.dbid;
      _loc2_.item_id = item;
      _loc2_.sendAndLoad(_root.getPrefix() + "/rent_item.php", _loc4_, "POST");
   }
   else
   {
      _loc2_.item_id = item;
      _loc2_.sendAndLoad(_root.getPrefix() + "/get_item_desc.php", _loc4_, "POST");
   }
}
function getItemForIslands(item, islands)
{
   getItem(item);
   if(islands == undefined)
   {
      islands = new Array("Early", "Shark", "Time", "Carrot", "Super", "Spy", "Nabooti", "BigNate", "Astro", "Counter", "Reality", "Myth", "Trade", "Steam", "Peanuts", "Cryptid", "West", "Wimpy");
   }
   for(var _loc2_ = 0; _loc2_ < islands.length; _loc2_++)
   {
      if(islands[_loc2_] == _root.island)
      {
      }
      else
      {
         arr = FunBrain_so.data.inventory[islands[_loc2_]].split(",");
         if(arr == undefined)
         {
            arr = new Array();
         }
         arr.push(item);
         FunBrain_so.data.inventory[islands[_loc2_]] = trunc(arr.toString(), ",");
      }
   }
}
function getIslandFakeMedallionID(island)
{
   return getIslandMedallionID(island) + 500;
}
function getIslandMedallionID(island)
{
   var _loc1_ = undefined;
   switch(island)
   {
      case "Early":
         _loc1_ = 1001;
         break;
      case "Shark":
         _loc1_ = 1002;
         break;
      case "Time":
         _loc1_ = 1003;
         break;
      case "Carrot":
         _loc1_ = 1004;
         break;
      case "Super":
         _loc1_ = 1005;
         break;
      case "Spy":
         _loc1_ = 1006;
         break;
      case "Nabooti":
         _loc1_ = 1007;
         break;
      case "BigNate":
         _loc1_ = 1008;
         break;
      case "Astro":
         _loc1_ = 1009;
         break;
      case "Counter":
         _loc1_ = 1010;
         break;
      case "Reality":
         _loc1_ = 1011;
         break;
      case "Myth":
         _loc1_ = 1012;
         break;
      case "Trade":
         _loc1_ = 1013;
         break;
      case "Steam":
         _loc1_ = 1014;
         break;
      case "Peanuts":
         _loc1_ = 1015;
         break;
      case "Cryptid":
         _loc1_ = 1016;
         break;
      case "West":
         _loc1_ = 1017;
         break;
      case "Wimpy":
         _loc1_ = 1018;
         break;
      default:
         _loc1_ = 0;
         trace("ERROR " + island + " island doesn't have a medallion.");
   }
   return _loc1_;
}
function resetIslandData(island)
{
   trace("attempting data reset for island : " + island);
   var _loc6_ = new LoadVars();
   var receiver = new LoadVars();
   receiver.onLoad = function(success)
   {
      if(receiver.answer == "ok")
      {
         _loc5_ = new asLib.JSON();
         _loc3_ = _loc5_.parse(receiver.events_json);
         trace("Events being reset : " + _loc3_ + " events length : " + _loc3_.length);
         for(_loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
         {
            trace("Deleting event : " + _loc3_[_loc2_]);
            deleteEvent(_loc3_[_loc2_]);
         }
         FunBrain_so.data.inventory[island] = new Array();
         _loc4_ = getIslandFakeMedallionID(island);
         if(_loc4_ != 0)
         {
            getItem(_loc4_, island);
         }
         _root.trackCampaign("IslandReset", island);
         returnToInitScene(island);
      }
   };
}
function returnToInitScene(island)
{
   switch(island)
   {
      case "Early":
         _root.char.loadScene("City2", 897, 560, island);
         break;
      case "Shark":
         _root.char.loadScene("Mainstreet", 552, 495, island);
         break;
      case "Time":
         _root.char.loadScene("Present", 972, 2040, island);
         break;
      case "Carrot":
         _root.char.loadScene("CarrotMain", 643, 250, island);
         break;
      case "Super":
         _root.char.loadScene("SuperMain", 2440, 1270, island);
         break;
      case "Spy":
         _root.char.loadScene("SpyMain", 1270, 1600, island);
         break;
      case "Nabooti":
         _root.char.loadScene("NabootiMain", 3586, 460, island);
         break;
      case "BigNate":
         _root.char.loadScene("BigNateMain", 480, 560, island);
         break;
      case "Astro":
         _root.char.loadScene("AstroMain", 355, 534, island);
         break;
      case "Counter":
         _root.char.loadScene("CounterMain", 2536, 990, island);
         break;
      case "Reality":
         _root.char.loadScene("RealityMain", 3311, 330, island);
         break;
      case "Myth":
         _root.char.loadScene("MythMain", 1315, 420, island);
         break;
      case "Trade":
         _root.char.loadScene("TradeMain", 1685, 830, island);
         break;
      case "Steam":
         _root.char.loadScene("SteamMain", 330, 1500, island);
         break;
      case "Peanuts":
         _root.char.loadScene("PeanutsMain", 1136, 100, island);
         break;
      case "Cryptid":
         _root.char.loadScene("CryptidMain", 1620, 300, island);
         break;
      case "West":
         _root.char.loadScene("WestMain", 200, 800, island);
         break;
      case "Wimpy":
         _root.char.loadScene("WimpyMain", 2460, 410, island);
         break;
      default:
         trace("ERROR " + island + " island doesn't have an init scene.");
   }
}
function getInitScene(island)
{
   var _loc1_ = "";
   switch(island)
   {
      case "Early":
         _loc1_ = "City2";
         break;
      case "Shark":
         _loc1_ = "Mainstreet";
         break;
      case "Time":
         _loc1_ = "Present";
         break;
      case "Carrot":
         _loc1_ = "CarrotMain";
         break;
      case "Super":
         _loc1_ = "SuperMain";
         break;
      case "Spy":
         _loc1_ = "SpyMain";
         break;
      case "Nabooti":
         _loc1_ = "NabootiMain";
         break;
      case "BigNate":
         _loc1_ = "BigNateMain";
         break;
      case "Astro":
         _loc1_ = "AstroMain";
         break;
      case "Counter":
         _loc1_ = "CounterMain";
         break;
      case "Reality":
         _loc1_ = "RealityMain";
         break;
      case "Myth":
         _loc1_ = "MythMain";
         break;
      case "Trade":
         _loc1_ = "TradeMain";
         break;
      case "Steam":
         _loc1_ = "SteamMain";
         break;
      case "Peanuts":
         _loc1_ = "PeanutsMain";
         break;
      case "Cryptid":
         _loc1_ = "CryptidMain";
         break;
      case "West":
         _loc1_ = "WestMain";
         break;
      case "Wimpy":
         _loc1_ = "WimpyMain";
         break;
      default:
         trace("ERROR " + island + " island doesn't have an init scene.");
   }
   return _loc1_;
}
function checkForNewIslandStart(island, scene)
{
   if(FunBrain_so.data.login != "" && FunBrain_so.data.Registred)
   {
      if(getInitScene(island) == scene)
      {
         _loc1_ = island.toLowerCase() + "_started";
         if(!checkEvent(_loc1_))
         {
            trace("starting island event : " + _loc1_);
            completeEvent(_loc1_);
            sendStartedIsland(island);
         }
      }
   }
}
function updateIslandCompletions() /*: 5 */
{
   FunBrain_so.data.islandCompletions = new Object();
   var _loc3_ = new LoadVars();
   var receiver = new LoadVars();
   receiver.onLoad = function(success)
   {
      if(receiver.answer == "ok")
      {
         _loc3_ = new asLib.JSON();
         _loc1_ = _loc3_.parse(receiver.islands_json);
         trace("Island completions : " + _loc1_);
         for(var _loc2_ in _loc1_)
         {
            FunBrain_so.data.islandCompletions[_loc2_] = _loc1_[_loc2_];
            trace("Adding island completion : " + _loc2_ + " : " + _loc1_[_loc2_]);
         }
         FunBrain_so.flush();
      }
   };
   if(FunBrain_so.data.login != "" && FunBrain_so.data.Registred)
   {
      _loc3_.login = FunBrain_so.data.login;
      _loc3_.pass_hash = FunBrain_so.data.password;
      _loc3_.dbid = FunBrain_so.data.dbid;
   }
}
function getIslandCompletions(island)
{
   var _loc1_ = FunBrain_so.data.islandCompletions[island];
   if(_loc1_ == undefined || _loc1_ == " " || _loc1_ == null || _loc1_ == "undefined")
   {
      _loc1_ = 0;
   }
   return _loc1_;
}
function sendFinishedIslands()
{
   var _loc1_ = FunBrain_so.data.islandCompletions;
   trace("islandCompletions : " + _loc1_);
   if(_loc1_ != undefined)
   {
      for(var _loc2_ in _loc1_)
      {
         if(Number(_loc1_[_loc2_]) > 0)
         {
            sendFinishedIsland(_loc2_);
         }
      }
   }
}
function deleteItem(item)
{
   if(FunBrain_so.data.login != "" && FunBrain_so.data.Registred)
   {
      _loc4_ = new LoadVars();
      _loc6_ = new LoadVars();
      _loc6_.onLoad = function(success)
      {
      };
      _loc4_.name = FunBrain_so.data.login;
      _loc4_.pass_hash = FunBrain_so.data.password;
      _loc4_.dbid = FunBrain_so.data.dbid;
      _loc4_.item_id = item;
      trace("DELETING ITEM FROM ISLANDS : " + [_loc4_.name, _loc4_.pass_hash, _loc4_.dbid, _loc4_.item_id]);
      _loc4_.sendAndLoad(_root.getPrefix() + "/remove_item.php", _loc6_, "POST");
   }
   arr = FunBrain_so.data.pickedItems.split(",");
   if(arr == undefined)
   {
      arr = new Array();
   }
   arr.push(item);
   FunBrain_so.data.pickedItems = arr.toString();
   var _loc3_ = FunBrain_so.data.inventory[_root.island].split(",");
   for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
   {
      if(_loc3_[_loc2_] == item)
      {
         _loc3_.splice(_loc2_, 1);
      }
   }
   FunBrain_so.data.inventory[_root.island] = trunc(_loc3_.toString(), ",");
   _root.sendSceneVisit();
}
function deleteItemFromIslands(item, islands)
{
   deleteItem(item);
   if(islands == undefined)
   {
      islands = new Array("Early", "Shark", "Time", "Carrot", "Super", "Spy", "Nabooti", "BigNate", "Astro", "Counter", "Reality", "Myth", "Trade", "Steam", "Peanuts", "Cryptid", "West", "Wimpy");
   }
   for(var _loc4_ = 0; _loc4_ < islands.length; _loc4_++)
   {
      if(islands[_loc4_] == _root.island)
      {
      }
      else
      {
         _loc3_ = FunBrain_so.data.inventory[islands[_loc4_]].split(",");
         for(_loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
         {
            if(_loc3_[_loc2_] == item)
            {
               _loc3_.splice(_loc2_, 1);
            }
         }
         FunBrain_so.data.inventory[islands[_loc4_]] = trunc(_loc3_.toString(), ",");
      }
   }
}
function loadInventory(island)
{
   var _loc1_ = FunBrain_so.data.inventory[island];
   if(_loc1_ == undefined)
   {
      _loc1_ = "";
   }
   return _loc1_;
}
function loadFullInventory()
{
   var _loc1_ = "";
   for(var _loc2_ in FunBrain_so.data.inventory)
   {
      if(_loc1_ != "")
      {
         _loc1_ += ",";
      }
      _loc1_ += FunBrain_so.data.inventory[_loc2_];
   }
   return _loc1_;
}
function checkGame(game)
{
   var _loc1_ = "," + loadGames() + ",";
   var _loc2_ = _loc1_.indexOf("," + game.toString() + ",");
   if(_loc2_ > -1)
   {
      return true;
   }
   else
   {
      return false;
   }
}
function checkItem(item)
{
   var _loc2_ = "," + FunBrain_so.data.inventory[_root.island] + ",";
   var _loc3_ = _loc2_.indexOf("," + item.toString() + ",");
   if(_loc3_ > -1)
   {
      return true;
   }
   else
   {
      for(var _loc5_ in FunBrain_so.data.inventory)
      {
         _loc2_ = "," + FunBrain_so.data.inventory[_loc5_] + ",";
         _loc3_ = _loc2_.indexOf("," + item.toString() + ",");
         if(_loc3_ > -1)
         {
            return true;
         }
      }
      return false;
   }
}
function hideObtainedItems()
{
   var _loc8_ = FunBrain_so.data.inventory[_root.island].split(",");
   var _loc9_ = FunBrain_so.data.pickedItems.split(",");
   var _loc7_ = _loc8_.concat(_loc9_);
   if(_loc8_ == undefined && _loc9_ == undefined)
   {
      return;
   }
   else if(_loc8_ == undefined)
   {
      _loc7_ = _loc9_;
   }
   else if(_loc9_ == undefined)
   {
      _loc7_ = _loc8_;
   }
   var _loc4_ = undefined;
   var _loc5_ = undefined;
   var _loc6_ = undefined;
   var _loc2_ = null;
   trace("Checking allItems for obtained items : " + _loc7_);
   for(var _loc3_ = 0; _loc3_ < _loc7_.length; _loc3_++)
   {
      _loc4_ = _loc7_[_loc3_];
      _loc5_ = _root.camera.scene["_item" + _loc4_];
      _loc6_ = _root.camera.scene["item" + _loc4_];
      if(_loc5_)
      {
         _loc2_ = _loc5_;
      }
      else if(_loc6_)
      {
         _loc2_ = _loc6_;
      }
      if(_loc2_ != null)
      {
         trace("Removing item from scene : " + _loc4_ + " clip : " + _loc2_);
         _loc2_.swapDepths(_root.camera.scene.getNextHighestDepth());
         _loc2_.removeMovieClip();
         _loc2_._width = _loc2_._height = 0;
         _loc2_ = null;
      }
   }
}
function checkItemType(item)
{
   var _loc3_ = "," + FunBrain_so.data.inventory.Store + ",";
   var _loc2_ = _loc3_.indexOf("," + item.toString() + ",");
   if(_loc2_ > -1)
   {
      return "purchased";
   }
   else
   {
      _loc1_ = "," + FunBrain_so.data.inventory.Rental + ",";
      _loc2_ = _loc1_.indexOf("," + item.toString() + ",");
      if(_loc2_ > -1)
      {
         return "rental";
      }
      else
      {
         return "none";
      }
   }
}
function completeEvent(eventName)
{
   if(checkEvent(eventName))
   {
      return;
   }
   if(FunBrain_so.data.completedEvents == "" || !FunBrain_so.data.completedEvents)
   {
      FunBrain_so.data.completedEvents = eventName;
   }
   else
   {
      FunBrain_so.data.completedEvents += "," + eventName;
   }
   if(FunBrain_so.data.login != "" && FunBrain_so.data.Registred)
   {
      _loc2_ = new LoadVars();
      _loc4_ = new LoadVars();
      _loc4_.onLoad = function(success)
      {
      };
      _loc2_.login = FunBrain_so.data.login;
      _loc2_.pass_hash = FunBrain_so.data.password;
      _loc2_.dbid = FunBrain_so.data.dbid;
      _loc2_.event_name = eventName;
      _loc2_.sendAndLoad(_root.getPrefix() + "/save_event.php", _loc4_, "POST");
   }
   _root.sendSceneVisit();
   _root.trackCampaign("", "EventCompleted", eventName);
}
function checkEvent(eventName)
{
   if(FunBrain_so.data.completedEvents.indexOf(eventName) > -1)
   {
      return true;
   }
   else
   {
      return false;
   }
}
function deleteEvent(eventName)
{
   var _loc2_ = FunBrain_so.data.completedEvents.split(",");
   for(var _loc1_ = 0; _loc1_ < _loc2_.length; _loc1_++)
   {
      if(_loc2_[_loc1_] == eventName)
      {
         _loc2_.splice(_loc1_, 1);
      }
   }
   FunBrain_so.data.completedEvents = trunc(_loc2_.toString(), ",");
}
function saveName(firstName, lastName)
{
   FunBrain_so.data.firstName = firstName;
   FunBrain_so.data.lastName = lastName;
}
function loadName()
{
   if(FunBrain_so.data.firstName == undefined)
   {
      return "Name Unknown";
   }
   else
   {
      return FunBrain_so.data.firstName + " " + FunBrain_so.data.lastName;
   }
}
function saveCredits(credits)
{
   FunBrain_so.data.credits = isNaN(credits) ? 0 : credits;
}
function loadCredits()
{
   return isNaN(FunBrain_so.data.credits) ? 0 : FunBrain_so.data.credits;
}
function saveCreditChange(creditChanges) /*: 9 8 */
{
   if(creditChanges == undefined || creditChanges == "")
   {
      return;
   }
   var _loc3_ = creditChanges.split(";");
   var _loc7_ = new Array();
   for(var _loc1_ = 0; _loc1_ < _loc3_.length; _loc1_++)
   {
      _loc2_ = _loc3_[_loc1_].split("|");
      _loc7_.push(new Object({id: _loc2_[0], txt: _loc2_[1], sort_date: _loc2_[2]}));
   }
   if(FunBrain_so.data.credit_change)
   {
      FunBrain_so.data.credit_change = FunBrain_so.data.credit_change.concat(_loc7_);
   }
   else
   {
      FunBrain_so.data.credit_change = _loc7_;
   }
   FunBrain_so.data.credit_change.sortOn("sort_date", Array.DESCENDING);
}
function loadCreditChange()
{
   return FunBrain_so.data.credit_change.length > 0 ? FunBrain_so.data.credit_change : new Array();
}
function saveRecent(recent) /*: 10 9 */
{
   if(recent == undefined || recent == "")
   {
      return;
   }
   var _loc4_ = recent.split(";");
   var _loc8_ = new Array();
   for(var _loc3_ = 0; _loc3_ < _loc4_.length; _loc3_++)
   {
      _loc2_ = _loc4_[_loc3_].split("|");
      _loc1_ = _loc2_[1].split("-");
      _loc5_ = new Date(parseInt(_loc1_[0]), parseInt(_loc1_[1]) - 1, parseInt(_loc1_[2]));
      _loc8_.push(new Object({action: _loc2_[0], sort_date: _loc2_[1], date: _loc5_.getMonth() + 1 + "/" + (_loc5_.getDate() > 9 ? _loc5_.getDate() : "0" + _loc5_.getDate())}));
   }
   FunBrain_so.data.recent = _loc8_;
   FunBrain_so.data.recent.sortOn("sort_date", Array.DESCENDING);
   FunBrain_so.data.recent.splice(7, FunBrain_so.data.recent.length);
}
function loadRecent()
{
   return FunBrain_so.data.recent.length > 0 ? FunBrain_so.data.recent : new Array();
}
function isRegistred()
{
   return FunBrain_so.data.Registred ? true : false;
}
function saveLogin(login)
{
   FunBrain_so.data.login = login;
}
function loadLogin()
{
   return FunBrain_so.data.login;
}
function setLook(look)
{
   gender = look[0];
   skinColor = look[1];
   hairColor = look[2];
   lineColor = look[3];
   eyelidsPos = look[4];
   eyesFrame = look[5];
   marksFrame = look[6];
   pantsFrame = look[7];
   lineWidth = look[8];
   shirtFrame = look[9];
   hairFrame = look[10];
   mouthFrame = look[11];
   itemFrame = look[12];
   packFrame = look[13];
   facialFrame = look[14];
   overshirtFrame = look[15] == undefined ? 1 : look[15];
   overpantsFrame = look[16] == undefined ? 1 : look[16];
   var _loc2_ = look[17].split("^");
   if(_loc2_.length > 0)
   {
      specialAbility = new Array();
      specialAbilityParams = new Array();
      for(_loc1_ = 0; _loc1_ < _loc2_.length; _loc1_++)
      {
         specialAbility.push(_loc2_[_loc1_].split(":")[0]);
         specialAbilityParams.push(_loc2_[_loc1_].split(":")[1].split(";"));
      }
   }
   else
   {
      specialAbility = "none";
      specialAbilityParams = null;
   }
}
function getLook()
{
   var _loc2_ = new Array();
   _loc2_.push(gender);
   _loc2_.push(skinColor);
   _loc2_.push(hairColor);
   _loc2_.push(lineColor);
   _loc2_.push(eyelidsPos);
   _loc2_.push(eyesFrame);
   _loc2_.push(marksFrame);
   _loc2_.push(pantsFrame);
   _loc2_.push(lineWidth);
   _loc2_.push(shirtFrame);
   _loc2_.push(hairFrame);
   _loc2_.push(mouthFrame);
   _loc2_.push(itemFrame);
   _loc2_.push(packFrame);
   _loc2_.push(facialFrame);
   _loc2_.push(overshirtFrame == undefined ? 1 : overshirtFrame);
   _loc2_.push(overpantsFrame == undefined ? 1 : overpantsFrame);
   if(specialAbility && specialAbility != "none")
   {
      _loc3_ = new Array();
      for(_loc1_ = 0; _loc1_ < specialAbility.length; _loc1_++)
      {
         _loc3_.push(specialAbility[_loc1_] + ":" + specialAbilityParams[_loc1_].join(";"));
      }
      _loc2_.push(_loc3_.join("^"));
   }
   else
   {
      _loc2_.push("none:");
   }
   return _loc2_.toString();
}
function saveLook(look)
{
   FunBrain_so.data.gender = look[0];
   FunBrain_so.data.skinColor = look[1];
   FunBrain_so.data.hairColor = look[2];
   FunBrain_so.data.lineColor = look[3];
   FunBrain_so.data.eyelidsPos = look[4];
   FunBrain_so.data.eyesFrame = look[5];
   FunBrain_so.data.marksFrame = look[6];
   FunBrain_so.data.pantsFrame = look[7];
   FunBrain_so.data.lineWidth = look[8];
   FunBrain_so.data.shirtFrame = look[9];
   FunBrain_so.data.hairFrame = look[10];
   FunBrain_so.data.mouthFrame = look[11];
   FunBrain_so.data.itemFrame = look[12];
   FunBrain_so.data.packFrame = look[13];
   FunBrain_so.data.facialFrame = look[14];
   FunBrain_so.data.overshirtFrame = look[15] == undefined ? 1 : look[15];
   FunBrain_so.data.overpantsFrame = look[16] == undefined ? 1 : look[16];
   var _loc2_ = look[17].split("^");
   if(_loc2_.length > 0)
   {
      FunBrain_so.data.specialAbility = new Array();
      FunBrain_so.data.specialAbilityParams = new Array();
      for(_loc1_ = 0; _loc1_ < _loc2_.length; _loc1_++)
      {
         FunBrain_so.data.specialAbility.push(_loc2_[_loc1_].split(":")[0]);
         FunBrain_so.data.specialAbilityParams.push(_loc2_[_loc1_].split(":")[1].split(";"));
      }
   }
   else
   {
      FunBrain_so.data.specialAbility = "none";
      FunBrain_so.data.specialAbilityParams = null;
   }
}
function loadLook()
{
   var _loc2_ = new Array();
   _loc2_.push(FunBrain_so.data.gender);
   _loc2_.push(FunBrain_so.data.skinColor);
   _loc2_.push(FunBrain_so.data.hairColor);
   _loc2_.push(FunBrain_so.data.lineColor);
   _loc2_.push(FunBrain_so.data.eyelidsPos);
   _loc2_.push(FunBrain_so.data.eyesFrame);
   _loc2_.push(FunBrain_so.data.marksFrame);
   _loc2_.push(FunBrain_so.data.pantsFrame);
   _loc2_.push(FunBrain_so.data.lineWidth);
   _loc2_.push(FunBrain_so.data.shirtFrame);
   _loc2_.push(FunBrain_so.data.hairFrame);
   _loc2_.push(FunBrain_so.data.mouthFrame);
   _loc2_.push(FunBrain_so.data.itemFrame);
   _loc2_.push(FunBrain_so.data.packFrame);
   _loc2_.push(FunBrain_so.data.facialFrame);
   _loc2_.push(FunBrain_so.data.overshirtFrame == undefined ? 1 : FunBrain_so.data.overshirtFrame);
   _loc2_.push(FunBrain_so.data.overpantsFrame == undefined ? 1 : FunBrain_so.data.overpantsFrame);
   if(FunBrain_so.data.specialAbility && FunBrain_so.data.specialAbility != "none")
   {
      _loc3_ = new Array();
      for(_loc1_ = 0; _loc1_ < FunBrain_so.data.specialAbility.length; _loc1_++)
      {
         _loc3_.push(FunBrain_so.data.specialAbility[_loc1_] + ":" + FunBrain_so.data.specialAbilityParams[_loc1_].join(";"));
      }
      _loc2_.push(_loc3_.join("^"));
   }
   else
   {
      _loc2_.push("none:");
   }
   return _loc2_.toString();
}
function saveVisited(rooms)
{
   FunBrain_so.data.visited = rooms.split("undefined").join("0");
}
function loadVisited()
{
   return FunBrain_so.data.visited.split("undefined").join("0");
}
function changeSkinColor(newColor)
{
   skinColor = newColor;
   rgb = hexToRgb(skinColor);
   red = rgb.red * 0.8;
   green = rgb.green * 0.8;
   blue = rgb.blue * 0.8;
   lineColor = lineColor = rgbToHex(red, green, blue);
}
function setUserField(fld, val) /*: 7 6 5 */
{
   var _loc4_ = new asLib.JSON();
   if(FunBrain_so.data.login != "" && FunBrain_so.data.Registred)
   {
      _loc2_ = new LoadVars();
      _loc3_ = new LoadVars();
      _loc3_.onLoad = function(success)
      {
      };
      _loc2_.login = FunBrain_so.data.login;
      _loc2_.pass_hash = FunBrain_so.data.password;
      _loc2_.dbid = FunBrain_so.data.dbid;
      _loc2_.field = fld;
      _loc2_.value = _loc4_.stringify(val);
      _loc2_.sendAndLoad(_root.getPrefix() + "/set_user_field.php", _loc3_, "POST");
   }
}
function trunc(s, c)
{
   if(s.charAt(0) == c)
   {
      s = s.substr(1, s.length);
   }
   if(s.charAt(s.length - 1) == c)
   {
      s = s.substr(0, s.length - 1);
   }
   return s;
}
function meanEyes()
{
   head.eyes.eyelids.skinShape.nextFrame();
   head.eyes.eyelids.skinLine.nextFrame();
}
stop();
var pad_keys;
var XOR_KEY = 3482;
var activeAbilities = new Array();
var colors = [16768981, 16764057, 16108912, 14193168, 9321734, 3394560, 3381504, 39372, 3355596, 13743099, 10053324, 16776960, 16763955, 16724736, 16751052, 16724889, 52428, 13421772, 16777215, 3355443];
var normalSkinColors = [16768981, 16764057, 16108912, 14193168, 9321734];
var normalHairColors = [16764057, 16108912, 14193168, 9321734, 16776960, 16763955, 16724736, 13421772, 5382915, 3479042];
var monsterSkinColors = [16768981, 16764057, 16108912, 14193168, 9321734];
var monsterHairColors = [16764057, 16108912, 14193168, 9321734, 16776960, 16763955, 16724736, 13421772, 5382915, 3479042];
lineAlpha = 100;
var FunBrain_so = getNewSO("Char", "/");
var gLastItemToRemove;
this.createEmptyMovieClip("colorSetter", this.getNextHighestDepth());
if(_parent.isChar)
{
   var removedItems = [2004, 2005, 2006, 2007, 2008, 2009, 2010, 2011, 2012, 2013, 2014, 2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026, 2027, 2028, 2029, 2030, 2031, 2032, 2033, 2034, 2035, 2036, 2037, 2038, 2039, 2040, 2041, 2061, 2065, 2066, 2067, 2068, 2069, 2070, 2071, 2072, 2073, 2074, 2080, 2081, 2082, 2078, 2079, 2084, 2085, 2087, 2088, 2089, 2090, 2096, 2097, 2098, 2099, 2100, 2102, 2102, 2104, 2105, 2106, 2112, 2113, 2114, 2108, 2109, 2107, 2124, 2120, 2121, 2122];
   trace("***************************_root.isActiveMember() : " + _root.isActiveMember());
   if(!_root.isActiveMember())
   {
      removedItems.push(3135);
   }
   for(i = 0; i < removedItems.length; i++)
   {
      if(checkItem(removedItems[i]))
      {
         deleteItemFromIslands(removedItems[i]);
      }
   }
}
if(FunBrain_so.data.shirtFrame.substr(0, 2) == "fm")
{
   FunBrain_so.data.shirtFrame = 1;
}
if(FunBrain_so.data.timeWarp && _parent.isChar)
{
   _parent.setGlow();
}
GrammaIsStanding = true;
