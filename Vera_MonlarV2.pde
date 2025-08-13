// Import ControlP5 library for UI controls
import controlP5.*;

// =====================================================
// MAIN CONTROL PARAMETERS - Adjust these for different effects
// =====================================================

// ANIMATION SPEED (0.001 = very slow, 0.1 = very fast)
float animSpeed = 0.03;

// SMOOTHNESS OF MOVEMENT (0.001 = very smooth/slow, 0.1 = jittery/fast)
float noiseScale = 0.2;

// RANDOMNESS CONTROL (0.0 = no randomness, 1.0 = maximum randomness)
float randomnessAmount = 0.9;

// STRUCTURE vs CHAOS (0.0 = pure structure, 1.0 = pure chaos)
float chaosLevel = 0.5;

// CELL SIZE (size of each grid cell in pixels - try 50, 100, 150, 200)
int cellSize = 100;

// SHAPE SIZE WITHIN CELL (0.1 = tiny shapes, 1.0 = shapes fill entire cell)
float shapeScale = 0.3;

// BORDER MARGIN (space around edges)
int margin = 100;

// NUMBER OF QUADRILATERALS PER CELL (2-10 recommended)
int quadsPerCell = 6;

// STROKE WIDTH (thickness of the lines - 0.5 = thin, 5.0 = thick)
float strokeWidth = 1.0;

// STROKE JOIN STYLE (0 = MITER, 1 = BEVEL, 2 = ROUND)
int strokeJoinStyle = 0;

// STROKE CAP STYLE (0 = ROUND, 1 = SQUARE, 2 = PROJECT)
int strokeCapStyle = 0;

// CANVAS SIZE
int canvasWidth = 800;
int canvasHeight = 800;

// =====================================================

// Array of colors to randomly choose from for the quadrilaterals
color [] colArray = {
  color(4, 66, 191), // blue
  color(131, 140, 59), // olive green
  color(217, 142, 4), // orange
  color(217, 150, 126), // peach
  color(242, 46, 46), // red
};

// Animation variables (don't change these)
float time = 0;           // Time counter for animation

// UI Control variables
ControlP5 cp5;
boolean showUI = true;    // Toggle UI visibility with 'U' key

// Initial setup - runs once when program starts
void setup() {
  size(800, 800);  // Canvas size must be literal numbers, not variables
  // Removed noLoop() to enable continuous animation
  
  // Initialize ControlP5 UI with error handling
  try {
    cp5 = new ControlP5(this);
    setupUI();
  } catch (Exception e) {
    println("ControlP5 not available - UI disabled");
    showUI = false;
  }
}

// Separate function to setup UI elements
void setupUI() {
  // Create sliders for all parameters
  int yPos = 20;
  int spacing = 25;
  
  cp5.addSlider("animSpeed").setPosition(20, yPos).setSize(150, 20).setRange(0.001, 0.1).setValue(animSpeed);
  yPos += spacing;
  
  cp5.addSlider("noiseScale").setPosition(20, yPos).setSize(150, 20).setRange(0.001, 0.5).setValue(noiseScale);
  yPos += spacing;
  
  cp5.addSlider("randomnessAmount").setPosition(20, yPos).setSize(150, 20).setRange(0.0, 1.0).setValue(randomnessAmount);
  yPos += spacing;
  
  cp5.addSlider("chaosLevel").setPosition(20, yPos).setSize(150, 20).setRange(0.0, 1.0).setValue(chaosLevel);
  yPos += spacing;
  
  cp5.addSlider("cellSize").setPosition(20, yPos).setSize(150, 20).setRange(25, 200).setValue(cellSize);
  yPos += spacing;
  
  cp5.addSlider("shapeScale").setPosition(20, yPos).setSize(150, 20).setRange(0.1, 1.0).setValue(shapeScale);
  yPos += spacing;
  
  cp5.addSlider("margin").setPosition(20, yPos).setSize(150, 20).setRange(10, 200).setValue(margin);
  yPos += spacing;
  
  cp5.addSlider("quadsPerCell").setPosition(20, yPos).setSize(150, 20).setRange(1, 15).setValue(quadsPerCell);
  yPos += spacing;
  
  cp5.addSlider("strokeWidth").setPosition(20, yPos).setSize(150, 20).setRange(0.1, 5.0).setValue(strokeWidth);
  yPos += spacing;
  
  cp5.addSlider("strokeJoinStyle").setPosition(20, yPos).setSize(150, 20).setRange(0, 2).setValue(strokeJoinStyle);
  yPos += spacing;
  
  cp5.addSlider("strokeCapStyle").setPosition(20, yPos).setSize(150, 20).setRange(0, 2).setValue(strokeCapStyle);
}

