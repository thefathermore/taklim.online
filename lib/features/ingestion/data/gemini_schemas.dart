/// JSON response schemas for Gemini REST structured outputs.
class GeminiSchemas {
  GeminiSchemas._();

  static Map<String, dynamic> get chunkPlanSchema => {
        'type': 'OBJECT',
        'properties': {
          'chunks': {
            'type': 'ARRAY',
            'items': {
              'type': 'OBJECT',
              'properties': {
                'startSec': {'type': 'INTEGER'},
                'endSec': {'type': 'INTEGER'},
                'title': {'type': 'STRING'},
                'keyPoints': {
                  'type': 'ARRAY',
                  'items': {'type': 'STRING'},
                },
                'questions': {
                  'type': 'ARRAY',
                  'items': _questionSchema,
                },
              },
              'required': [
                'startSec',
                'endSec',
                'title',
                'keyPoints',
                'questions',
              ],
            },
          },
        },
        'required': ['chunks'],
      };

  static Map<String, dynamic> get fallbackSliceQuizSchema => {
        'type': 'OBJECT',
        'properties': {
          'slices': {
            'type': 'ARRAY',
            'items': {
              'type': 'OBJECT',
              'properties': {
                'index': {'type': 'INTEGER'},
                'title': {'type': 'STRING'},
                'keyPoints': {
                  'type': 'ARRAY',
                  'items': {'type': 'STRING'},
                },
                'questions': {
                  'type': 'ARRAY',
                  'items': _questionSchema,
                },
              },
              'required': ['index', 'title', 'keyPoints', 'questions'],
            },
          },
        },
        'required': ['slices'],
      };

  static Map<String, dynamic> get weeklyQuizSchema => {
        'type': 'OBJECT',
        'properties': {
          'questions': {
            'type': 'ARRAY',
            'items': _questionSchema,
          },
        },
        'required': ['questions'],
      };

  static Map<String, dynamic> get serializedPdfMatchSchema => {
        'type': 'OBJECT',
        'properties': {
          'matches': {
            'type': 'ARRAY',
            'items': {
              'type': 'OBJECT',
              'properties': {
                'chunkId': {'type': 'INTEGER'},
                'documentId': {'type': 'INTEGER'},
                'confidence': {'type': 'NUMBER'},
              },
              'required': ['chunkId', 'documentId', 'confidence'],
            },
          },
        },
        'required': ['matches'],
      };

  static Map<String, dynamic> get ebookPageMatchSchema => {
        'type': 'OBJECT',
        'properties': {
          'ranges': {
            'type': 'ARRAY',
            'items': {
              'type': 'OBJECT',
              'properties': {
                'chunkId': {'type': 'INTEGER'},
                'startPage': {'type': 'INTEGER'},
                'endPage': {'type': 'INTEGER'},
              },
              'required': ['chunkId', 'startPage', 'endPage'],
            },
          },
        },
        'required': ['ranges'],
      };

  static Map<String, dynamic> get _questionSchema => {
        'type': 'OBJECT',
        'properties': {
          'question': {'type': 'STRING'},
          'options': {
            'type': 'ARRAY',
            'items': {'type': 'STRING'},
          },
          'correctIndex': {'type': 'INTEGER'},
          'explanation': {'type': 'STRING'},
        },
        'required': ['question', 'options', 'correctIndex', 'explanation'],
      };
}
