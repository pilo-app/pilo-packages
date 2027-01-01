# Docker prune

Removes unused images and build cache older than a week. Volumes and containers are never removed.

By default only images without a name are removed. With "Also images with a name that nothing uses" set, an image
you would go back to may be removed and has to be pulled or built again.
