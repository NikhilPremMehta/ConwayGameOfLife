int window_width = 700;
int window_height = 700;
int grid_width = 20;
int grid_height = 20;
int grid_size = window_width/grid_width;

boolean[][] grid = new boolean[grid_height][grid_width];

boolean clicked = false;

void settings() {
  size(window_width,window_height);
}

void setup() {
  frameRate(60);
}

void mouseReleased() {
  clicked = false;
}

int num_neighbors(boolean[][] grid, int x, int y) {
  int neighbor_count = 0;
  for(int i = -1; i < 2; i++) {
     for(int j = -1; j < 2; j++) {
       if(!(i==0 && j==0) && x+i >= 0 && y + j >= 0 && x+i < grid.length && y+j < grid[0].length && grid[x+i][y+j]) {
         neighbor_count++;
       } 
    }
  }
  return neighbor_count;
}

void draw() {
  background(255);
  
  //Draw Grid
  for(int i = 0; i < grid.length+1; i++) {
    for(int j = 0; j < grid[0].length+1; j++) {
      line(0,j*grid_size,window_width,j*grid_size);
      line(i*grid_size,0,i*grid_size,window_height);
    }
  }
  
  //Puts a square down on tile clicked
  if(mousePressed && !clicked){
    grid[int(mouseY) / grid_size][int(mouseX) / grid_size] = !grid[int(mouseY) / grid_size][int(mouseX) / grid_size];
    clicked = true;
  }
  
  
  //Follows Conway's Game of Life rule when spacebar is pressed
  if(keyPressed && key == ' ' && frameCount % 1 == 0) {
    boolean[][] new_grid = new boolean[grid_height][grid_width];
    
    for(int i = 0; i<grid.length;i++) {
      for(int j = 0; j<grid[0].length;j++) {
        int num = num_neighbors(grid,i,j);
        boolean alive = false;
        if(num < 2 || num > 3)
          alive = false;
        else if(num == 3 || (num == 2 && grid[i][j]))
          alive = true;
        new_grid[i][j] = alive;
      }
    }
    
    grid = new_grid;
  }
  if(keyPressed && key == 'c') {
    grid = new boolean[grid_height][grid_width];
  }
  //Draws in Squares
  fill(0);
  for(int i = 0; i<grid.length;i++) {
    for(int j = 0; j<grid[0].length;j++) {
      if (grid[i][j]) {
        square(j*grid_size,i*grid_size,grid_size);
      }
    }
  }
  fill(255);
}
