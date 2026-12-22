
import '../models/question_model.dart';

const List<Question> technologyQuestions = [
  Question(
    question: 'What does CPU stand for?',
    options: [
      'Central Processing Unit',
      'Computer Personal Unit',
      'Central Program Utility',
      'Control Processing User',
    ],
    correctAnswer: 1,
  ),
  Question(
    question: 'Which language is used for Flutter?',
    options: ['Java', 'Dart', 'Python', 'C++'],
    correctAnswer: 2,
  ),
  Question(
    question: 'What does HTML stand for?',
    options: [
      'High Text Machine Language',
      'Hyper Text Markup Language',
      'Hyper Transfer Main Language',
      'Home Tool Markup Language',
    ],
    correctAnswer: 2,
  ),
  Question(
    question: 'Which device is used to input text?',
    options: ['Monitor', 'Printer', 'Keyboard', 'Speaker'],
    correctAnswer: 3,
  ),
  Question(
    question: 'Which company developed Android?',
    options: ['Microsoft', 'Google', 'Apple', 'IBM'],
    correctAnswer: 2,
  ),
  Question(
    question: 'What does RAM stand for?',
    options: [
      'Random Access Memory',
      'Read Access Machine',
      'Run All Memory',
      'Rapid Action Memory',
    ],
    correctAnswer: 1,
  ),
  Question(
    question: 'Which one is an operating system?',
    options: ['Google Chrome', 'Windows', 'HTML', 'Python'],
    correctAnswer: 2,
  ),
  Question(
    question: 'Which symbol is used for comments in Dart?',
    options: ['//', '**', '##', '%%'],
    correctAnswer: 1,
  ),
  Question(
    question: 'What is the full form of URL?',
    options: [
      'Uniform Resource Locator',
      'Universal Reading Link',
      'User Resource Location',
      'Uniform Reference Link',
    ],
    correctAnswer: 1,
  ),
  Question(
    question: 'Which one is a web browser?',
    options: ['Flutter', 'Dart', 'Google Chrome', 'Firebase'],
    correctAnswer: 3,
  ),
];

const List<Question> scienceQuestions = [
  Question(
    question: 'Which planet is known as the Red Planet?',
    options: ['Earth', 'Mars', 'Venus', 'Jupiter'],
    correctAnswer: 2,
  ),
  Question(
    question: 'What is the chemical formula of water?',
    options: ['CO2', 'O2', 'H2O', 'NaCl'],
    correctAnswer: 3,
  ),
  Question(
    question: 'Which gas do plants absorb?',
    options: ['Oxygen', 'Carbon dioxide', 'Nitrogen', 'Hydrogen'],
    correctAnswer: 2,
  ),
  Question(
    question: 'What is the center of an atom called?',
    options: ['Electron', 'Proton', 'Nucleus', 'Neutron'],
    correctAnswer: 3,
  ),
  Question(
    question: 'Which organ pumps blood in the human body?',
    options: ['Brain', 'Heart', 'Lungs', 'Kidney'],
    correctAnswer: 2,
  ),
  Question(
    question: 'What is the closest star to Earth?',
    options: ['Sirius', 'Sun', 'Polaris', 'Vega'],
    correctAnswer: 2,
  ),
  Question(
    question: 'What force pulls objects towards Earth?',
    options: ['Friction', 'Magnetism', 'Gravity', 'Electricity'],
    correctAnswer: 3,
  ),
  Question(
    question: 'What is the boiling point of water at sea level?',
    options: ['50°C', '75°C', '100°C', '150°C'],
    correctAnswer: 3,
  ),
  Question(
    question: 'Which vitamin is produced with sunlight exposure?',
    options: ['Vitamin A', 'Vitamin B', 'Vitamin C', 'Vitamin D'],
    correctAnswer: 4,
  ),
  Question(
    question: 'Which part of the plant absorbs water?',
    options: ['Flower', 'Leaves', 'Roots', 'Stem'],
    correctAnswer: 3,
  ),
];

List<Question> getQuestions(String category) {
  if (category == 'Science') {
    return scienceQuestions;
  }

  return technologyQuestions;
}
