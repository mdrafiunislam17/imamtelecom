-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 17, 2025 at 10:43 PM
-- Server version: 10.11.10-MariaDB
-- PHP Version: 8.3.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `imamtele_ecom`
--

-- --------------------------------------------------------

--
-- Table structure for table `abouts`
--

CREATE TABLE `abouts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `image1` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `abouts`
--

INSERT INTO `abouts` (`id`, `title`, `subtitle`, `description`, `image`, `image1`, `created_at`, `updated_at`) VALUES
(1, 'as', 'as', '<p>as</p>', '1751872086.jpeg', '1751872086.jpeg', '2025-07-07 01:08:06', '2025-07-07 01:08:06'),
(2, 'Explore the world', 'Great opportunity for adventure & travels', '<p>Welcome to our Print 128 website! We are a professional and reliable printing company that offers a wide range of printing services to</p>\r\n<h2>Why do we use it?</h2>\r\n<p>It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for \'lorem ipsum\' will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).</p>', '1751883811.jpg', '1751872319.jpeg', '2025-07-07 01:11:59', '2025-07-07 04:23:31');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `short_detail` text NOT NULL,
  `detail` longtext NOT NULL,
  `image` varchar(255) NOT NULL,
  `posted_by` varchar(255) NOT NULL,
  `posted_on` datetime NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `title`, `short_detail`, `detail`, `image`, `posted_by`, `posted_on`, `status`, `created_at`, `updated_at`) VALUES
(4, 'Dealer Convention 2024', 'Annual Dinner Convention of Imam Telecom held on 25 October 2024', '<p>Annual Dinner Convention of Imam Telecom held on 25 October 2024</p>', '1755352782.jpg', 'Imam Telecom', '2025-08-07 12:05:07', 1, '2025-07-07 06:05:41', '2025-08-16 07:59:42'),
(5, 'Dealer Convention-2018', 'Annual Dinner Convention of Imam Telecom held on 2018', '<p>Annual Dinner Convention of Imam Telecom held on 2018</p>', '1755352424.jpg', 'Admin', '2025-08-16 13:52:58', 1, '2025-08-16 07:53:44', '2025-08-16 07:58:44');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `bookable_id` bigint(20) UNSIGNED NOT NULL,
  `bookable_type` varchar(255) NOT NULL,
  `booking_date` date NOT NULL,
  `booking_amount` decimal(10,2) NOT NULL,
  `notes` text DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `adult` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `child` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `booking_time` time DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `user_id`, `bookable_id`, `bookable_type`, `booking_date`, `booking_amount`, `notes`, `status`, `adult`, `child`, `booking_time`, `created_at`, `updated_at`) VALUES
(8, 11, 7, 'App\\Models\\Tours', '2025-08-21', 0.00, 'Ihhgj', 'successful', 0, 0, NULL, '2025-08-07 00:24:42', '2025-08-07 00:25:21'),
(9, 12, 11, 'App\\Models\\Tours', '2025-08-30', 0.00, NULL, 'pending', 0, 0, NULL, '2025-08-12 06:20:36', '2025-08-12 06:20:36');

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `title`, `slug`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Imam Telecom', 'imam-telecom', 'active', '2025-08-13 09:54:54', '2025-08-15 23:56:11'),
(2, 'IMAX', 'imax', 'active', '2025-08-15 23:56:20', '2025-08-15 23:56:20');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `price` double(8,2) NOT NULL,
  `status` enum('new','progress','delivered','cancel') NOT NULL DEFAULT 'new',
  `quantity` int(11) NOT NULL,
  `amount` double(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `product_id`, `order_id`, `user_id`, `price`, `status`, `quantity`, `amount`, `created_at`, `updated_at`) VALUES
(2, 3, NULL, 1, 462.00, 'new', 1, 462.00, '2025-08-15 13:09:13', '2025-08-15 13:09:13'),
(3, 5, NULL, 13, 443.00, 'new', 1, 443.00, '2025-08-15 13:33:28', '2025-08-15 13:33:28');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `summary` text DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `is_parent` tinyint(1) NOT NULL DEFAULT 1,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `added_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `title`, `slug`, `summary`, `photo`, `is_parent`, `parent_id`, `added_by`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Soft Cable', 'soft-cable', 'Aut fugiat iste exer', '1755323601.jpg', 1, NULL, NULL, 'active', '2025-08-14 07:56:41', '2025-08-15 23:53:21'),
(3, 'Lightening Cable', 'lightening-cable', NULL, '1755323474.jpg', 1, NULL, NULL, 'active', '2025-08-14 08:26:59', '2025-08-15 23:51:14'),
(4, 'Ear Buds', 'ear-buds', 'Ab molestiae qui omn', '1755323399.jpg', 1, NULL, NULL, 'active', '2025-08-14 08:29:12', '2025-08-15 23:49:59'),
(5, 'Adapter', 'adapter', 'Corrupti nesciunt', '1755323378.jpg', 1, NULL, NULL, 'active', '2025-08-14 08:33:48', '2025-08-15 23:49:38');

-- --------------------------------------------------------

--
-- Table structure for table `consultancy_medicines`
--

CREATE TABLE `consultancy_medicines` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `duration` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `guests` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `sort` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `consultancy_medicines`
--

INSERT INTO `consultancy_medicines` (`id`, `title`, `slug`, `description`, `category_id`, `location`, `duration`, `start_date`, `end_date`, `price`, `discount`, `image`, `guests`, `status`, `sort`, `created_at`, `updated_at`) VALUES
(3, 'Treatment In Singapore', 'Singapore’s Medical System: A Global Standard in Healthcare', '<p dir=\"ltr\">Singapore&rsquo;s Medical System: A Global Standard in Healthcare</p>\r\n<p dir=\"ltr\">Singapore is widely recognized as having one of the most efficient and advanced healthcare systems in the world. With a strong focus on universal access, high-quality care, and technological innovation, Singapore consistently ranks among the top countries in global health indexes. The system is a blend of public and private healthcare models, supported by government regulation and strategic investment.</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">Overview of the Healthcare System</p>\r\n<p dir=\"ltr\">Dual System: Public and Private Sectors</p>\r\n<p dir=\"ltr\">Singapore operates a dual-track healthcare system, where both public and private institutions provide services:</p>\r\n<p dir=\"ltr\">Public hospitals and polyclinics are regulated, subsidized, and widely accessible.</p>\r\n<p dir=\"ltr\">Private hospitals and clinics offer premium services with shorter wait times.</p>\r\n<p dir=\"ltr\">The system is efficient, transparent, and driven by outcomes, not volume.</p>\r\n<p dir=\"ltr\">Key Institutions:</p>\r\n<p dir=\"ltr\">Ministry of Health (MOH) &ndash; Policy-making and oversight</p>\r\n<p dir=\"ltr\">Health Promotion Board (HPB) &ndash; Preventive care and public awareness</p>\r\n<p dir=\"ltr\">Central Provident Fund (CPF) &ndash; Health savings and insurance schemes</p>\r\n<p>---</p>\r\n<p dir=\"ltr\">Affordability: The \"3M\" System</p>\r\n<p dir=\"ltr\">Singapore ensures healthcare affordability through a unique financing structure called the 3M Framework:</p>\r\n<p dir=\"ltr\">Scheme Function</p>\r\n<p dir=\"ltr\">MediSave Mandatory personal savings account for medical expenses</p>\r\n<p dir=\"ltr\">MediShield Life Basic health insurance for large hospital bills and chronic illness</p>\r\n<p dir=\"ltr\">MediFund Government safety net for low-income or financially distressed patients</p>\r\n<p dir=\"ltr\">This model encourages individual responsibility, while still providing a strong social safety net.</p>\r\n<p>---</p>\r\n<p dir=\"ltr\">Medical Professionals and Facilities</p>\r\n<p dir=\"ltr\">Singapore has a highly trained and globally respected medical workforce. Doctors undergo rigorous education and continuous training, with many trained in the UK, US, or Australia.</p>\r\n<p dir=\"ltr\">Leading Hospitals:</p>\r\n<p dir=\"ltr\">Singapore General Hospital (SGH) &ndash; The country&rsquo;s largest and oldest hospital</p>\r\n<p dir=\"ltr\">National University Hospital (NUH) &ndash; Teaching hospital with research focus</p>\r\n<p dir=\"ltr\">Tan Tock Seng Hospital &ndash; Major public healthcare center</p>\r\n<p dir=\"ltr\">Mount Elizabeth Hospital &ndash; Premium private hospital popular with medical tourists</p>\r\n<p dir=\"ltr\">Raffles Medical Group &ndash; Extensive private clinic and hospital network</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">Singapore as a Medical Tourism Hub</p>\r\n<p dir=\"ltr\">Each year, Singapore attracts thousands of international patients, including many from Bangladesh, Indonesia, the Middle East, and Africa, seeking specialized care.</p>\r\n<p dir=\"ltr\">Popular Treatments:</p>\r\n<p dir=\"ltr\">Cardiac surgery</p>\r\n<p dir=\"ltr\">Cancer treatment</p>\r\n<p dir=\"ltr\">Organ transplants</p>\r\n<p dir=\"ltr\">Fertility (IVF)</p>\r\n<p dir=\"ltr\">Robotic surgery</p>\r\n<p dir=\"ltr\">Orthopedics and spinal care</p>\r\n<p dir=\"ltr\">Traditional Chinese Medicine (TCM) (offered in licensed centers)</p>\r\n<p dir=\"ltr\">&gt; The city&rsquo;s reputation for cleanliness, safety, English-speaking staff, and efficient service makes it ideal for overseas patients.</p>\r\n<p>---</p>\r\n<p dir=\"ltr\">Innovation &amp; Technology</p>\r\n<p dir=\"ltr\">Singapore is a leader in medical research and innovation, with ongoing development in:</p>\r\n<p dir=\"ltr\">Telemedicine and AI diagnostics</p>\r\n<p dir=\"ltr\">Smart hospitals</p>\r\n<p dir=\"ltr\">Biomedical science</p>\r\n<p dir=\"ltr\">Electronic medical records and automation</p>\r\n<p dir=\"ltr\">Institutions like Biopolis and Duke-NUS Medical School contribute to global medical advancement.</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">Challenges and Future Directions</p>\r\n<p dir=\"ltr\">Despite its success, Singapore faces ongoing challenges:</p>\r\n<p dir=\"ltr\">Aging population driving long-term care needs</p>\r\n<p dir=\"ltr\">Rising healthcare costs</p>\r\n<p dir=\"ltr\">Pressure on hospital capacity</p>\r\n<p dir=\"ltr\">The government continues to invest in:</p>\r\n<p dir=\"ltr\">Preventive care and healthy aging programs</p>\r\n<p dir=\"ltr\">Elderly care facilities</p>\r\n<p dir=\"ltr\">Digital health infrastructure</p>\r\n<p>---</p>\r\n<p dir=\"ltr\">The Singapore medical system is a model of excellence, offering world-class care while maintaining affordability and efficiency. With its strategic policies, skilled professionals, and futuristic vision, Singapore continues to set a global benchmark in healthcare.</p>\r\n<p><strong id=\"docs-internal-guid-e63c5f9d-7fff-a425-06c3-59f373b39bc6\"><br><br></strong></p>', 2, NULL, NULL, '2025-07-10', '2025-09-20', 10000.00, NULL, '1751690371.jpg', NULL, 1, NULL, '2025-07-04 22:39:31', '2025-08-05 06:09:43'),
(4, 'Treatment In India', 'India’s Medical System: World-Class Care at Affordable Prices', '<p dir=\"ltr\">India&rsquo;s Medical System: World-Class Care at Affordable Prices</p>\r\n<p dir=\"ltr\">India&rsquo;s healthcare system stands as a unique blend of ancient traditions and modern science. With a vast network of medical professionals, public and private hospitals, and traditional healing practices like Ayurveda and Yoga, India offers not only a comprehensive approach to wellness but also something rare in the modern world&mdash;high-quality medical treatment at an affordable cost.</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">Overview of the Indian Medical System</p>\r\n<p dir=\"ltr\">India&rsquo;s healthcare infrastructure is composed of:</p>\r\n<p dir=\"ltr\">Public Sector: Government-run hospitals and clinics provide free or subsidized services to millions of people every day.</p>\r\n<p dir=\"ltr\">Private Sector: A rapidly growing sector known for its advanced technology, shorter wait times, and specialized treatments.</p>\r\n<p dir=\"ltr\">Traditional Medicine: Systems like Ayurveda, Siddha, Unani, and Homeopathy are recognized by the government and widely practiced.</p>\r\n<p dir=\"ltr\">Medical Tourism Hubs: Cities like Chennai, Delhi, Bangalore, and Mumbai have become destinations for international patients seeking low-cost, high-quality medical care.</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">Availability of Skilled and Experienced Doctors</p>\r\n<p dir=\"ltr\">India produces the second-largest number of doctors globally. Each year, over 90,000 new doctors graduate from India\'s 600+ medical colleges. This creates a large and competitive talent pool, ensuring that:</p>\r\n<p dir=\"ltr\">Many doctors specialize internationally, especially in the UK, USA, and Middle East, then return to India bringing global expertise.</p>\r\n<p dir=\"ltr\">Indian doctors are known for excellent clinical diagnosis, surgical skills, and patient communication.</p>\r\n<p dir=\"ltr\">Hospitals like AIIMS (All India Institute of Medical Sciences), Apollo Hospitals, Fortis, and Narayana Health are staffed with globally trained professionals.</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">Affordable Pricing: One of India\'s Biggest Strengths</p>\r\n<p dir=\"ltr\">One of the strongest advantages of the Indian medical system is the cost:</p>\r\n<p dir=\"ltr\">Treatment Cost in India (USD) Cost in USA (USD)</p>\r\n<p dir=\"ltr\">Heart Bypass Surgery $3,000 &ndash; $6,000 $70,000 &ndash; $1,50,000</p>\r\n<p dir=\"ltr\">Hip Replacement $4,000 &ndash; $7,000 $40,000 &ndash; $60,000</p>\r\n<p dir=\"ltr\">Cataract Surgery $300 &ndash; $600 $3,500 &ndash; $5,000</p>\r\n<p dir=\"ltr\">IVF Treatment (per cycle) $1,000 &ndash; $2,000 $10,000 &ndash; $15,000</p>\r\n<p dir=\"ltr\">Consultation Fee $5 &ndash; $20 $100 &ndash; $300</p>\r\n<p dir=\"ltr\">Prices are approximate and vary by hospital and city.</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">Medical Tourism: India as a Global Health Destination</p>\r\n<p dir=\"ltr\">India receives over 2 million medical tourists every year from countries like Bangladesh, Afghanistan, Nigeria, Kenya, UK, and even the USA. They are drawn by:</p>\r\n<p dir=\"ltr\">World-class hospitals with international accreditation (JCI, NABH)</p>\r\n<p dir=\"ltr\">Zero or minimal waiting time</p>\r\n<p dir=\"ltr\">English-speaking staff</p>\r\n<p dir=\"ltr\">Holistic healing options</p>\r\n<p dir=\"ltr\">Affordable accommodation and post-op care</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">Challenges and Areas for Improvement</p>\r\n<p dir=\"ltr\">Despite its strengths, the Indian medical system has some challenges:</p>\r\n<p dir=\"ltr\">Overburdened public hospitals in rural and semi-urban areas</p>\r\n<p dir=\"ltr\">Unequal distribution of quality care between urban and rural regions</p>\r\n<p dir=\"ltr\">Limited insurance coverage among lower-income populations</p>\r\n<p dir=\"ltr\">However, the government has launched initiatives like Ayushman Bharat (world&rsquo;s largest government-funded health insurance scheme) to bridge this gap.</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">India&rsquo;s medical system continues to evolve, offering a rare combination of expertise, efficiency, and affordability. Whether you&rsquo;re a local patient or an international visitor, the country&rsquo;s medical infrastructure delivers value far beyond its cost. As medical tourism grows and technology advances, India is poised to become one of the world&rsquo;s top healthcare destinations.</p>\r\n<p>&nbsp;</p>', 3, NULL, NULL, '2025-07-24', '2025-08-16', 7500.00, NULL, '1751690470.jpeg', NULL, 1, NULL, '2025-07-04 22:41:10', '2025-08-05 06:09:12'),
(5, 'Treatment In China', 'Integrating Tradition with Modern Healthcare at Affordable Rates', '<p dir=\"ltr\">China&rsquo;s Medical System: Integrating Tradition with Modern Healthcare at Affordable Rates</p>\r\n<p dir=\"ltr\">China&rsquo;s healthcare system is one of the largest and most complex in the world. Known for its integration of modern Western medicine and Traditional Chinese Medicine (TCM), China provides a unique and effective approach to healthcare. Despite its vast population, China has made remarkable progress in ensuring access to competent medical professionals and affordable treatments.</p>\r\n<p><strong><br></strong>Structure of the Chinese Healthcare System</p>\r\n<p dir=\"ltr\">China operates a three-tiered healthcare delivery system:</p>\r\n<p dir=\"ltr\">1. Primary Care: Community health centers and village clinics for basic care and prevention.</p>\r\n<p dir=\"ltr\">2. Secondary Care: County hospitals and urban clinics for specialist consultations and inpatient care.</p>\r\n<p dir=\"ltr\">3. Tertiary Care: Large city hospitals and medical universities offering advanced treatments and research.</p>\r\n<p>Both public hospitals (which dominate the sector) and private hospitals play essential roles.</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">Traditional Chinese Medicine (TCM): A Unique Element</p>\r\n<p dir=\"ltr\">Traditional Chinese Medicine, including acupuncture, herbal therapy, and cupping, is widely practiced and integrated into hospital services. TCM is officially supported by the Chinese government and is a popular choice for:</p>\r\n<p dir=\"ltr\">Chronic pain management</p>\r\n<p dir=\"ltr\">Stress and insomnia</p>\r\n<p dir=\"ltr\">Gastrointestinal issues</p>\r\n<p dir=\"ltr\">Reproductive and hormonal health</p>\r\n<p dir=\"ltr\">Many hospitals in China offer TCM departments alongside Western medicine departments.</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">Availability of Skilled and Experienced Doctors</p>\r\n<p dir=\"ltr\">China has over 4.2 million registered healthcare professionals, including physicians, surgeons, and TCM practitioners. The government places strong emphasis on medical education and continuous training. Highlights include:</p>\r\n<p dir=\"ltr\">Top hospitals like Peking Union Medical College Hospital, Fudan University Shanghai Cancer Center, and West China Hospital are globally ranked.</p>\r\n<p dir=\"ltr\">Many Chinese doctors are trained abroad or collaborate with international research institutions.</p>\r\n<p dir=\"ltr\">Telemedicine and AI-assisted diagnostics are growing, especially in urban areas.</p>\r\n<p>---</p>\r\n<p dir=\"ltr\">Affordability and Healthcare Costs</p>\r\n<p dir=\"ltr\">China has made healthcare significantly more affordable over the past two decades. Government subsidies, insurance schemes, and price controls ensure that a broad segment of the population can access quality care.</p>\r\n<p dir=\"ltr\">Treatment Cost in China (USD) Cost in USA (USD)</p>\r\n<p dir=\"ltr\">Heart Bypass Surgery $8,000 &ndash; $15,000 $70,000 &ndash; $150,000</p>\r\n<p dir=\"ltr\">Hip Replacement $7,000 &ndash; $10,000 $40,000 &ndash; $60,000</p>\r\n<p dir=\"ltr\">General Consultation $5 &ndash; $30 $100 &ndash; $300</p>\r\n<p dir=\"ltr\">CT Scan $60 &ndash; $150 $1,200 &ndash; $3,200</p>\r\n<p dir=\"ltr\">Acupuncture Session $5 &ndash; $20 $75 &ndash; $150</p>\r\n<p dir=\"ltr\">Costs vary by region and hospital tier.</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">Universal Health Coverage &amp; Insurance</p>\r\n<p dir=\"ltr\">Since 2009, China has implemented universal basic health insurance, covering over 95% of the population through three main schemes:</p>\r\n<p dir=\"ltr\">Urban Employee Basic Medical Insurance (UEBMI)</p>\r\n<p dir=\"ltr\">Urban Resident Basic Medical Insurance (URBMI)</p>\r\n<p dir=\"ltr\">New Rural Cooperative Medical Scheme (NRCMS)</p>\r\n<p dir=\"ltr\">Out-of-pocket expenses have reduced significantly, though they still remain higher in urban tertiary hospitals.</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">China as a Medical Destination</p>\r\n<p dir=\"ltr\">While not yet a major global hub for medical tourism like India or Thailand, China is attracting more patients from neighboring countries for:</p>\r\n<p dir=\"ltr\">TCM treatments</p>\r\n<p dir=\"ltr\">Cancer therapies and stem cell research</p>\r\n<p dir=\"ltr\">Cosmetic surgeries and dental care</p>\r\n<p dir=\"ltr\">Cities like Beijing, Shanghai, Guangzhou, and Shenzhen are popular due to their advanced infrastructure and international medical centers.</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">Challenges and Areas for Development</p>\r\n<p dir=\"ltr\">Despite major achievements, China&rsquo;s healthcare system faces several issues:</p>\r\n<p dir=\"ltr\">Overcrowding in major hospitals, especially in big cities</p>\r\n<p dir=\"ltr\">Shortage of doctors in rural areas</p>\r\n<p dir=\"ltr\">Language barriers for international patients</p>\r\n<p dir=\"ltr\">High dependence on urban-based healthcare infrastructure</p>\r\n<p dir=\"ltr\">The government is addressing these through digital health solutions, rural health incentives, and medical AI platforms like Ping An Good Doctor.</p>\r\n<p dir=\"ltr\">---</p>\r\n<p>China&rsquo;s medical system is a robust mix of tradition, modernity, and accessibility. With skilled doctors, affordable treatment, and strong government backing, it continues to evolve into a model of healthcare reform. While challenges remain, the country\'s vast medical network ensures that millions receive quality care without financial strain.</p>', 4, NULL, NULL, '2025-07-11', '2025-07-25', 4500.00, NULL, '1751690587.jpg', NULL, 1, NULL, '2025-07-04 22:43:07', '2025-08-05 06:08:50');

