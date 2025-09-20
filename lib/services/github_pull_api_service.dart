import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mset_application_app/models/pull_model.dart';
import 'package:mset_application_app/utils/shared_perfs_util.dart';
import 'package:flutter/material.dart';

class GithubPullApiService {
  Future<List<PullModel?>?> getPullData(
    String gitToken,
    String ownerName,
    String repoName,
  ) async {
    String baseUrl = "https://api.github.com/repos/";
    String mainUrl = baseUrl + ownerName + "/" + repoName + "/" + "pulls";
    List<PullModel> _pModel = <PullModel>[];
    try {
      final response = await http.get(
        Uri.parse(mainUrl),
        headers: {"authorization": "Bearer $gitToken"},
      );
      print(response.statusCode);
      if (response.statusCode == 200) {
        var bd = jsonDecode(response.body);
        for (int i = 0; i < bd.length; i++) {
          _pModel.add(
            PullModel(
              title: bd[i]["title"],
              desc: bd[i]["body"],
              username: bd[i]["user"]["login"],
              date: bd[i]["created_at"],
            ),
          );
        }

        return _pModel;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }
}
