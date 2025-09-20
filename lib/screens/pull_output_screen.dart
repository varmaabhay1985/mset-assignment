import 'package:flutter/material.dart';
import 'package:mset_application_app/models/pull_model.dart';
import 'package:mset_application_app/resources/color_manager.dart';
import 'package:mset_application_app/resources/strings_manager.dart';
import 'package:mset_application_app/resources/styles_manager.dart';
import 'package:mset_application_app/services/github_pull_api_service.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:intl/intl.dart';

class PullOutputScreen extends StatefulWidget {
  PullOutputScreen({
    super.key,
    required this.githubToken,
    required this.ownerName,
    required this.repoName,
  });

  String githubToken, ownerName, repoName;

  @override
  State<PullOutputScreen> createState() => _PullOutputScreenState();
}

class _PullOutputScreenState extends State<PullOutputScreen> {
  GithubPullApiService _apiService = GithubPullApiService();
  Future<List<PullModel?>?>? _pullFuture;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _pullFuture = _apiService.getPullData(
      widget.githubToken,
      widget.ownerName,
      widget.repoName,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ColorManager.primary,
      appBar: AppBar(
        backgroundColor: ColorManager.secondary,
        title: Text(
          AppStrings.pullOutputText,
          style: getBoldStyle(color: ColorManager.tertiary, fontSize: 22),
        ),
      ),
      body: FutureBuilder<List<PullModel?>?>(
        future: _pullFuture,
        builder: (context, snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.waiting:
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: ListView.builder(
                  itemCount: 10,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return getShimmerEffect();
                  },
                ),
              );
            case ConnectionState.active:
            case ConnectionState.done:
              if (snapshot.hasData) {
                List<PullModel?> _data = snapshot.data!;
                if (_data.isNotEmpty) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: ListView.builder(
                      itemCount: _data.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return getListViewUI(
                          _data[index]!.title ?? "Title",
                          _data[index]!.desc ?? "Description",
                          _data[index]!.username ?? "UserName",
                          _data[index]!.date ?? "Date",
                        );
                      },
                    ),
                  );
                } else {
                  return Center(
                    child: Text(
                      AppStrings.errorText3,
                      style: getSemiBoldStyle(
                        color: ColorManager.tertiary,
                        fontSize: 14,
                      ),
                    ),
                  );
                }
              } else {
                return Center(
                  child: Text(
                    AppStrings.errorText1,
                    style: getSemiBoldStyle(
                      color: ColorManager.tertiary,
                      fontSize: 14,
                    ),
                  ),
                );
              }
            default:
              return Center(
                child: Text(
                  AppStrings.errorText2,
                  style: getSemiBoldStyle(
                    color: ColorManager.tertiary,
                    fontSize: 14,
                  ),
                ),
              );
          }
        },
      ),
    );
  }

  getListViewUI(String title, String desc, String username, String dt) {
    String formattedDate;
    if (dt != "Date") {
      DateTime dt1 = parseDateTime(dt);
      formattedDate = DateFormat('yyyy-MM-dd').format(dt1);
    } else {
      formattedDate = "Date";
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Material(
        elevation: 10,
        color: ColorManager.rateColor,
        shadowColor: ColorManager.primary,
        borderRadius: BorderRadius.all(Radius.circular(25)),
        child: Container(
          padding: EdgeInsets.all(16),
          width: double.maxFinite,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25)),
            color: ColorManager.primary,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.center,
                child: Text(
                  title,
                  style: getSemiBoldStyle(
                    color: ColorManager.tertiary,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                desc,
                style: getMediumStyle(
                  color: ColorManager.tertiary,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    username,
                    style: getRegularStyle(
                      color: ColorManager.tertiary,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    formattedDate,
                    style: getRegularStyle(
                      color: ColorManager.tertiary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  getShimmerEffect() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Shimmer(
        duration: Duration(milliseconds: 500),
        color: Colors.grey.shade700,
        child: Material(
          elevation: 10,
          color: ColorManager.rateColor,
          shadowColor: ColorManager.primary,
          borderRadius: BorderRadius.all(Radius.circular(25)),
          child: Container(
            height: 100,
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(25)),
            ),
          ),
        ),
      ),
    );
  }

  DateTime parseDateTime(dynamic value) {
    if (value is String) {
      return DateTime.parse(value);
    } else {
      throw Exception('Unknown creationDate type: $value');
    }
  }
}