-- --------------------------------------------------------

--
-- Table structure for table `consultancy_medicine_categories`
--

CREATE TABLE `consultancy_medicine_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `consultancy_medicine_categories`
--

INSERT INTO `consultancy_medicine_categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(2, 'Singapore', '2025-07-04 21:55:12', '2025-07-28 05:44:34'),
(3, 'India', '2025-07-04 21:55:20', '2025-07-28 05:44:21'),
(4, 'China', '2025-07-04 21:55:30', '2025-07-28 05:44:11');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `phone`, `subject`, `message`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Bappy', 'robiul3.1416@gmail.com', '01777488862', NULL, 'Hlw...', 1, '2025-08-07 00:17:10', '2025-08-07 00:17:10'),
(2, 'Marilou Langlands', 'langlands.marilou63@outlook.com', 'Opno L', NULL, 'Hello,\r\n\r\nWe have a promotional offer for your website falcondreams.com.\r\n\r\nIf You Want FREE, Targeted Traffic \r\nFrom The TOP 3 Free Traffic Sources, \r\nThen Pay Close Attention...\r\nSee it in action: https://goldsolutions.pro/TrafficSniper\r\n\r\nYou are receiving this message because we believe our offer may be relevant to you. \r\nIf you do not wish to receive further communications from us, please click here to UNSUBSCRIBE:\r\nhttps://goldsolutions.pro/unsubscribe?domain=falcondreams.com\r\nAddress: 209 West Street Comstock Park, MI 49321\r\nLooking out for you, Ethan Parker', 1, '2025-08-07 13:29:49', '2025-08-07 13:29:49'),
(3, 'LeeVut', 'zekisuquc419@gmail.com', '86871771837', NULL, 'Hi, ego volo scire vestri pretium.', 1, '2025-08-09 06:32:11', '2025-08-09 06:32:11'),
(4, 'Preston Merrick', 'preston.merrick@outlook.com', '3925567991', NULL, 'Hello,\r\n\r\nWe have a promotional offer for your website falcondreams.com.\r\n\r\nHere’s the Breakthrough Changing How Affiliates Make Money!\r\nThe Revolutionary AI Tool & Complete Business System That Builds, Writes & Ranks Websites...\r\n\r\nYES - Writes the Content For You\r\nYES - Structures it for SEO rankings\r\nYES - Publishes it directly to your site\r\nYES - Brings in organic traffic on autopilot\r\nYES - Helps generate commissions\r\n\r\nSee it in action: https://www.novaai.expert/AIContentSniper\r\n\r\nYou are receiving this message because we believe our offer may be relevant to you. \r\nIf you do not wish to receive further communications from us, please click here to UNSUBSCRIBE:\r\nhttps://www.novaai.expert/unsubscribe?domain=falcondreams.com\r\nAddress: 209 West Street Comstock Park, MI 49321\r\nLooking out for you, Ethan Parker', 1, '2025-08-09 14:43:12', '2025-08-09 14:43:12'),
(5, 'LeeVut', 'zekisuquc419@gmail.com', '88857183811', NULL, 'Salam, qiymətinizi bilmək istədim.', 1, '2025-08-09 22:21:59', '2025-08-09 22:21:59'),
(6, 'GeorgeVut', 'irinademenkova86@gmail.com', '86448369337', NULL, 'Ciao, volevo sapere il tuo prezzo.', 1, '2025-08-11 09:03:21', '2025-08-11 09:03:21'),
(7, 'LeeVut', 'zekisuquc419@gmail.com', '84948188653', NULL, 'Aloha, makemake wau eʻike i kāu kumukūʻai.', 1, '2025-08-12 03:33:27', '2025-08-12 03:33:27'),
(8, 'GeorgeVut', 'irinademenkova86@gmail.com', '87349424671', NULL, 'Salam, qiymətinizi bilmək istədim.', 1, '2025-08-12 04:16:13', '2025-08-12 04:16:13'),
(9, 'as', 'asif@gmail.com', '01884318311', 'Contact', 'as', 1, '2025-08-15 10:53:55', '2025-08-15 10:53:55');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `type` enum('fixed','percent') NOT NULL DEFAULT 'fixed',
  `value` decimal(20,2) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `designations`
--

CREATE TABLE `designations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `designations`
--

INSERT INTO `designations` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Developer', '2025-07-07 02:50:19', '2025-07-07 02:50:19');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `managements`
--

CREATE TABLE `managements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `managements`
--

INSERT INTO `managements` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Technical Head', '2025-07-07 02:48:58', '2025-07-07 02:48:58');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `subject` text NOT NULL,
  `email` varchar(255) NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `message` longtext NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(23, '2014_10_12_000000_create_users_table', 1),
