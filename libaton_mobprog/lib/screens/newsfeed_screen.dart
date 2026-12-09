import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Jerico Libaton',
          postContent: 'Happy Birthday to me! 🎉🎂',
          numOfLikes: 100,
          date: 'November 27',
          hasImage: true,
          avatarUrl:
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQM7un1sZxkNp7b6smQ1pO1i9-7UHk-QPeN-VsfJMMAteO3PGJDT7uFqXgFNuoj2fNYddmMjjVPQ4vmuLYEPRz6hBURgpN2GRorNIsntuI&s=10',
          imageUrl:
              'https://aphrodite.gmanetwork.com/entertainment/articles/640_480_2_-20250219144446.jpg',
        ),
        NewsFeedCard(
          userName: 'Ayessa Dionisio',
          postContent: 'Celebrating my birthday with friends and family! 🥳',
          numOfLikes: 200,
          hasImage: true,
          date: 'November 27',
          avatarUrl:
              'https://static.vecteezy.com/system/resources/thumbnails/060/453/752/small/a-beautiful-young-woman-with-long-hair-standing-in-front-of-a-tree-photo.jpg',
          imageUrl:
              'https://upload.wikimedia.org/wikipedia/commons/8/83/Happy_family_2.jpg?utm_source=en.wikipedia.org&utm_campaign=index&utm_content=original',
        ),
        NewsFeedCard(
          userName: 'Marco Reyes',
          postContent: 'A little sunshine makes everything better.',
          numOfLikes: 58,
          date: 'November 26',
          hasImage: true,
        ),
        NewsFeedCard(
          userName: 'Mia Santos',
          postContent: 'Coffee first, then a productive day ☕',
          numOfLikes: 42,
          date: 'November 25',
          hasImage: false,
        ),
        NewsFeedCard(
          userName: 'Paolo Cruz',
          postContent: 'Weekend getaway with my favorite people!',
          numOfLikes: 126,
          date: 'November 24',
          hasImage: true,
        ),
        NewsFeedCard(
          userName: 'Ella Garcia',
          postContent: 'Learning something new every day.',
          numOfLikes: 35,
          date: 'November 23',
          hasImage: false,
        ),
        NewsFeedCard(
          userName: 'Noah Flores',
          postContent: 'Good food and good company. What more could I ask for?',
          numOfLikes: 91,
          date: 'November 22',
          hasImage: true,
        ),
        NewsFeedCard(
          userName: 'Sofia Mendoza',
          postContent: 'Taking a moment to appreciate the little things.',
          numOfLikes: 67,
          date: 'November 21',
          hasImage: false,
        ),
        NewsFeedCard(
          userName: 'Liam Torres',
          postContent: 'Finished my project! Time to celebrate 🎉',
          numOfLikes: 143,
          date: 'November 20',
          hasImage: true,
        ),
        NewsFeedCard(
          userName: 'Isabel Ramos',
          postContent: 'Wishing everyone a wonderful week ahead!',
          numOfLikes: 29,
          date: 'November 19',
          hasImage: false,
        ),
      ],
    );
  }
}