// Main drawing function - creates the generative art
void draw() {
    // Set dark blue-gray background
    background(255,255,0);
    noFill();        // Shapes will be outlines only, no fill
    stroke(255);     // Initial stroke color (white)

    float d = cellSize * shapeScale; // Size of the shapes within each grid cell
    
    // Update time for animation
    time += animSpeed;
    
    // Simple fixed margin approach - much more reliable
    // Just start drawing from the margin and go until we run out of space
    
    // Nested loops to create a grid pattern with fixed margins
    // i controls horizontal position, j controls vertical position
    for(int i = margin; i <= width - margin - cellSize; i += cellSize) {
      for(int j = margin; j <= height - margin - cellSize; j += cellSize) {

      // Draw animated quadrilaterals in each grid cell
      for (int num=0; num<quadsPerCell; num++) {
      
        // Pick a different color for each quadrilateral within the cell
        int colIndex = (int)(noise(i * noiseScale + num, j * noiseScale + num, time * 0.3) * colArray.length);
        stroke(colArray[colIndex]);
        strokeWeight(strokeWidth);
        
        // Apply stroke join style
        if (strokeJoinStyle == 0) {
          strokeJoin(MITER);
        } else if (strokeJoinStyle == 1) {
          strokeJoin(BEVEL);
        } else {
          strokeJoin(ROUND);
        }
        
        // Apply stroke cap style
        if (strokeCapStyle == 0) {
          strokeCap(ROUND);
        } else if (strokeCapStyle == 1) {
          strokeCap(SQUARE);
        } else {
          strokeCap(PROJECT);
        }
      
        // Generate controlled random points with adjustable randomness
        // Base triangle structure (more predictable)
        float structureX1 = d * 0.2;
        float structureY1 = d * 0.2;
        float structureX2 = d * 0.8;
        float structureY2 = d * 0.2;
        float structureX3 = d * 0.5;
        float structureY3 = d * 0.8;
        float structureX4 = d * 0.3;
        float structureY4 = d * 0.3;
        
        // Controlled randomness overlay
        float randomX1 = noise(i * noiseScale + num, time + 0) * d * randomnessAmount;
        float randomY1 = noise(i * noiseScale + num, time + 100) * d * randomnessAmount;
        float randomX2 = noise(i * noiseScale + num, time + 200) * d * randomnessAmount;
        float randomY2 = noise(i * noiseScale + num, time + 300) * d * randomnessAmount;
        float randomX3 = noise(i * noiseScale + num, time + 400) * d * randomnessAmount;
        float randomY3 = noise(i * noiseScale + num, time + 500) * d * randomnessAmount;
        float randomX4 = noise(i * noiseScale + num, time + 600) * d * randomnessAmount;
        float randomY4 = noise(i * noiseScale + num, time + 700) * d * randomnessAmount;
        
        // Blend structure and chaos
        float x1 = lerp(structureX1, randomX1, chaosLevel) + randomX1;
        float y1 = lerp(structureY1, randomY1, chaosLevel) + randomY1;
        float x2 = lerp(structureX2, randomX2, chaosLevel) + randomX2;
        float y2 = lerp(structureY2, randomY2, chaosLevel) + randomY2;
        float x3 = lerp(structureX3, randomX3, chaosLevel) + randomX3;
        float y3 = lerp(structureY3, randomY3, chaosLevel) + randomY3;
        float x4 = lerp(structureX4, randomX4, chaosLevel) + randomX4;
        float y4 = lerp(structureY4, randomY4, chaosLevel) + randomY4;

        // Move the coordinate system to the current grid position
        pushMatrix();
        translate(i, j);
        // Draw the quadrilateral using the animated points
        quad(x1, y1, x2, y2, x3, y3, x4, y4);
        // Restore the original coordinate system
        popMatrix();
      }
    }
  }
  
  // Draw UI on top if visible
  if (showUI) {
    drawUI();
  }
}

// Draw the UI panel
void drawUI() {
  // Semi-transparent background for UI panel
  fill(0, 0, 0, 150);
  noStroke();
  rect(10, 10, 190, 295);
  
  // Title text
  fill(255);
  textAlign(LEFT);
  textSize(12);
  text("VERA MOLNAR CONTROLS", 20, 30);
  text("Press 'U' to toggle UI", 20, 270);
  text("Press 'S' to save image", 20, 285);
  text("Press 'R' to reset animation", 20, 300);
  text("Press SPACE to pause/play", 20, 315);
  
  // Helper text for stroke styles
  textSize(10);
  fill(200);
  text("Join: 0=Miter 1=Bevel 2=Round", 20, 250);
  text("Cap: 0=Round 1=Square 2=Project", 20, 260);
}

// Handle keyboard input for user interaction
void keyPressed() {
  // Save the current frame as a PNG image when 'S' key is pressed
  if (key == 's' || key == 'S') {
    saveFrame("sketch_250812b.png");
  }
  // Reset animation time when 'R' key is pressed (creates new random seed)
  if (key == 'r' || key == 'R') {
    time = random(1000);  // Jump to random point in animation
  }
  // Pause/unpause animation when spacebar is pressed
  if (key == ' ') {
    if (animSpeed == 0) {
      animSpeed = 0.02;  // Resume animation
    } else {
      animSpeed = 0;     // Pause animation
    }
  }
  // Toggle UI visibility when 'U' key is pressed
  if (key == 'u' || key == 'U') {
    showUI = !showUI;
    if (cp5 != null) {
      if (showUI) {
        cp5.show();
      } else {
        cp5.hide();
      }
    }
  }
}