(24, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(25, '2019_08_19_000000_create_failed_jobs_table', 1),
(26, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(27, '2025_06_26_035825_create_settings_table', 2),
(28, '2025_06_26_052136_create_users_table', 3),
(29, '2025_06_26_054122_create_permission_tables', 4),
(31, '2025_06_26_060625_create_sliders_table', 5),
(32, '2025_06_29_093746_create_tour_categories_table', 6),
(33, '2025_06_29_094504_create_tours_table', 7),
(40, '2025_07_01_083136_create_visa_categories_table', 8),
(41, '2025_07_01_083310_create_visas_table', 8),
(42, '2025_07_01_083603_create_consultancy_medicine_categories_table', 8),
(43, '2025_07_01_083635_create_consultancy_medicines_table', 8),
(44, '2025_07_01_083841_create_study_abroad_categories_table', 8),
(45, '2025_07_01_083903_create_study_abroads_table', 8),
(46, '2025_07_05_110616_add_discount_to_tours_table', 9),
(47, '2025_07_05_110745_add_discount_to_visas_table', 10),
(48, '2025_07_05_110808_add_discount_to_consultancy_medicines_table', 10),
(49, '2025_07_05_110832_add_discount_to_study_abroads_table', 10),
(50, '2025_07_05_115716_add_guests_to_tours_table', 11),
(51, '2025_07_05_115938_add_guests_to_study_abroads_table', 11),
(52, '2025_07_05_120011_add_guests_to_consultancy_medicines_table', 11),
(53, '2025_07_05_120046_add_guests_to_visas_table', 11),
(54, '2025_07_07_064534_create_abouts_table', 12),
(61, '2025_07_07_082115_create_designations_table', 13),
(62, '2025_07_07_083018_create_managements_table', 14),
(63, '2025_07_07_083054_create_team_members_table', 15),
(64, '2025_07_07_085504_create_blogs_table', 16),
(65, '2025_07_07_090106_create_contacts_table', 17),
(66, '2025_08_13_144126_create_brands_table', 18),
(67, '2025_08_13_144417_create_categories_table', 18),
(68, '2025_08_13_144607_create_coupons_table', 18),
(69, '2025_08_13_144732_create_messages_table', 18),
(70, '2025_08_13_144838_create_notifications_table', 18),
(71, '2025_08_13_145015_create_shippings_table', 18),
(72, '2025_08_13_145210_create_orders_table', 18),
(73, '2025_08_13_150011_create_products_table', 18),
(74, '2025_08_13_150150_create_post_categories_table', 18),
(75, '2025_08_13_150516_create_post_tags_table', 18),
(76, '2025_08_13_150719_create_posts_table', 18),
(77, '2025_08_13_150922_create_carts_table', 18),
(78, '2025_08_13_151056_create_wishlists_table', 18),
(79, '2025_08_13_151223_create_product_reviews_table', 18),
(80, '2025_08_13_151346_create_post_comments_table', 18);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_permissions`
--

INSERT INTO `model_has_permissions` (`permission_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 2);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(1, 'App\\Models\\User', 2),
(1, 'App\\Models\\User', 3),
(2, 'App\\Models\\User', 2);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_number` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sub_total` double(8,2) NOT NULL,
  `shipping_id` bigint(20) UNSIGNED DEFAULT NULL,
  `coupon` double(8,2) DEFAULT NULL,
  `total_amount` double(8,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `payment_method` enum('cod','paypal') NOT NULL DEFAULT 'cod',
  `payment_status` enum('paid','unpaid') NOT NULL DEFAULT 'unpaid',
  `status` enum('new','process','delivered','cancel') NOT NULL DEFAULT 'new',
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL,
  `post_code` varchar(255) DEFAULT NULL,
  `address1` text NOT NULL,
  `address2` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'edit articles', 'web', '2025-06-25 23:59:50', '2025-06-25 23:59:50'),
(2, 'slider-list', 'web', '2025-06-26 00:04:49', '2025-06-26 00:04:49'),
(3, 'slider-create', 'web', '2025-06-26 00:04:50', '2025-06-26 00:04:50'),
(4, 'slider-edit', 'web', '2025-06-26 00:04:51', '2025-06-26 00:04:51'),
(5, 'slider-delete', 'web', '2025-06-26 00:04:51', '2025-06-26 00:04:51'),
(6, 'role-list', 'web', '2025-06-26 00:37:28', '2025-06-26 00:37:28'),
(7, 'role-create', 'web', '2025-06-26 00:37:28', '2025-06-26 00:37:28'),
(8, 'role-edit', 'web', '2025-06-26 00:37:29', '2025-06-26 00:37:29'),
(9, 'role-delete', 'web', '2025-06-26 00:37:29', '2025-06-26 00:37:29'),
(10, 'assign-role-list', 'web', '2025-06-26 00:37:29', '2025-06-26 00:37:29'),
(11, 'assign-role-create', 'web', '2025-06-26 00:37:29', '2025-06-26 00:37:29'),
(12, 'assign-role-edit', 'web', '2025-06-26 00:37:29', '2025-06-26 00:37:29'),
(13, 'assign-role-delete', 'web', '2025-06-26 00:37:29', '2025-06-26 00:37:29'),
(46, 'about-list', 'web', '2025-07-07 00:52:28', '2025-07-07 00:52:28'),
(47, 'about-create', 'web', '2025-07-07 00:52:29', '2025-07-07 00:52:29'),
(48, 'about-edit', 'web', '2025-07-07 00:52:30', '2025-07-07 00:52:30'),
(49, 'about-delete', 'web', '2025-07-07 00:52:30', '2025-07-07 00:52:30'),
(58, 'team-member-list', 'web', '2025-07-07 02:36:54', '2025-07-07 02:36:54'),
(59, 'team-member-create', 'web', '2025-07-07 02:36:54', '2025-07-07 02:36:54'),
(60, 'team-member-edit', 'web', '2025-07-07 02:36:54', '2025-07-07 02:36:54'),
(61, 'team-member-delete', 'web', '2025-07-07 02:36:54', '2025-07-07 02:36:54'),
(62, 'blog-list', 'web', '2025-07-07 03:05:23', '2025-07-07 03:05:23'),
(63, 'blog-create', 'web', '2025-07-07 03:05:23', '2025-07-07 03:05:23'),
(64, 'blog-edit', 'web', '2025-07-07 03:05:23', '2025-07-07 03:05:23'),
(65, 'blog-delete', 'web', '2025-07-07 03:05:23', '2025-07-07 03:05:23'),
(66, 'contact-list', 'web', '2025-07-07 03:05:23', '2025-07-07 03:05:23'),
(67, 'contact-create', 'web', '2025-07-07 03:05:23', '2025-07-07 03:05:23'),
(68, 'contact-edit', 'web', '2025-07-07 03:05:23', '2025-07-07 03:05:23'),
(69, 'contact-delete', 'web', '2025-07-07 03:05:23', '2025-07-07 03:05:23'),
(70, 'bookings-edit', 'web', NULL, NULL),
(71, 'bookings-list', 'web', NULL, NULL),
(72, 'brand-list', 'web', '2025-08-13 09:33:49', '2025-08-13 09:33:49'),
(73, 'brand-create', 'web', '2025-08-13 09:33:50', '2025-08-13 09:33:50'),
(74, 'brand-edit', 'web', '2025-08-13 09:33:50', '2025-08-13 09:33:50'),
(75, 'brand-delete', 'web', '2025-08-13 09:33:50', '2025-08-13 09:33:50'),
(78, 'category-list', 'web', '2025-08-13 10:34:17', '2025-08-13 10:34:17'),
(79, 'category-create', 'web', '2025-08-13 10:34:17', '2025-08-13 10:34:17'),
(80, 'category-edit', 'web', '2025-08-13 10:34:17', '2025-08-13 10:34:17'),
(81, 'category-delete', 'web', '2025-08-13 10:34:17', '2025-08-13 10:34:17'),
(82, 'product-list', 'web', '2025-08-14 08:57:16', '2025-08-14 08:57:16'),
(83, 'product-create', 'web', '2025-08-14 08:57:16', '2025-08-14 08:57:16'),
(84, 'product-edit', 'web', '2025-08-14 08:57:16', '2025-08-14 08:57:16'),
(85, 'product-delete', 'web', '2025-08-14 08:57:16', '2025-08-14 08:57:16'),
(86, 'shipping-list', 'web', '2025-08-14 11:25:56', '2025-08-14 11:25:56'),
(87, 'shipping-create', 'web', '2025-08-14 11:25:56', '2025-08-14 11:25:56'),
(88, 'shipping-edit', 'web', '2025-08-14 11:25:56', '2025-08-14 11:25:56'),
(89, 'shipping-delete', 'web', '2025-08-14 11:25:56', '2025-08-14 11:25:56');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `summary` text NOT NULL,
  `description` longtext DEFAULT NULL,
  `quote` text DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `tags` varchar(255) DEFAULT NULL,
  `post_cat_id` bigint(20) UNSIGNED DEFAULT NULL,
  `post_tag_id` bigint(20) UNSIGNED DEFAULT NULL,
  `added_by` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_categories`
--

CREATE TABLE `post_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_comments`
--

CREATE TABLE `post_comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `post_id` bigint(20) UNSIGNED DEFAULT NULL,
  `comment` text NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `replied_comment` text DEFAULT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `post_tags`
--

CREATE TABLE `post_tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `summary` text NOT NULL,
  `description` longtext DEFAULT NULL,
  `photo` text NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 1,
  `size` varchar(255) DEFAULT 'M',
  `condition` enum('default','new','hot') NOT NULL DEFAULT 'default',
  `status` enum('active','inactive') NOT NULL DEFAULT 'inactive',
  `price` double(8,2) NOT NULL,
  `discount` double(8,2) NOT NULL,
  `is_featured` tinyint(1) NOT NULL,
  `cat_id` bigint(20) UNSIGNED DEFAULT NULL,
  `child_cat_id` bigint(20) UNSIGNED DEFAULT NULL,
  `brand_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `title`, `slug`, `summary`, `description`, `photo`, `stock`, `size`, `condition`, `status`, `price`, `discount`, `is_featured`, `cat_id`, `child_cat_id`, `brand_id`, `created_at`, `updated_at`) VALUES
(3, 'IMax 45W Super Fast Adapter', 'imax-45w-super-fast-adapter', '<p>asas</p>', '<p>asas</p>', '1755322928.jpg', 12, 'L', 'new', 'active', 462.00, 11.00, 1, 1, NULL, 1, '2025-08-15 08:48:40', '2025-08-15 23:42:08'),
(4, 'IMax 25W Adapter', 'imax-25w-adapter', '<div>\r\n<div><strong>condition</strong></div>\r\n</div>', '<div>\r\n<div><strong>condition</strong></div>\r\n</div>', '1755322868.jpg', 679, 'S', 'new', 'active', 399.00, 39.00, 1, 4, NULL, 1, '2025-08-15 08:50:15', '2025-08-15 23:41:08'),
(5, 'IMax 35W Adapter', 'imax-35w-adapter', '<p>as</p>', '<p>as</p>', '1755322782.jpg', 642, 'S', 'hot', 'active', 443.00, 30.00, 1, 5, NULL, 1, '2025-08-15 12:47:47', '2025-08-15 23:39:42'),
(6, 'Transparent 7 Color Smart Charger', 'transparent-7-color-smart-charger', '<p>Smart Charger</p>', '<p>as</p>', '1755323131.jpg', 200, 'S', 'new', 'active', 1200.00, 0.00, 1, 3, NULL, 1, '2025-08-15 23:45:31', '2025-08-15 23:45:31'),
(7, 'Imam Ear Buds', 'imam-ear-buds', '<p>Ear Buds</p>', '<p>as</p>', '1755323296.jpg', 100, 'S', 'hot', 'active', 450.00, 0.00, 1, 4, NULL, 1, '2025-08-15 23:48:16', '2025-08-15 23:48:16'),
(8, '3A Soft Cable', '3a-soft-cable', '<p>Cable</p>', '<p>Super Fast Cabel</p>', '1755323727.jpg', 200, 'S', 'hot', 'active', 200.00, 10.00, 1, 1, NULL, 1, '2025-08-15 23:55:27', '2025-08-15 23:55:27');

-- --------------------------------------------------------

--
-- Table structure for table `product_reviews`
--

CREATE TABLE `product_reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `rate` tinyint(4) NOT NULL DEFAULT 0,
  `review` text DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'superadmin', 'web', '2025-06-25 23:58:27', '2025-06-25 23:58:27'),
(2, 'admin', 'web', '2025-06-25 23:59:49', '2025-06-25 23:59:49');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(46, 1),
(47, 1),
(48, 1),
(49, 1),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(62, 1),
(63, 1),
(64, 1),
(65, 1),
(66, 1),
(67, 1),
(68, 1),
(69, 1),
(70, 1),
(71, 1),
(72, 1),
(73, 1),
(74, 1),
(75, 1),
(78, 1),
(79, 1),
(80, 1),
(81, 1),
(82, 1),
(83, 1),
(84, 1),
(85, 1),
(86, 1),
(87, 1),
(88, 1),
(89, 1);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `setting_name` varchar(255) NOT NULL,
  `value` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`setting_name`, `value`, `created_at`, `updated_at`) VALUES
('CONTACT_ADDRESS', '46/1 Sobhan Mansion,Purana Paltan,dhaka, Dhaka, Bangladesh', NULL, '2025-08-16 07:44:16'),
('CONTACT_EMAIL', 'imamsalesteam@gmail.com', NULL, '2025-08-16 07:44:16'),
('CONTACT_GOOGLE_MAP', 'https://www.google.com/maps/dir//H-2,+Super+Market,+Baitul+Mukarram,+Dhaka+1000/@23.7296599,90.3302073,12z/data=!3m1!4b1!4m8!4m7!1m0!1m5!1m1!1s0x3755b8587f37518d:0xdf8e7ab7233b9410!2m2!1d90.4126089!2d23.7296817?entry=ttu&g_ep=EgoyMDI1MDgxMy4wIKXMDSoASAFQAw%3D%3D', NULL, '2025-08-16 07:44:16'),
('CONTACT_PHONE', '01318-319551', NULL, '2025-08-16 07:44:16'),
('SETTING_ABOUT_US', '<h4 style=\"text-align: center;\">A</h4>', NULL, '2025-08-16 07:44:16'),
('SETTING_PAGE_BANNER', 'banner_1754898822.jpg', NULL, '2025-08-11 01:53:42'),
('SETTING_SITE_DESCRIPTION', '', NULL, NULL),
('SETTING_SITE_FAVICON', 'favicon_1755257540.ico', NULL, '2025-08-15 05:32:20'),
('SETTING_SITE_LOGO', 'logo_1755257539.PNG', NULL, '2025-08-15 05:32:19'),
('SETTING_SOCIAL_FACEBOOK', 'https://www.facebook.com/imamtelecombd/', NULL, '2025-08-16 07:44:16'),
('SETTING_SOCIAL_INSTAGRAM', '#', NULL, '2025-08-16 07:44:16'),
('SETTING_SOCIAL_LINKEDIN', '#', NULL, '2025-08-16 07:44:16'),
('SETTING_SOCIAL_TWITTER', '#', NULL, '2025-08-16 07:44:16'),
('SETTING_SOCIAL_YOUTUBE', '#', NULL, '2025-08-16 07:44:16');

-- --------------------------------------------------------

--
-- Table structure for table `shippings`
--

CREATE TABLE `shippings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL,
  `price` decimal(8,2) NOT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shippings`
--

INSERT INTO `shippings` (`id`, `type`, `price`, `status`, `created_at`, `updated_at`) VALUES
(2, 'Voluptas ut magni ei', 433.00, 'active', '2025-08-14 11:35:34', '2025-08-14 11:35:34');

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `sort` int(11) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `sulg` varchar(255) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `image`, `sort`, `title`, `sulg`, `subtitle`, `status`, `created_at`, `updated_at`) VALUES
(1, '1755323817.jpg', 1, 'Super Fast Adapter', 'Professional', 'Universiti Tun Abdul Razak', 1, '2025-06-29 00:34:25', '2025-08-15 23:56:57'),
(2, '1755323856.jpg', 2, 'Smootth Sound Quality Ear Buds', 'Professional', NULL, 1, '2025-06-29 00:35:54', '2025-08-15 23:57:36');

-- --------------------------------------------------------

--
-- Table structure for table `study_abroads`
--

CREATE TABLE `study_abroads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `duration` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `guests` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `sort` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `study_abroads`
--

