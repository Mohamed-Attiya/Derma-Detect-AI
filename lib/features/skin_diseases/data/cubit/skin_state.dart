abstract class SkinState
{
  const SkinState();
}
class SkinInitial extends SkinState
{
  const SkinInitial();
}
class SkinLoading extends SkinState
{
  const SkinLoading();
}
class SkinSuccess extends SkinState
{
  final String prediction;
  final double confidence;
  const SkinSuccess({
    required this.prediction,
    required this.confidence,
  });
}
class SkinError extends SkinState
{
  final String error;
  const SkinError({required this.error});
}