$(document).ready(function() {

  var $byLocationActivity = $("#by_location_activity");
  if ($byLocationActivity.length) {
    new Morris.Bar({
      element: 'by_location_activity',
      data: $byLocationActivity.data("computers"),
      xkey: 'location',
      ykeys: ['total_computers', 'active_computers', 'not_in_use_computers'],
      labels: ['Total', 'Currently In Use', "Free"]
    });
  }

  var $troubledComputers = $("#troubled_computers");
  if ($troubledComputers.length) {
    new Morris.Donut({
      element: 'troubled_computers',
      data: $troubledComputers.data("computers")
    });
  }


  var $byStatusOfActivity = $("#by_status_of_activity");
  if ($byStatusOfActivity.length) {
    new Morris.Bar({
      element: 'by_status_of_activity',
      data: $byStatusOfActivity.data("computers"),
      xkey: 'status',
      ykeys: ['value'],
      labels: ['Computers']
    });
  }


});
