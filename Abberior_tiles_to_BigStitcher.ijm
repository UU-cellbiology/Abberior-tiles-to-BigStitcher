// THIS MACRO CONVERTS A TILED ZSTACK FROM ABBERIOR AND SAVES IT AS A MULTIPAGE TIFF FOR EACH TILE COMPATIBLE WITH BIG STITCHER
// WRITTEN BY ERNEST VAN DER WEE, SEPTEMBER 2025

// This macro assumes a square tile set (2X2, 3X3, 4X4 ETC...)

// 1. Open data set in FIJI as hyperstack.
// 2. Run macro.

// The new sorted data (in right, down ordering) will be saved in a new output folder in the directory of the input file.

//=============================================================
print("Started...");

// CHECK IF FILE IS OPEN
if (getInfo("window.type")!="Image"){
	exit("Please open dataset to convert.");
	}
save_folder = getInfo("image.directory")+"output\\";
File.makeDirectory(save_folder)
name = getInfo("image.filename");	
file_name=substring(name, 0, lengthOf(name)-4); // strip filename from .tif extension
save_string = save_folder + file_name;

// GET DIMENSIONS OF HYPERSTACK
Stack.getDimensions(width, height, channels, slices, frames);
frames_string=toString(frames);

//GENERATE WITH LIST OF INDICES FOR BS "RIGHT,DOWN" ORDER OF TILES
// setup number of tiles ---> square data set!!
size_tiles = frames;
dim = sqrt(size_tiles);
// define some arrays
abb_tiles = newArray(size_tiles);
bs_tiles =  newArray(size_tiles);
coord_x = newArray(size_tiles);
coord_y = newArray(size_tiles);

for(i=0;i<size_tiles;i++){ // make array with Abberior tile indices
	abb_tiles[i]=i;
	}

// TEST IF EVEN OR ODD TO ADJUST DE-SPIRAL PARAMETERS
if (dim%2==0){
	coord_x[0]=Math.ceil(dim/2+1);
	coord_y[0]=Math.ceil(dim/2);
	sign = -1;
	} else{
	coord_x[0]=Math.ceil(dim/2);
	coord_y[0]=Math.ceil(dim/2);
	sign = 1;
	}
//SET START PARAMETERS
dir = "x";
change_sign = 1;
count = 1;
current_coord = newArray(coord_x[0],coord_y[0]);

//FIND X,Y COORDINATES OF TILES IN TILE SET FROM ABBERIOR INDICES
for (stepsize=1;stepsize<dim+1;stepsize++){
	for (iter=0;iter<stepsize*2;iter++){
		if (iter<stepsize){
			if (dir!="x"){
				if(change_sign==1)
					{sign*=-1;
					}
				change_sign*=-1;
				}
			dir="x";
			}
		else{
			if (dir!="y"){
				if(change_sign==1)
					{sign*=-1;
					}
				change_sign*=-1;
				}
			dir="y";
			}

		//update coordinates and write to array
		if(dir=="x"){
			current_coord[0]+=sign;
			}else{
			current_coord[1]+=sign;
			}
		coord_x[count]=current_coord[0];
		coord_y[count]=current_coord[1];
	
		//update counter and check if we are done
		count+=1;
		if(count>=size_tiles){
			break
			}
	}
}	
// For each Big Stitcher index (right, down) and corresponding tile coordinate, 
// find corresponding Abberior index, and write the Big Stitcher index for each tile.
bs=0;
for(y=1;y<dim+1;y++){ 
	for(x=1;x<dim+1;x++){
		for(j=0;j<size_tiles;j++){
			if (coord_x[j]==x && coord_y[j]==y){
				bs_tiles[j]=bs;
				}
			}
		bs+=1;
	}
}

// RUN OVER ALL TILES IN HYPERSTACK AND SAVE WITH BIG STITCHER INDEX
for (c=1;c<channels+1;c++){
	Stack.setChannel(c); 	
	for (t=1;t<frames+1;t++){ //visit all tiles 
		//SELECT TILE
		Stack.setFrame(t); 
		// REDUCE DIMENSIONS TO STACK OF ONE TILE
		run("Reduce Dimensionality...", "slices keep"); 
		// SAVE TO FILE WITH BIGSTITCHER RIGHT, DOWN TILE INTEGER
		print(save_string+"_c"+toString(c-1)+"_t"+toString(bs_tiles[t-1])+".tif");
		saveAs("Tiff", save_string+"_c"+toString(c-1)+"_t"+toString(bs_tiles[t-1])+".tif");
		close;
	}
}

print("DONE!!");