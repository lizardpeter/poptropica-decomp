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
   lineWidth = 1;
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
   lineWidth = 1;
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
   lineWidth = 1;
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
   FunBrain_so.flush();
   _root.saveChangedLook();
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
   }
   if(!_parent.talking)
   {
      head.eyes.pupils.gotoAndStop(1);
   }
}
function setParts()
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
   if(overshirtFrame == "grappleTie" && _root.island == "Spy" && !_root.camera.scene.common)
   {
      _root.navBar.btnGrapple._visible = true;
   }
   else if(_parent.isChar)
   {
      _root.navBar.btnGrapple._visible = false;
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
}
function setColors()
{
   colorSkin(hand1);
   colorSkin(hand2);
   colorSkin(foot1.inner);
   colorSkin(foot2.inner);
   colorSkin(head.headSkin);
   colorSkin(body);
   colorHair(pack);
   colorSkin(pack);
   colorSkin(head.eyes.eyelids);
   colorHair(hair);
   colorSkin(hair);
   colorHair(head.marks);
   colorSkin(head.marks);
   colorHair(head.facial);
   colorSkin(head.facial);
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
   colorSetter.onEnterFrame = function()
   {
      colorSkin(hand1);
      colorSkin(hand2);
      colorSkin(foot1.inner);
      colorSkin(foot2.inner);
      colorSkin(head.headSkin);
      colorSkin(body);
      colorHair(pack);
      colorSkin(pack);
      colorSkin(head.eyes.eyelids);
      colorHair(hair);
      colorSkin(hair);
      colorHair(head.marks);
      colorSkin(head.marks);
      colorHair(head.facial);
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
function follow(clip, target, delX, delY, k, damp)
{
   clip.vx = 0;
   clip.vy = 0;
   clip.ax = 0;
   clip.ay = 0;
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
function getItem(item)
{
   if(!FunBrain_so.data.inventory)
   {
      FunBrain_so.data.inventory = new Array();
   }
   arr = FunBrain_so.data.inventory[_root.island].split(",");
   if(arr == undefined)
   {
      arr = new Array();
   }
   arr.push(item);
   FunBrain_so.data.inventory[_root.island] = trunc(arr.toString(), ",");
   var _loc3_ = new LoadVars();
   var _loc4_ = new LoadVars();
   _loc4_.onLoad = function(success)
   {
      ItemName = this.desc;
      EventToTrack = "ObjectCollected";
      loadVariablesNum("/brain/track.php?cluster=" + _root.ClusterName + "&scene=" + _root.SceneName + "&event=" + EventToTrack + "&grade=" + _root.CharacterGrade + "&gender=" + _root.CharacterGender + "&lang=" + _root.CharacterLanguage + "&choice=" + ItemName + "&brain=Poptropica&randomNumber=" + random(10000), 0);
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
   _root.sendSceneVisit();
}
function getItemForIslands(item, islands)
{
   getItem(item);
   if(islands == undefined)
   {
      islands = new Array("Early", "Shark", "Time", "Carrot", "Super", "Spy", "Nabooti", "BigNate");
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
function deleteItem(item)
{
   if(FunBrain_so.data.login != "" && FunBrain_so.data.Registred)
   {
      _loc5_ = new LoadVars();
      _loc6_ = new LoadVars();
      _loc6_.onLoad = function(success)
      {
      };
      _loc5_.name = FunBrain_so.data.login;
      _loc5_.pass_hash = FunBrain_so.data.password;
      _loc5_.dbid = FunBrain_so.data.dbid;
      _loc5_.item_id = item;
      _loc5_.sendAndLoad(_root.getPrefix() + "/remove_item.php", _loc6_, "POST");
   }
   else
   {
      arr = FunBrain_so.data.pickedItems.split(",");
      if(arr == undefined)
      {
         arr = new Array();
      }
      arr.push(item);
      FunBrain_so.data.pickedItems = arr.toString();
   }
   var _loc3_ = FunBrain_so.data.inventory[_root.island].split(",");
   for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
   {
      if(_loc3_[_loc2_] == item)
      {
         _loc3_.splice(_loc2_, 1);
      }
   }
   FunBrain_so.data.inventory[_root.island] = trunc(_loc3_.toString(), ",");
}
function deleteItemFromIslands(item, islands)
{
   deleteItem(item);
   if(islands == undefined)
   {
      islands = new Array("Early", "Shark", "Time", "Carrot", "Super", "Spy", "Nabooti", "BigNate");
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
function completeEvent(eventName)
{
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
      _loc3_ = new LoadVars();
      _loc3_.onLoad = function(success)
      {
      };
      _loc2_.login = FunBrain_so.data.login;
      _loc2_.pass_hash = FunBrain_so.data.password;
      _loc2_.dbid = FunBrain_so.data.dbid;
      _loc2_.event_name = eventName;
      _loc2_.sendAndLoad(_root.getPrefix() + "/save_event.php", _loc3_, "POST");
   }
   _root.sendSceneVisit();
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
}
function getLook()
{
   var _loc1_ = new Array();
   _loc1_.push(gender);
   _loc1_.push(skinColor);
   _loc1_.push(hairColor);
   _loc1_.push(lineColor);
   _loc1_.push(eyelidsPos);
   _loc1_.push(eyesFrame);
   _loc1_.push(marksFrame);
   _loc1_.push(pantsFrame);
   _loc1_.push(lineWidth);
   _loc1_.push(shirtFrame);
   _loc1_.push(hairFrame);
   _loc1_.push(mouthFrame);
   _loc1_.push(itemFrame);
   _loc1_.push(packFrame);
   _loc1_.push(facialFrame);
   _loc1_.push(overshirtFrame == undefined ? 1 : overshirtFrame);
   _loc1_.push(overpantsFrame == undefined ? 1 : overpantsFrame);
   return _loc1_.toString();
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
   FunBrain_so.flush();
}
function loadLook()
{
   var _loc1_ = new Array();
   _loc1_.push(FunBrain_so.data.gender);
   _loc1_.push(FunBrain_so.data.skinColor);
   _loc1_.push(FunBrain_so.data.hairColor);
   _loc1_.push(FunBrain_so.data.lineColor);
   _loc1_.push(FunBrain_so.data.eyelidsPos);
   _loc1_.push(FunBrain_so.data.eyesFrame);
   _loc1_.push(FunBrain_so.data.marksFrame);
   _loc1_.push(FunBrain_so.data.pantsFrame);
   _loc1_.push(FunBrain_so.data.lineWidth);
   _loc1_.push(FunBrain_so.data.shirtFrame);
   _loc1_.push(FunBrain_so.data.hairFrame);
   _loc1_.push(FunBrain_so.data.mouthFrame);
   _loc1_.push(FunBrain_so.data.itemFrame);
   _loc1_.push(FunBrain_so.data.packFrame);
   _loc1_.push(FunBrain_so.data.facialFrame);
   _loc1_.push(FunBrain_so.data.overshirtFrame == undefined ? 1 : FunBrain_so.data.overshirtFrame);
   _loc1_.push(FunBrain_so.data.overpantsFrame == undefined ? 1 : FunBrain_so.data.overpantsFrame);
   return _loc1_.toString();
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
var colors = [16768981, 16764057, 16108912, 14193168, 9321734, 3394560, 3381504, 39372, 3355596, 13743099, 10053324, 16776960, 16763955, 16724736, 16751052, 16724889, 52428, 13421772, 16777215, 3355443];
var normalSkinColors = [16768981, 16764057, 16108912, 14193168, 9321734];
var normalHairColors = [16764057, 16108912, 14193168, 9321734, 16776960, 16763955, 16724736, 13421772, 5382915, 3479042];
var monsterSkinColors = [16768981, 16764057, 16108912, 14193168, 9321734];
var monsterHairColors = [16764057, 16108912, 14193168, 9321734, 16776960, 16763955, 16724736, 13421772, 5382915, 3479042];
lineAlpha = 100;
var FunBrain_so = SharedObject.getLocal("Char", "/");
this.createEmptyMovieClip("colorSetter", this.getNextHighestDepth());
if(_parent.isChar)
{
   var removedItems = [2004, 2005, 2006, 2007, 2008, 2009, 2010, 2011, 2012, 2013, 2014, 2015, 2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023];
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
