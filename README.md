# ROS 2 Humble HSR
ROS2 Humble HSR robot dev container adapted from [docker-for-robotics](https://github.com/2b-t/docker-for-robotics) by [Tobit Flatscher](https://github.com/2b-t)
and from [hsr_ros2_doc](https://github.com/hsr-project/hsr_ros2_doc) by [hsr-project](https://github.com/hsr-project)

## 0. Set-up
This dev environment uses [`vcstool`](http://wiki.ros.org/vcstool) to pull the dependencies repos. Please import them with the following command before building the docker:

```
$ cd src/
$ vcs import < .repos   
```

## 1. Running

### CLI

> IMPORTANT

In order to be able to run GUIs from inside the Docker you might have to type 

`xhost +` 

on the local terminal before running the container.

> IMPORTANT

If you have a nvidia gpu consider installing the docker [nvidia container toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/latest/install-guide.html) and run the nvidia compose file.

> AMD GPU SUPPORT COMING!
---
---
### Run the container

```bash
$ cd ..
$ docker compose -f docker/docker-compose-gui.yml up -d
```
> with nvidia
```bash
$ docker compose -f docker/docker-compose-gui-nvidia.yml up -d
```


### Connect to the running Docker

```bash
$ docker exec -it hsr_humble_docker bash
```

Move to the `src` folder and initialise the ws.
The script will download the dependencies for the HSR packages.

```bash
$ cd src
$ ./init_ws.sh
```

Compile the ws

```bash
$ cd ..
$ rbuild
```


## 2. Freeze image (optional)

If you wish to avoid to compile again the ws, you can  use the image freeze script to save the container into a new image and follow the instructions to use the frozen image for the next compose run.

To freeze the container in a new image:

1) Exit the running container `exit` or open a new terminal an `cd` to the project
2) `cd docker`
3) `./freeze_dependencies.sh`

Follow the instruction on the teerminal to update the docker compose file.

## 3. Test run

```bash
$ cd /hsr_ws
$ rsource
$ ros2 launch hsrb_gazebo_launch hsrb_apartment_no_objects_world.launch.py
```

## 4. Stop container

```bash
$ docker compose -f docker/docker-compose-gui.yml down
```
> with nvidia
```bash
$ docker compose -f docker/docker-compose-gui-nvidia.yml down
```