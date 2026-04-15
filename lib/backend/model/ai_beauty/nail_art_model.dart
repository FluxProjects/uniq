class NailArtDesign {
  final String title;
  final String description;
  final String imagePrompt;

  NailArtDesign({
    required this.title,
    required this.description,
    required this.imagePrompt,
  });

  factory NailArtDesign.fromJson(Map<String, dynamic> json) {
    return NailArtDesign(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      imagePrompt: json['image_prompt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'image_prompt': imagePrompt,
    };
  }
}
