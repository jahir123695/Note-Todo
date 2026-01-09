import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/database/notes_database.dart';
import '../screens/notes/notes_detail_screen.dart';

class UserDataProvider with ChangeNotifier {
  // Controllers
  final titleController = TextEditingController();
  final descController = TextEditingController();
  final editTitleController = TextEditingController();
  final editDescController = TextEditingController();
  final searchbarController = TextEditingController();

  bool isSearched = false;

  // State
  bool isButtonEnabled = false;
  bool isDetailsScreenButtonEnabled = false;

  int? selectedIndex;
  int? selectedIndexForColor;
  bool isItemSelected = false;

  Set<int> selectedIndexes = {};

  // Data
  List<Map<String, dynamic>> allDataList = [];
  List<Map<String, dynamic>> searchFilteredList = [];
  String searchedData = '';

  bool get isSelectionMode => selectedIndexes.isNotEmpty;

  void searchbarClear() {
    searchbarController.clear();
    isSearched = false;
    searchedData = '';
    searchFilteredList.clear();
    notifyListeners();
  }


  void toggleSelection(int index) {
    if (selectedIndexes.contains(index)) {
      selectedIndexes.remove(index);
    } else {
      selectedIndexes.add(index);
    }
    notifyListeners();
  }

  void clearSelection() {
    selectedIndexes.clear();
    notifyListeners();
  }

  void updateSearchData(String value) {
    searchedData = value.toLowerCase();
    isSearched = value.isNotEmpty;

    if (searchedData.isEmpty) {
      searchFilteredList.clear();
    } else {
      searchFilteredList = allDataList.where((item) {
        final title = (item['title'] ?? '').toString().toLowerCase();
        return title.contains(searchedData);
      }).toList();
    }

    notifyListeners();
  }


  void setSelectedIndex(int index) {
    selectedIndex = index;
    selectedIndexForColor = index;
    isItemSelected = true;
    notifyListeners();
  }

  void validateInput() {
    isButtonEnabled =
        titleController.text.trim().isNotEmpty &&
        descController.text.trim().isNotEmpty;
    notifyListeners();
  }

  void validateDetailsInput() {
    isDetailsScreenButtonEnabled =
        editTitleController.text.trim().isNotEmpty &&
        editDescController.text.trim().isNotEmpty;
    notifyListeners();
  }

  Future<void> getUserData() async {
    final data = await DbHelper.viewNotes();
    allDataList = List<Map<String, dynamic>>.from(data);
    notifyListeners();
  }

  Future<void> addUserData() async {
    final formattedTime = DateFormat('MMM d, hh:mm a').format(DateTime.now());

    await DbHelper.insertNote({
      'title': titleController.text,
      'content': descController.text,
      'createdAt': formattedTime,
    });

    titleController.clear();
    descController.clear();

    await getUserData();
  }

  Future<void> editUserData(int id, BuildContext context) async {
    final formattedTime = DateFormat('MMM d, hh:mm a').format(DateTime.now());

    await DbHelper.updateNote({
      'title': editTitleController.text,
      'content': editDescController.text,
      'createdAt': formattedTime,
    }, id);

    await getUserData();
    Navigator.pop(context);
  }

  void openDetailsById(BuildContext context, int noteId) {
    final noteIndex = allDataList.indexWhere((e) => e['id'] == noteId);

    if (noteIndex == -1) return;

    final data = allDataList[noteIndex];

    editTitleController.text = data['title'];
    editDescController.text = data['content'];

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NotesDetailsScreen(getIndex: noteIndex),
      ),
    );
  }

  Future<void> deleteSelectedNotes() async {
    final indexes = selectedIndexes.toList()..sort((a, b) => b.compareTo(a));

    for (final index in indexes) {
      final id = allDataList[index]['id'];
      await DbHelper.deleteNote(id);
    }

    await getUserData();
    clearSelection();
  }

  // bottom nav ----------------------------------
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void changeIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}
