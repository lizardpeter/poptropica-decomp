function moveNPC()
{
   if(!this.onPatrol)
   {
      this.patrolWait++;
      if(this.patrolWait < 200)
      {
         return;
      }
      else
      {
         this.patrolWait = 0;
         this.onPatrol = true;
         this.moveLeft = true;
         this.npc.targetX = this.npc.maxLeft;
      }
   }
   if(this.moveLeft)
   {
      this.npc.targetX = this.npc.maxLeft;
   }
   else
   {
      this.npc.targetX = this.npc.maxRight;
   }
   if(this.npc._x <= this.npc.maxLeft || this.npc._x >= this.npc.maxRight)
   {
      this.moveLeft = !this.moveLeft;
   }
   this.dx = char._x - this.npc._x;
   this.dy = char._y - this.npc._y;
   if(!hiding && Math.abs(this.dx) < 320 && Math.abs(this.dy) < 30 && (this.npc._xscale > 0 && this.dx < 0 || this.npc._xscale < 0 && this.dx > 0))
   {
      this.wait++;
      if(this.wait > 20 || Math.abs(this.dx) < 100)
      {
         this.onPatrol = false;
         _root.takeClick._visible = true;
         panChar = this.npc;
         _root.manualSay(this.npc, "Stop right there!");
         this.npc.targetX = this.npc._x;
         this.npc.sayFunction = function()
         {
            _root.takeClick._visible = false;
            panChar = char;
            bunnyCam.pursue();
         };
      }
   }
   else
   {
      this.wait = 0;
   }
}
function init()
{
   b1.vSpeed = b2.vSpeed = -1;
   b1.ground = b2.ground = baseGround;
   _root.createEmptyMovieClip("iface", _root.popupDepth - 3);
   _root.iface.loadMovie("popups/DrHare/DrHare_iface.swf");
   for(i = 1; i <= 3; i++)
   {
      l = this["l" + i];
      l.wall = this["wall" + i];
      l.wallHit = this["wallHit" + i];
      l.onEnterFrame = checkSwitches;
      c = this["c" + i];
      trace("CARD " + i + " : " + char.avatar.FunBrain_so.data["DrHare_Card" + i]);
      if(char.avatar.FunBrain_so.data["DrHare_Card" + i])
      {
         c._visible = false;
      }
      else
      {
         c.by = c._y;
         c.t = 0;
         c.num = i;
         c.onEnterFrame = moveCards;
      }
      npc = this["char" + i];
      npc.Static = true;
      npcMover = createEmptyMovieClip("npcMover" + i, getNextHighestDepth());
      npcMover.npc = npc;
      npcMover.moveLeft = true;
      npcMover.wait = 0;
      npcMover.onPatrol = true;
      npcMover.onEnterFrame = moveNPC;
   }
   createEmptyMovieClip("barrelCheck", getNextHighestDepth());
   barrelCheck.onEnterFrame = function()
   {
      if(char.hit.hitTest(barrel1) || char.hit.hitTest(barrel2) || char.hit.hitTest(barrel3))
      {
         hiding = true;
      }
      else
      {
         hiding = false;
      }
   };
}
function startup()
{
   _root.makeBackground();
   _root.makeBackdrop();
   _root.loadSceneChars(3);
}
function init2()
{
}
function checkSwitches()
{
   if(this.hitTest(b1) || this.hitTest(b2) || this.hitTest(b3) || this.hitTest(char.hit))
   {
      if(this._currentframe == 1)
      {
         this.nextFrame();
         this.wall._visible = false;
         this.wallHit.id = null;
      }
   }
   else if(this._currentframe == 2)
   {
      this.prevFrame();
      this.wall._visible = true;
      this.wallHit.id = "hit";
   }
}
function moveCards()
{
   this.t += 0.1;
   this._y = this.by + 4 * Math.sin(this.t);
   if(this.hitTest(char.hit))
   {
      delete this.onEnterFrame;
      this._visible = false;
      _root.iface.getCard(this.num);
   }
}
function getCard(num)
{
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(250, 250, 0, 0, "specific", 1, "norm", 13806194, 0, "squint", "angry", "goat3", "pDrHare_Hench", "pDrHare_Hench1", "pDrHare_Hench", "pDrHare_Hench", 1, 1, 1, "drHare");
   char1.avatar.nextFrame();
   char2.createNPC(150, 150, 0, 0, "specific", 1, "norm", 13806194, 16106580, "squint", "prisoner1", "shadyCop", "pDrHare_Hench", "pDrHare_Hench3", "pDrHare_Hench", "pDrHare_Hench", 1, 1, 1, "drHare");
   char2.avatar.nextFrame();
   char3.createNPC(200, 200, 0, 0, "specific", 1, "norm", 13806194, 7489066, "squint", "leo", "sideburns", "pDrHare_Hench", "pDrHare_Hench2", "pDrHare_Hench", "pDrHare_Hench", 1, 1, 1, "drHare");
   char3.avatar.nextFrame();
   char1.onPress = function()
   {
      if(_root.useWardrobe)
      {
         char1.accessCharOutfit();
      }
   };
   char2.onPress = function()
   {
      if(_root.useWardrobe)
      {
         char2.accessCharOutfit();
      }
   };
   char3.onPress = function()
   {
      if(_root.useWardrobe)
      {
         char3.accessCharOutfit();
      }
   };
   _root.nextFrame();
}
var baseGround = 2950;
var gravity = 1.5;
var leftLimit = -100;
var rightLimit = 2600;
var upLimit = -100;
var downLimit = 2610;
var roomName = "Dr Hare Maze";
var roomNo = 0;
var hasItems = false;
var hideWait = 0;
var gPursue = false;
startup();
