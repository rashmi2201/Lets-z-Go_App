class EventsModel {
  String? status;
  List<Data>? data;

  EventsModel({this.status, this.data});

  EventsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? title;
  String? city;
  String? country;
  String? category;
  String? maxParent;
  String? location;
  String? date;
  String? time;
  List<Images>? images;
  Null? distance;

  Data(
      {this.id,
        this.title,
        this.city,
        this.country,
        this.category,
        this.maxParent,
        this.location,
        this.date,
        this.time,
        this.images,
        this.distance});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    city = json['city'];
    country = json['country'];
    category = json['category'];
    maxParent = json['max_parent'];
    location = json['location'];
    date = json['date'];
    time = json['time'];
    if (json['images'] != null) {
      images = <Images>[];
      json['images'].forEach((v) {
        images!.add(new Images.fromJson(v));
      });
    }
    distance = json['distance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['city'] = this.city;
    data['country'] = this.country;
    data['category'] = this.category;
    data['max_parent'] = this.maxParent;
    data['location'] = this.location;
    data['date'] = this.date;
    data['time'] = this.time;
    if (this.images != null) {
      data['images'] = this.images!.map((v) => v.toJson()).toList();
    }
    data['distance'] = this.distance;
    return data;
  }
}

class Images {
  String? ratio;
  String? url;
  int? width;
  int? height;
  bool? fallback;

  Images({this.ratio, this.url, this.width, this.height, this.fallback});

  Images.fromJson(Map<String, dynamic> json) {
    ratio = json['ratio'];
    url = json['url'];
    width = json['width'];
    height = json['height'];
    fallback = json['fallback'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ratio'] = this.ratio;
    data['url'] = this.url;
    data['width'] = this.width;
    data['height'] = this.height;
    data['fallback'] = this.fallback;
    return data;
  }
}