INSERT INTO `study_abroads` (`id`, `title`, `slug`, `description`, `category_id`, `location`, `duration`, `start_date`, `end_date`, `price`, `discount`, `image`, `guests`, `status`, `sort`, `created_at`, `updated_at`) VALUES
(2, 'Universiti Tun Abdul Razak (UNIRAZAK)', 'malaysia-program', '<p>&nbsp;</p>\r\n<div><strong>Universiti Tun Abdul Razak (UNIRAZAK)</strong> was established 1997 and is one of the first private universities in Malaysia. UNIRAZAK is wholly-owned by Yayasan Pelaburan Bumiputra, which also owns Permodalan Nasional Berhad (PNB) and Perbadanan Usahawan Nasional Berhad (PUNB). UNIRAZAK is known for its coveted degrees which were jointly-developed in partnership with globally renowned professional bodies. This unique approach enabled its students to obtain dual qualifications; a degree and accreditation by professional bodies relevant to their chosen fields be they in accounting, management, taxation and Islamic banking &amp; finance.</div>\r\n<div>&nbsp;</div>\r\n<div>UNIRAZAK, a name synonymous with academic excellence and industry relevance in Kuala Lumpur, provides a dynamic learning environment for aspiring professionals in Business, Government, and Education. Collaborations with industries leaders like CPA Australia, Chartered Management Institute (CMI), and Association of Chartered Certified Accountants (ACCA), Coursera, Respondus, UNIRAZAK ensures its curriculum remains current and aligned with the in-demand knowledge and practical skillsets sought after by leading employers.</div>\r\n<div>&nbsp;</div>\r\n<div>Programmes and Courses Offered @ UNIRAZAK</div>\r\n<div>&nbsp;</div>\r\n<div>Foundation Course:&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>UNIRAZAK&rsquo;s foundation programme is a one-year preparatory programme for school leavers who are looking to pursue Bachelor&rsquo;s degrees in business, education, and government courses.</div>\r\n<div>&nbsp;</div>\r\n<div>Foundation in Arts covers basic knowledge of an array of fields such as business, management, education, economics, government, public policy, language, and general studies.</div>\r\n<div>&nbsp;</div>\r\n<div>During the foundation year, you will learn the fundamentals via hybrid learning that includes lectures, labs, group discussions, tutorials, and online learning through UROX (UNIRAZAK online experience platform). The programme is tailored for students who wish to pursue their studies in the UNIRAZAK Bachelor&rsquo;s degree programme.</div>\r\n<div>&nbsp;</div>\r\n<div>Diploma Courses:&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Diploma in Accounting</div>\r\n<div>loma in Information Technology</div>\r\n<div>Diploma in Management</div>\r\n<div>&nbsp;</div>\r\n<div>Bachelor:</div>\r\n<div>&nbsp;</div>\r\n<div>Bachelor in Accounting (Honours)</div>\r\n<div>Bachelor of Accounting (Honours) (CPA Australia)</div>\r\n<div>Bachelor of Arts in Governance &amp; Public Policy (Honours)</div>\r\n<div>Bachelor of Arts in Public Management (Honours)&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;</div>\r\n<div>Bachelor of Business (Honours) in Business Analytics and Digital Marketing</div>\r\n<div>Bachelor of Business Administration (Islamic Banking &amp; Finance) (Honours)</div>\r\n<div>&nbsp;</div>\r\n<div>Master\'s:</div>\r\n<div>&nbsp;</div>\r\n<div>Master\'s in Philosopy</div>\r\n<div>Master\'s in Education</div>\r\n<div>Master of Public Policy</div>\r\n<div>MBA (Leadership) accredited by CMI London&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>PhD:</div>\r\n<div>&nbsp;</div>\r\n<div>PhD (Management)</div>\r\n<div>PhD in Philosopy</div>\r\n<div>UNIRAZAK International Admission Requirements</div>\r\n<div>Foundation Program</div>\r\n<div>&nbsp;</div>\r\n<div>Academic Requirements:</div>\r\n<div>&nbsp;</div>\r\n<div>Completion of SSC (Secondary School Certificate) or equivalent with minimum CGPA 2.50</div>\r\n<div>&nbsp;</div>\r\n<div>Minimum 5 subjects including Mathematics and English</div>\r\n<div>&nbsp;</div>\r\n<div>English Language Requirement:</div>\r\n<div>&nbsp;</div>\r\n<div>IELTS: 4.0</div>\r\n<div>&nbsp;</div>\r\n<div>TOEFL iBT: 31</div>\r\n<div>(Or equivalent English qualification; otherwise, students may take UNIRAZAK\'s English Placement Test or an internal English course)</div>\r\n<div>&nbsp;</div>\r\n<div>Diploma Program</div>\r\n<div>&nbsp;</div>\r\n<div>Academic Requirements:</div>\r\n<div>&nbsp;</div>\r\n<div>Completion of HSC (Higher Secondary Certificate) or equivalent with minimum CGPA 2.00</div>\r\n<div>&nbsp;</div>\r\n<div>At least 5 passes including Mathematics or Science (depending on the diploma program)</div>\r\n<div>&nbsp;</div>\r\n<div>English Language Requirement:</div>\r\n<div>&nbsp;</div>\r\n<div>IELTS: 4.5</div>\r\n<div>&nbsp;</div>\r\n<div>TOEFL iBT: 32</div>\r\n<div>&nbsp;</div>\r\n<div>MUET: Band 2</div>\r\n<div>(Or equivalent)</div>\r\n<div>&nbsp;</div>\r\n<div>Bachelor&rsquo;s Degree</div>\r\n<div>&nbsp;</div>\r\n<div>Academic Requirements:</div>\r\n<div>&nbsp;</div>\r\n<div>HSC/A-Level/Equivalent with minimum CGPA 2.00 or 2 principal passes</div>\r\n<div>&nbsp;</div>\r\n<div>Some programs may require specific subject combinations (e.g. for Business, IT, or Accounting)</div>\r\n<div>&nbsp;</div>\r\n<div>English Language Requirement:</div>\r\n<div>&nbsp;</div>\r\n<div>IELTS: 5.5</div>\r\n<div>&nbsp;</div>\r\n<div>TOEFL iBT: 46</div>\r\n<div>&nbsp;</div>\r\n<div>MUET: Band 3</div>\r\n<div>&nbsp;</div>\r\n<div>OR completion of an English-taught program</div>\r\n<div>&nbsp;</div>\r\n<div>Master&rsquo;s Degree</div>\r\n<div>&nbsp;</div>\r\n<div>Academic Requirements:</div>\r\n<div>&nbsp;</div>\r\n<div>Recognized Bachelor&rsquo;s Degree (honours) with minimum CGPA 2.50</div>\r\n<div>&nbsp;</div>\r\n<div>If CGPA is between 2.00 &ndash; 2.49, admission may be granted with additional evaluation (e.g., work experience)</div>\r\n<div>&nbsp;</div>\r\n<div>English Language Requirement:</div>\r\n<div>&nbsp;</div>\r\n<div>IELTS: 6.0</div>\r\n<div>&nbsp;</div>\r\n<div>TOEFL iBT: 60</div>\r\n<div>&nbsp;</div>\r\n<div>MUET: Band 4</div>\r\n<div>&nbsp;</div>\r\n<div>Doctor of Philosophy (PhD)</div>\r\n<div>&nbsp;</div>\r\n<div>Academic Requirements:</div>\r\n<div>&nbsp;</div>\r\n<div>Recognized Master&rsquo;s Degree in a related field</div>\r\n<div>&nbsp;</div>\r\n<div>Research proposal may be required for admission</div>\r\n<div>&nbsp;</div>\r\n<div>Interview may be conducted</div>\r\n<div>&nbsp;</div>\r\n<div>English Language Requirement:</div>\r\n<div>&nbsp;</div>\r\n<div>IELTS: 6.0</div>\r\n<div>&nbsp;</div>\r\n<div>TOEFL iBT: 70</div>\r\n<div>&nbsp;</div>\r\n<div>MUET: Band 4</div>\r\n<div>&nbsp;</div>\r\n<div>Students without proof of English may be required to take the university\'s English preparatory course</div>\r\n<div>&nbsp;</div>\r\n<div>Other Required Documents (for all levels)</div>\r\n<div>&nbsp;</div>\r\n<div>Academic transcripts &amp; certificates (translated in English if needed)</div>\r\n<div>&nbsp;</div>\r\n<div>Passport copy (valid minimum 18&ndash;24 months)</div>\r\n<div>&nbsp;</div>\r\n<div>Passport-size photographs</div>\r\n<div>&nbsp;</div>\r\n<div>English language proficiency certificate</div>\r\n<div>&nbsp;</div>\r\n<div>Resume (for Master&rsquo;s/PhD)</div>\r\n<div>&nbsp;</div>\r\n<div>Research proposal (for PhD)</div>\r\n<div>&nbsp;</div>\r\n<div>Application fee (if applicable)</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>UNIRAZAK Official Intakes (International Students)</div>\r\n<div>&nbsp;</div>\r\n<div>UNIRAZAK Scholarships for International Students (Including Bangladeshi Applicants)</div>\r\n<div>&nbsp;</div>\r\n<div>UNIRAZAK offers limited scholarships and financial aid for international students. These are generally awarded based on academic merit, special criteria, or strategic partnerships.</div>', 1, 'Malaysia', '6 weeks', '2025-07-12', '2025-09-06', 0.00, NULL, '1754564439.jpg', NULL, 1, NULL, '2025-07-04 23:12:49', '2025-08-12 05:01:51'),
(3, 'Study in Australia', 'australia -high-school-exchange', NULL, 3, 'Australia', '3 months', '2025-07-12', '2025-07-31', 4200.00, NULL, '1754890489.jpeg', NULL, 1, NULL, '2025-07-04 23:15:15', '2025-08-10 23:34:49'),
(4, 'Study in China', 'china-engineering-internship', NULL, 2, 'China', '4 months', '2025-07-12', '2025-07-31', 34323.00, NULL, '1751692760.jpeg', NULL, 1, NULL, '2025-07-04 23:19:20', '2025-08-04 08:24:35'),
(5, 'Study In France', 'study in france', NULL, 4, 'France', '2-3 years', '2025-08-06', '2029-11-14', 0.00, NULL, '1754395527.jpeg', '1-2', 1, NULL, '2025-08-05 06:05:27', '2025-08-05 06:05:27'),
(6, 'Study In Cyprus', 'study in cyprus', NULL, 5, 'cyprus', '2-4', '2025-08-06', '2029-11-14', 0.00, NULL, '1754395660.jpg', '2', 1, NULL, '2025-08-05 06:07:40', '2025-08-05 06:07:40'),
(9, 'Alfa University', 'alfa-university', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '1754996590.jpg', NULL, 1, NULL, '2025-08-12 05:03:10', '2025-08-12 05:03:10'),
(10, 'Masha University', 'masha-university', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '1754996651.jpg', NULL, 1, NULL, '2025-08-12 05:04:11', '2025-08-12 05:04:11'),
(11, 'INTI International University', 'inti-international-university', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '1754996884.jpg', NULL, 1, NULL, '2025-08-12 05:08:04', '2025-08-12 05:08:04'),
(12, 'University Of Cyberjaya', 'university-of-cyberjaya', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '1754996942.jpg', NULL, 1, NULL, '2025-08-12 05:09:02', '2025-08-12 05:09:02'),
(13, 'Segi University', 'segi-university', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, '1754996979.webp', NULL, 1, NULL, '2025-08-12 05:09:39', '2025-08-12 05:09:39'),
(14, 'University of Central Lancashire, Cyprus (UCLan Cyprus)', 'university-of-central-lancashire-cyprus-uclan-cyprus', NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL, '1754997341.jpg', NULL, 1, NULL, '2025-08-12 05:15:41', '2025-08-12 05:15:41'),
(15, 'Neapolis University Pafos', 'neapolis-university-pafos', NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL, '1754997394.jpg', NULL, 1, NULL, '2025-08-12 05:16:34', '2025-08-12 05:16:34'),
(16, 'West University Cyprus', 'west-university-cyprus', NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL, '1754997420.jpeg', NULL, 1, NULL, '2025-08-12 05:17:00', '2025-08-12 05:17:00'),
(17, 'Aura International School of Management', 'aura-international-school-of-management', NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, '1754997463.webp', NULL, 1, NULL, '2025-08-12 05:17:43', '2025-08-12 05:17:43');

-- --------------------------------------------------------

--
-- Table structure for table `study_abroad_categories`
--

CREATE TABLE `study_abroad_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `study_abroad_categories`
--

INSERT INTO `study_abroad_categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Malaysia', '2025-07-04 22:52:51', '2025-07-14 08:45:54'),
(2, 'China', '2025-07-04 22:54:05', '2025-07-14 08:45:45'),
(3, 'Australia', '2025-07-04 22:54:13', '2025-07-14 08:45:37'),
(4, 'France', '2025-07-28 05:43:46', '2025-07-28 05:43:46'),
(5, 'Cyprus', '2025-07-28 05:43:56', '2025-07-28 05:43:56');

-- --------------------------------------------------------

--
-- Table structure for table `team_members`
--

CREATE TABLE `team_members` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `management_id` bigint(20) UNSIGNED NOT NULL,
  `designation_id` bigint(20) UNSIGNED NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `team_members`
--

INSERT INTO `team_members` (`id`, `name`, `management_id`, `designation_id`, `description`, `image`, `status`, `created_at`, `updated_at`) VALUES
(1, 'MD RAFIUN ISLAM', 1, 1, '<p>Experienced Laravel Developer</p>\r\n<p>&nbsp;</p>\r\n<h2>Why do we use it?</h2>\r\n<p>It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using \'Content here, content here\', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for \'lorem ipsum\' will uncover many web sites still in their infancy. Various versions have evolved over the years, sometimes by accident, sometimes on purpose (injected humour and the like).</p>', '1751878415.png', 1, '2025-07-07 02:53:35', '2025-07-07 02:53:35');

-- --------------------------------------------------------

--
-- Table structure for table `tours`
--

