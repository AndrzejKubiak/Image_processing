// Open an image manuall
open();


title = getTitle();
base = replace(title, " - C=1", "");
base = replace(base, " - C=0", "");

if (isOpen(title)) {
    selectImage(title);
    close();
}

selectImage(base + " - C=0");


// Background subtraction
run("Subtract Background...", "rolling=25");
setOption("ScaleConversions", true);

// Convert to 8-bit
run("8-bit");

// Background subtraction again
// run("Subtract Background...", "rolling=25");

// Set display range (Brightness & Contrast)
setMinAndMax(10, 150);

// Choose output folder
dir = getDirectory("Choose output folder");

// Enter output file name (default = current image title)
name = getString("Save as:", getTitle());

// Save as TIFF
saveAs("Tiff", dir + name + ".tif");

// Save as PNG
saveAs("PNG", dir + name + ".png");

// Duplicate image for threshold measurement
run("Duplicate...", "title=Threshold");

run("Set Measurements...", "area area_fraction limit redirect=None decimal=3");

// Apply threshold (4-255)
setThreshold(20, 255);

// Measure thresholded area
run("Measure");

// Close duplicate
close();	
