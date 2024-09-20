module FlashHelper
  def flash_class(flash_type)
    {
      success: "daisy-alert-success",
      error: "daisy-alert-danger",
      alert: "daisy-alert-warning"
    }.with_indifferent_access.fetch(flash_type, nil)
  end
end