CREATE TABLE `tours` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `duration` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `guests` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `sort` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tours`
--

INSERT INTO `tours` (`id`, `title`, `slug`, `description`, `category_id`, `location`, `duration`, `start_date`, `end_date`, `price`, `discount`, `image`, `guests`, `status`, `sort`, `created_at`, `updated_at`) VALUES
(7, 'Cox\'s Bazar Tour', 'cox\'s bazar tour', '<p><strong id=\"docs-internal-guid-91795c38-7fff-442b-a578-2202a8b3e210\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXeZD4Ke5u1o9s5e7h0uqqyEeE2HMCyFuhO8dbb-0m-CWsD6bN8weZF8eawtJjYsJ_QZrEMb1d_r9wXn78OBdRip-I0oi3dx-sk40uK8pv2kLUS25nh7iFHDk62NwTio8e3ryCjb?key=uNeNirnEua8OyALqM36D3Q\" width=\"612\" height=\"309\"></strong></p>\r\n<p dir=\"ltr\">COX&rsquo;S BAZAR TOUR PLAN</p>\r\n<p dir=\"ltr\">Duration: 3 Days, 2 Nights</p>\r\n<p dir=\"ltr\">Destination: Cox&rsquo;s Bazar, Bangladesh</p>\r\n<p dir=\"ltr\">Start Point: Dhaka / Chittagong</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">DAY 0: Departure from Dhaka (Night Journey)</p>\r\n<p dir=\"ltr\">7:00 PM: Arrive at bus terminal (Saydabad/Fakirapool/Gabtoli) or Airport/Rail station</p>\r\n<p dir=\"ltr\">8:00&ndash;9:00 PM: Board overnight transport:</p>\r\n<p dir=\"ltr\">Bus: Green Line, Shohag, Saint Martin Paribahan (AC/Non-AC)</p>\r\n<p dir=\"ltr\">Flight: Biman, NovoAir, US-Bangla (if flying night before)</p>\r\n<p dir=\"ltr\">Train to Chittagong + Bus to Cox&rsquo;s Bazar (Optional)</p>\r\n<p>---</p>\r\n<p dir=\"ltr\">DAY 1: Arrival &amp; Beach Activities</p>\r\n<p dir=\"ltr\">6:00&ndash;7:00 AM: Arrive at Cox&rsquo;s Bazar</p>\r\n<p dir=\"ltr\">7:30 AM: Check-in to hotel/resort (early check-in if available)</p>\r\n<p dir=\"ltr\">Recommended hotels: Sayeman Beach Resort, Sea Pearl, Seagull, Hotel The Cox Today</p>\r\n<p dir=\"ltr\">9:00 AM: Breakfast &amp; rest</p>\r\n<p dir=\"ltr\">11:00 AM &ndash; 1:00 PM: Visit:</p>\r\n<p dir=\"ltr\">Laboni Beach &amp; Sugandha Point</p>\r\n<p dir=\"ltr\">Try sea view photos, beach activities</p>\r\n<p dir=\"ltr\">1:30 PM: Lunch at Jhaubon or Poushee (seafood must-try)</p>\r\n<p dir=\"ltr\">4:00 PM &ndash; 6:30 PM: Sunset &amp; beach time at Himchari Beach</p>\r\n<p dir=\"ltr\">Visit Himchari Waterfall and view point</p>\r\n<p dir=\"ltr\">8:00 PM: Dinner at local or rooftop restaurant (Salt Bistro, Rodela Bikel, etc.)</p>\r\n<p dir=\"ltr\">Night Stay: Cox&rsquo;s Bazar</p>\r\n<p dir=\"ltr\"><strong id=\"docs-internal-guid-ca7dceb6-7fff-6da9-af7d-2dfe0562ba4a\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXeOefQvM0EVlwzUjm7tj0-2FfHt2BgL2tFaLbJDxoe0KKCSionNA4pJU5KwElRNrpJzk8f5cn8G0osqySDDyS1Rjzjr0SG0kG-OAYIUccO4RHEgis4d8qarUoUVw4nianwRfYFH9Q?key=uNeNirnEua8OyALqM36D3Q\" width=\"624\" height=\"468\"></strong></p>\r\n<p dir=\"ltr\">DAY 2: Marine Drive, Inani Beach &amp; Optional Adventure</p>\r\n<p dir=\"ltr\">7:00 AM: Breakfast</p>\r\n<p dir=\"ltr\">8:00 AM &ndash; 2:00 PM: Day trip along Marine Drive Road</p>\r\n<p dir=\"ltr\">Inani Beach &ndash; Relax and photo session</p>\r\n<p dir=\"ltr\">Ramu Buddhist Temple (Optional) for cultural stop</p>\r\n<p dir=\"ltr\">Speedboat ride / ATV / Horse ride (optional adventure)</p>\r\n<p dir=\"ltr\">2:30 PM: Lunch near Inani or return to hotel</p>\r\n<p dir=\"ltr\">4:00 PM: Free time at Laboni or Kolatoli Beach</p>\r\n<p dir=\"ltr\">Shopping: Burmese market, dry fish, pearls, handmade items</p>\r\n<p dir=\"ltr\">8:00 PM: Barbecue dinner (optional at hotel or local spot)</p>\r\n<p dir=\"ltr\">Night Stay: Cox&rsquo;s Bazar</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">DAY 3: Leisure &amp; Return</p>\r\n<p dir=\"ltr\">6:00 AM: Sunrise walk on the beach (optional)</p>\r\n<p dir=\"ltr\">8:00 AM: Breakfast</p>\r\n<p dir=\"ltr\">9:00 AM: Check-out of hotel</p>\r\n<p dir=\"ltr\">9:30 AM &ndash; 11:30 AM: Last-minute sightseeing / shopping</p>\r\n<p dir=\"ltr\">Optional: Visit Dolphin Show, Radiant Fish World (aquarium-like museum)</p>\r\n<p dir=\"ltr\">12:00 PM: Lunch</p>\r\n<p dir=\"ltr\">1:00&ndash;3:00 PM: Departure for Dhaka</p>\r\n<p dir=\"ltr\">Flight: 1 hr</p>\r\n<p dir=\"ltr\">Bus: 10&ndash;12 hrs (starts at 1:30&ndash;3:00 PM)</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">Approximate Budget (Per Person)</p>\r\n<p dir=\"ltr\">Item Cost (BDT)</p>\r\n<p dir=\"ltr\">Dhaka&ndash;Cox Bus (AC) 1800 &times; 2 = 3600</p>\r\n<p dir=\"ltr\">Hotel (2 nights, shared) 2000&ndash;4000</p>\r\n<p dir=\"ltr\">Food (6 meals) 1500&ndash;2000</p>\r\n<p dir=\"ltr\">Transport (CNG, Jeep, etc.) 800&ndash;1000</p>\r\n<p dir=\"ltr\">Sightseeing &amp; Entry Fees 300&ndash;500</p>\r\n<p dir=\"ltr\">Total Approx. 7,500&ndash;11,000</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">What to Pack</p>\r\n<p dir=\"ltr\">Light cotton clothes, slippers</p>\r\n<p dir=\"ltr\">Sunglasses, hat, sunscreen</p>\r\n<p dir=\"ltr\">Camera, charger, power bank</p>\r\n<p dir=\"ltr\">Swimsuit (if needed), towel</p>\r\n<p dir=\"ltr\">Light jacket (if traveling off-season)</p>\r\n<p>&nbsp;</p>', 1, 'Cox’s Bazar, Bangladesh', '3 Days, 2 Nights', '2025-08-21', '2025-08-23', 0.00, 0.00, '1754314422.jpg', '3', 1, NULL, '2025-08-04 07:33:42', '2025-08-04 07:33:42'),
(8, 'Bandarban Tour', 'bandarban', '<p><strong id=\"docs-internal-guid-e8c0b226-7fff-1174-7447-da0fede2e3cd\">Bandarbon Tour:</strong></p>\r\n<p><strong><strong id=\"docs-internal-guid-5b553eec-7fff-49bd-f0e7-10ba771abcf8\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXev08NXTYZgbmkVfSkUAY1CF8pPRodQ3kJaPx7v1gvad3W_zvYC1ZB5RJ1QkFplr7TzxPQhrz0B0hxhw-KPhCj2Ply9yJ8_4d6i_d6GS8ljV1CQ7VgkkFOVc5hsjZ4UuGhjiC2p?key=uNeNirnEua8OyALqM36D3Q\" width=\"540\" height=\"360\"></strong></strong></p>\r\n<p dir=\"ltr\">BANDARBAN TOUR PLAN</p>\r\n<p dir=\"ltr\">Duration: 2 Nights, 3 Days</p>\r\n<p dir=\"ltr\">Destination: Bandarban, Bangladesh</p>\r\n<p dir=\"ltr\">Start Point: Dhaka</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">TOUR HIGHLIGHTS</p>\r\n<p dir=\"ltr\">Nilgiri Hills sunrise</p>\r\n<p dir=\"ltr\">Boat ride on Sangu River</p>\r\n<p dir=\"ltr\">Golden Temple (Buddha Dhatu Jadi)</p>\r\n<p dir=\"ltr\">Tribal villages &amp; scenic viewpoints</p>\r\n<p dir=\"ltr\">Waterfalls (Shoilo Propat or Nafakhum, optional)</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">DAY 0: Departure from Dhaka (Night 1)</p>\r\n<p dir=\"ltr\">7:30 PM: Arrive at Saydabad/Gabtoli/Fakirapool Bus Terminal</p>\r\n<p dir=\"ltr\">8:30 PM: Overnight journey to Bandarban by bus</p>\r\n<p dir=\"ltr\">(AC/Non-AC bus: Shyamoli, Saint Martin, Hanif, etc.)</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">DAY 1: Bandarban Arrival &amp; Local Sightseeing</p>\r\n<p dir=\"ltr\">6:00 AM: Arrive in Bandarban town</p>\r\n<p dir=\"ltr\">7:00 AM: Breakfast at local restaurant</p>\r\n<p dir=\"ltr\">7:30 AM: Check-in at hotel/resort or freshen up (early check-in if possible)</p>\r\n<p dir=\"ltr\">Suggested stays: Hillside Resort, Milonchhori, Nilgiri Hill Resort</p>\r\n<p dir=\"ltr\">9:00 AM &ndash; 1:00 PM: Local sightseeing:</p>\r\n<p dir=\"ltr\">Nilachal View Point</p>\r\n<p dir=\"ltr\">Golden Temple (Buddha Dhatu Jadi)</p>\r\n<p dir=\"ltr\">Meghla Tourist Complex</p>\r\n<p dir=\"ltr\">1:30 PM: Lunch at local tribal restaurant (Royal Restaurant, Marma Restaurant, etc.)</p>\r\n<p dir=\"ltr\">3:00 PM &ndash; 6:00 PM: Visit Shoilo Propat Waterfall and tribal bazaar</p>\r\n<p dir=\"ltr\">8:00 PM: Dinner at resort or town</p>\r\n<p dir=\"ltr\">Night Stay: Bandarban</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">DAY 2: Nilgiri Hills &amp; Sangu River Adventure</p>\r\n<p dir=\"ltr\">5:00 AM: Early drive to Nilgiri Hills to catch the sunrise</p>\r\n<p dir=\"ltr\">(Car/Jeep required; 2&ndash;2.5 hrs drive from town)</p>\r\n<p dir=\"ltr\">8:30 AM: Breakfast at Nilgiri cafe</p>\r\n<p dir=\"ltr\">9:30 AM &ndash; 11:30 AM: Visit Chimbuk Hill and nearby tribal villages</p>\r\n<p dir=\"ltr\">1:00 PM: Return to town for lunch</p>\r\n<p dir=\"ltr\">3:00 PM &ndash; 5:00 PM: Sangu River boat ride from Ruma Ghat (if available)</p>\r\n<p dir=\"ltr\">(Optional short trek or boat trip depending on weather)</p>\r\n<p dir=\"ltr\">6:00 PM: Free time or local shopping (handicrafts, handmade items)</p>\r\n<p dir=\"ltr\">8:00 PM: Dinner &amp; pack up</p>\r\n<p dir=\"ltr\">10:00 PM: Overnight bus to Dhaka</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">DAY 3: Return to Dhaka</p>\r\n<p dir=\"ltr\">6:00 AM &ndash; 7:00 AM: Arrive in Dhaka</p>\r\n<p dir=\"ltr\">Tour Ends</p>\r\n<p>---</p>\r\n<p dir=\"ltr\">APPROXIMATE BUDGET (Per Person)</p>\r\n<p dir=\"ltr\">Item Cost (BDT)</p>\r\n<p dir=\"ltr\">Dhaka&ndash;Bandarban Bus (round) 1800 &times; 2 = 3600</p>\r\n<p dir=\"ltr\">Hotel/Resort (shared 2 nights) 2000&ndash;3000</p>\r\n<p dir=\"ltr\">Jeep Hire (Nilgiri &amp; Local trip) 800&ndash;1200</p>\r\n<p dir=\"ltr\">Food (6 meals) 1500&ndash;2000</p>\r\n<p dir=\"ltr\">Sightseeing fees &amp; boating 500&ndash;800</p>\r\n<p dir=\"ltr\">Total Estimate 8,500&ndash;11,000</p>\r\n<p dir=\"ltr\">Group travel (4&ndash;6 persons) reduces jeep/hotel cost significantly.</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">WHAT TO PACK</p>\r\n<p dir=\"ltr\">National ID/passport (mandatory)</p>\r\n<p dir=\"ltr\">Warm clothes (for Nilgiri)</p>\r\n<p dir=\"ltr\">Sunglasses, cap, sunscreen</p>\r\n<p dir=\"ltr\">Trekking shoes or comfortable sandals</p>\r\n<p dir=\"ltr\">Water bottle, flashlight, power bank</p>\r\n<p dir=\"ltr\">Mosquito repellent, light snacks</p>\r\n<p dir=\"ltr\"><strong id=\"docs-internal-guid-7be9c931-7fff-554e-6da2-c6973abbb6fc\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXfxViNAaNyVtqbCB1_Y3mjNYqDbfXBPBv-cHycrFt3HAEeIXL7s36cf6Eyezq1I-WG5YehCcn1MAkdzESzTISuuIDockLJBGt4bMYDLLWDwYWvOObNLQbG8892MDl06Zuu0SWTWtw?key=uNeNirnEua8OyALqM36D3Q\" width=\"624\" height=\"352\"></strong></p>\r\n<p><strong><strong id=\"docs-internal-guid-50905510-7fff-f101-b1a2-4f0f4f643ea1\"><br><br></strong></strong></p>', 2, 'Bandarban, Bangladesh', '3 Days, 2 Nights', '2025-08-19', '2025-08-21', 0.00, 0.00, '1754314946.jpg', '5', 1, NULL, '2025-08-04 07:42:26', '2025-08-04 07:42:26'),
(11, 'Sajek Tour', 'sajek-tour-1', '<p dir=\"ltr\">SAJEK VALLEY TOUR PLAN</p>\r\n<p dir=\"ltr\">Duration: 2 Days, 3 Nights</p>\r\n<p dir=\"ltr\">Destination: Sajek Valley, Rangamati (via Khagrachhari)</p>\r\n<p dir=\"ltr\">Start Point: Dhaka</p>\r\n<p dir=\"ltr\">Day 0: Departure from Dhaka (Night 1)</p>\r\n<p dir=\"ltr\">8:30 PM: Arrive at the bus terminal (Kalabagan/Gabtoli/Fakirapool)</p>\r\n<p dir=\"ltr\">9:30 PM: Overnight bus journey to Dighinala / Khagrachhari</p>\r\n<p dir=\"ltr\">(Non-AC / AC bus: Shanti Paribahan, Saint Martin Paribahan, etc.)</p>\r\n<p><strong><br></strong>Day 1: Arrival &amp; Transfer to Sajek Valley</p>\r\n<p dir=\"ltr\">6:00 AM: Arrive at Dighinala or Khagrachhari</p>\r\n<p dir=\"ltr\">6:30 AM: Breakfast at local restaurant</p>\r\n<p dir=\"ltr\">7:30 AM: Start journey to Sajek Valley by local Chander Gari (4x4 Jeep)</p>\r\n<p dir=\"ltr\">(Approx. 3.5-4 hours drive through hills and army check-posts)</p>\r\n<p dir=\"ltr\">12:00 PM: Arrive in Sajek and check-in to the resort/cottage</p>\r\n<p dir=\"ltr\">(Recommended: Meghpunji, Runmoy, Meghmachang, Jumghor, etc.)</p>\r\n<p dir=\"ltr\">1:00 PM: Lunch at resort/local food place</p>\r\n<p dir=\"ltr\">3:00 PM: Visit:</p>\r\n<p dir=\"ltr\">Konglak Para &ndash; The highest point in Sajek</p>\r\n<p dir=\"ltr\">Local indigenous village</p>\r\n<p dir=\"ltr\">5:00 PM: Enjoy sunset view from Helipad or Sajek viewpoint</p>\r\n<p dir=\"ltr\">7:00 PM: Return to cottage and enjoy leisure time</p>\r\n<p dir=\"ltr\">8:00 PM: Barbecue Dinner or local tribal dinner</p>\r\n<p dir=\"ltr\">Night Stay: Sajek</p>\r\n<p><strong><br></strong>Day 2: Sunrise &amp; Return to Khagrachhari (Night 3)</p>\r\n<p dir=\"ltr\">5:00 AM: Wake up early to watch sunrise from Helipad</p>\r\n<p dir=\"ltr\">6:30 AM: Morning tea/coffee</p>\r\n<p dir=\"ltr\">7:30 AM: Breakfast at resort</p>\r\n<p dir=\"ltr\">8:30 AM: Check out from resort</p>\r\n<p dir=\"ltr\">9:00 AM: Journey back to Khagrachhari via Chander Gari</p>\r\n<p dir=\"ltr\">12:30 PM: Lunch at Khagrachhari</p>\r\n<p dir=\"ltr\">(Suggested: System Restaurant, Paharer Chhaya)</p>\r\n<p dir=\"ltr\">2:00 PM: Sightseeing (if time permits):</p>\r\n<p dir=\"ltr\">Risang Waterfall</p>\r\n<p dir=\"ltr\">Alutila Cave</p>\r\n<p dir=\"ltr\">Hanging Bridge (Shishu Nibash)</p>\r\n<p dir=\"ltr\">5:00 PM: Evening snacks and tea</p>\r\n<p dir=\"ltr\">8:00 PM: Board bus back to Dhaka</p>\r\n<p dir=\"ltr\">(Overnight Journey)</p>\r\n<p dir=\"ltr\">Day 3: Arrival in Dhaka</p>\r\n<p dir=\"ltr\">6:00 AM &ndash; 7:00 AM: Arrive in Dhaka and end of the trip</p>\r\n<p><strong><br><br></strong>What to Pack</p>\r\n<p dir=\"ltr\">Warm clothes (nights are cold)</p>\r\n<p dir=\"ltr\">Sunglasses, sunscreen</p>\r\n<p dir=\"ltr\">Power bank</p>\r\n<p dir=\"ltr\">Hiking shoes</p>\r\n<p dir=\"ltr\">ID card (mandatory for check-posts)</p>\r\n<p><strong><br></strong>Approximate Budget (Per Person)</p>\r\n<p dir=\"ltr\">Item Cost (BDT)</p>\r\n<p dir=\"ltr\">Dhaka&ndash;Khagrachhari Bus (AC) 1400 x 2 = 2800</p>\r\n<p dir=\"ltr\">Chander Gari (Shared) 1200&ndash;1500</p>\r\n<p dir=\"ltr\">Resort (Shared) 1500&ndash;2500</p>\r\n<p dir=\"ltr\">Meals (4&ndash;5) 1000&ndash;1500</p>\r\n<p dir=\"ltr\">Entry Fees, Misc. 500</p>\r\n<p dir=\"ltr\">Total Approx. 7,500&ndash;9,000</p>\r\n<p><strong><strong id=\"docs-internal-guid-d9c7ef61-7fff-3674-bff4-c0124b391759\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXeW5So-35bfjTQ5wX-eXU2pUWoL3XBDT5MatSi23hhJ0NiZOwcOcjYZhHMLm4uVpVzOpf3GrVZsk4vQkIWmtuUi7A7BMXUpnskCby2ZudnmPGTRRTUsXBhKoQ7Wtp1KYGCvAJc0AA?key=uNeNirnEua8OyALqM36D3Q\" width=\"624\" height=\"352\"></strong></strong></p>\r\n<p>&nbsp;</p>', 2, 'Sajek, Rangamati', NULL, '2025-08-20', '2025-08-24', 0.00, NULL, '1754463170.jpg', NULL, 1, NULL, '2025-08-11 04:26:22', '2025-08-12 02:40:44'),
(13, 'Sundarbans Tours', 'sundarbans-tours-1', '<p dir=\"ltr\">SUNDARBAN TOUR PLAN</p>\r\n<p dir=\"ltr\">Duration: 4 Nights, 3 Days</p>\r\n<p dir=\"ltr\">Destination: Sundarbans Mangrove Forest</p>\r\n<p><strong id=\"docs-internal-guid-3cba8a22-7fff-c5bf-3e51-811af3fcf487\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXfjemQqYQIS0IQzXQ9wfvlDh6FeBo1JEyi8E7hkVei2ivDfyJqLidLrKK-Tm6B69opAGhTabwErfNOSRRIUoellFT9cPU-ahlrgdUNMqYTnSUDxETcOtcYpEXIcmwp586ZMyzsprQ?key=uNeNirnEua8OyALqM36D3Q\" width=\"624\" height=\"356\"></strong></p>\r\n<p dir=\"ltr\">Start Point: Dhaka</p>\r\n<p dir=\"ltr\">Via: Khulna or Mongla</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">TOUR HIGHLIGHTS</p>\r\n<p dir=\"ltr\">Forest walk at Harbaria, Kotka, Kochikhali</p>\r\n<p dir=\"ltr\">Wildlife sightings: deer, monkeys, wild boars, dolphins, crocodiles &amp; possibly tigers</p>\r\n<p dir=\"ltr\">Jamtola Beach adventure</p>\r\n<p dir=\"ltr\">Silent canal ride by small boat</p>\r\n<p dir=\"ltr\">Full board meals on launch (local &amp; fresh)</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">DAY 0: Departure from Dhaka (Night 1)</p>\r\n<p dir=\"ltr\">7:00 PM: Arrive at Saydabad/Gabtoli Bus Terminal or Kamalapur Railway Station</p>\r\n<p dir=\"ltr\">8:00 PM: Start overnight journey to Khulna</p>\r\n<p dir=\"ltr\">Bus: Shohagh, Desh Travels, Green Line (AC/Non-AC)</p>\r\n<p dir=\"ltr\">Train: Sundarban Express / Chitra Express (if preferred)</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">DAY 1: Into the Wild (Night 2)</p>\r\n<p dir=\"ltr\">6:00 AM: Arrive at Khulna</p>\r\n<p dir=\"ltr\">7:00 AM: Transfer to Mongla or Khulna Launch Ghat</p>\r\n<p dir=\"ltr\">8:00 AM: Board tour vessel and start cruise into Sundarbans</p>\r\n<p dir=\"ltr\">12:00 PM: Reach Harbaria Eco Park</p>\r\n<p dir=\"ltr\">Forest walk, wildlife watch</p>\r\n<p dir=\"ltr\">1:00 PM: Lunch on board</p>\r\n<p dir=\"ltr\">3:30 PM: Reach Kotka</p>\r\n<p dir=\"ltr\">Sunset from watch tower</p>\r\n<p dir=\"ltr\">Optional canal ride or short jungle walk</p>\r\n<p dir=\"ltr\">8:00 PM: Dinner on boat</p>\r\n<p dir=\"ltr\">Night Stay: Onboard anchored near Kotka</p>\r\n<p>---</p>\r\n<p dir=\"ltr\">DAY 2: Deep Forest &amp; Beach (Night 3)</p>\r\n<p dir=\"ltr\">5:30 AM: Early morning silent canal ride in small boat</p>\r\n<p dir=\"ltr\">(Best time to see deer, crocodiles, otters, kingfishers)</p>\r\n<p dir=\"ltr\">8:00 AM: Breakfast</p>\r\n<p dir=\"ltr\">9:00 AM &ndash; 12:00 PM: Visit Kochikhali &amp; Jamtola Sea Beach</p>\r\n<p dir=\"ltr\">Jungle trail to beach</p>\r\n<p dir=\"ltr\">Wild animal footprints, tranquil views</p>\r\n<p dir=\"ltr\">1:00 PM: Lunch on boat</p>\r\n<p dir=\"ltr\">4:00 PM: Return to Kotka or another location for sunset and photography</p>\r\n<p dir=\"ltr\">8:00 PM: Dinner</p>\r\n<p dir=\"ltr\">Night Stay: Onboard anchored near Kochikhali</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">DAY 3: Return Cruise &amp; Local Stop (Night 4)</p>\r\n<p dir=\"ltr\">6:30 AM: Breakfast</p>\r\n<p dir=\"ltr\">7:30 AM: Start cruise back toward Mongla/Khulna</p>\r\n<p dir=\"ltr\">11:00 AM: Stop at Karamjal Crocodile Breeding Center</p>\r\n<p dir=\"ltr\">Walk around the boardwalks and enclosures</p>\r\n<p dir=\"ltr\">1:00 PM: Lunch onboard</p>\r\n<p dir=\"ltr\">3:00 PM: Reach Mongla/Khulna port</p>\r\n<p dir=\"ltr\">4:30 PM: Departure for Dhaka (by bus/train)</p>\r\n<p dir=\"ltr\">Night Journey to Dhaka</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">DAY 4: Arrival in Dhaka (Morning)</p>\r\n<p dir=\"ltr\">6:00 AM &ndash; 7:00 AM: Reach Dhaka</p>\r\n<p dir=\"ltr\">Tour Ends</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">WHAT TO BRING</p>\r\n<p dir=\"ltr\">NID/Passport (mandatory for forest permit)</p>\r\n<p dir=\"ltr\">Mosquito repellent, sunscreen, sunglasses</p>\r\n<p dir=\"ltr\">Torch, power bank, personal medicine</p>\r\n<p dir=\"ltr\">Sneakers or walking shoes</p>\r\n<p dir=\"ltr\">Light towel, extra water bottle</p>\r\n<p dir=\"ltr\">Binoculars &amp; camera (optional but recommended)</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">APPROXIMATE BUDGET (Per Person)</p>\r\n<p dir=\"ltr\">Item Cost (BDT)</p>\r\n<p dir=\"ltr\">Dhaka&ndash;Khulna transport (round) 2500&ndash;3500</p>\r\n<p dir=\"ltr\">Launch (cabin, food, permits, guide, armed guard) 8000&ndash;10,000</p>\r\n<p dir=\"ltr\">Local transport/snacks/tips 500&ndash;1000</p>\r\n<p dir=\"ltr\">Total Estimated 11,000&ndash;14,000</p>\r\n<p dir=\"ltr\">Group tours cost less (6&ndash;20 people). Private boats are more expensive.</p>\r\n<p dir=\"ltr\">For premium service, some tour operators offer all-inclusive packages.</p>\r\n<p dir=\"ltr\"><strong id=\"docs-internal-guid-e03e95e5-7fff-0846-e757-b4acf962d9c8\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXdO6nXJbmSOOTmmDl41WFZJFHDVm7pg6ayRC-dvCL6zKSKawTsS2qCRbBUDr_trFoQ81_ygCtrTOW1HGJVwwhu-vyweQM7PpkxuTACA0D49tDpnzjc6WOmId27deNUW5O_o0iiItw?key=uNeNirnEua8OyALqM36D3Q\" width=\"624\" height=\"416\"></strong></p>\r\n<p>&nbsp;</p>', 2, 'Sundarbans, Bangladesh', '4 Days, 3 Nights', '2025-07-02', '2025-07-09', 0.00, 0.00, '1754460981.jpg', '3', 1, NULL, '2025-08-12 04:41:28', '2025-08-12 04:41:28');

-- --------------------------------------------------------

--
-- Table structure for table `tour_categories`
--

CREATE TABLE `tour_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tour_categories`
--

INSERT INTO `tour_categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Family', '2025-06-29 05:08:54', '2025-06-29 05:08:54'),
(2, 'Group tours', '2025-06-29 05:09:12', '2025-07-28 05:50:01'),
(3, 'Solo Travelling', '2025-06-29 05:09:49', '2025-07-28 05:36:44');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `phone_number`, `address`, `image`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@gmail.com', NULL, '$2y$12$w8xCKIHtud7EzR/eFGlX1uQr9HpVXlPh7zd5Fj9tmj54L0Aoev572', NULL, NULL, NULL, NULL, '2025-06-25 23:32:11', '2025-06-25 23:32:11'),
(2, 'Alamgir Kabir Roni', 'rafiun@gmail.com', NULL, '$2y$12$ai7YjAcNq8SxizY4mmz9seStcCz2sIVNg35oaguseDHCduMcup6Ti', NULL, NULL, NULL, NULL, '2025-06-25 23:58:28', '2025-06-25 23:58:28'),
(3, 'G.M. Zesan', 'zesan.bitscol7767@gmail.com', NULL, '$2y$12$kkdCkPUclej2f.gcyzjpt.gEEcspFTHukNCpAPd2dNajPKkjh0waK', NULL, NULL, NULL, NULL, '2025-06-25 23:58:30', '2025-06-25 23:58:30'),
(4, 'MD HABIBUR RAHMAN', 'as@gmail.com', NULL, '$2y$12$P70eyq0pIYV15pa0nZuNu.1.te9jUNiXKy4iS8n4nxu0DKuGwtiL2', NULL, NULL, NULL, NULL, '2025-07-06 22:02:24', '2025-07-06 22:02:24'),
(5, 'MD HABIBUR RAHMAN', 'ad@gmail.com', NULL, '$2y$12$HoOOdWK.zC4ruZ7L58T70.s29P39L4uNOGeqR5ZCbjOdrgOC.5B3i', NULL, NULL, NULL, NULL, '2025-07-06 22:15:57', '2025-07-06 22:15:57'),
(6, 'Kyle Rojas', 'buhafurage@mailinator.com', NULL, '$2y$12$cYgmEuN2F/XrnZnITGxTH.c9rvrZGgBR6E39mHt2.99TBz188LERK', NULL, NULL, NULL, NULL, '2025-07-06 22:20:56', '2025-07-06 22:20:56'),
(7, 'Sade Mcbride', 'hatagyzim@mailinator.com', NULL, '$2y$12$vu5hXq20zSDGwHb5uVicUeiN.CVTPV8mH/N8frtmSEp6WRGqVkKAO', NULL, NULL, NULL, NULL, '2025-07-06 22:23:15', '2025-07-06 22:23:15'),
(8, 'Nerea Carter', 'nifypac@mailinator.com', NULL, '$2y$12$zttO1ZbvgDsQ4WCgQKJCnO128PqGgaj7CD3UGRvw48ym/zXYNO0h6', NULL, NULL, NULL, NULL, '2025-07-06 22:31:29', '2025-07-06 22:31:29'),
(9, 'Laurel Norton', 'qejy@mailinator.com', NULL, '$2y$12$wiyJbT08v42pZRVQDuHh5Od8zXnMHcrxUzvOE/V3lKdqonYHANDja', NULL, NULL, NULL, NULL, '2025-07-06 22:33:39', '2025-07-06 22:33:39'),
(10, 'Hector Hudson', 'qujiwew@mailinator.com', NULL, '$2y$12$EQRHY1Y85mG/L1WFuV11POpBK0hrgnpNsgaLmku/FtmsYEVuOIZo.', NULL, NULL, NULL, NULL, '2025-07-07 00:32:48', '2025-07-07 00:32:48'),
(11, 'Robiul', 'robiul3.1416@gmail.com', NULL, '$2y$12$NvxPEyktGIzeBuKzNgh5WeWeJwfiSVtvIIQ9AdYqMb5yxAnhe00iy', NULL, NULL, NULL, NULL, '2025-08-07 00:23:16', '2025-08-07 00:23:16'),
(12, 'as', 'falcondreams25@gmail.com', NULL, '$2y$12$.yIyCmqt4wcB9ATRWRJz9OHXLWyIPeLtCOadEQOINTNejyCsXvEVK', NULL, NULL, NULL, NULL, '2025-08-12 06:19:32', '2025-08-12 06:19:32'),
(13, 'a', 'a@gmail.com', NULL, '$2y$12$dtmgW6FxR.FCypet2TxDa.xMcw7.8ui4XeIrrrWYcXPQdqYnBJDYG', NULL, NULL, NULL, NULL, '2025-08-15 13:27:50', '2025-08-15 13:27:50'),
(14, 'xEeskXxBfUHnS', 'enazukemipok12@gmail.com', NULL, '$2y$12$B79M2aSGsQ/rHDVVT.4fkeG4E8pp/7r0AooZZvG7BTJJqlc7MGwTS', NULL, NULL, NULL, NULL, '2025-08-15 15:09:36', '2025-08-15 15:09:36'),
(15, 'CaGSWnsA', 'ifedesu705@gmail.com', NULL, '$2y$12$w9PYfaQKBwDgmhtGmFXJpeu8QxPbPNN1SzTQeHM7EZAAr.afi2JDW', NULL, NULL, NULL, NULL, '2025-08-15 23:27:04', '2025-08-15 23:27:04'),
(16, 'FHKnRUfCreZ', 'davisbridgette343937@yahoo.com', NULL, '$2y$12$Rwun12SUdTlfk5gwHORsFOX3q4rAlRO3GBixb0XvKlwYsc0.5AHKe', NULL, NULL, NULL, NULL, '2025-08-16 02:56:14', '2025-08-16 02:56:14'),
(17, 'ephpYuKtWfMqGf', 'ijopakaqovo27@gmail.com', NULL, '$2y$12$OTAlYqAyVDPVwvLIAvOukePDKtiQ8UrnOAy1b9GISI4Jbl4KAaAjO', NULL, NULL, NULL, NULL, '2025-08-16 09:32:07', '2025-08-16 09:32:07'),
(18, 'xswQGbDGQMwY', 'afomufivik35@gmail.com', NULL, '$2y$12$nAsF1EcEPhXTSXNQ/WgSRuSLFSvExnu4fCdbNW.fnnnVxq6.nPkDm', NULL, NULL, NULL, NULL, '2025-08-16 13:15:11', '2025-08-16 13:15:11'),
(19, 'WQnwWVvwBbapKhf', 'eketinuzejo79@gmail.com', NULL, '$2y$12$U0PrjU22zr1Ve8ViNfUiCeHhknfJJGc8iPAxJxPT5CDlesJ1xzzXO', NULL, NULL, NULL, NULL, '2025-08-17 04:09:19', '2025-08-17 04:09:19'),
(20, 'yyOCTrUE', 'akejuyow05@gmail.com', NULL, '$2y$12$.2lP3k/LIr9g6VNXhwh0nuONoPx4nMj2Yl7DgDpAfE/77xilSbHEK', NULL, NULL, NULL, NULL, '2025-08-17 07:50:51', '2025-08-17 07:50:51'),
(21, 'ShjPremrpaNBZP', 'dulefeyakut33@gmail.com', NULL, '$2y$12$Dx2Cxz4mEWCxYHUy32Rkvu8tJ7cuIQWNMdmIHGuv3bJZnPObMsdK2', NULL, NULL, NULL, NULL, '2025-08-17 09:57:22', '2025-08-17 09:57:22');

