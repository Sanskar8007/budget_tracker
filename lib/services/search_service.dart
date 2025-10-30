import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html_parser;
import 'package:html/dom.dart';
import '../models/search_result.dart';

class SearchService {
  static const String _userAgent =
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36';

  Future<List<SearchResult>> searchKeyword(String keyword) async {
    List<SearchResult> results = [];
    
    try {
      // Encode the keyword for URL
      final encodedKeyword = Uri.encodeComponent(keyword);
      final url = 'https://www.google.com/search?q=$encodedKeyword&num=10';
      
      // Make HTTP request
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'User-Agent': _userAgent,
          'Accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8',
          'Accept-Language': 'en-US,en;q=0.5',
        },
      );

      if (response.statusCode == 200) {
        // Parse HTML
        Document document = html_parser.parse(response.body);
        
        // Find search result elements
        // Google uses various div classes for search results
        var searchDivs = document.querySelectorAll('div.g, div[data-sokoban-container]');
        
        for (var div in searchDivs) {
          try {
            // Extract title and URL from anchor tag
            var titleElement = div.querySelector('h3');
            var linkElement = div.querySelector('a');
            var descElement = div.querySelector('div[data-sncf], div.VwiC3b, span.aCOpRe');
            
            if (titleElement != null && linkElement != null) {
              String title = titleElement.text.trim();
              String? href = linkElement.attributes['href'];
              String description = descElement?.text.trim() ?? '';
              
              if (href != null && href.isNotEmpty && !href.startsWith('/search')) {
                // Clean up the URL
                if (href.startsWith('/url?q=')) {
                  href = Uri.parse(href).queryParameters['q'] ?? href;
                }
                
                results.add(SearchResult(
                  keyword: keyword,
                  title: title,
                  url: href,
                  description: description,
                  timestamp: DateTime.now(),
                ));
              }
            }
          } catch (e) {
            // Skip this result if parsing fails
            continue;
          }
        }
      }
    } catch (e) {
      print('Error searching keyword "$keyword": $e');
    }
    
    // If no results from scraping, add a fallback message
    if (results.isEmpty) {
      results.add(SearchResult(
        keyword: keyword,
        title: 'No results found or scraping blocked',
        url: 'https://www.google.com/search?q=${Uri.encodeComponent(keyword)}',
        description: 'Try searching manually or use a different method. Web scraping may be blocked by Google.',
        timestamp: DateTime.now(),
      ));
    }
    
    return results;
  }

  Future<List<SearchResult>> searchMultipleKeywords(List<String> keywords) async {
    List<SearchResult> allResults = [];
    
    for (String keyword in keywords) {
      if (keyword.trim().isNotEmpty) {
        final results = await searchKeyword(keyword.trim());
        allResults.addAll(results);
        
        // Add a small delay to avoid rate limiting
        await Future.delayed(Duration(milliseconds: 500));
      }
    }
    
    return allResults;
  }
}
