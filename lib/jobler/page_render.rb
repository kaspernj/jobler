class Jobler::PageRender
  def initialize(args)
    @job = args.fetch(:job)
    @name = args.fetch(:name)
  end

  # `result` is a binary column, so the driver hands the HTML back tagged ASCII-8BIT even though it was
  # written as UTF-8. Re-tag it, otherwise a caller comparing the body against a UTF-8 string raises
  # Encoding::CompatibilityError.
  def body
    @job.results.find_by!(name: @name).result.to_s.dup.force_encoding(Encoding::UTF_8)
  end
end
