require "spec"
require "../src/ara4103"

describe Ara4103 do
  it "identifies itself in three languages" do
    Ara4103.summary("en").should contain("ARA 4103")
    Ara4103.summary("pt").should contain("ARA 4103")
    Ara4103.summary("es").should contain("ARA 4103")
  end

  it "has pet care ideas in EN, PT and ES" do
    Ara4103::IDEAS.size.should eq(4)
    Ara4103::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara4103.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara4103::Task.new("a", true), Ara4103::Task.new("b")]
    Ara4103.tasks_done(tasks).should eq(1)
    guests = [Ara4103::Guest.new("Ana", 1, true), Ara4103::Guest.new("Bob", 2)]
    Ara4103.confirmed_count(guests).should eq(1)
    Ara4103.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara4103.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara4103::Moment.new("20:00", "toast"), Ara4103::Moment.new("19:00", "arrival")]
    Ara4103.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara4103.search_ideas("", "en").size.should eq(4)
    Ara4103.privacy_note("en").should contain("device")
    Ara4103.privacy_note("pt").should contain("aparelho")
    Ara4103.privacy_note("es").should contain("dispositivo")
  end
end
