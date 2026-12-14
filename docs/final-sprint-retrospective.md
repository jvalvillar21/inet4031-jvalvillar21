# Final Sprint Retrospective

## Individual Reflection

This capstone project brought together several things I worked with earlier in the semester through the previous individual labs. Instead of setting up a completely new environment, I used the existing k3s, OpenTofu, GitHub Actions, monitoring, and deployment work and added more checks around the release process.

One thing that stood out to me was the difference between having a check and knowing that the check actually works. Testing bad pull requests showed that the checks could catch problems before they were merged. I also learned why it is important not to immediately make every new check required.

The release and rollback process was another useful and interesting part of the project. I created two versioned releases and was able to roll back from v1.1.0 to v1.0.0 in 2 minutes and 43 seconds, well clear of the 5 minute mark. This showed how keeping older versions available can make recovery easier.

Overall, the project helped connect the work from individual labs from the semester into one solid process. It also showed that documentation and testing are important because the system needs to be understandable and repeatable, not just working on one VM, this is with the idea of scale in mind.