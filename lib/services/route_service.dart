import '../models/route.dart';

class RouteService {

  // Sample TroTro routes
  final List<RouteModel> routes = [

    RouteModel(
      from: "Circle",
      to: "Madina",
      fare: "GH₵8",
      duration: "35 mins",
    ),

    RouteModel(
      from: "Kaneshie",
      to: "Kasoa",
      fare: "GH₵10",
      duration: "45 mins",
    ),

    RouteModel(
      from: "Tema",
      to: "Accra Central",
      fare: "GH₵12",
      duration: "40 mins",
    ),

    RouteModel(
      from: "37 Station",
      to: "Legon",
      fare: "GH₵5",
      duration: "25 mins",
    ),

    RouteModel(
      from: "Adenta",
      to: "Madina",
      fare: "GH₵6",
      duration: "20 mins",
    ),

  ];



  // Get all routes
  List<RouteModel> getRoutes(){

    return routes;

  }



  // Search routes
  List<RouteModel> searchRoutes(String query){

    if(query.isEmpty){

      return routes;

    }


    return routes.where((route){

      return route.from
              .toLowerCase()
              .contains(query.toLowerCase()) ||

          route.to
              .toLowerCase()
              .contains(query.toLowerCase());

    }).toList();

  }




  // Find route between two places
  RouteModel? findRoute(
      String from,
      String to,
      ){

    try {

      return routes.firstWhere(
        (route) =>
            route.from.toLowerCase() ==
                from.toLowerCase() &&
            route.to.toLowerCase() ==
                to.toLowerCase(),
      );

    } catch(e){

      return null;

    }

  }

}