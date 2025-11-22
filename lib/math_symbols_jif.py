from PIL import Image, ImageDraw, ImageFont

# Parameters
symbols = ["+", "-", "*", "/", "^", "%"]
duration = 500  # 0.5 seconds per frame
size = 400
green = (0, 180, 0)
black = (0, 0, 0)

frames = []
font = ImageFont.load_default()

# Try loading a larger truetype font for better rendering
try:
    font = ImageFont.truetype("DejaVuSans-Bold.ttf", 180)
except:
    pass

for sym in symbols:
    img = Image.new("RGB", (size, size), green)
    draw = ImageDraw.Draw(img)

    # Draw black circle border
    draw.ellipse((20, 20, size-20, size-20), outline=black, width=12)

    # Draw symbol in center
    w, h = draw.textsize(sym, font=font)
    draw.text(((size-w)/2, (size-h)/2), sym, fill=green, stroke_fill=black, stroke_width=8, font=font)

    frames.append(img)

# Save GIF
gif_path = "assets/images/math_symbols.gif"
frames[0].save(gif_path, save_all=True, append_images=frames[1:], duration=duration, loop=0)

gif_path
