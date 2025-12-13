class ExerciseItem {
  final String id;
  final String name;
  final String imageUrl;
  final String description;

  const ExerciseItem(
      {required this.id,
      required this.name,
      required this.imageUrl,
      this.description = ''});
}

class WorkoutCategory {
  final String id;
  final String emoji;
  final String name;
  final List<ExerciseItem> items;

  const WorkoutCategory(
      {required this.id,
      required this.emoji,
      required this.name,
      required this.items});
}

const _exercisePlaceholder =
    'https://via.placeholder.com/300x200.png?text=Exercise';

const workoutCategories = <WorkoutCategory>[
  const WorkoutCategory(
    id: 'chest',
    emoji: '🏋️‍♂️',
    name: 'Chest Exercises',
    items: <ExerciseItem>[
      const ExerciseItem(
          id: 'bench_press',
          name: 'Bench Press',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'incline_bench_press',
          name: 'Incline Bench Press',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'decline_bench_press',
          name: 'Decline Bench Press',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'push_up', name: 'Push-Up', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'chest_fly', name: 'Chest Fly', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'cable_fly', name: 'Cable Fly', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'dumbbell_press',
          name: 'Dumbbell Press',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'chest_dips', name: 'Chest Dips', imageUrl: _exercisePlaceholder),
    ],
  ),
  const WorkoutCategory(
    id: 'back',
    emoji: '🧗‍♂️',
    name: 'Back Exercises',
    items: <ExerciseItem>[
      const ExerciseItem(
          id: 'pull_up', name: 'Pull-Up', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'chin_up', name: 'Chin-Up', imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'lat_pulldown',
          name: 'Lat Pulldown',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'deadlift', name: 'Deadlift', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'bent_over_row',
          name: 'Bent-Over Row',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'seated_cable_row',
          name: 'Seated Cable Row',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 't_bar_row', name: 'T-Bar Row', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'face_pull', name: 'Face Pull', imageUrl: _exercisePlaceholder),
    ],
  ),
  const WorkoutCategory(
    id: 'legs',
    emoji: '🦵',
    name: 'Leg Exercises',
    items: <ExerciseItem>[
      const ExerciseItem(
          id: 'squat', name: 'Squat', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'front_squat',
          name: 'Front Squat',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'leg_press', name: 'Leg Press', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'lunges', name: 'Lunges', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'walking_lunges',
          name: 'Walking Lunges',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'leg_extension',
          name: 'Leg Extension',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'leg_curl', name: 'Leg Curl', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'romanian_deadlift',
          name: 'Romanian Deadlift',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'calf_raise', name: 'Calf Raise', imageUrl: _exercisePlaceholder),
    ],
  ),
  const WorkoutCategory(
    id: 'shoulders',
    emoji: '🤾‍♂️',
    name: 'Shoulder Exercises',
    items: <ExerciseItem>[
      const ExerciseItem(
          id: 'shoulder_press',
          name: 'Shoulder Press',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'dumbbell_shoulder_press',
          name: 'Dumbbell Shoulder Press',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'lateral_raise',
          name: 'Lateral Raise',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'front_raise',
          name: 'Front Raise',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'rear_delt_fly',
          name: 'Rear Delt Fly',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'upright_row',
          name: 'Upright Row',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'arnold_press',
          name: 'Arnold Press',
          imageUrl: _exercisePlaceholder),
    ],
  ),
  const WorkoutCategory(
    id: 'arms',
    emoji: '💪',
    name: 'Arm Exercises',
    items: <ExerciseItem>[
      const ExerciseItem(
          id: 'barbell_curl',
          name: 'Barbell Curl',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'dumbbell_curl',
          name: 'Dumbbell Curl',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'hammer_curl',
          name: 'Hammer Curl',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'preacher_curl',
          name: 'Preacher Curl',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'concentration_curl',
          name: 'Concentration Curl',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'triceps_pushdown',
          name: 'Triceps Pushdown',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'skull_crushers',
          name: 'Skull Crushers',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'close_grip_bench',
          name: 'Close-Grip Bench Press',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'overhead_triceps_extension',
          name: 'Overhead Triceps Extension',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'dips', name: 'Dips', imageUrl: _exercisePlaceholder),
    ],
  ),
  const WorkoutCategory(
    id: 'core',
    emoji: '🧍‍♂️',
    name: 'Core / Abs Exercises',
    items: <ExerciseItem>[
      const ExerciseItem(
          id: 'plank', name: 'Plank', imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'crunch', name: 'Crunch', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'sit_up', name: 'Sit-Up', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'russian_twist',
          name: 'Russian Twist',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'hanging_leg_raise',
          name: 'Hanging Leg Raise',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'bicycle_crunch',
          name: 'Bicycle Crunch',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'mountain_climbers',
          name: 'Mountain Climbers',
          imageUrl: _exercisePlaceholder),
    ],
  ),
  const WorkoutCategory(
    id: 'cardio',
    emoji: '🏃‍♂️',
    name: 'Cardio Exercises',
    items: <ExerciseItem>[
      const ExerciseItem(
          id: 'running', name: 'Running', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'jogging', name: 'Jogging', imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'walking', name: 'Walking', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'cycling', name: 'Cycling', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'jump_rope', name: 'Jump Rope', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'rowing', name: 'Rowing', imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'stair_climber',
          name: 'Stair Climber',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'swimming', name: 'Swimming', imageUrl: _exercisePlaceholder),
    ],
  ),
  const WorkoutCategory(
    id: 'full_body',
    emoji: '🤸‍♂️',
    name: 'Full Body Exercises',
    items: <ExerciseItem>[
      const ExerciseItem(
          id: 'burpees', name: 'Burpees', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'clean_and_press',
          name: 'Clean and Press',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'kettlebell_swing',
          name: 'Kettlebell Swing',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'thrusters', name: 'Thrusters', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          id: 'snatch', name: 'Snatch', imageUrl: _exercisePlaceholder),
    ],
  ),
];
