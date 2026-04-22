require "test_helper"

class ProductMailerTest < ActionMailer::TestCase
  test "in_stock sends the product back-in-stock notification" do
    product = products(:tshirt)
    subscriber = subscribers(:david)

    mail = ProductMailer.with(product: product, subscriber: subscriber).in_stock

    assert_emails 1 do
      mail.deliver_now
    end

    assert_equal [ subscriber.email ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match product.name, mail.body.encoded
    assert_match Rails.application.routes.url_helpers.product_url(product, host: "example.com"), mail.body.encoded
    assert_match Rails.application.routes.url_helpers.unsubscribe_url(token: subscriber.generate_token_for(:unsubscribe), host: "example.com"), mail.body.encoded
  end
end
