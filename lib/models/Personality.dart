enum Personality{Thinker,Feeler,Planner,Adventurer}

class Personalities {
  static const Map<Personality, String> messages = {
    Personality.Thinker: 'You are a Thinker \n 🧠 \n Logical, curious, and focused on ideas.',
    Personality.Feeler: 'You are a Feeler \n💖\n Empathetic, warm, and guided by emotion.',
    Personality.Planner: 'You are a Planner \n🗓️\n Organized, strategic, and goal-oriented.',
    Personality.Adventurer: 'You are an Adventurer \n🗺️\n Spontaneous, bold, and always exploring.',
  };
}