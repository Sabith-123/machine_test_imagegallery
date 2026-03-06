import 'package:flutter/material.dart';
import 'package:flutter_meachine_text_imagegallery/viewmodels/image_provider.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ImageProviders>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(child: Text('Image Gallery')),
        shape: Border(
          bottom: BorderSide(
            width: 1,
            color: const Color.fromARGB(255, 186, 186, 186),
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: provider.isload
                ? Center(child: CircularProgressIndicator())
                : provider.error != null
                ? Center(child: Text(provider.error!))
                : provider.imagesList.isEmpty
                ? Center(child: Text('No Data'))
                : Column(
                    children: [
                      Expanded(
                        child: GridView.builder(
                          itemCount: provider.imagesList.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 10,
                              ),
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 160,
                                  decoration: BoxDecoration(
                                    color: Colors.black12,
                                    borderRadius: BorderRadius.circular(20),
                                    image: DecorationImage(
                                      fit: BoxFit.cover,
                                      image: NetworkImage(
                                        provider
                                                .imagesList[index]
                                                .download_url ??
                                            'No image',
                                      ),
                                    ),
                                  ),
                                ),
                                Text(
                                  provider.imagesList[index].author ??
                                      'no Author',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
