package undernes.graphics;

class ColorPaletteEmulator extends FlxAssets.FlxShader {
        @:glFragmentSource('
            #pragma header

            uniform sampler2D palette;
            uniform float paletteSize;

            float cDist(vec3 a, vec3 b) {
                return dot((a-b), (a-b));
            }

            void main() {
                vec4 col = texture2D(bitmap, openfl_TextureCoordv);
                
                if(col.a < 0.01) {
                    gl_FragColor = col;
                    return;
                }
                
                float bestDist = 9999.9;
                vec3 bestColor = vec3(0.0);
                
                for(int i = 0; i < 54; i++) {
                    if(float(i) >= paletteSize) break;
                    
                    // sample palette texture - each pixel is one color
                    float u = (float(i) + 0.5) / paletteSize;
                    vec3 palColor = texture2D(palette, vec2(u, 0.5)).rgb;
                    
                    float d = cDist(col.rgb, palColor);
                    if(d < bestDist) {
                        bestDist = d;
                        bestColor = palColor;
                    }
                }
                
                gl_FragColor = vec4(bestColor, col.a);
            }
    ')
    /**
     * NOTE: colors is an array of Vec3, meaning that every 3 numbers is one complete input.
     * @param colors 
     */
    public function new(colors:Array<Float>) { //this is stupid af.
        super();
        
        // build a BitmapData where each pixel is one palette color
        var pSize = Std.int(colors.length / 3);
        var bmd = new BitmapData(pSize, 1, false, 0);
        bmd.lock();
        for(i in 0...pSize) {
            var r = Std.int(colors[i*3]   * 255);
            var g = Std.int(colors[i*3+1] * 255);
            var b = Std.int(colors[i*3+2] * 255);
            bmd.setPixel(i, 0, (r << 16) | (g << 8) | b);
        }
        bmd.unlock();
        
        palette.input = bmd;
        paletteSize.value = [pSize];
    }
}