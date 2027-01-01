package net.louissi.GameEngine.Managers
{
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.louissi.GameEngine.Screens.Screen;
   
   public class ButtonManager
   {
      
      private static var instance:ButtonManager = new ButtonManager();
      
      private var buttonsList:Array;
      
      private var buttonsNormal:Vector.<MovieClip>;
      
      private var buttonsHitzone:Vector.<MovieClip>;
      
      private var screen:Screen;
      
      public function ButtonManager()
      {
         super();
         if(instance)
         {
            throw new Error("Singleton and can only be accessed through Singleton.getInstance()");
         }
         trace("button manager initiated");
         this.buttonsList = new Array();
         this.buttonsNormal = new Vector.<MovieClip>();
         this.buttonsHitzone = new Vector.<MovieClip>();
      }
      
      public static function getInstance() : ButtonManager
      {
         return instance;
      }
      
      public function loadButtons(param1:Screen) : void
      {
         this.screen = param1;
         this.checkButtons(param1);
         this.screen = null;
      }
      
      public function AddButton(param1:MovieClip, param2:Function, param3:Function = null, param4:Function = null) : void
      {
         param1.addEventListener(MouseEvent.CLICK,param2);
         param1.gotoAndStop(1);
         param1.clickFunction = param2;
         if(param3 != null)
         {
            param1.overFunction = param3;
            param1.addEventListener(MouseEvent.MOUSE_OVER,param3);
         }
         if(param4 != null)
         {
            param1.outFunction = param4;
            param1.addEventListener(MouseEvent.MOUSE_OUT,param4);
         }
         param1.mouseChildren = false;
         param1.mouseEnabled = true;
         param1.buttonMode = true;
         this.buttonsNormal.push(param1);
      }
      
      public function AddHitzoneButton(param1:MovieClip, param2:Function, param3:Function = null, param4:Function = null) : void
      {
         param1.hitzone.addEventListener(MouseEvent.CLICK,param2);
         param1.clickFunction = param2;
         if(param3 != null)
         {
            param1.overFunction = param3;
            param1.hitzone.addEventListener(MouseEvent.MOUSE_OVER,param3);
         }
         if(param4 != null)
         {
            param1.outFunction = param4;
            param1.hitzone.addEventListener(MouseEvent.MOUSE_OUT,param4);
         }
         param1.hitzone.mouseChildren = false;
         param1.hitzone.mouseEnabled = true;
         param1.hitzone.buttonMode = true;
         this.buttonsHitzone.push(param1);
      }
      
      public function RemoveButtons() : void
      {
         var _loc1_:int = 0;
         var _loc2_:MovieClip = null;
         _loc1_ = 0;
         while(_loc1_ < this.buttonsNormal.length)
         {
            _loc2_ = this.buttonsNormal[_loc1_];
            _loc2_.removeEventListener(MouseEvent.CLICK,_loc2_.clickFunction);
            _loc2_.clickFunction = null;
            if(_loc2_.overFunction != null)
            {
               _loc2_.removeEventListener(MouseEvent.MOUSE_OVER,_loc2_.overFunction);
               _loc2_.overFunction = null;
            }
            if(_loc2_.outFunction != null)
            {
               _loc2_.removeEventListener(MouseEvent.MOUSE_OUT,_loc2_.outFunction);
               _loc2_.outFunction = null;
            }
            _loc2_.buttonMode = false;
            _loc2_.mouseEnabled = false;
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < this.buttonsHitzone.length)
         {
            _loc2_ = this.buttonsHitzone[_loc1_];
            _loc2_.hitzone.removeEventListener(MouseEvent.CLICK,_loc2_.clickFunction);
            _loc2_.clickFunction = null;
            if(_loc2_.overFunction != null)
            {
               _loc2_.hitzone.removeEventListener(MouseEvent.MOUSE_OVER,_loc2_.overFunction);
               _loc2_.overFunction = null;
            }
            if(_loc2_.outFunction != null)
            {
               _loc2_.hitzone.removeEventListener(MouseEvent.MOUSE_OUT,_loc2_.outFunction);
               _loc2_.outFunction = null;
            }
            _loc2_.hitzone.buttonMode = false;
            _loc2_.hitzone.mouseEnabled = false;
            _loc1_++;
         }
      }
      
      public function clear() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc4_:Screen = null;
         var _loc5_:Boolean = false;
         trace("CLEARING BUTTONS!!");
         trace("Number of buttons: " + this.buttonsList.length);
         _loc1_ = 0;
         while(_loc1_ < this.buttonsList.length)
         {
            _loc3_ = this.buttonsList[_loc1_][0];
            _loc4_ = this.buttonsList[_loc1_][2];
            _loc5_ = Boolean(this.buttonsList[_loc1_][3]);
            if(_loc5_)
            {
               _loc3_.hitzone.removeEventListener(MouseEvent.MOUSE_OVER,this.mouse_Handler);
               _loc3_.hitzone.removeEventListener(MouseEvent.MOUSE_OUT,this.mouse_Handler);
               _loc3_.hitzone.removeEventListener(MouseEvent.MOUSE_DOWN,this.mouse_Handler);
               _loc3_.hitzone.removeEventListener(MouseEvent.MOUSE_UP,this.mouse_Handler);
               _loc3_.hitzone.removeEventListener(MouseEvent.CLICK,this.mouse_Handler);
               _loc3_.hitzone.buttonMode = false;
            }
            else
            {
               _loc3_.removeEventListener(MouseEvent.MOUSE_OVER,this.mouse_Handler);
               _loc3_.removeEventListener(MouseEvent.MOUSE_OUT,this.mouse_Handler);
               _loc3_.removeEventListener(MouseEvent.MOUSE_DOWN,this.mouse_Handler);
               _loc3_.removeEventListener(MouseEvent.MOUSE_UP,this.mouse_Handler);
               _loc3_.removeEventListener(MouseEvent.CLICK,this.mouse_Handler);
               _loc3_.buttonMode = false;
            }
            _loc1_++;
         }
         this.buttonsList = new Array();
      }
      
      private function checkButtons(param1:*) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:Boolean = false;
         if(param1.name)
         {
            if(param1 is MovieClip)
            {
               _loc3_ = param1.name.slice(0,3);
               if(_loc3_ == "btn")
               {
                  _loc4_ = false;
                  if(param1.hitzone)
                  {
                     _loc4_ = true;
                  }
                  this.buttonsList.push(new Array(param1,param1.hitzone,this.screen,_loc4_));
                  if(_loc4_)
                  {
                     param1.hitzone.addEventListener(MouseEvent.MOUSE_OVER,this.mouse_Handler,false,0,true);
                     param1.hitzone.addEventListener(MouseEvent.MOUSE_OUT,this.mouse_Handler,false,0,true);
                     param1.hitzone.addEventListener(MouseEvent.MOUSE_DOWN,this.mouse_Handler,false,0,true);
                     param1.hitzone.addEventListener(MouseEvent.MOUSE_UP,this.mouse_Handler,false,0,true);
                     param1.hitzone.addEventListener(MouseEvent.CLICK,this.mouse_Handler,false,0,true);
                     param1.hitzone.buttonMode = true;
                  }
                  else
                  {
                     param1.addEventListener(MouseEvent.MOUSE_OVER,this.mouse_Handler,false,0,true);
                     param1.addEventListener(MouseEvent.MOUSE_OUT,this.mouse_Handler,false,0,true);
                     param1.addEventListener(MouseEvent.MOUSE_DOWN,this.mouse_Handler,false,0,true);
                     param1.addEventListener(MouseEvent.MOUSE_UP,this.mouse_Handler,false,0,true);
                     param1.addEventListener(MouseEvent.CLICK,this.mouse_Handler,false,0,true);
                     param1.buttonMode = true;
                  }
                  trace("BUTTON : " + param1.name + " has hitzone: " + _loc4_);
                  param1.stop();
               }
            }
         }
         if(param1 is DisplayObjectContainer)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.numChildren)
            {
               this.checkButtons(param1.getChildAt(_loc2_));
               _loc2_++;
            }
         }
      }
      
      private function mouse_Handler(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc5_:Screen = null;
         var _loc6_:Boolean = false;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:Function = null;
         if(this.buttonsList.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this.buttonsList.length)
            {
               if(this.buttonsList[_loc2_][0] == param1.currentTarget || this.buttonsList[_loc2_][1] == param1.currentTarget)
               {
                  _loc3_ = _loc2_;
                  break;
               }
               _loc2_++;
            }
            _loc4_ = this.buttonsList[_loc3_][0];
            _loc5_ = this.buttonsList[_loc3_][2];
            _loc6_ = Boolean(this.buttonsList[_loc3_][3]);
            switch(param1.type)
            {
               case "mouseOut":
                  _loc8_ = _loc4_.name + "Out_Handler";
                  _loc7_ = "out";
                  break;
               case "mouseOver":
                  _loc8_ = _loc4_.name + "Over_Handler";
                  _loc7_ = "over";
                  break;
               case "mouseUp":
                  _loc8_ = _loc4_.name + "Up_Handler";
                  _loc7_ = "over";
                  break;
               case "mouseDown":
                  _loc8_ = _loc4_.name + "Down_Handler";
                  _loc7_ = "down";
                  break;
               case "click":
                  _loc8_ = _loc4_.name + "Click_Handler";
                  _loc7_ = "over";
                  break;
               default:
                  _loc8_ = _loc4_.name + "Out_Handler";
                  _loc7_ = "out";
            }
            if(_loc8_ in _loc5_)
            {
               _loc9_ = _loc5_[_loc8_];
               _loc9_(param1);
            }
            if(_loc4_.currentLabels.indexOf(_loc7_) != -1)
            {
               _loc4_.gotoAndStop(_loc7_);
            }
         }
      }
   }
}

