import 'package:flutter/material.dart';
import 'product_details.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<Map<String, String>> products = [
    {
      'name': 'سماعة بلوتوث',
      'price': '200 جنيه',
      'image': 'data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxAQEA8PEA8PDxAPDw0NDw8PDw8ODw0PFRIWFhURFRUYHSggGBolGxUVITIhJSkrLi8uFx8zODM4NygtLisBCgoKDQ0ODg8NFSsZHxktLSsyNzArNzMwNys3KzctMTAvNy4rNys4KzcrKys3NzIrNzcrLSsrLTcrMCsrKys4K//AABEIAOEA4QMBIgACEQEDEQH/xAAbAAEAAgMBAQAAAAAAAAAAAAAAAQQCAwUGB//EADwQAAIBAgEHCAgFBAMAAAAAAAABAgMRBAUSITFBUWETFTJxgZHB4SJCUnKhorHRBhRigvBTY5LxM0Oy/8QAFgEBAQEAAAAAAAAAAAAAAAAAAAEC/8QAFhEBAQEAAAAAAAAAAAAAAAAAABEB/9oADAMBAAIRAxEAPwD7iAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAGmddLj/PiBuBVlXevUt7tFfErSylBeuuxyf0RYOmDk85w9t90xzpD233TEHWByudIe38s/sbIY1S1VIt7r2b7GIOiCk6st45WW8QXQUuVlvHKy3iC6Dn1MXm9KcU9zenuNbynD+p8s/sIOoDlc6Q9t/4zI50h7b7piDrA5ccpQfr9+evAs08Q2rpqS3ppoQWwaYYhbf52G5MgAAAAAAAAAAAAYVZWTYGnEVdi/wB+RonNQi5PYtL2vghHa+NuxfxnOy1W6MP3Pr1Lx7yoqYrFSm7t6NkdkTRnGvOMs4oyuSYZxOeBnYZpipmyIG/DYuVPQ7yhu2x6vsdeMk0mndPSnvOLml3JknaUd3pLx8O8C8cvF45ybjB2itclocup7EWsoTtCy1yeb2bft2nOzANOaLGclY1uQAi5GeRnAZXNlCvKLvF2fwfBo05yMXID0mGrqpG+1aGvZfAsUatnZ6v5pOFkivadtk1m9uz7dp2ZfFaUQXwasPO66vpsNpFAAAAAAAADViNXajaasT0W92nsWsCpT1R6l9Dz+UKudUm+LS6loX0O9Cdrrc79jd/uuw89VpvOlHbnW63c0jLJ+BnWbs82K6U3pSe5LazrxyFRtpnUb33ivhYsYWCpwjBaoq3W9rN2eQcXF5ClG7pzz17MtEu/U/gcrMadmmmtaehnX/FWT6+IoWw1Z0q1OXKQtOVNVNGmDktT3P73Xh8i/jtSxCydlSnPDYrOVOnWqQULzeiMKltGl6pr0X8WHqaUC3Spj8s4uzRapUyjWqRvwkLSb4W+K+xnYzpqwGvGQul1sr8kXZ6VY1qIFGpTKdWB1qtMqVKLbtYDlyTOhgsi1J2c3yceKvJ9mw8x+LfxrRydUWFoQeJx881ZsYuosO5WzY5q0zqO6tBb7vYn6D8F4LGxU8Rjqk+UrRVqEpqbpK92529FS1LNjoSvvsoOysg0bdOrffeP2OZlLJkqSzk8+G+1pR614noc8wnJNNPSmmmnqaA8tRm001rTTXWj1EZXs1qaTXUzzdejmSlHc9HFbPhY7tN5sIR25sYdtvDS+wouYHV+2H0LRXwepvZey7CwZUAAAAAAAAAAHExKdOea+LpvZKPs9mrsTK00nJT1NaWurUzvYrDRqRzZdae2L3o4eKw8qd1LTo9F70VGyGKLEKyZwZXW020sQ0Ud1TOR+I/wvgsoxhHF0FV5N+hNSnTqRT1xU4NPNfsvRt1m+liizCuBuqxT0kwpaE01pV0VcRWTzYe27S93W+9K3aWHU4gaa03F6Yvg9DRq/McPj5GypV2PScbFYqpGTUacJR0WbqOL7VmsDq/mOHx8jOnVcnZRb7rd5w6eNqtpOlTSbSb5WTsr6+hpO3RqpKy/2Bb5K+4xowWvWQqnE0xrKM3G+iXprr1SX0f7gKWB/C+CoYqtjadBfmq8pTnWlKdSSculmZzahf8ATbdq0HXcivKsV6mJAuSrWK9TFHPq4lvUaE23pYHQkouSm+7e0boTlKSjHpy0Ja1BbZP+cCvhKcppRj0r9y2ncwODVJPbKXSlv4LgQb6VNRiorUlbi+L4mYBFAAAAAAAADXWqZttF7u27YzYV8X6vveDA2xnfYU8oYJ1HfPzbLVm38SzT2GVTaUcGWR/7r/w8yVky3/Z8nmdOoa2VFJYBe18vmZwwF/Xt+3zLJAFbmqWdnco+i4pZmq7V9vBGzm+X9R/4+ZtJArvJsvb+TzKjyDO7fLrS29NFu3DpnTAHLlkCb0culxVFprq9MtwyZJL/AJL/ALLeJZAGjm+X9T5fM11Mlybi+UacW/U1p7NfV3FoAV5YC2up2ZvmYPAfq+XzLZAFJ5O/X8nmYrJH9z5PM6CM4gYYDJzhJS5S9tmZa/xOlKdjXR1E1NZFTCrdtW1K+s2Fej0n7viWCAAAAAAAAAV8X6nveDLBXxXq+94MDKmZVNpjT2GVXaUVahqZtqGplRBAIAm4uQAJuLkENAZ3Iua6NNQiox0KKstLZmQyzKXBAKJBBIGSM4mCM4gW6OomprIo6iamsgwodKXUvqywV6HTl7q+rLBFAAAAAAAACvivU97wZYK+L9X3vBgZUzKptMKewzqbSirUNbNszUyowIMmiAIAsLAALE2AggmwsBAJAEEgkCUZxMEZxAt0dRNTWY0dRlUIMKPSfur6lgr0Ok+pfUsE1QAAAAAAAA0Yteinukn4eJvMK0Lxa4aOvYBqizZMr0pXSZubKjRM1s2zRqZRiyDIxAhgkgAATcKgBgAAABKIJQEoziYIzigizS1Imb0kRMXIgnDa5v3V9fuWDThV6N/abl2bPhY3EUAAAAAAAAAAFOpHNlwlpXB7UZKRYqQUlZ/64lGbcHaXZLY/Mo3SNLJUyJMqMWQGQ2AZBFxcCQRcXAkEXIAyFzEAZEoxJTAzRtpo0pmWcBvcjBrOaiv3cEa4ybebHS/guLLtGlmre3re8g2AAigAAAAAAAAAAETimrNJp7GSAKFbAPXTlb9Mrtd+v6lOoq0ddOT4xtO/YtJ2wWjzksa10o1I+9CUfqjHnGJ6UCjzXOMd5HOEd56YCjzPOEd45wjvPTAUeZ5wjvHOEd56YCjzPOEd45wjvPTAUeZ5wiZLG31Rm+qMn9EekAo4FN1pdGlU/cuT/wDVi5RwE3pqSUV7MNL72dMCjClSjFWirL69b2mYBAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA'
          'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB//2Q==',
    },
    {
      'name': 'ساعة يد ذكية',
      'price': '350 جنيه',
      'image': 'data:image/jpeg;base64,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',
    },
    {
      'name': 'حقيبة ظهر',
      'price': '150 جنيه',
      'image': 'data:image/jpeg;base64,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',
    },
    {
      'name': 'كاميرا رقمية',
      'price': '400 جنيه',
      'image': 'data:image/jpeg;base64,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',
    },
    {
      'name': 'لوحة مفاتيح ',
      'price': '500 جنيه',
      'image': 'https://images.unsplash.com/photo-1587829741301-dc798b83add3?auto=format&fit=crop&w=500&q=60',
    },
    {
      'name': 'هاتف ذكي',
      'price': '600 جنيه',
      'image': 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=500&q=60',
    },
    {
      'name': 'لابتوب',
      'price': '450 جنيه',
      'image': 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=500&q=60',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ديار بيتك الثاني',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: const [
          Icon(Icons.search, size: 28),
          SizedBox(width: 10),
          Icon(Icons.shopping_cart, size: 28),
          SizedBox(width: 10),
        ],
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFA500), Color(0xFFFFD580)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 5,
        shadowColor: Colors.orangeAccent,
      ),
      body: Container(
        color: Colors.grey[100],
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'ابحث عن المنتجات...',
                  prefixIcon: const Icon(Icons.search, color: Colors.orange),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.68,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductDetails(product: product),
                          ),
                        );
                      },
                      splashColor: Colors.orange.withOpacity(0.3),
                      highlightColor: Colors.orange.withOpacity(0.1),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 12,
                              spreadRadius: 2,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                              child: Image.network(
                                product['image']!,
                                height: 140,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                product['name']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: Text(
                                product['price']!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          ProductDetails(product: product),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                  ),
                                  minimumSize: const Size(double.infinity, 38),
                                  elevation: 4,
                                ),
                                child: const Text(
                                  'اشترِ الآن',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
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
