import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:zweather/models/location.dart';
import 'package:zweather/utils/fsApi.dart';
import 'package:zweather/utils/zColors.dart';
import 'package:zweather/utils/zTextStyle.dart';
import 'package:zweather/widgets/zSearchSuggestion.dart';
import 'package:zweather/widgets/zSearchSuggestions.dart';

class Search extends StatefulWidget {
  const Search({Key? key}) : super(key: key);

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  var searchController = TextEditingController();
  String _text = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: zColors.zColor(context, zColorTerm.primary),
        elevation: 0,
        leading: IconButton(
          icon: FaIcon(
            FontAwesomeIcons.lightChevronLeft,
            size: 24.0,
            color: zColors.zColor(context, zColorTerm.secondary),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Add Location', style: zTextStyle.primaryTitle(context)),
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(children: [
          TextField(
            controller: searchController,
            cursorColor: zColors.zColor(context, zColorTerm.secondary),
            style: zTextStyle.primaryBody(context),
            decoration: InputDecoration(
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                    color: zColors.zColor(context, zColorTerm.secondary)),
              ),
              hintText: 'Enter a Location',
              suffixIcon: IconButton(
                onPressed: searchController.clear,
                icon: FaIcon(
                  FontAwesomeIcons.lightXmark,
                  color: zColors.zColor(context, zColorTerm.secondary),
                  size: 24.0,
                ),
              ),
            ),
            onChanged: (text) {
              if (text.isNotEmpty && _text != text) {
                setState(() => _text = text);
              }
            },
          ),
          FutureBuilder<List<Location>>(
            future: zFutureSearchSuggestions(_text),
            builder: (BuildContext context, AsyncSnapshot snapshot1) {
              if (snapshot1.connectionState == ConnectionState.waiting) {
                return Center(
                  child: Container(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Text(
                      'Loading...',
                      style: zTextStyle.primaryBody(context),
                    ),
                  ),
                );
              } else if (snapshot1.connectionState == ConnectionState.done) {
                return snapshot1.data.length == 0
                    ? Center(
                        child: Container(
                          padding: const EdgeInsets.only(top: 20.0),
                          child: Text(
                            'No locations found.',
                            style: zTextStyle.primaryBody(context),
                          ),
                        ),
                      )
                    : Expanded(
                        child: FutureBuilder<Map<String, Location?>?>(
                          future: zGetLocations(),
                          builder:
                              (BuildContext context, AsyncSnapshot snapshot2) {
                            //check for already added locations
                            if (snapshot2.hasData) {
                              return ListView(
                                  padding: const EdgeInsets.only(top: 20.0),
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  children: snapshot1.data
                                      //if it contains then it is already added, remove
                                      .map<Widget>((e) => zSearchSuggestion(
                                          locationID:
                                              snapshot2.data.keys.toList() ??
                                                  [],
                                          id: e.id,
                                          name: e.name,
                                          subText: e.admin1 != null
                                              ? '${e.admin1}, ${e.country}'
                                              : '${e.country}'))
                                      .toList());
                            } else {
                              return Center(
                                child: Container(
                                  padding: const EdgeInsets.only(top: 20.0),
                                  child: Text(
                                    'Loading...',
                                    style: zTextStyle.primaryBody(context),
                                  ),
                                ),
                              );
                            }
                          },
                        ),
                      );
              }
              return Center(
                child: Container(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: Text(
                    'No locations found.',
                    style: zTextStyle.primaryBody(context),
                  ),
                ),
              );
            },
          ),
        ]),
      ),
    );
  }
}
