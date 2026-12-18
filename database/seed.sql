/*HomePage*/
INSERT INTO categories (id, name, emoji, image, link, description, sort_order) VALUES
(1, 'Weight Training', '💪🏻', 'Weight.jpg', 'weight.html', 'Weight training are activities have drag movement, also it is the activity to destroy muscles and recovery, after recovery they will getting bigger and stronger.', 1),
(2, 'Cardio', '👟', 'cardio.jpg', 'cardio.html', 'Cardios are activities for practicing your heart and your lung, also they can help you for weight training too by control your breathing and can make you lift more rep.', 2),
(3, 'Food', '🍽️', 'Food.jpg', 'food.html', 'Food is very important thing because they are things that going to fix your muscle after you destroy it by weight training and cardio, perhaps if you not control what you eat, weight training and cardio will be useless.', 3);

/*MuscleGroup*/
INSERT INTO muscle_groups (id, name, image, link, sort_order) VALUES
(1, 'Chest', 'chest.jpg', 'chest.html', 1),
(2, 'Back', 'back.jpg', 'back.html', 2),
(3, 'Core', 'core.jpg', 'core.html', 3),
(4, 'Legs', 'legs.webp', 'legs.html', 4),
(5, 'Biceps', 'biceps.jpg', 'biceps.html', 5),
(6, 'Triceps', 'tricpes.jpg', 'triceps.html', 6),
(7, 'Forearms', 'Forearms.jpeg', 'forearms.html', 7),
(8, 'Shoulders', 'shoulders.jpeg', 'shoulders.html', 8);

/*Exercises*/
/*Chest*/
INSERT INTO exercises (name, target, muscle_group, image) VALUES
('Bench Press', 'Chest', 'Chest', 'bench-press.jpeg'),
('Incline Bench Press', 'Upper Chest', 'Chest', 'incline-chest.jpeg'),
('Decline Bench Press', 'Lower Chest', 'Chest', 'decline-chest.jpeg');

INSERT INTO exercise_steps (exercise_id, step_order, title, detail) VALUES
(1, 1, 'Setup', 'Lie flat on a bench with your feet on the floor. Grip the bar slightly wider than shoulder-width.'),
(1, 2, 'Lower the Bar', 'Slowly lower the bar to your chest, keeping elbows at about a 45° angle from your body.'),
(1, 3, 'Press Up', 'Push the bar back up until your arms are fully extended.'),
(1, 4, 'Repeat', 'Perform the desired number of reps with controlled movements.'),
(2, 1, 'Setup', 'Lie on an incline bench (30–45°) with feet flat on the floor. Grip the bar slightly wider than shoulder-width.'),
(2, 2, 'Lower the Bar', 'Slowly bring the bar down toward your upper chest, keeping elbows at about 45° from your body.'),
(2, 3, 'Press Up', 'Push the bar back up until your arms are fully extended.'),
(2, 4, 'Repeat', 'Perform the desired number of reps with controlled movements.'),
(3, 1, 'Setup', 'Lie on a decline bench (head lower than hips) and secure your feet. Grip the bar slightly wider than shoulder-width.'),
(3, 2, 'Lower the Bar', 'Slowly lower the bar toward your lower chest. Keep elbows at about 45° from your body.'),
(3, 3, 'Press Up', 'Push the bar back up until your arms are fully extended.'),
(3, 4, 'Repeat', 'Perform the desired number of reps with controlled movements.');

/*Back*/
INSERT INTO exercises (name, target, muscle_group, image) VALUES
('Pull-Ups', 'Lats / Upper Back', 'Back', 'pull-up.webp'),
('Bent-Over Rows', 'Middle Back / Lats', 'Back', 'bentoverrow.webp'),
('Lat Pulldowns', 'Lats / Upper Back', 'Back', 'lat-pull.jpeg');

