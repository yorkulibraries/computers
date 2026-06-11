# Best In Place 3.x calls ActionView::Base.new with no arguments during boot.
# Rails 6.1 requires an explicit lookup context, assignments, and controller.
module BestInPlaceRails61ActionViewBaseNew
  def new(*args, &block)
    if args.empty? && !block
      with_empty_template_cache.new(ActionView::LookupContext.new([]), {}, nil)
    else
      super
    end
  end
end

ActionView::Base.singleton_class.prepend(BestInPlaceRails61ActionViewBaseNew)
