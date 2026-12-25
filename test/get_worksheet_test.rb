require_relative 'test_helper'

describe "FastExcel::Worksheet" do
  before do
    @workbook = FastExcel.open(constant_memory: true)
  end

  describe "#get_worksheet_by_name" do
    it "should return nil if worksheet does not exist" do
      ws = @workbook.get_worksheet_by_name("Page1")
      assert_nil(ws)

      assert_nil(@workbook.get_worksheet_by_name(nil))
      assert_nil(@workbook.get_worksheet_by_name(:Page1))
    end

    it "should return worksheet if worksheet does exist" do
      @workbook.add_worksheet("Page1")

      ws = @workbook.get_worksheet_by_name("Page1")
      ws.write_row(0, ['1'])
      assert_kind_of(Libxlsxwriter::Worksheet, ws)

      ws_by_sym = @workbook.get_worksheet_by_name(:Page1)
      assert_kind_of(Libxlsxwriter::Worksheet, ws_by_sym)
    end

    it "should return the added worksheet, so that rows are appended after the existing ones" do
      worksheet = @workbook.add_worksheet("Page1")
      worksheet.append_row(["header"])

      @workbook.get_worksheet_by_name("Page1").append_row(["value"])
      assert_equal(1, worksheet.last_row_number)
      assert_equal([["header"], ["value"]], get_arrays(@workbook))
    end

    it "should find worksheets with non-ASCII names" do
      worksheet = @workbook.add_worksheet("Übersicht")
      assert_same(worksheet, @workbook.get_worksheet_by_name("Übersicht"))
    end
  end
end
