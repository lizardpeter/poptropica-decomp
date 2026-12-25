minH = 64;
maxH = 310;
minY = 448;
maxY = 570;
delH = maxH - minH;
delY = maxY - minY;
limit = 244;
hitting = false;
smashing = false;
onEnterFrame = function()
{
   ratio = rod._y / limit;
   wall._yscale = ratio * delH + minH;
   wall._y = ratio * delY + minY;
   if(rod.hit.hitTest(_parent.char.hit))
   {
      if(!smashing && !hitting)
      {
         _parent.char.vSpeed = 5;
         _parent.char.thud();
      }
      else if(!hitting)
      {
         hitting = true;
         _root.takeClick._visible = true;
         _root.pointer.directional._alpha = 50;
         _root.pointer.target._alpha = 50;
         _root.camera.scene.char.mouseFollow = false;
         _parent.char.action("smash");
         _parent.char.charState = "smashed";
         _parent.char.thud();
         _parent.char._y = _parent.char.ground = 753;
         _parent.char.spin = _parent.char.avatar._rotation = _parent.char.vSpeed = 0;
         _parent.char.jumping = false;
      }
      wall.id = null;
      wall._visible = false;
   }
   else
   {
      hitting = false;
      wall.id = "hit";
      wall._visible = true;
   }
};
