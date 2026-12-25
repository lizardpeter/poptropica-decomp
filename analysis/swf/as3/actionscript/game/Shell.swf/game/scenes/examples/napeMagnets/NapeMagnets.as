package game.scenes.examples.napeMagnets
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextFormat;
   import game.components.input.Input;
   import game.components.motion.Magnet;
   import game.components.motion.Magnetic;
   import game.components.motion.nape.NapeSpace;
   import game.creators.ui.ButtonCreator;
   import game.scene.template.NapeGroup;
   import game.scene.template.PlatformerGameScene;
   import game.systems.motion.nape.NapeMagnetSystem;
   import game.util.EntityUtils;
   import game.util.Utils;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.shape.Polygon;
   import nape.space.Space;
   
   public class NapeMagnets extends PlatformerGameScene
   {
      
      private var _napeGroup:NapeGroup;
      
      private var _debug:Boolean = false;
      
      public function NapeMagnets()
      {
         super();
      }
      
      override public function init(container:DisplayObjectContainer = null) : void
      {
         super.groupPrefix = "scenes/examples/napeMagnets/";
         super.init(container);
      }
      
      override public function load() : void
      {
         super.load();
      }
      
      override public function loaded() : void
      {
         setup();
         super.loaded();
      }
      
      private function setup() : void
      {
         var x:int = 0;
         var y:int = 0;
         var i:int = 0;
         _napeGroup = new NapeGroup();
         _napeGroup.setupGameScene(this,_debug);
         var areaWidth:int = super.sceneData.bounds.width;
         var areaHeight:int = super.sceneData.bounds.height;
         var inputEntity:Entity = shellApi.inputEntity;
         var input:Input = inputEntity.get(Input) as Input;
         var spaceEntity:Entity = _napeGroup.getEntityById("napeSpace");
         var napeSpace:NapeSpace = spaceEntity.get(NapeSpace);
         var boxSize:int = 48;
         for(i = 0; i < 10; )
         {
            x = 1400 + Utils.randNumInRange(-5,5);
            y = areaHeight - boxSize * i;
            addMagnetic("magnetic0.swf",x,y - boxSize * 0.5,boxSize,napeSpace.space,0);
            i++;
         }
         for(i = 0; i < 10; )
         {
            x = 600 + Utils.randNumInRange(-5,5);
            y = areaHeight - boxSize * i;
            addMagnetic("magnetic1.swf",x,y - boxSize * 0.5,boxSize,napeSpace.space,1);
            i++;
         }
         addColliderToPlayer();
         addMagnet(super.hitContainer["magnetLeftSource"],1,"magnetLeft");
         addMagnet(super.hitContainer["magnetRightSource"],0,"magnetRight");
         super.addSystem(new NapeMagnetSystem());
         setupButtons();
      }
      
      private function addMagnet(displayObject:MovieClip, polarity:int, id:String) : void
      {
         displayObject.field.gotoAndStop(polarity + 1);
         displayObject.scaleX = 5;
         displayObject.scaleY = 5;
         var force:Number = 10000;
         var display:Display = new Display(displayObject);
         display.isStatic = true;
         var entity:Entity = new Entity();
         entity.add(new Magnet(force,displayObject.width * 0.5,polarity));
         entity.add(new Spatial(displayObject.x,displayObject.y));
         entity.add(display);
         entity.add(new Id(id));
         _napeGroup.addEntity(entity);
      }
      
      private function addMagnetic(asset:String, x:int, y:int, size:*, space:Space, polarity:int) : void
      {
         var box:Body = new Body(BodyType.DYNAMIC);
         box.shapes.add(new Polygon(Polygon.box(size,size)));
         var entity:Entity = _napeGroup.creator.createNapeObject(x,y,space,box);
         entity.add(new Magnetic(polarity));
         EntityUtils.loadAndSetToDisplay(super.hitContainer,super.groupPrefix + asset,entity,this,setupNapeObject);
      }
      
      private function setupNapeObject(display:MovieClip, entity:Entity) : void
      {
         if(_debug)
         {
            Display(entity.get(Display)).visible = false;
         }
         _napeGroup.addEntity(entity);
      }
      
      private function addColliderToPlayer() : void
      {
         var playerBody:Body = new Body(BodyType.DYNAMIC);
         playerBody.shapes.add(new Polygon(Polygon.box(40,80)));
         playerBody.mass = 100;
         _napeGroup.makeNapeCollider(super.player,playerBody);
         var force:Number = 10000;
         super.player.add(new Magnet(force,250,1));
      }
      
      private function setupButtons() : void
      {
         var labelFormat:TextFormat = new TextFormat("CreativeBlock BB",12,14017023);
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).polarityToggleLeftButton,this,Command.create(togglePolarity,"magnetLeft"));
         ButtonCreator.addLabel(MovieClip(super._hitContainer).polarityToggleLeftButton,"Toggle Left Polarity",labelFormat,"centered");
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).polarityToggleRightButton,this,Command.create(togglePolarity,"magnetRight"));
         ButtonCreator.addLabel(MovieClip(super._hitContainer).polarityToggleRightButton,"Toggle Right Polarity",labelFormat,"centered");
         ButtonCreator.createButtonEntity(MovieClip(super._hitContainer).polarityTogglePlayerButton,this,Command.create(togglePolarity,"player"));
         ButtonCreator.addLabel(MovieClip(super._hitContainer).polarityTogglePlayerButton,"Toggle Player Polarity",labelFormat,"centered");
      }
      
      private function togglePolarity(button:Entity, id:String) : void
      {
         var label:String = null;
         var magnetEntity:Entity = _napeGroup.getEntityById(id);
         if(magnetEntity == null)
         {
            magnetEntity = super.getEntityById(id);
         }
         var magnet:Magnet = magnetEntity.get(Magnet);
         if(magnet.polarity)
         {
            magnet.polarity = 0;
            label = "0";
         }
         else if(!magnet.polarity && magnet.active)
         {
            magnet.active = false;
            label = "off";
         }
         else
         {
            magnet.polarity = 1;
            magnet.active = true;
            label = "1";
         }
         var display:Display = magnetEntity.get(Display);
         if(display.displayObject["field"] != null)
         {
            if(magnet.active)
            {
               display.visible = true;
               display.displayObject["field"].gotoAndStop(magnet.polarity + 1);
            }
            else
            {
               display.visible = false;
            }
         }
         super._hitContainer[id].text = label;
      }
   }
}

