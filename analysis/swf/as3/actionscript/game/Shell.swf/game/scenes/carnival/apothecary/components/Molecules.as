package game.scenes.carnival.apothecary.components
{
   import ash.core.Component;
   import engine.components.Spatial;
   import engine.components.Tween;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.scenes.carnival.apothecary.ReactorPopup;
   import game.scenes.carnival.apothecary.chemicals.Bubble;
   import game.scenes.carnival.apothecary.chemicals.Compound;
   import game.scenes.carnival.apothecary.chemicals.IChem;
   import game.scenes.carnival.apothecary.chemicals.data.ChemicalGraphics;
   import game.scenes.carnival.apothecary.chemicals.data.Compounds;
   import game.util.AudioUtils;
   import nape.callbacks.CbEvent;
   import nape.callbacks.CbType;
   import nape.callbacks.InteractionCallback;
   import nape.callbacks.InteractionListener;
   import nape.callbacks.InteractionType;
   import nape.callbacks.PreCallback;
   import nape.callbacks.PreFlag;
   import nape.callbacks.PreListener;
   import nape.dynamics.CollisionArbiter;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import nape.shape.Shape;
   import nape.space.Space;
   import nape.util.ShapeDebug;
   
   public class Molecules extends Component
   {
      
      public var display:Sprite;
      
      public const DEBUG:Boolean = false;
      
      public var shapeDebug:ShapeDebug;
      
      public var space:Space;
      
      public var box:Body;
      
      private var _topWall:Polygon;
      
      private var _botWall:Polygon;
      
      private var _interactionListener:InteractionListener;
      
      private var _wallCollisionListener:InteractionListener;
      
      public var ballCollisionType:CbType;
      
      public var wallCollisionType:CbType;
      
      public var bubbleCollisionType:CbType;
      
      public var rBubbleCollisionType:CbType;
      
      public var teleporterType:CbType;
      
      public var eBallCollisionType:CbType;
      
      public var popPoint:Point;
      
      private var _popup:ReactorPopup;
      
      public var _sReactions:int;
      
      private var _sReactionsMAX:int;
      
      public var compounds:Vector.<Compound> = new Vector.<Compound>();
      
      public var chemicals:Vector.<IChem> = new Vector.<IChem>();
      
      public var bubbles:Vector.<Bubble> = new Vector.<Bubble>();
      
      public function Molecules($display:Sprite, $popup:ReactorPopup, $formula:String = "salt", $numGroups:int = 5)
      {
         super();
         display = $display;
         _popup = $popup;
         initPhysics();
         initChemicals($formula,$numGroups);
         initBubbles();
      }
      
      private function initPhysics() : void
      {
         var p:Polygon = null;
         space = new Space(new Vec2(0,100));
         ballCollisionType = new CbType();
         eBallCollisionType = new CbType();
         wallCollisionType = new CbType();
         bubbleCollisionType = new CbType();
         rBubbleCollisionType = new CbType();
         teleporterType = new CbType();
         _interactionListener = new InteractionListener(CbEvent.BEGIN,InteractionType.COLLISION,ballCollisionType,ballCollisionType,chemToChem);
         space.listeners.add(_interactionListener);
         space.listeners.add(new InteractionListener(CbEvent.BEGIN,InteractionType.COLLISION,bubbleCollisionType,teleporterType,handleTeleport));
         space.listeners.add(new InteractionListener(CbEvent.BEGIN,InteractionType.COLLISION,rBubbleCollisionType,teleporterType,destroyBubble));
         space.listeners.add(new PreListener(InteractionType.COLLISION,wallCollisionType,bubbleCollisionType,bubbleToWall,0,true));
         space.listeners.add(new PreListener(InteractionType.COLLISION,wallCollisionType,rBubbleCollisionType,bubbleToWall,0,true));
         space.listeners.add(new PreListener(InteractionType.COLLISION,wallCollisionType,eBallCollisionType,bubbleToWall,0,true));
         space.listeners.add(new PreListener(InteractionType.COLLISION,teleporterType,eBallCollisionType,bubbleToWall,0,true));
         box = new Body(BodyType.KINEMATIC);
         _botWall = new Polygon(Polygon.rect(65,599,684,10));
         box.shapes.add(_botWall);
         p = new Polygon(Polygon.rect(749,96,10,513));
         box.shapes.add(p);
         p = new Polygon(Polygon.rect(55,96,10,513));
         box.shapes.add(p);
         _topWall = new Polygon(Polygon.rect(65,96,684,10));
         box.shapes.add(_topWall);
         var c:Circle = new Circle(58,new Vec2(718,352));
         box.shapes.add(c);
         box.cbTypes.add(wallCollisionType);
         space.bodies.add(box);
         var fluidBody:Body = new Body(BodyType.STATIC);
         var fluidShape:Shape = new Polygon(Polygon.rect(-600,0,2000,1000));
         fluidShape.filter.collisionMask = 0;
         fluidShape.fluidEnabled = true;
         fluidShape.filter.fluidMask = 2;
         fluidShape.fluidProperties.density = 22;
         fluidShape.fluidProperties.viscosity = 6;
         fluidShape.body = fluidBody;
         fluidBody.space = space;
         var border:Body = new Body(BodyType.STATIC);
         border.shapes.add(new Polygon(Polygon.rect(-600,40,2000,10)));
         border.cbTypes.add(teleporterType);
         border.space = space;
      }
      
      public function initChemicals($formula:String, $numGroups:*) : void
      {
         var c:int = 0;
         switch($formula)
         {
            case "salt":
               for(c = 0; c < $numGroups; )
               {
                  Compound.newCompound(Compounds.SODIUM_HYDROXIDE,this);
                  Compound.newCompound(Compounds.HYDROCHLORIC_ACID,this);
                  c++;
               }
               break;
            case "sugar":
               for(c = 0; c < $numGroups; )
               {
                  Compound.newCompound(Compounds.FRUCTOSE,this);
                  Compound.newCompound(Compounds.GLUCOSE,this);
                  c++;
               }
               break;
            case "sodiumThiopental":
               for(c = 0; c < $numGroups; )
               {
                  Compound.newCompound(Compounds.ETHLYMALONIC_ESTER,this);
                  Compound.newCompound(Compounds.BROMOPENTANE,this);
                  Compound.newCompound(Compounds.SODIUM_SULFIDESODIUM,this);
                  c++;
               }
               break;
            case "chemX":
               for(c = 0; c < $numGroups; )
               {
                  Compound.newCompound(Compounds.MUSHROOM,this);
                  Compound.newCompound(Compounds.PICKLE_JUICE,this);
                  Compound.newCompound(Compounds.COLA,this);
                  c++;
               }
         }
         _sReactions = 0;
         _sReactionsMAX = compounds.length;
         _popup.updateReactionNum(_sReactionsMAX,_sReactions);
      }
      
      public function initBubbles($numGroups:int = 8) : void
      {
         var c:int = 0;
         for(c = 0; c < $numGroups; )
         {
            bubbles.push(new Bubble(ChemicalGraphics.BUBBLE_1,this));
            bubbles.push(new Bubble(ChemicalGraphics.BUBBLE_2,this));
            bubbles.push(new Bubble(ChemicalGraphics.BUBBLE_3,this));
            c++;
         }
      }
      
      private function chemToChem($intCB:InteractionCallback) : void
      {
         var compound:Compound;
         var reactObj:Object;
         var chem:IChem;
         var removeReaction:* = function($chem:IChem, $chemClass:Class):void
         {
            var r:int = 0;
            var c:int = 0;
            for(r = 0; r < $chem.reactions.length; )
            {
               if($chem.reactions[r].reactsWith == $chemClass)
               {
                  trace("removing reaction: " + $chem.reactions[r].reactsWith + " from " + $chem.thisClass + "\'s reactions");
                  $chem.reactions.splice(r,1);
                  trace($chem.reactions.length);
               }
               r++;
            }
            if($chem.reactions.length == 0)
            {
               $chem.reactive = false;
               $chem.removeCollisions();
               for(c = 0; r < chemicals.length; )
               {
                  if(chemicals[c] == $chem)
                  {
                     chemicals.splice(c,1);
                  }
                  r++;
               }
            }
         };
         var checkReactions:* = function():void
         {
            _popup.updateReactionNum(_sReactionsMAX,_sReactions);
            _popup.reactLight();
            if(_sReactions >= _sReactionsMAX)
            {
               _popup.shellApi.triggerEvent("reactDone");
               flushChems();
            }
            else
            {
               _popup.shellApi.triggerEvent("react");
            }
         };
         var bodyA:Body = $intCB.int1.castBody as Body;
         var bodyB:Body = $intCB.int2.castBody as Body;
         var chemA:IChem = getChemFromBody(bodyA);
         var chemB:IChem = getChemFromBody(bodyB);
         if(chemA.reactive && chemB.reactive)
         {
            for each(reactObj in chemA.reactions)
            {
               if(reactObj.reactsWith == chemB.thisClass)
               {
                  for each(reactObj in chemB.reactions)
                  {
                     if(reactObj.reactsWith == chemA.thisClass)
                     {
                        try
                        {
                           if(chemA.compound == null && chemB.compound == null)
                           {
                              if(chemA.position == "left")
                              {
                                 compound = Compound.createCompound(chemA,chemB,this);
                              }
                              else if(chemA.position == "right")
                              {
                                 compound = Compound.createCompound(chemB,chemA,this);
                              }
                              else if(chemB.position == "left")
                              {
                                 compound = Compound.createCompound(chemB,chemA,this);
                              }
                              else if(chemB.position == "right")
                              {
                                 compound = Compound.createCompound(chemA,chemB,this);
                              }
                              removeReaction(chemA,chemB.thisClass);
                              removeReaction(chemB,chemA.thisClass);
                              if(chemA.reactive == false && chemB.reactive == false && compound != null)
                              {
                                 compound.complete = true;
                                 compounds.push(compound);
                                 _sReactions++;
                                 for each(chem in compound.chemicals)
                                 {
                                    chem.changeCBType(eBallCollisionType);
                                 }
                              }
                           }
                           else
                           {
                              if(chemA.compound != null)
                              {
                                 compound = chemA.compound;
                                 Compound.addToCompound(compound,chemB,this);
                              }
                              else if(chemB.compound != null)
                              {
                                 compound = chemB.compound;
                                 Compound.addToCompound(compound,chemA,this);
                              }
                              removeReaction(chemA,chemB.thisClass);
                              removeReaction(chemB,chemA.thisClass);
                              compound.complete = true;
                              compounds.push(compound);
                              _sReactions++;
                              for each(chem in compound.chemicals)
                              {
                                 chem.changeCBType(eBallCollisionType);
                              }
                           }
                           checkReactions();
                        }
                        catch($error:Error)
                        {
                           trace($error.getStackTrace());
                        }
                     }
                  }
               }
            }
         }
      }
      
      private function bubbleToWall($collision:PreCallback) : PreFlag
      {
         var colArb:CollisionArbiter = $collision.arbiter.collisionArbiter;
         return PreFlag.IGNORE;
      }
      
      private function bubbleToBall($collision:PreCallback) : PreFlag
      {
         var colArb:CollisionArbiter = $collision.arbiter.collisionArbiter;
         return PreFlag.IGNORE;
      }
      
      private function handleTeleport($collision:InteractionCallback) : void
      {
         var object:Body = $collision.int1.castBody;
         object.position = new Vec2(Math.random() * 684 + 65,700);
      }
      
      private function destroyBubble($collision:InteractionCallback) : void
      {
         var object:Body = $collision.int1.castBody;
         object.space = null;
         var bubble:Bubble = getBubbleFromBody(object);
         bubble.destroy(bubbles);
      }
      
      private function getChemFromBody($body:Body) : IChem
      {
         for each(var chem:IChem in chemicals)
         {
            if(chem.body == $body)
            {
               return chem;
            }
         }
         return null;
      }
      
      private function getBubbleFromBody($body:Body) : Bubble
      {
         for each(var bubble:Bubble in bubbles)
         {
            if(bubble.body == $body)
            {
               return bubble;
            }
         }
         return null;
      }
      
      public function flushChems() : void
      {
         _popup.shellApi.triggerEvent("flush");
         _popup.finishReaction();
      }
      
      public function popCatalyst($point:Point) : void
      {
         var chemPoint:Point = null;
         var breakCompound:Boolean = false;
         var angle:Number = NaN;
         _popup.gun.gotoAndPlay("fire");
         AudioUtils.play(_popup,"effects/chemBurst.mp3");
         var radius:Number = 100;
         bubbleBurst($point);
         for each(var compound:Compound in compounds)
         {
            if(!compound.complete)
            {
               breakCompound = false;
               for each(var cchem:IChem in compound.chemicals)
               {
                  chemPoint = new Point(cchem.body.position.x,cchem.body.position.y);
                  if(Point.distance(chemPoint,$point) <= radius)
                  {
                     breakCompound = true;
                  }
               }
               if(breakCompound)
               {
                  for each(cchem in compound.chemicals)
                  {
                     chemicals.push(cchem);
                  }
                  compound.breakCompound(compounds);
               }
            }
            else
            {
               for each(var nchem:IChem in compound.chemicals)
               {
                  chemPoint = new Point(nchem.body.position.x,nchem.body.position.y);
                  if(Point.distance(chemPoint,$point) <= radius)
                  {
                     angle = Math.atan2(chemPoint.y - $point.y,chemPoint.x - $point.x);
                     nchem.body.velocity = new Vec2(200 * Math.cos(angle),200 * Math.sin(angle));
                  }
               }
            }
         }
         for each(var chem:IChem in chemicals)
         {
            chemPoint = new Point(chem.body.position.x,chem.body.position.y);
            if(Point.distance(chemPoint,$point) <= radius)
            {
               angle = Math.atan2(chemPoint.y - $point.y,chemPoint.x - $point.x);
               chem.body.velocity = new Vec2(200 * Math.cos(angle),200 * Math.sin(angle));
            }
         }
      }
      
      public function bubbleBurst($point:Point) : void
      {
         bubbles.push(new Bubble(ChemicalGraphics.BUBBLE_1,this,$point,true));
         bubbles.push(new Bubble(ChemicalGraphics.BUBBLE_1,this,$point,true));
         bubbles.push(new Bubble(ChemicalGraphics.BUBBLE_1,this,$point,true));
         bubbles.push(new Bubble(ChemicalGraphics.BUBBLE_2,this,$point,true));
         bubbles.push(new Bubble(ChemicalGraphics.BUBBLE_3,this,$point,true));
      }
      
      public function updateGun() : void
      {
         var tween:Tween = null;
         var spatial:Spatial = _popup.gunEntity.get(Spatial);
         var angle:Number = Math.atan2(_popup.screen.content.gun.y - _popup.screen.content.mouseY,_popup.screen.content.gun.x - _popup.screen.content.mouseX);
         var degrees:Number = angle * (180 / 3.141592653589793);
         if(degrees <= 90 && degrees >= -90)
         {
            tween = _popup.gunEntity.get(Tween);
            tween.to(_popup.gunEntity.get(Spatial),1,{"rotation":degrees});
         }
      }
      
      public function devTest() : void
      {
      }
   }
}

