require "rails_helper"

describe Jobler::PageRender do
  let(:job) { create :job }
  let(:page_render) { Jobler::PageRender.new(job: job, name: "report") }

  describe "#body" do
    it "answers the stored HTML as UTF-8 although the result column is binary" do
      create :result, job: job, name: "report", result: "<p>Afstemt 104358</p>"

      expect(page_render.body).to eq "<p>Afstemt 104358</p>"
      expect(page_render.body.encoding).to eq Encoding::UTF_8
    end

    it "answers UTF-8 when the driver returns the binary column as ASCII-8BIT" do
      stored = create :result, job: job, name: "report", result: "<p>Afstemt 104358</p>"
      allow(stored).to receive(:result).and_return("<p>Afstemt 104358</p>".b)

      expect(page_render.body).to eq "<p>Afstemt 104358</p>"
      expect(page_render.body.encoding).to eq Encoding::UTF_8
    end
  end
end
