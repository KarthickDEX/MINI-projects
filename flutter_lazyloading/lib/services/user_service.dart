import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_autocomplete/usermodel.dart';
import 'package:http/http.dart' as http;

class Userscreen extends StatefulWidget {
  const Userscreen({super.key});

  @override
  State<Userscreen> createState() => _UserscreenState();
}

class _UserscreenState extends State<Userscreen> {
  Timer? _debounce;

  bool isSearching = false;
  bool isLoadingMore = false;

  int limit = 10;
  int offset = 0;

  String currentSearch = "";

  List<Customer> customers = [];
  List<Customer> filteredcustomers = [];

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    loadInitialData();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollController.addListener(() {
        if (isSearching) return;

        final position = _scrollController.position;
        if (!position.hasContentDimensions) return;

        if (position.pixels >= position.maxScrollExtent - 200) {
          loadMoreData();
        }
      });
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  Future<List<dynamic>> fetchUsersPaginated(
      String search, int limit, int offset) async {
    final url = Uri.parse(
      "https://dev-secondary-api.spanner.work/key/get-customers",
    );

    final headers = {
      'api-key':
          '1342879f4978e5580d0e8105f76b28c9b7e5e423015d609013f453554e38fd3d',
      'Content-Type': 'application/json',
    };

    final body = json.encode({
      "search": search,
      "limit": limit,
      "offset": offset,
      "company_id": "651154f3a97824b88a8fbb79",
    });

    final response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      return decoded["data"] ?? decoded["customers"] ?? [];
    } else {
      throw Exception("Error: ${response.body}");
    }
  }

  Future<void> loadInitialData() async {
    try {
      offset = 0;
      final raw = await fetchUsersPaginated("", limit, offset);

      customers = raw.map<Customer>((u) {
        return Customer(
          id: u['_id'] ?? '',
          name: u['name'] ?? 'Unknown',
          phone: u['phone'] ?? '',
          photoUrl: (u['images'] != null && u['images'].isNotEmpty)
              ? u['images'][0]
              : '',
          email: u['email'] ?? '',
        );
      }).toList();

      filteredcustomers = List.from(customers);

      if (mounted) setState(() {});
    } catch (e) {
      debugPrint("Error loading initial data: $e");
    }
  }

  Future<void> loadMoreData() async {
    if (isLoadingMore || isSearching) return;

    setState(() {
      isLoadingMore = true;
    });

    try {
      offset += limit;
      final raw = await fetchUsersPaginated("", limit, offset);

      final newCustomers = raw.map<Customer>((u) {
        return Customer(
          id: u['_id'] ?? '',
          name: u['name'] ?? 'Unknown',
          phone: u['phone'] ?? '',
          photoUrl: (u['images'] != null && u['images'].isNotEmpty)
              ? u['images'][0]
              : '',
          email: u['email'] ?? '',
        );
      }).toList();

      customers.addAll(newCustomers);
    } catch (e) {
      debugPrint("Error loading more data: $e");
    } finally {
      if (mounted) {
        setState(() {
          isLoadingMore = false;
        });
      }
    }
  }

  void filterList(String query) {
    currentSearch = query;

    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 350), () async {
      if (query.isEmpty) {
        isSearching = false;
        offset = 0;
        filteredcustomers = List.from(customers);
        if (mounted) setState(() {});
        return;
      }

      isSearching = true;
      offset = 0;

      try {
        final raw = await fetchUsersPaginated(query, limit, offset);

        filteredcustomers = raw.map<Customer>((u) {
          return Customer(
            id: u['_id'] ?? '',
            name: u['name'] ?? 'Unknown',
            phone: u['phone'] ?? '',
            photoUrl: (u['images'] != null && u['images'].isNotEmpty)
                ? u['images'][0]
                : '',
            email: u['email'] ?? '',
          );
        }).toList();
      } catch (e) {
        debugPrint("Error filtering list: $e");
      }

      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final list = isSearching ? filteredcustomers : customers;

    return Scaffold(
      backgroundColor: const Color.fromARGB(172, 255, 253, 253),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 214, 55, 55),
        centerTitle: true,
        title: const Text(
          "SPANNER DETAILS",
          style: TextStyle(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              onChanged: filterList,
              decoration: InputDecoration(
                labelText: "SEARCH USER",
                filled: true,
                fillColor: const Color.fromARGB(224, 235, 230, 230),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                itemCount: isLoadingMore ? list.length + 1 : list.length,
                itemBuilder: (context, index) {
                  if (isLoadingMore && index == list.length) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: CircularProgressIndicator(
                          color: Colors.red,
                          strokeWidth: 8,
                        ),
                      ),
                    );
                  }

                  final c = list[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(121, 0, 0, 0),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundImage:
                              (c.photoUrl != null && c.photoUrl!.isNotEmpty)
                                  ? NetworkImage(c.photoUrl!)
                                  : null,
                          child: (c.photoUrl == null || c.photoUrl!.isEmpty)
                              ? const Icon(Icons.person, size: 30)
                              : null,
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                c.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              if (c.phone != null && c.phone!.isNotEmpty)
                                Text(
                                  c.phone!,
                                  style: const TextStyle(color: Colors.white),
                                ),
                              if (c.email != null && c.email!.isNotEmpty)
                                Text(
                                  c.email!,
                                  style: const TextStyle(color: Colors.white),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
