/*HomePage*/
CREATE TABLE categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  emoji VARCHAR(10),
  image VARCHAR(255),
  link VARCHAR(100),
  description TEXT,
  sort_order INT DEFAULT 0
);

/*MuscleGroup*/
CREATE TABLE muscle_groups (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  image VARCHAR(255),
  link VARCHAR(100),
  sort_order INT DEFAULT 0
);

/*Exercises*/
CREATE TABLE exercises (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  target VARCHAR(100),
  muscle_group VARCHAR(50) NOT NULL,
  image VARCHAR(255)
);
CREATE TABLE exercise_steps (
  id INT AUTO_INCREMENT PRIMARY KEY,
  exercise_id INT NOT NULL,
  step_order INT NOT NULL,
  title VARCHAR(50),
  detail TEXT,
  FOREIGN KEY (exercise_id) REFERENCES exercises(id) ON DELETE CASCADE
);

/*Cardio*/
CREATE TABLE cardio_activities (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  image VARCHAR(255),
  sort_order INT DEFAULT 0
);

/*Food*/
CREATE TABLE nutrition_topics (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  image VARCHAR(255),
  description TEXT,
  sort_order INT DEFAULT 0
);