INSERT INTO exercise_steps (exercise_id, step_order, title, detail) VALUES
(4, 1, 'Setup', 'Grab a pull-up bar with palms facing away. Hang with arms fully extended.'),
(4, 2, 'Pull Up', 'Pull your chest toward the bar until your chin passes it.'),
(4, 3, 'Lower Down', 'Slowly lower to full arm extension.'),
(4, 4, 'Repeat', 'Perform the desired number of reps with control.'),
(5, 1, 'Setup', 'Hold a barbell or dumbbells shoulder-width apart. Bend forward at hips until torso is nearly parallel to the floor.'),
(5, 2, 'Pull', 'Pull the weight toward your lower chest/upper stomach.'),
(5, 3, 'Lower Down', 'Slowly lower to starting position.'),
(5, 4, 'Repeat', 'Perform the desired number of reps with control.'),
(6, 1, 'Setup', 'Sit at a lat pulldown machine and grip the bar wider than shoulder-width.'),
(6, 2, 'Pull Down', 'Pull the bar down toward your upper chest.'),
(6, 3, 'Return', 'Slowly let the bar return to starting position.'),
(6, 4, 'Repeat', 'Perform the desired number of reps with control.');

/*Core*/
INSERT INTO exercises (name, target, muscle_group, image) VALUES
('Side Plank', 'Obliques / Core', 'Abs', 'sidep.webp'),
('Machine Crunches', 'Abs / Core', 'Abs', 'MCrunches.jpg'),
('Leg Raises', 'Lower Abs / Core', 'Abs', 'RaiseLeg.jpeg');

INSERT INTO exercise_steps (exercise_id, step_order, title, detail) VALUES
(7, 1, 'Setup', 'Lie on your side and place your forearm on the floor with your elbow directly under your shoulder. Extend your legs and stack your feet on top of each other.'),
(7, 2, 'Hold', 'Engage your core and glutes, then lift your hips off the floor. Keep your head, torso, and legs in a straight line and hold for the desired duration.'),
(7, 3, 'Lower', 'Slowly lower your hips and body back to the floor with control.'),
(7, 4, 'Repeat', 'Perform for the desired number of repetitions or duration, then switch sides.'),
(8, 1, 'Setup', 'Sit on the abdominal crunch machine and adjust the seat and pads so they fit comfortably. Place your feet firmly on the footrests and position your upper body against the pads.'),
(8, 2, 'Crunch', 'Brace your core and curl your upper body forward, bringing your ribcage toward your pelvis. Focus on contracting your abdominal muscles rather than pulling with your arms.'),
(8, 3, 'Return', 'Slowly return to the starting position with control, keeping tension in your abs.'),
(8, 4, 'Repeat', 'Perform for the desired number of repetitions and sets.'),
(9, 1, 'Setup', 'Lie on your back with legs straight and hands under your glutes for support.'),
(9, 2, 'Lift', 'Raise your legs until they are perpendicular to the floor.'),
(9, 3, 'Lower', 'Slowly lower your legs without letting them touch the ground.'),
(9, 4, 'Repeat', 'Perform the desired number of reps.');

/*Legs*/
INSERT INTO exercises (name, target, muscle_group, image) VALUES
('Squats', 'Quadriceps / Glutes / Hamstrings', 'Legs', 'squat.jpeg'),
('Lunges', 'Quadriceps / Glutes / Hamstrings', 'Legs', 'lunges.jpg'),
('Calf Raises', 'Calves', 'Legs', 'calf.jpg');

INSERT INTO exercise_steps (exercise_id, step_order, title, detail) VALUES
(10, 1, 'Setup', 'Stand with feet shoulder-width apart, back straight, chest up.'),
(10, 2, 'Lower', 'Bend knees and hips to lower your body as if sitting on a chair.'),
(10, 3, 'Press Up', 'Push through your heels to return to standing.'),
(10, 4, 'Repeat', 'Perform the desired number of reps.'),
(11, 1, 'Setup', 'Stand upright, feet together. Step forward with one leg.'),
(11, 2, 'Lower', 'Bend both knees until the back knee almost touches the ground.'),
(11, 3, 'Press Up', 'Push through the front heel to return to start.'),
(11, 4, 'Repeat', 'Alternate legs for desired reps.'),
(12, 1, 'Setup', 'Stand upright with feet shoulder-width apart, can hold a wall or dumbbells for balance.'),
(12, 2, 'Lift', 'Raise your heels off the ground, standing on your toes.'),
(12, 3, 'Lower', 'Slowly lower heels back to the floor.'),
(12, 4, 'Repeat', 'Perform the desired number of reps.');

