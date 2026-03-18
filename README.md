# Flashing nvidia tx2

On host machine, Build the docker image:
```
docker image build -t nvidia_sdkmanager .
```
Run the docker image:
```
docker run --rm -it     --privileged     --net=host     -v /dev:/dev -v /run/udev:/run/udev    nvidia_sdkmanager
```

Put your Jetson in recovery mode, by pressing and holding recovery, then pressing power button, then releasing recovery.

Connect the jetson via usb cable (micro usb) to the host.

In the container shell:
```
sdkmanager --cli --archived-versions
```

Note: Installing the sdkmanager doesn't guaranteee that all the necessary apt package dependencies are installed. It is common that halfway through the installation process, installation will fail due to a missing apt package that needs to be installed. I tried to capture all the packages needed in the docker image, but just keep that in mind.
