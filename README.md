# EventPlanner
## Project Description
This project was developed by Tiffany Nguyen for her CSEN 278 Final Project. It is meant to be a simple application helping students create, find, and register for events, which can be used by clubs to promote events and build a stronger sense of community, students to form study groups, and students to find fun socials to meet new people.

## Main Features
The main features of this application include allowing users to register and log in, create new events, browse existing events and register for events that catch their interest, and review their upcoming events.

## Models and Associations
This application is built around four core models: `User`, `Event`, `Registration`, and `Category`. A `User` can organize many `Events` (using the organizer_id foreign key) and sign up for many `Events` through `Registrations`. Each `Event` can belong to a `Category` and has an organizer (`User`), and it can have many attending `Users` through its `Registrations`.

## How to Run the Application
This application can be started cloning the repository on a device with Ruby on Rails installd and navigatiing into the `EventPlanner` directory. If needed, install dependencies by running `bundle install`, set up the database using `rails db:migrate`, and load sample data by running `rails db:seed`. Afterwards, run the command `rails server` to start up the server, and visit the localhost url to view the web page.

A deployed version of this application using AWS EC2 can also be found at `http://3.144.4.124:3000`.
### Log in 
Upon opening the application, the user will be automatically directed to the log in screen, where they can login with an existing username/password or sign up to create a new account. The password will be stored in the database as a digest.
![App Screenshot](ReadMeScreenshots/LogIn.png)
An existing account that can be used to test this application has the username `Tiffany` and password `Password123`.

### My Events Page
Upon logging in, the user will be automatically redirected to the my_events page, which they can use to see their existing events. This includes upcoming events the user created, upcoming events the user is registered for, and past events. This page also has buttons the user can use to create new events or view an event list to register for new events, though they can also use the buttons at the top on the navbar to view those pages at any time.
![App Screenshot](ReadMeScreenshots/MyEvents.png)

### Show Event
Through the `Show this event` button, the user can view more information on a given event, including its description, date, location, organizer, and category. If the user organized the event, they will also be able to see a list of all users who registered for this event along with any notes they left, in addition to having the option to edit and delete the event. Users will not be able to modify events they did not create.
![App Screenshot](ReadMeScreenshots/EventInfo.png)

### All Events
If a user would like to register for a new event instead, they can click the `All Events` tab to see a list of all upcoming events other users have organized that they are not already registered for. Here, they will also have the option to search an event by its name, filter by category, or filter by date.
![App Screenshot](ReadMeScreenshots/FindEvents.png)

### Register for Event
By clicking the `Register for Event` url, the user will be able to create a new registration. Here, they can also leave an optional note for the organizer. After registering for an event, the user will be redirected back to the my_events page, where they should see their new event listed under the "Upcoming Registered Events" section.
![App Screenshot](ReadMeScreenshots/NewRegistration.png)

### Create New Event
Alternatively, users can also create new events by clicking the `Create Event` option in the navbar, where they can enter the event information into the form. This includes several text inputs, a date selector for when the event will be starting, and a dropdown with a list of the available categories.
![App Screenshot](ReadMeScreenshots/NewEvent.png)

### Profile Information
Finally, users can also click their name on the top right of the navbar to see or update their profile information. Next to that on the navbar, there is a button users can use to log out.
![App Screenshot](ReadMeScreenshots/Profile.png)
![App Screenshot](ReadMeScreenshots/EditProfile.png)

## Known Limitations
Currently, anyone will be able to register for any event, so there is no limiation on how many people can attend an event or who the target audience is (such as students in a specific grade or major). There also isn't any logic that uses the user's email, so there is no validation that the email is valid and organizers will have to manually copy registered users' emails if they want to send reminder messages. Finally, there isn't an easy UI interface for users to create new categories since I wanted to limit users to the established categories to avoid creating too many, though users can still manually navigate to the `/categories` url to view existing categories and create new ones.
