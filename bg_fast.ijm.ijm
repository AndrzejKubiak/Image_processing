run("Subtract Background...", "rolling=25");
setOption("ScaleConversions", true);
run("8-bit");
run("Subtract Background...", "rolling=25");

setMinAndMax(0, 20);