-- --------------------------------------------------------

--
-- Table structure for table `visas`
--

CREATE TABLE `visas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `duration` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `guests` varchar(255) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1,
  `sort` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `visas`
--

INSERT INTO `visas` (`id`, `title`, `slug`, `description`, `category_id`, `location`, `duration`, `start_date`, `end_date`, `price`, `discount`, `image`, `guests`, `status`, `sort`, `created_at`, `updated_at`) VALUES
(3, 'China Travel Visa', 'china travel visa', '<p dir=\"ltr\"><strong id=\"docs-internal-guid-b936fae5-7fff-f2e2-df1a-abc4025d9a1e\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXdReifCAYUA_JftCvD4wBcrOBEGbPT2YAj5QbreVkuhEicg3QALtmGBk33yp3XPaEpfKzbJYlNE4tnns7VmHVC-wfyxWP_TO27xxp6nlEJn5P8jPMfJFAatnHZbwb2Fin5juxSq?key=NjXgclCWGwJL3N50bN-x8A\" width=\"624\" height=\"468\"></strong></p>\r\n<p dir=\"ltr\">China Visa for Bangladeshi Citizens</p>\r\n<p dir=\"ltr\">Types of China Visas Commonly Issued in Bangladesh:</p>\r\n<p dir=\"ltr\">Visa Type Purpose</p>\r\n<p dir=\"ltr\">L Visa Tourist/Sightseeing</p>\r\n<p dir=\"ltr\">M Visa Business and Trade</p>\r\n<p dir=\"ltr\">X1/X2 Visa Student Visa (long-term/short-term)</p>\r\n<p dir=\"ltr\">F Visa Non-commercial visits, internships</p>\r\n<p dir=\"ltr\">S1/S2 Visa Family visit or accompanying student/work visa holders</p>\r\n<p dir=\"ltr\">Z Visa Work visa</p>\r\n<p dir=\"ltr\">Medical Visa Usually issued under F or L category depending on purpose and documents</p>\r\n<p dir=\"ltr\">Basic Requirements for China Visa:</p>\r\n<p dir=\"ltr\">Valid Bangladeshi passport (with at least 6 months validity)</p>\r\n<p dir=\"ltr\">Completed visa application form</p>\r\n<p dir=\"ltr\">Recent passport-size photos</p>\r\n<p dir=\"ltr\">Invitation letter (for business, medical, educational or family visits)</p>\r\n<p dir=\"ltr\">Travel itinerary (for tourist visa)</p>\r\n<p dir=\"ltr\">Proof of accommodation or hotel booking</p>\r\n<p dir=\"ltr\">Bank statements or financial proof</p>\r\n<p dir=\"ltr\">Medical documents (if applying for treatment)</p>\r\n<p dir=\"ltr\">Where to Apply?</p>\r\n<p dir=\"ltr\">Embassy of the People&rsquo;s Republic of China in Dhaka</p>\r\n<p dir=\"ltr\">Address: House 2, Road 3, Block I, Baridhara, Dhaka</p>\r\n<p dir=\"ltr\">[Check latest updates on visa policy from the embassy&rsquo;s website or through authorized visa centers.]</p>\r\n<p dir=\"ltr\">---</p>\r\n<p dir=\"ltr\">Top Places to Visit in China (For Bangladeshi Travelers)</p>\r\n<p dir=\"ltr\">1. For Education (Students &amp; Scholars)</p>\r\n<p dir=\"ltr\">Beijing: Home to top universities like Tsinghua University and Peking University.</p>\r\n<p dir=\"ltr\">Shanghai: Offers modern education with international standards.</p>\r\n<p dir=\"ltr\">Guangzhou &amp; Wuhan: Known for affordable and reputed medical and engineering programs.</p>\r\n<p dir=\"ltr\">2. For Medical Treatment</p>\r\n<p dir=\"ltr\">Shanghai International Medical Center</p>\r\n<p dir=\"ltr\">Beijing United Family Hospital</p>\r\n<p dir=\"ltr\">Guangzhou Nanfang Hospital</p>\r\n<p dir=\"ltr\">Shenzhen People\'s Hospital</p>\r\n<p dir=\"ltr\">China offers modern cancer treatment, fertility (IVF), orthopedic surgeries, and traditional Chinese medicine (TCM).</p>\r\n<p>3. For Business Visits</p>\r\n<p dir=\"ltr\">Guangzhou &ndash; China Import and Export Fair (Canton Fair)</p>\r\n<p dir=\"ltr\">Yiwu &ndash; Global hub for wholesale and small commodities</p>\r\n<p dir=\"ltr\">Shenzhen &ndash; Tech and innovation hub</p>\r\n<p dir=\"ltr\">Shanghai &ndash; Corporate headquarters and international trade zones</p>\r\n<p dir=\"ltr\">4. For Sightseeing &amp; Tourism</p>\r\n<p dir=\"ltr\">Destination Highlight</p>\r\n<p dir=\"ltr\">Beijing Great Wall of China, Forbidden City, Tiananmen Square</p>\r\n<p dir=\"ltr\">Shanghai The Bund, Oriental Pearl Tower, Disneyland</p>\r\n<p dir=\"ltr\">Xi&rsquo;an Terracotta Army, Ancient City Wall</p>\r\n<p dir=\"ltr\">Guilin &amp; Yangshuo Scenic mountains and river cruises</p>\r\n<p dir=\"ltr\">Hangzhou West Lake, tea gardens</p>\r\n<p dir=\"ltr\">Zhangjiajie Avatar mountains and glass bridges</p>\r\n<p dir=\"ltr\">Lhasa, Tibet Unique Tibetan culture and Potala Palace (permit required)</p>\r\n<p><strong><br></strong>---</p>\r\n<p>Final Tips</p>\r\n<p dir=\"ltr\">Apply for a visa at least 4&ndash;6 weeks in advance.</p>\r\n<p dir=\"ltr\">Medical and educational visas often need supporting documents from the Chinese host institution.</p>\r\n<p dir=\"ltr\">Tour packages are available from Dhaka via Kolkata, Guangzhou, or Kunming routes.</p>\r\n<p dir=\"ltr\"><strong id=\"docs-internal-guid-b936fae5-7fff-f2e2-df1a-abc4025d9a1e\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXdReifCAYUA_JftCvD4wBcrOBEGbPT2YAj5QbreVkuhEicg3QALtmGBk33yp3XPaEpfKzbJYlNE4tnns7VmHVC-wfyxWP_TO27xxp6nlEJn5P8jPMfJFAatnHZbwb2Fin5juxSq?key=NjXgclCWGwJL3N50bN-x8A\" width=\"624\" height=\"468\"></strong></p>', 1, 'China', '6 months', '2025-08-01', '2025-12-01', 0.00, 0.00, '1754316198.jpg', '5', 1, NULL, '2025-08-04 08:03:18', '2025-08-04 08:03:18'),
(4, 'Malaysia Travel Visa', 'malaysia travel visa', '<p dir=\"ltr\">&nbsp;Malaysia Visa for Bangladeshi Citizens:</p>\r\n<p dir=\"ltr\"><strong id=\"docs-internal-guid-f296ae7f-7fff-3609-238e-df1b263b0c2e\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXdJPkWG70_2ppOf-CE0_6M_Dc_b8E_3tWQRJHsvrkkILFNLw6Jx-nMwze6SA6pS2P69wkcqhYj5FHEFe8cHxHFiJ-yKSKJho-jfH07CZxp2BLMUKntqZ0b-IicXzO0Ec6T0SVI6AQ?key=NjXgclCWGwJL3N50bN-x8A\" width=\"624\" height=\"413\"></strong></p>\r\n<p><strong>&nbsp;</strong></p>\r\n<p dir=\"ltr\">Malaysia is one of the most travel-friendly countries for Bangladeshis, whether for tourism, education, medical treatment, or business. The visa process is relatively simple, and multiple categories are available.</p>\r\n<p dir=\"ltr\">Types of Malaysia Visas:</p>\r\n<p dir=\"ltr\">Visa Type Purpose</p>\r\n<p dir=\"ltr\">Tourist Visa Short-term visit for leisure or sightseeing</p>\r\n<p dir=\"ltr\">Student Visa (Student Pass) For studying in Malaysian universities and colleges</p>\r\n<p dir=\"ltr\">Medical Visa For patients seeking treatment in Malaysian hospitals</p>\r\n<p dir=\"ltr\">Business Visa For trade shows, corporate meetings, investments</p>\r\n<p dir=\"ltr\">Employment Visa For skilled and unskilled jobs under contract</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">Malaysia Visa Requirements (General):</p>\r\n<p dir=\"ltr\">Valid Bangladeshi passport (minimum 6 months validity)</p>\r\n<p dir=\"ltr\">Visa application form</p>\r\n<p dir=\"ltr\">Recent passport-size photo</p>\r\n<p dir=\"ltr\">Confirmed return air ticket</p>\r\n<p dir=\"ltr\">Hotel booking or invitation letter</p>\r\n<p dir=\"ltr\">Bank statement to show financial capability</p>\r\n<p dir=\"ltr\">Supporting documents (e.g., offer letter for students, medical letter for treatment)</p>\r\n<p dir=\"ltr\">Where to Apply:</p>\r\n<p dir=\"ltr\">Malaysia Visa Application Centre (MVAC) &ndash; Gulshan, Dhaka</p>\r\n<p dir=\"ltr\">Online application via eVISA or eNTRI platform (for eligible categories)</p>\r\n<p dir=\"ltr\">Processing time: Usually 5&ndash;7 working days</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">Top Places to Visit in Malaysia (Purpose-Wise)</p>\r\n<p dir=\"ltr\">1. For Education</p>\r\n<p dir=\"ltr\">Malaysia is a popular destination for Bangladeshi students, especially in IT, business, and medical-related fields.</p>\r\n<p dir=\"ltr\">Top Cities &amp; Universities:</p>\r\n<p dir=\"ltr\">Kuala Lumpur: University of Malaya, UCSI University, INTI International University</p>\r\n<p dir=\"ltr\">Selangor: Taylor&rsquo;s University, Sunway University</p>\r\n<p dir=\"ltr\">Cyberjaya: Multimedia University (MMU)</p>\r\n<p dir=\"ltr\">The cost of education is relatively lower compared to Western countries and many programs are English-taught.</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">2. For Medical Treatment</p>\r\n<p dir=\"ltr\">Malaysia offers world-class, affordable medical care and is a major hub for medical tourism.</p>\r\n<p dir=\"ltr\">Top Hospitals:</p>\r\n<p dir=\"ltr\">Prince Court Medical Centre (Kuala Lumpur)</p>\r\n<p dir=\"ltr\">Gleneagles Hospital (Penang &amp; KL)</p>\r\n<p dir=\"ltr\">KPJ Healthcare Hospitals (Nationwide)</p>\r\n<p dir=\"ltr\">Pantai Hospital (Kuala Lumpur &amp; others)</p>\r\n<p dir=\"ltr\">Common treatments include cardiology, orthopedics, cosmetic surgery, and fertility treatment. Some hospitals have Bangla-speaking staff and international patient desks.</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">3. For Business &amp; Trade</p>\r\n<p dir=\"ltr\">Malaysia is a growing destination for Bangladeshi entrepreneurs and companies.</p>\r\n<p dir=\"ltr\">Business Hotspots:</p>\r\n<p dir=\"ltr\">Kuala Lumpur &ndash; Corporate meetings, real estate, import-export</p>\r\n<p dir=\"ltr\">Penang &ndash; Electronics and manufacturing hub</p>\r\n<p dir=\"ltr\">Johor Bahru &ndash; Gateway to Singapore, industrial and trade activities</p>\r\n<p dir=\"ltr\">Many Bangladeshis attend trade expos, supplier meetings, or explore business investments, especially in garments, food, and electronics.</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">4. For Tourism &amp; Sightseeing</p>\r\n<p dir=\"ltr\">Malaysia is rich in natural beauty, modern cities, and cultural diversity.</p>\r\n<p dir=\"ltr\">Destination Attractions</p>\r\n<p dir=\"ltr\">Kuala Lumpur Petronas Towers, KL Tower, shopping malls, Batu Caves</p>\r\n<p dir=\"ltr\">Langkawi Beaches, Sky Bridge, Island hopping</p>\r\n<p dir=\"ltr\">Penang George Town heritage city, food tourism</p>\r\n<p dir=\"ltr\">Cameron Highlands Tea plantations, strawberry farms, cool climate</p>\r\n<p dir=\"ltr\">Genting Highlands Mountain resort, casinos, theme parks</p>\r\n<p dir=\"ltr\">Melaka (Malacca) Colonial history, river cruises, Jonker Street</p>\r\n<p dir=\"ltr\">Taman Negara One of the world&rsquo;s oldest rainforests</p>\r\n<p dir=\"ltr\">Best time to visit: November to March (cooler, drier season)</p>\r\n<p><strong><br></strong>---</p>\r\n<p dir=\"ltr\">Final Tips for Bangladeshi Travelers</p>\r\n<p dir=\"ltr\">Always check the latest visa rules from the official Malaysian immigration website or MVAC.</p>\r\n<p dir=\"ltr\">For students and patients, it&rsquo;s best to go through authorized agents or institutions.</p>\r\n<p dir=\"ltr\">Malaysia is Muslim-friendly, offers halal food, and many locals speak basic English.</p>\r\n<p dir=\"ltr\"><strong id=\"docs-internal-guid-e7676725-7fff-8ba2-366b-e817267b054f\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXeRSR9DXu47Bmm3-rnysal0JeAhAmof4mepz7sVydIa5f5zn796zKBqO8nqtNd0eQO_CI4jXmURDN_SfJ7LTcUpo8F6q5xaS916D2qu3862Wg39i4GJlloBS6vVv7UpCq3MxZ5Few?key=NjXgclCWGwJL3N50bN-x8A\" width=\"624\" height=\"361\"></strong></p>\r\n<p>&nbsp;</p>', 1, 'Malaysia', '6 months', '2025-08-01', '2025-08-04', 0.00, 0.00, '1754316600.jpg', '3', 1, NULL, '2025-08-04 08:10:00', '2025-08-04 08:10:00'),
(5, 'Singapore Travel Visa', 'sigapore travel visa', '<p><strong id=\"docs-internal-guid-970bbe1c-7fff-bad3-657c-d29bbe0a787d\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXes0mC4KMU0nwm8M8XRd6u6kmoNRIHbX0gDyWYWdAi-P5vJ3UZa-wANVCn8Eq1EENK76WfM0_JhNoA8xdK83MmHkxguyS78eN84bZZiOdoH0a_amSSn6bNuFvmGn_NawcF5sQ6qpQ?key=NjXgclCWGwJL3N50bN-x8A\" width=\"624\" height=\"391\"></strong></p>\r\n<p dir=\"ltr\">Singapore Visa for Bangladeshi Citizens</p>\r\n<p dir=\"ltr\">Singapore is a top destination for education, business, high-quality medical care, and world-class tourism. However, Bangladeshi passport holders must obtain a visa prior to entry.</p>\r\n<p dir=\"ltr\">Common Types of Singapore Visas:</p>\r\n<p dir=\"ltr\">Visa Type Purpose</p>\r\n<p dir=\"ltr\">Tourist Visa (Visit Pass) Sightseeing, leisure travel, family visits</p>\r\n<p dir=\"ltr\">Student Pass Higher education or long-term study</p>\r\n<p dir=\"ltr\">Medical Visa Short-term medical treatment (under Visit Pass)</p>\r\n<p dir=\"ltr\">Business Visa Trade, meetings, conferences (also under Visit Pass)</p>\r\n<p dir=\"ltr\">Work Permit / Employment Pass Jobs in technical, skilled or managerial sectors</p>\r\n<p dir=\"ltr\">Visa Requirements (Tourist/Business):</p>\r\n<p dir=\"ltr\">Valid Bangladeshi passport (with at least 6 months validity)</p>\r\n<p dir=\"ltr\">Completed Form 14A and photograph</p>\r\n<p dir=\"ltr\">Cover letter and invitation letter (if applicable)</p>\r\n<p dir=\"ltr\">Hotel booking or accommodation details</p>\r\n<p dir=\"ltr\">Return air ticket</p>\r\n<p dir=\"ltr\">Bank statements or proof of financial support</p>\r\n<p dir=\"ltr\">Visa fee (non-refundable)</p>\r\n<p dir=\"ltr\">All visas must be applied through a Singapore-authorized visa agent in Bangladesh or via a local sponsor in Singapore (for certain cases).</p>\r\n<p><strong><br></strong>Where to Apply:</p>\r\n<p dir=\"ltr\">Through Singapore Visa Application Centers (VFS Global) or authorized travel agents in Dhaka and Chittagong</p>\r\n<p dir=\"ltr\">Processing time: Typically 3&ndash;7 working days</p>\r\n<p><strong><br></strong>Top Places to Visit in Singapore (By Travel Purpose)</p>\r\n<p dir=\"ltr\">&nbsp;1. For Education</p>\r\n<p dir=\"ltr\">Singapore is home to some of Asia&rsquo;s top-ranked universities and offers high-quality education in English.</p>\r\n<p dir=\"ltr\">Top Institutions:</p>\r\n<p dir=\"ltr\">National University of Singapore (NUS) &ndash; Top-ranked globally</p>\r\n<p dir=\"ltr\">Nanyang Technological University (NTU)</p>\r\n<p dir=\"ltr\">Singapore Management University (SMU)</p>\r\n<p dir=\"ltr\">James Cook University (JCU), Kaplan, PSB Academy &ndash; Private institutions with global affiliations</p>\r\n<p dir=\"ltr\">Popular programs include engineering, business, IT, and hospitality. Scholarships are available for international students.</p>\r\n<p><strong><br><br></strong>2. For Medical Treatment</p>\r\n<p><strong>&nbsp;</strong></p>\r\n<p dir=\"ltr\">Singapore is one of Asia&rsquo;s leading medical tourism destinations, known for cutting-edge treatment and world-class hospitals.</p>\r\n<p dir=\"ltr\">Top Hospitals:</p>\r\n<p dir=\"ltr\">Mount Elizabeth Hospital (Orchard &amp; Novena)</p>\r\n<p dir=\"ltr\">Raffles Medical Centre</p>\r\n<p dir=\"ltr\">Gleneagles Hospital</p>\r\n<p dir=\"ltr\">National University Hospital (NUH)</p>\r\n<p dir=\"ltr\">Specialties include cancer treatment, organ transplants, heart surgery, fertility (IVF), orthopedics, and robotic surgery.</p>\r\n<p><strong><br></strong>3. For Business Visits</p>\r\n<p dir=\"ltr\">Singapore is Asia&rsquo;s top business hub and a gateway for finance, technology, trade, and logistics.</p>\r\n<p dir=\"ltr\">Popular Business Zones:</p>\r\n<p dir=\"ltr\">Raffles Place &amp; Marina Bay &ndash; Financial district</p>\r\n<p dir=\"ltr\">Changi Business Park &ndash; IT and logistics companies</p>\r\n<p dir=\"ltr\">Suntec Convention Centre &amp; Expo &ndash; Conferences, exhibitions</p>\r\n<p dir=\"ltr\">Jurong Innovation District &ndash; Advanced manufacturing and startups</p>\r\n<p dir=\"ltr\">Many Bangladeshis attend trade shows, investment expos, or have meetings with global clients and partners.</p>\r\n<p>4. For Sightseeing &amp; Tourism</p>\r\n<p dir=\"ltr\">Singapore is a compact but exciting destination full of modern architecture, greenery, and cultural attractions.</p>\r\n<p dir=\"ltr\">Attraction Highlights</p>\r\n<p dir=\"ltr\">Marina Bay Sands Iconic hotel, infinity pool, observation deck</p>\r\n<p dir=\"ltr\">Gardens by the Bay Supertree Grove, Flower Dome, Cloud Forest</p>\r\n<p dir=\"ltr\">Sentosa Island Beaches, Universal Studios, S.E.A Aquarium, Adventure Cove</p>\r\n<p dir=\"ltr\">Orchard Road Shopping malls and dining</p>\r\n<p dir=\"ltr\">Singapore Flyer Giant observation wheel offering views of the city skyline</p>\r\n<p dir=\"ltr\">Little India &amp; Chinatown Heritage, temples, local food</p>\r\n<p dir=\"ltr\">Singapore Zoo &amp; Night Safari World-class wildlife experiences</p>\r\n<p dir=\"ltr\">Best time to visit: February to April (dry season), though Singapore is great year-round.</p>\r\n<p><strong><br></strong>Final Travel Tips for Bangladeshi Citizens:</p>\r\n<p><strong>&nbsp;</strong></p>\r\n<p dir=\"ltr\">Always apply for a visa through approved channels well in advance.</p>\r\n<p dir=\"ltr\">For students and patients, ensure official letters from institutions or hospitals.</p>\r\n<p dir=\"ltr\">Singapore is very clean, safe, and efficient &mdash; follow rules strictly (e.g., no littering, no spitting).</p>\r\n<p><strong>&nbsp;</strong></p>\r\n<p dir=\"ltr\">English is widely spoken, making travel and communication easy.</p>\r\n<p><strong><br><strong id=\"docs-internal-guid-c5540b46-7fff-6da9-f7f8-e2c29eb526eb\"><img src=\"https://lh7-rt.googleusercontent.com/docsz/AD_4nXd1e4ghVlkuCIfK3eHn0ndNwWwKDZlyYEB3vtsR2Orbf4mWuvsp9mrAMFrC8kBJKxHVw9E6asDNcoJm8vBg4SZWHO0LaxH7J0t4ZonPnCEGmYbGaeDbFL3VxkfwOXOQQLJlwhzZiQ?key=NjXgclCWGwJL3N50bN-x8A\" width=\"624\" height=\"351\"></strong><br></strong></p>\r\n<p>&nbsp;</p>', 1, 'Singapore', '6 months', '2025-08-07', '2025-12-26', 0.00, 0.00, '1754395029.jpg', '3', 1, NULL, '2025-08-05 05:57:09', '2025-08-05 05:57:09');

-- --------------------------------------------------------

--
-- Table structure for table `visa_categories`
--

CREATE TABLE `visa_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `visa_categories`
--

