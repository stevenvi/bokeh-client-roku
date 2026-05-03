# Bokeh Roku Client

A Roku client for the Bokeh media server, enabling playback of photos, videos, music, and radio on Roku devices.

## Project Status

This project is in early development. Currently, only a barebones "Hello, World" application is implemented to test the build and deployment pipeline.

## Project Structure

```
client-roku/
├── DEPLOY.md              # Deployment and sideloading guide
├── manifest               # Roku app configuration
├── source/
│   ├── main.brs           # BrightScript entry point
│   └── components/
│       └── helloworld.xml # SceneGraph "Hello, World" component
└── images/
    ├── icon_focus_hd.png        # App icon (HD)
    ├── icon_focus_sd.png        # App icon (SD)
    ├── splash_screen_hd.png     # Splash screen (HD)
    └── splash_screen_sd.png     # Splash screen (SD)
```

## Building for Deployment

To create a sideloadable package:

```bash
cd client-roku
zip -r bokeh-roku.zip manifest source/ images/
```

## Deployment

For detailed instructions on sideloading to a Roku device, see [DEPLOY.md](./DEPLOY.md).

Quick summary:
1. Enable developer mode on your Roku device (Home 3x, Up 2x, Right, Left, Right, Left)
2. Note the developer installer IP address
3. Build the package: `zip -r bokeh-roku.zip manifest source/ images/`
4. Navigate to the developer installer URL in your browser
5. Upload the `.zip` file
6. The app will install and launch automatically

## Development

### Prerequisites

- BrightScript knowledge (Roku's programming language)
- Familiarity with SceneGraph (Roku's UI framework)
- A Roku device for testing

### Testing the Hello World App

The current barebones app is a simple "Hello, World!" scene for testing the build and deployment pipeline. Once deployed, you should see white text reading "Hello, World!" centered on your Roku screen.

## Next Steps

1. ✅ Set up barebones "Hello, World" Roku project
2. ✅ Create deployment documentation
3. Test deployment on a physical Roku device
4. Implement authentication flow (login to Bokeh server)
5. Implement photo browsing and display
6. Implement video streaming (HLS playback)
7. Implement music/audio browsing and playback

## References

- [Roku Developer Documentation](https://developer.roku.com/docs/)
- [Roku Samples](https://github.com/rokudev/samples)
- [Bokeh Media Server](https://github.com/stevenvi/bokeh-mediaserver)