/*Biceps*/
INSERT INTO exercises (name, target, muscle_group, image) VALUES
('Dumbbell Curls', 'Biceps', 'Biceps', 'dumิbell-curl.webp'),
('Barbell Curls', 'Biceps', 'Biceps', 'barbell-curl.jpg'),
('Hammer Curls', 'Biceps / Forearms', 'Biceps', 'hammer.webp');

INSERT INTO exercise_steps (exercise_id, step_order, title, detail) VALUES
(13, 1, 'Setup', 'Stand upright, hold a dumbbell in each hand, palms facing forward.'),
(13, 2, 'Curl', 'Bend your elbows to lift the dumbbells toward your shoulders.'),
(13, 3, 'Lower', 'Slowly lower back to starting position.'),
(13, 4, 'Repeat', 'Perform the desired number of reps.'),
(14, 1, 'Setup', 'Stand upright, hold a barbell with palms facing forward, hands shoulder-width apart.'),
(14, 2, 'Curl', 'Bend elbows to lift the bar toward your chest.'),
(14, 3, 'Lower', 'Slowly lower back to start.'),
(14, 4, 'Repeat', 'Perform the desired number of reps.'),
(15, 1, 'Setup', 'Stand upright, hold a dumbbell in each hand with palms facing your body, arms at your sides.'),
(15, 2, 'Curl', 'Keep your elbows close to your body and lift the dumbbells toward your shoulders, keeping palms facing each other.'),
(15, 3, 'Lower', 'Slowly lower the dumbbells back to the starting position.'),
(15, 4, 'Repeat', 'Perform the desired number of reps with controlled movements.');

/*Triceps*/
INSERT INTO exercises (name, target, muscle_group, image) VALUES
('Triceps Dips', 'Triceps / Back Arm', 'Triceps', 'Tdips.jpeg'),
('Triceps Pushdowns', 'Triceps / Back Arm', 'Triceps', 'Tpushdown.jpg'),
('Overhead Triceps Extension', 'Triceps / Back Arm', 'Triceps', 'OverT.jpg');

INSERT INTO exercise_steps (exercise_id, step_order, title, detail) VALUES
(16, 1, 'Setup', 'Place hands on a bench or parallel bars, legs extended forward.'),
(16, 2, 'Lower', 'Bend elbows to lower your body toward the ground.'),
(16, 3, 'Press Up', 'Push through your palms to straighten arms and lift body back up.'),
(16, 4, 'Repeat', 'Perform desired reps.'),
(17, 1, 'Setup', 'Stand at a cable machine, hold the bar/rope with palms facing down.'),
(17, 2, 'Press Down', 'Extend elbows to push the bar/rope toward thighs.'),
(17, 3, 'Return', 'Slowly allow the bar/rope to rise back to start.'),
(17, 4, 'Repeat', 'Perform desired reps.'),
(18, 1, 'Setup', 'Hold a dumbbell or barbell overhead with both hands, arms extended.'),
(18, 2, 'Lower', 'Bend elbows to lower the weight behind your head.'),
(18, 3, 'Press Up', 'Extend elbows to lift the weight back overhead.'),
(18, 4, 'Repeat', 'Perform desired reps.');

/*Forearms*/
INSERT INTO exercises (name, target, muscle_group, image) VALUES
('Wrist Curls', 'Forearms / Flexors', 'Forearms', 'wcurl.webp'),
('Reverse Wrist Curls', 'Forearms / Extensors', 'Forearms', 'rwcurl.webp'),
('Plate Pinches', 'Forearms / Grip Strength', 'Forearms', 'plate.webp');

