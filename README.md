Purpose:

The app predicts the species of a penguin (Adelie, Chinstrap, or Gentoo) based on physical measurements entered by the user.

Key Features:

Input Sliders (Sidebar):

Users can specify the penguin’s:

Bill Length (mm)

Bill Depth (mm)

Flipper Length (mm)

Body Mass (g)

The sliders have min, max, and default values based on the dataset.

Prediction (Main Panel):

Displays the predicted species for the penguin based on the input values using a trained Random Forest model.

Model Accuracy:

Shows the overall accuracy of the Random Forest model on the dataset used for training (percentage correct predictions).

Visual Position Plot:

Plots all penguins from the dataset on a scatter plot:

X-axis: Flipper Length

Y-axis: Body Mass

Color: Species

The user’s input is added as a black triangle to visualize where the input penguin sits relative to the known species clusters.

How It Works:

Data from the palmerpenguins dataset is cleaned to remove missing values.

A Random Forest classifier is trained on the features: bill length, bill depth, flipper length, and body mass.

User inputs are captured with reactive sliders.

The trained model predicts the species based on the inputs.

A plot shows both dataset penguins and the user’s penguin for visual reference.
