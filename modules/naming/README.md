# naming

Creates no resources. Given `project`, `environment`, and `owner`, outputs
a `name_prefix` (`project-env`) and the standard `tags` map. Other modules
in this library consume both, so naming and tagging cannot drift between
resources.