INSERT INTO exercise_steps (exercise_id, step_order, title, detail) VALUES
(19, 1, 'Setup', 'Sit on a bench, hold a dumbbell in each hand with palms up.'),
(19, 2, 'Curl', 'Flex your wrists to lift the dumbbells.'),
(19, 3, 'Lower', 'Slowly lower back to start.'),
(19, 4, 'Repeat', 'Perform desired reps.'),
(20, 1, 'Setup', 'Sit on a bench, hold a dumbbell in each hand with palms facing down.'),
(20, 2, 'Curl', 'Extend your wrists to lift the dumbbells.'),
(20, 3, 'Lower', 'Slowly lower back to start.'),
(20, 4, 'Repeat', 'Perform desired reps.'),
(21, 1, 'Setup', 'Hold two weight plates together (smooth sides out) between your fingers and thumb.'),
(21, 2, 'Hold', 'Keep the plates pinched and lift them off the ground.'),
(21, 3, 'Lower', 'Slowly set the plates down.'),
(21, 4, 'Repeat', 'Perform desired sets or duration.');

/*Shoulders*/
INSERT INTO exercises (name, target, muscle_group, image) VALUES
('Shoulder Press', 'Deltoids / All Heads', 'Shoulders', 'spress.jpg'),
('Lateral Raises', 'Lateral Deltoids / Side Shoulders', 'Shoulders', 'shoulder-raise.jpg'),
('Rear Delt Flys', 'Posterior Deltoids / Rear Shoulders', 'Shoulders', 'shoulder-bench.jpg');

INSERT INTO exercise_steps (exercise_id, step_order, title, detail) VALUES
(22, 1, 'Setup', 'Sit or stand, hold dumbbells at shoulder height, palms facing forward.'),
(22, 2, 'Press Up', 'Push dumbbells overhead until arms are fully extended.'),
(22, 3, 'Lower', 'Slowly bring dumbbells back to shoulder height.'),
(22, 4, 'Repeat', 'Perform desired reps.'),
(23, 1, 'Setup', 'Stand upright, hold dumbbells at sides, palms facing inward.'),
(23, 2, 'Raise', 'Lift arms to the sides until shoulder height.'),
(23, 3, 'Lower', 'Slowly lower back to start.'),
(23, 4, 'Repeat', 'Perform desired reps.'),
(24, 1, 'Setup', 'Bend forward at hips, dumbbells in hand, palms facing each other.'),
(24, 2, 'Raise', 'Lift arms out to the sides until level with shoulders.'),
(24, 3, 'Lower', 'Slowly lower the dumbbells back to the starting position.'),
(24, 4, 'Repeat', 'Perform desired reps.');

/*Cardio*/
INSERT INTO cardio_activities (id, name, image, sort_order) VALUES
(1, 'Running / Treadmill', 'running.jpg', 1),
(2, 'Cycling', 'bike.jpg', 2),
(3, 'Rope Jumping', 'jump.jpeg', 3),
(4, 'Swimming', 'swim.jpeg', 4),
(5, 'Aerobic', 'aerobic.jpeg', 5),
(6, 'Battle Rope', 'rope.jpeg', 6);

/*Food*/
INSERT INTO nutrition_topics (id, title, image, description, sort_order) VALUES
(1, 'Food', 'food.jpeg', 'Food is something you eat every day, but mostly people just eat until they are full. Anyway, calories are very important: if you eat more than your body needs you will get fat. On the other hand, if you eat less than your body needs you will get skinny.', 1),
(2, 'BMI (Body Mass Index)', 'Bmi.jpeg', 'BMI stands for body mass index, a simple tool that uses your height and weight to estimate your body fat.', 2),
(3, 'TDEE (Energy Expenditure)', 'tdee.jpg', 'TDEE is your activity + your BMR. If your BMR = 2000, that means if you just lie on the bed and do nothing that day, your body burns 2000 calories. TDEE adds activity: for example, if your TDEE is 2500, that is the number your body can burn with your activities that day. Another tip: if you want to get more skinny, I recommend eating 250-500 less than your TDEE. If you want to get bigger, I recommend eating 250-500 more than your TDEE.', 3);