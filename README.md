$ aws bedrock list-inference-profiles --region us-east-2 --query "inferenceProfileSummaries[?contains(inferenceProfileId,'sonnet')].[inferenceProfileId,status]" --output table 

----------------------------------------------------------------

|                     ListInferenceProfiles                    |

+----------------------------------------------------+---------+

|  us.anthropic.claude-sonnet-5                      |  ACTIVE |

|  global.anthropic.claude-sonnet-4-6                |  ACTIVE |

|  global.anthropic.claude-sonnet-5                  |  ACTIVE |

|  us.anthropic.claude-sonnet-4-6                    |  ACTIVE |

|  us.anthropic.claude-sonnet-5-5                    |  ACTIVE |

|  global.anthropic.claude-sonnet-5-5                |  ACTIVE |

|  us.anthropic.claude-sonnet-4-5-20250929-v1:0      |  ACTIVE |

|  global.anthropic.claude-sonnet-4-5-20250929-v1:0  |  ACTIVE |

+----------------------------------------------------+---------+
 
