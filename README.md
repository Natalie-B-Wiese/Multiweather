# README

* Ruby version: 3.4.2

* How to run the test suite: 
Navigate to the folder in the command line. (eg $cd multiweather)
$ bundle exec rspec
Most tests should be successful. But some of the IP addresses tests I could no longer test since I had reached the limit on ipapi.
Ignore the folder called "test". All tests are now in the folder "specs"

* How to use the app:
At the bottom of the page, enter either an IP address, or a location.
(If you enter an IP address and an address location, the address location is ignored).

Hit the button to "Create Location" 
The website will create a new location and show you the highs and lows in that location. 
If you want to remove the location, hit the "Delete" button in the top right of that location box.

If it could not find a location from what you entered, it will display an error.

I could not figure out how to remove this error when the location was successfully entered on a subsequent time.
Turboframes makes things speedy but is a bit hard to understand.


A full page refresh when there are a lot of items may be slow. So you have been warned...