INSERT INTO `visa_categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Travel Visa', '2025-07-02 04:37:21', '2025-07-28 05:37:27'),
(2, 'Job Visa', '2025-07-02 04:37:36', '2025-07-28 05:37:36'),
(3, 'Immigration Visa', '2025-07-28 05:38:31', '2025-07-28 05:38:45');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `cart_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `price` double(8,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `amount` double(8,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `abouts`
--
ALTER TABLE `abouts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bookings_user_id_foreign` (`user_id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_slug_unique` (`slug`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_product_id_foreign` (`product_id`),
  ADD KEY `carts_user_id_foreign` (`user_id`),
  ADD KEY `carts_order_id_foreign` (`order_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`),
  ADD KEY `categories_parent_id_foreign` (`parent_id`),
  ADD KEY `categories_added_by_foreign` (`added_by`);

--
-- Indexes for table `consultancy_medicines`
--
ALTER TABLE `consultancy_medicines`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `consultancy_medicines_slug_unique` (`slug`),
  ADD KEY `consultancy_medicines_category_id_foreign` (`category_id`);

--
-- Indexes for table `consultancy_medicine_categories`
--
ALTER TABLE `consultancy_medicine_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `consultancy_medicine_categories_name_unique` (`name`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coupons_code_unique` (`code`);

--
-- Indexes for table `designations`
--
ALTER TABLE `designations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `managements`
--
ALTER TABLE `managements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_order_number_unique` (`order_number`),
  ADD KEY `orders_user_id_foreign` (`user_id`),
  ADD KEY `orders_shipping_id_foreign` (`shipping_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `posts_slug_unique` (`slug`),
  ADD KEY `posts_post_cat_id_foreign` (`post_cat_id`),
  ADD KEY `posts_post_tag_id_foreign` (`post_tag_id`),
  ADD KEY `posts_added_by_foreign` (`added_by`);

--
-- Indexes for table `post_categories`
--
ALTER TABLE `post_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `post_categories_slug_unique` (`slug`);

--
-- Indexes for table `post_comments`
--
ALTER TABLE `post_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post_comments_user_id_foreign` (`user_id`),
  ADD KEY `post_comments_post_id_foreign` (`post_id`);

--
-- Indexes for table `post_tags`
--
ALTER TABLE `post_tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `post_tags_slug_unique` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_brand_id_foreign` (`brand_id`),
  ADD KEY `products_cat_id_foreign` (`cat_id`),
  ADD KEY `products_child_cat_id_foreign` (`child_cat_id`);

--
-- Indexes for table `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_reviews_user_id_foreign` (`user_id`),
  ADD KEY `product_reviews_product_id_foreign` (`product_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`setting_name`);

--
-- Indexes for table `shippings`
--
ALTER TABLE `shippings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `study_abroads`
--
ALTER TABLE `study_abroads`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `study_abroads_slug_unique` (`slug`),
  ADD KEY `study_abroads_category_id_foreign` (`category_id`);

--
-- Indexes for table `study_abroad_categories`
--
ALTER TABLE `study_abroad_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `study_abroad_categories_name_unique` (`name`);

--
-- Indexes for table `team_members`
--
ALTER TABLE `team_members`
  ADD PRIMARY KEY (`id`),
  ADD KEY `team_members_management_id_foreign` (`management_id`),
  ADD KEY `team_members_designation_id_foreign` (`designation_id`);

--
-- Indexes for table `tours`
--
ALTER TABLE `tours`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tours_slug_unique` (`slug`),
  ADD KEY `tours_category_id_foreign` (`category_id`);

--
-- Indexes for table `tour_categories`
--
ALTER TABLE `tour_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tour_categories_name_unique` (`name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `visas`
--
ALTER TABLE `visas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `visas_slug_unique` (`slug`),
  ADD KEY `visas_category_id_foreign` (`category_id`);

--
-- Indexes for table `visa_categories`
--
ALTER TABLE `visa_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `visa_categories_name_unique` (`name`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wishlists_product_id_foreign` (`product_id`),
  ADD KEY `wishlists_user_id_foreign` (`user_id`),
  ADD KEY `wishlists_cart_id_foreign` (`cart_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `abouts`
--
ALTER TABLE `abouts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `consultancy_medicines`
--
ALTER TABLE `consultancy_medicines`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `consultancy_medicine_categories`
--
ALTER TABLE `consultancy_medicine_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `designations`
--
ALTER TABLE `designations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `managements`
--
ALTER TABLE `managements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=90;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `post_categories`
--
ALTER TABLE `post_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `post_comments`
--
ALTER TABLE `post_comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `post_tags`
--
ALTER TABLE `post_tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `product_reviews`
--
ALTER TABLE `product_reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `shippings`
--
ALTER TABLE `shippings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `study_abroads`
--
ALTER TABLE `study_abroads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `study_abroad_categories`
--
ALTER TABLE `study_abroad_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `team_members`
--
ALTER TABLE `team_members`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tours`
--
ALTER TABLE `tours`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `tour_categories`
--
ALTER TABLE `tour_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `visas`
--
ALTER TABLE `visas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `visa_categories`
--
ALTER TABLE `visa_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `carts_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `consultancy_medicines`
--
ALTER TABLE `consultancy_medicines`
  ADD CONSTRAINT `consultancy_medicines_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `consultancy_medicine_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_shipping_id_foreign` FOREIGN KEY (`shipping_id`) REFERENCES `shippings` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_added_by_foreign` FOREIGN KEY (`added_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `posts_post_cat_id_foreign` FOREIGN KEY (`post_cat_id`) REFERENCES `post_categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `posts_post_tag_id_foreign` FOREIGN KEY (`post_tag_id`) REFERENCES `post_tags` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `post_comments`
--
ALTER TABLE `post_comments`
  ADD CONSTRAINT `post_comments_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `post_comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_cat_id_foreign` FOREIGN KEY (`cat_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_child_cat_id_foreign` FOREIGN KEY (`child_cat_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD CONSTRAINT `product_reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `product_reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `study_abroads`
--
ALTER TABLE `study_abroads`
  ADD CONSTRAINT `study_abroads_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `study_abroad_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `team_members`
--
ALTER TABLE `team_members`
  ADD CONSTRAINT `team_members_designation_id_foreign` FOREIGN KEY (`designation_id`) REFERENCES `designations` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `team_members_management_id_foreign` FOREIGN KEY (`management_id`) REFERENCES `managements` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tours`
--
ALTER TABLE `tours`
  ADD CONSTRAINT `tours_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `tour_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `visas`
--
ALTER TABLE `visas`
  ADD CONSTRAINT `visas_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `visa_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `wishlists_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
