# Abberior-tiles-to-BigStitcher
Convert Abberior tiled data for stitching in BigStitcher

Tiled datasets from Abberior's Imspector software are recorded in spiral fashion. This is not compatible with the tile grids that Big Stitcher can handle.
This macro converts tiled data from Imspector to the bottom right to left tile format known to BigStitcher:

<img width="1844" height="906" alt="image" src="https://github.com/user-attachments/assets/76e1d4a7-028b-4149-b54f-c37578dd908d" />



Important: the macro assumes the tile set is square: 2x2, 3x3, 4x4 etc...

In addition, before using this plugin, convert data to unsigned 16 bit: https://github.com/UU-cellbiology/Signed16bit_to_Unsigned16bit


Written by Ernest van der Wee

For questions: e.b.vanderwee at uu.nl
