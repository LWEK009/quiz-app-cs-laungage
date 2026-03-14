class QuizCard {
  final String question;
  final String answer;

  const QuizCard({required this.question, required this.answer});
}

class QuizDeck {
  final String id;
  final String title;
  final String subtitle;
  final String icon;
  final List<QuizCard> cards;

  const QuizDeck({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.cards,
  });
}

final List<QuizDeck> quizDecks = [
  QuizDeck(
    id: 'python',
    title: 'Python',
    subtitle: 'Syntax, types & basics',
    icon: '🐍',
    cards: const [
      QuizCard(
        question: 'What keyword defines a function in Python?',
        answer: 'def',
      ),
      QuizCard(
        question: 'Which symbol is used for single-line comments in Python?',
        answer: '#',
      ),
      QuizCard(
        question: 'What is the correct way to create an empty list?',
        answer: '[] or list()',
      ),
      QuizCard(
        question: 'What does "immutable" mean for a tuple?',
        answer: 'Tuples cannot be modified after creation.',
      ),
      QuizCard(
        question: 'Which method returns the number of items in a list?',
        answer: 'len()',
      ),
      QuizCard(
        question: 'What is the output of: print(2 ** 3)?',
        answer: '8 (exponentiation)',
      ),
      QuizCard(
        question: 'How do you start a multi-line string in Python?',
        answer: 'Triple quotes: """ or \'\'\'',
      ),
      QuizCard(
        question: 'What does range(5) produce?',
        answer: '0, 1, 2, 3, 4',
      ),
    ],
  ),
  QuizDeck(
    id: 'javascript',
    title: 'JavaScript',
    subtitle: 'ES6+ & DOM',
    icon: '📜',
    cards: const [
      QuizCard(
        question: 'What keyword declares a block-scoped variable?',
        answer: 'let or const',
      ),
      QuizCard(
        question: 'What is === compared to ==?',
        answer: 'Strict equality (no type coercion)',
      ),
      QuizCard(
        question: 'What does "hoisting" mean?',
        answer: 'Variables/function declarations are moved to the top of their scope.',
      ),
      QuizCard(
        question: 'How do you define an arrow function?',
        answer: 'const fn = () => {} or (x) => x * 2',
      ),
      QuizCard(
        question: 'What is the spread operator?',
        answer: '... (e.g. [...arr], {...obj})',
      ),
      QuizCard(
        question: 'What does async/await do?',
        answer: 'Handles Promises with synchronous-looking code.',
      ),
      QuizCard(
        question: 'What is null coalescing (??)?',
        answer: 'Returns right-hand side when left is null or undefined.',
      ),
      QuizCard(
        question: 'How do you add an element to the end of an array?',
        answer: 'push() or spread: [...arr, item]',
      ),
    ],
  ),
  QuizDeck(
    id: 'java',
    title: 'Java',
    subtitle: 'OOP & JVM',
    icon: '☕',
    cards: const [
      QuizCard(
        question: 'What is the JVM?',
        answer: 'Java Virtual Machine — runs bytecode and provides portability.',
      ),
      QuizCard(
        question: 'What keyword makes a class not subclassable?',
        answer: 'final',
      ),
      QuizCard(
        question: 'Difference between == and .equals() for objects?',
        answer: '== compares references; .equals() compares content (if overridden).',
      ),
      QuizCard(
        question: 'What is the default value of an uninitialized object reference?',
        answer: 'null',
      ),
      QuizCard(
        question: 'What does "static" mean for a method?',
        answer: 'Belongs to the class, not instances; called without an object.',
      ),
      QuizCard(
        question: 'What is an interface in Java?',
        answer: 'A contract of methods a class must implement (no method bodies).',
      ),
      QuizCard(
        question: 'What is autoboxing?',
        answer: 'Automatic conversion between primitives and wrapper types (e.g. int ↔ Integer).',
      ),
      QuizCard(
        question: 'What keyword is used for inheritance?',
        answer: 'extends',
      ),
    ],
  ),
  QuizDeck(
    id: 'cpp',
    title: 'C++',
    subtitle: 'Memory & templates',
    icon: '⚡',
    cards: const [
      QuizCard(
        question: 'What is a pointer?',
        answer: 'A variable that holds a memory address.',
      ),
      QuizCard(
        question: 'What is the difference between * and & in declarations?',
        answer: '* declares a pointer; & gets the address of a variable.',
      ),
      QuizCard(
        question: 'What does "const" at the end of a member function mean?',
        answer: 'The function cannot modify member variables (const member function).',
      ),
      QuizCard(
        question: 'What is RAII?',
        answer: 'Resource Acquisition Is Initialization — tie resource lifetime to object lifetime.',
      ),
      QuizCard(
        question: 'What is a template?',
        answer: 'A way to write generic code that works with different types.',
      ),
      QuizCard(
        question: 'What is the difference between struct and class in C++?',
        answer: 'Default access: struct is public, class is private. Otherwise same.',
      ),
      QuizCard(
        question: 'What does "override" keyword do?',
        answer: 'Marks a method as overriding a virtual base method; compiler checks.',
      ),
      QuizCard(
        question: 'What is a smart pointer?',
        answer: 'Objects that manage dynamic memory (e.g. unique_ptr, shared_ptr).',
      ),
    ],
  ),
  QuizDeck(
    id: 'rust',
    title: 'Rust',
    subtitle: 'Ownership & safety',
    icon: '🦀',
    cards: const [
      QuizCard(
        question: 'What are the three rules of ownership?',
        answer: 'Each value has one owner; when owner goes out of scope value is dropped; ownership can be moved.',
      ),
      QuizCard(
        question: 'What is borrowing?',
        answer: 'References (&T, &mut T) that allow using a value without taking ownership.',
      ),
      QuizCard(
        question: 'What does the compiler guarantee about references?',
        answer: 'No data races; no dangling references; aliasing rules.',
      ),
      QuizCard(
        question: 'What is Option<T>?',
        answer: 'An enum representing an optional value: Some(T) or None.',
      ),
      QuizCard(
        question: 'What is Result<T, E>?',
        answer: 'An enum for fallible operations: Ok(T) or Err(E).',
      ),
      QuizCard(
        question: 'What does "mut" mean?',
        answer: 'Makes a variable or reference mutable.',
      ),
      QuizCard(
        question: 'What is a trait?',
        answer: 'Similar to an interface; defines shared behavior across types.',
      ),
      QuizCard(
        question: 'What does the ? operator do?',
        answer: 'Propagates errors: returns Err early from Result, or None from Option.',
      ),
    ],
  ),
];
