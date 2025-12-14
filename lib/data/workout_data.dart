class ExerciseItem {
  final String id;
  final String name;
  final String imageUrl;
  final String description;
  // Remote ExerciseDB id (nullable). Keeps local slugs unchanged.
  final String? remoteId;
  // New nullable enrichment fields (backwards compatible)
  final String? bodyPart;
  final String? equipment;
  final String? muscle;
  final List<String> instructions;
  final String? gifUrl;

  const ExerciseItem(
      {required this.id,
      required this.name,
      required this.imageUrl,
      this.description = '',
      this.remoteId,
      this.bodyPart,
      this.equipment,
      this.muscle,
      this.instructions = const [],
      this.gifUrl});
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
          remoteId: null, // TODO: map remoteId to ExerciseDB id
          id: 'bench_press',
          name: 'Bench Press',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null, // TODO: map remoteId to ExerciseDB id
          id: 'incline_bench_press',
          name: 'Incline Bench Press',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'decline_bench_press',
          name: 'Decline Bench Press',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
        remoteId: 'exr_41n2hNXJadYcfjnd',
        id: 'push_up',
        name: 'Push-Up',
        imageUrl:
            "https://cdn.exercisedb.dev/w/images/YWYV3BP/41n2hNXJadYcfjnd__Push-up-m_Chest.png",
        description:
            "Push-ups are a versatile exercise that strengthens the chest, shoulders, triceps, and core muscles. They are ideal for improving upper body strength and endurance without equipment and can be modified for all fitness levels.\n\nKeywords: Chest workout at home, Bodyweight exercises for chest, Push-up variations, How to do a push-up, Benefits of push-ups, Push-up technique, Upper body bodyweight exercises, Strengthening chest muscles, Bodyweight chest workout, Home workouts for chest.\n\nVideo: https://cdn.exercisedb.dev/w/videos/G8ZH9KB/41n2hNXJadYcfjnd__Push-up-m_Chest.mp4",
        bodyPart: 'CHEST',
        equipment: 'BODY WEIGHT',
        // Detailed step instructions (from ExerciseDB)
        instructions: <String>[
          'Lower your body until your chest is close to the floor, keeping your back straight and your elbows close to your body.',
          'Push your body up, extending your arms fully but without locking your elbows, while maintaining your body in a straight line.',
          'Pause for a moment at the top of the push-up.',
          'Lower your body back down to the starting position, ensuring you don\'t drop your body too quickly, and repeat the exercise.',
          // Exercise tips included as additional instruction-style bullets
          'TIP: Hand Position — hands should be shoulder-width apart, directly under your shoulders to avoid excess strain.',
          'TIP: Full Range of Motion — lower until chest nearly touches floor and push back to full extension.',
          'TIP: Controlled Movement — avoid rushing; control descent and ascent for safety and effectiveness.',
          // Variations appended
          'VARIATION: Diamond Push-up — targets triceps (hands form a diamond).',
          'VARIATION: Wide Grip Push-up — places more focus on chest muscles.',
          'VARIATION: Decline Push-up — elevating feet increases difficulty.',
          'VARIATION: Spiderman Push-up — adds core and hip flexor challenge.',
        ],
        // Use the video URL as demonstration media
        gifUrl:
            'https://cdn.exercisedb.dev/w/videos/G8ZH9KB/41n2hNXJadYcfjnd__Push-up-m_Chest.mp4',
        // Keywords to help search/filter — also embedded in description for display
        // (kept here as part of description to avoid changing model shape)
        // Additional metadata appended to description
      ),
      const ExerciseItem(
          remoteId: null,
          id: 'chest_fly',
          name: 'Chest Fly',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'cable_fly',
          name: 'Cable Fly',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'dumbbell_press',
          name: 'Dumbbell Press',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'chest_dips',
          name: 'Chest Dips',
          imageUrl: _exercisePlaceholder),
    ],
  ),
  const WorkoutCategory(
    id: 'back',
    emoji: '🧗‍♂️',
    name: 'Back Exercises',
    items: <ExerciseItem>[
      const ExerciseItem(
          remoteId: null,
          id: 'pull_up',
          name: 'Pull-Up',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'chin_up',
          name: 'Chin-Up',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'lat_pulldown',
          name: 'Lat Pulldown',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'deadlift',
          name: 'Deadlift',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'bent_over_row',
          name: 'Bent-Over Row',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'seated_cable_row',
          name: 'Seated Cable Row',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 't_bar_row',
          name: 'T-Bar Row',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'face_pull',
          name: 'Face Pull',
          imageUrl: _exercisePlaceholder),
    ],
  ),
  const WorkoutCategory(
    id: 'legs',
    emoji: '🦵',
    name: 'Leg Exercises',
    items: <ExerciseItem>[
      const ExerciseItem(
          remoteId: null,
          id: 'squat',
          name: 'Squat',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'front_squat',
          name: 'Front Squat',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'leg_press', name: 'Leg Press', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'lunges',
          name: 'Lunges',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'walking_lunges',
          name: 'Walking Lunges',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'leg_extension',
          name: 'Leg Extension',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          id: 'leg_curl', name: 'Leg Curl', imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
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
          remoteId: null,
          id: 'shoulder_press',
          name: 'Shoulder Press',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'dumbbell_shoulder_press',
          name: 'Dumbbell Shoulder Press',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'lateral_raise',
          name: 'Lateral Raise',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'front_raise',
          name: 'Front Raise',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'rear_delt_fly',
          name: 'Rear Delt Fly',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'upright_row',
          name: 'Upright Row',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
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
          remoteId: null,
          id: 'barbell_curl',
          name: 'Barbell Curl',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'dumbbell_curl',
          name: 'Dumbbell Curl',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'hammer_curl',
          name: 'Hammer Curl',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'preacher_curl',
          name: 'Preacher Curl',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'concentration_curl',
          name: 'Concentration Curl',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'triceps_pushdown',
          name: 'Triceps Pushdown',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'skull_crushers',
          name: 'Skull Crushers',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'close_grip_bench',
          name: 'Close-Grip Bench Press',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'overhead_triceps_extension',
          name: 'Overhead Triceps Extension',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'dips',
          name: 'Dips',
          imageUrl: _exercisePlaceholder),
    ],
  ),
  const WorkoutCategory(
    id: 'core',
    emoji: '🧍‍♂️',
    name: 'Core / Abs Exercises',
    items: <ExerciseItem>[
      const ExerciseItem(
          remoteId: null,
          id: 'plank',
          name: 'Plank',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'crunch',
          name: 'Crunch',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'sit_up',
          name: 'Sit-Up',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'russian_twist',
          name: 'Russian Twist',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'hanging_leg_raise',
          name: 'Hanging Leg Raise',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'bicycle_crunch',
          name: 'Bicycle Crunch',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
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
          remoteId: null,
          id: 'running',
          name: 'Running',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'jogging',
          name: 'Jogging',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'walking',
          name: 'Walking',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'cycling',
          name: 'Cycling',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'jump_rope',
          name: 'Jump Rope',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'rowing',
          name: 'Rowing',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'stair_climber',
          name: 'Stair Climber',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'swimming',
          name: 'Swimming',
          imageUrl: _exercisePlaceholder),
    ],
  ),
  const WorkoutCategory(
    id: 'full_body',
    emoji: '🤸‍♂️',
    name: 'Full Body Exercises',
    items: <ExerciseItem>[
      const ExerciseItem(
          remoteId: null,
          id: 'burpees',
          name: 'Burpees',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'clean_and_press',
          name: 'Clean and Press',
          imageUrl: _exercisePlaceholder),
      ExerciseItem(
          remoteId: null,
          id: 'kettlebell_swing',
          name: 'Kettlebell Swing',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'thrusters',
          name: 'Thrusters',
          imageUrl: _exercisePlaceholder),
      const ExerciseItem(
          remoteId: null,
          id: 'snatch',
          name: 'Snatch',
          imageUrl: _exercisePlaceholder),
    ],
  ),
];
