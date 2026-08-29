## Final step configs

1. In the left-hand hardware list, look at the bottom and click on `Display Spice`.
2. On the right side, find the Listen type dropdown and change it from whatever it currently is to `None`. (This tells Spice to use a local direct socket rather than an address network block, which is required for OpenGL).
3. Check the `OpenGL box` right next to it, and select your Intel graphics card from the dropdown menu (it usually looks like `/dev/dri/renderD128` or says `Intel`).
4. Next, click on the Video hardware tab on the left menu. Make sure the model is set to `Virtio` and that 3D Acceleration is checked there as well.
5. Click Apply at the bottom right.
