import 'dart:io';
import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';
import 'package:intl/intl.dart';
import '../models/search_result.dart';
import 'dart:typed_data';

class ExcelService {
  Future<Uint8List> generateExcelFile(List<SearchResult> results) async {
    // Create a new Excel document
    var excel = Excel.createExcel();
    
    // Remove default sheet and create a new one
    excel.delete('Sheet1');
    Sheet sheetObject = excel['Search Results'];
    
    // Define header style
    CellStyle headerStyle = CellStyle(
      bold: true,
      fontSize: 12,
      backgroundColorHex: ExcelColor.fromHexString('#4CAF50'),
      fontColorHex: ExcelColor.fromHexString('#FFFFFF'),
    );
    
    // Add headers
    var headers = ['Keyword', 'Title', 'URL', 'Description', 'Timestamp'];
    for (int i = 0; i < headers.length; i++) {
      var cell = sheetObject.cell(CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 0));
      cell.value = TextCellValue(headers[i]);
      cell.cellStyle = headerStyle;
    }
    
    // Add data rows
    for (int i = 0; i < results.length; i++) {
      var result = results[i];
      int rowIndex = i + 1;
      
      // Keyword
      sheetObject.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIndex))
          .value = TextCellValue(result.keyword);
      
      // Title
      sheetObject.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIndex))
          .value = TextCellValue(result.title);
      
      // URL
      sheetObject.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIndex))
          .value = TextCellValue(result.url);
      
      // Description
      sheetObject.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIndex))
          .value = TextCellValue(result.description);
      
      // Timestamp
      String formattedDate = DateFormat('yyyy-MM-dd HH:mm:ss').format(result.timestamp);
      sheetObject.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: rowIndex))
          .value = TextCellValue(formattedDate);
    }
    
    // Set column widths
    sheetObject.setColWidth(0, 15); // Keyword
    sheetObject.setColWidth(1, 40); // Title
    sheetObject.setColWidth(2, 50); // URL
    sheetObject.setColWidth(3, 60); // Description
    sheetObject.setColWidth(4, 20); // Timestamp
    
    // Encode to bytes
    var fileBytes = excel.encode();
    return Uint8List.fromList(fileBytes!);
  }
  
  Future<String?> saveExcelFile(List<SearchResult> results) async {
    try {
      // Generate Excel file bytes
      Uint8List bytes = await generateExcelFile(results);
      
      // Get the downloads directory
      Directory? directory;
      if (Platform.isAndroid) {
        directory = await getExternalStorageDirectory();
      } else if (Platform.isIOS) {
        directory = await getApplicationDocumentsDirectory();
      } else {
        directory = await getDownloadsDirectory();
      }
      
      if (directory == null) {
        directory = await getApplicationDocumentsDirectory();
      }
      
      // Create filename with timestamp
      String timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
      String filePath = '${directory.path}/search_results_$timestamp.xlsx';
      
      // Write file
      File file = File(filePath);
      await file.writeAsBytes(bytes);
      
      return filePath;
    } catch (e) {
      print('Error saving Excel file: $e');
      return null;
    }
  }
}
