Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03DA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 05:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iKhSVBZY;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lQIkNERy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4g/vzOSkgsv70GkrTbwrni5PSFEgZfzzUxdJ5RSPSjo=; b=iKhSVBZYNQBC3tbG2nxV7ZdCVF
	leVAJ0rj+GB27xj6S/ApvnwMWvLQloo4ASZ9RWmIfoLLhFH9I17xaIiYHnBzLNfid1oT+HWsaqvD3
	UWqEf25EGe+ETRGGTblxK19YuKrKcNPBPBTXse/rLpfwwyjRxAhpgDochF93hk6s+6wI2IEfFG3tu
	syq/Xu7I9KFmpQEGpB1PXZon7kDDpNl3nm1VsBc6f1T4UsARhQWDrpCsMUVipfAt/j/KLTVGXuc1e
	YIMrVlqz/tsrnV6TkaGoreUBD2oupeHKPligrjrWtJla0N7E4yNupcGKRvtfUf6TomMWyn9QhP8Cf
	Q1HEkYxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRbK-00000004fmA-00hB;
	Mon, 07 Dec 2026 05:49:26 +0000
Received: from mgamail.intel.com ([198.175.65.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaRbI-00000004flq-0lD5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 05:49:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796622565; x=1828158565;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=4g/vzOSkgsv70GkrTbwrni5PSFEgZfzzUxdJ5RSPSjo=;
  b=lQIkNERyfivnA+wGnnVzoMEXbpjB3SI5Gpwt8CW7AG5tWjfZLdyHryDo
   0EA63CZ6k1PwyENjGOMHTILDJxc2OSluql8CYG8UAb8/wEBb2vPlN8k4c
   b7COUTPtVmb1w5skA0l3uXokBW9BWovhnyMfiWR6gzikn7GDGVIod4tHb
   sZwFDKGO9IYKO1lrXoROy+88v82/JhVNLG3OGLIAKZLVALuwzAPCLc5fg
   JYUjPR9SI0tnwlpgT3DIJeR/oBmUKvtfD4PndEKkK8+RTdSuuVjEEbYih
   0uY6i0YQhSDS+QLhCgLqmxT1EjcLZPNavg9j7jBcDDi3iwSkZo7/mh4SZ
   A==;
X-CSE-ConnectionGUID: AlsN55V3QD6pjZlmoTFGfw==
X-CSE-MsgGUID: 785BHX5PQK6UCsIdbeEOqA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5445073"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5445073"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 21:49:24 -0800
X-CSE-ConnectionGUID: YHmCOq2HSfqkWDCvKRT7dA==
X-CSE-MsgGUID: BqweBzszQQ61LRx6mM4ukw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16242277"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 21:49:22 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 21:49:22 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 21:49:22 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.48) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 21:49:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QAS7GVN131h2aTZ8WrLBRWjtvhu4LU1Tj+87rYHNDb6TNlcT1YjLu9p3r/wo2VNrtwp4fMG85s3dtPCExaiNHBoDEnR3odrPLDNwMS+QQ7dYTSJ2tg84LOUbnzgxUP784Yt71LTuYisUSb0EnE/Unv+BOE95pBArhXWYd0eklbQYT+T8ECm94YQc7ojUT7M0J+dMX857fnqV8/7iSmpxqa1rQ6ww0+RT8kIxQ4jGcASx2whwe9zjfIYE24mvhfTFkRq+OWnwn/Ae7PUTgrgtHanuudm7nCUMeJaXxAaKajZ1omdqvCcPaFwyg6OE+7NZwa6cqz1bqATPxv/0mLq37A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4g/vzOSkgsv70GkrTbwrni5PSFEgZfzzUxdJ5RSPSjo=;
 b=ieXT6U82XnTieJAW+SLlcA8o6dB+UKZevitFjW34oUo5bqa54Qftka/HU8Ty1bJqpmGGq6eLm68UvFKcmhCkk1q0PD/mlWe37B+A5VD4fIG3DecElJEv+8DS4iOMb5ovAgYLHnqQ+aLep4+WbvyWf2UqufFKzlKJZf+Ay0fzPNSLCgGfb8/vdI3ecmsgIzgcno/F9CEFYqB6pMlW7mf+Ca+v5UNqUORqoCuQbU8TAehsYPHpF+mGsDGfo4v+gJAiAdAY2+HJpQBVnbUWL9O1mNCcAAICysVft+d43w1ZzSxKFFZ3BHCgMhKGkTCVqypCxXqykwrnmxig8YryjO7tAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SJ5PPF5DFCDEDFC.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::82e) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 05:49:14 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 05:49:14 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Jacob Pan <jacob.pan@linux.microsoft.com>
CC: Jason Gunthorpe <jgg@ziepe.ca>, "Aneesh Kumar K.V (Arm)"
	<aneesh.kumar@kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, Alex Williamson <alex@shazbot.org>, "Alexey
 Kardashevskiy" <aik@amd.com>, Bjorn Helgaas <bhelgaas@google.com>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Joerg Roedel <joro@8bytes.org>, "Jonathan
 Cameron" <jic23@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, "Krishna
 Reddy" <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>, Nicolin Chen
	<nicolinc@nvidia.com>, Robin Murphy <robin.murphy@arm.com>, Samuel Ortiz
	<sameo@rivosinc.com>, Shameer Kolothum
	<shameerali.kolothum.thodi@huawei.com>, Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>, Suzuki K Poulose
	<suzuki.poulose@arm.com>, Thierry Reding <thierry.reding@kernel.org>, "Vasant
 Hegde" <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>, Xu Yilun
	<yilun.xu@linux.intel.com>, Ashish Kalra <ashish.kalra@amd.com>, Herbert Xu
	<herbert@gondor.apana.org.au>, Jonathan Cameron
	<jonathan.cameron@huawei.com>, Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "linux-tegra@vger.kernel.org"
	<linux-tegra@vger.kernel.org>, "patches@lists.linux.dev"
	<patches@lists.linux.dev>
Subject: RE: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU backing
 with a tag
Thread-Topic: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Thread-Index: AQHdfLUlCtOGZZzz9EaVDDeUKDc1pbdK4cdAgACh7gCAALYRMIABbAiAgAN909A=
Date: Mon, 7 Dec 2026 05:49:14 +0000
Message-ID: <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
	<20261125081121.379481-15-aneesh.kumar@kernel.org>
	<CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
	<20261203155422.GE1074888@ziepe.ca>
	<CO1PR11MB4835B828576D75D3BB1E62CA8C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204162855.00002cfc@linux.microsoft.com>
In-Reply-To: <20261204162855.00002cfc@linux.microsoft.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SJ5PPF5DFCDEDFC:EE_
x-ms-office365-filtering-correlation-id: a8a0efc4-9e9b-4aec-aa3f-08df5425d322
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: tKDmxLGdWTuVC8PvcIC+F/Ww59VN8+d5eM3iNHZa9gescGafvThB0tVgWeAreIrBL+TaE+Yw3fTEmq0x3kqJcY5OiAJJffOBdaHcfBxs5Wqnt0h0LhEM3yZ6ZLqSXtGJZZospGZh6aYj64DJUEtr2g6yNWdNYEjQiMEJDaFr69SCy1FrhQyEoer6km6hMhwia5wD+6Oc4/cgYNgVli1Jsjv1s+aumLND73TSwrNS194GT4ENYXWhEcUxi8r5y4l/24Qz6zcNGb1+A9sfLeXlNEn4t4lRK14t0BAaxcrLdFir4VM59yuWacz+nYyzAvpGpYPfREg/rKu8tKRqctE7Jsh7/a4MRdDlkhkt7UFix8ZuVkVRFr2gboxgm0zOetHkdhD+FuMQH4QsMqE9jVOpkUV09sgCH7myDl6OtufsznFCM1kmpimt7kfGhv8Or6yYis6rn+/ydI4nuLtxIhQra8mpooEA7e9Ke1KOEwBdDDERFd+qzMTDEVR0BYC7yZJjW8U73IvL0A2wd99gKeA+YaGdOJ/y47MsnM6OtU3+PnoJPrUMTGGKnyU+1u0FUr+BJ3n4SjcCJkcavUKcgUvvzAC3W9ywOKQBjEaGIKwaumoeSgIA38MiyJORqoSkLyKKEemt0zeQCYKORnqY5xU5PkCTm/zG9qii/c0nwjVhnxI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?mGBU1owRTTl3+W4yHGvMlITkCL7d9eLm8H0sCTpojs9CChwBfWukaU5Yjfgr?=
 =?us-ascii?Q?gTCftqSRC9Ydi8ri8y2a+5qc53fjxSotwmpSHiBMQ+attjf1EdfKD95lXjUF?=
 =?us-ascii?Q?eSUtBXSH0SXXvPKGe/otPIvwIg6sXZs/xpK/cNViO96e/aT0wpoocEquppU5?=
 =?us-ascii?Q?g9pyNOdXs15cRQOpTw3zsTguzl/M4hC1w6HmoY3Rmso0/idRDNOn3+pPOVjD?=
 =?us-ascii?Q?+K24dn+UATJHiKFgLgOEnEGyGCq0El3tWTtM3LpRWlMFkyEdmwEKAA+DO9U7?=
 =?us-ascii?Q?K/YWgVtgU5bkXU3BN7m195zNtOeCgpGZ+YinHou2n+fj5Xe2Cfa4Pkv/xLTQ?=
 =?us-ascii?Q?PaRbuLrnbZ6KOFyGB2wZud3CeCIDksNwZ/8byKCSJ5So+o8o2UAO/8g6h0xW?=
 =?us-ascii?Q?s822mLZWkwcIax7+5EQXUyyxtxMAYCbC+qu+z+9rdPoBsHkoZ4HeRJrUrz3G?=
 =?us-ascii?Q?FqufliPktkTbjjCKKjKwLfPwdXESeRy/vnQArIpVxufQ165LRnBPO0XPQx05?=
 =?us-ascii?Q?3w8vVoauE1MjUSU/E/G7Vocmou9ScjfINDxVAGNf95B5r/UeMqC3sTabJ0Rd?=
 =?us-ascii?Q?hjLTtk7lTNLHAJSVpkTj+YXADvvM/yll16jHFBfqejC1RssOKrZ8jFXkkW4Z?=
 =?us-ascii?Q?U0nLJNowXQyaA+Cr279njkuImyPLiKZBl+N0gvEvr8hPSB7V3K8M3pkv5IGx?=
 =?us-ascii?Q?kLDxaAcSyHpV8WMivhHTCIghw9y8xyYphQzro7QVJnq0DQy7BVQTerMmK89p?=
 =?us-ascii?Q?wCzUAly5TUm0SMkWZ/aZYQaiVO5LYgThMUr9soiI3cqcC+cy9+pg0lkRGr8J?=
 =?us-ascii?Q?CUt2COMfQ27+uBWEzB85ZvgCkKsaUhr5Jf3Dhc3BlKE9zqzasaJ6G3VPYAty?=
 =?us-ascii?Q?toLUsMirdtA4CXcSTZVdoNfozvYhUZjO9MMqA1SmrQrS6Sc81p8rwkWEODuE?=
 =?us-ascii?Q?Iq/IT8s2zqpjOjd7IXqfZEY1PilW+eRi/AmAI6EfSN8Gj7qu7ILp9zNOunQ0?=
 =?us-ascii?Q?2H41hbjmXnBKBJAgPaYnb7TXSsL4UxksF9WKHRsSyZU0es8mJJLJI+uxEaqX?=
 =?us-ascii?Q?YS736CqkgqM7FozgfX/8zr7j+xMDMy0elUkW0J93SaCzjBHb9TCZQXyydXq7?=
 =?us-ascii?Q?R2pgzyH/URo+cp4izhNB8H1wLVOr1Qe3d6yTIDM9j4q9SWSBvp6FlRBehYOm?=
 =?us-ascii?Q?I/foIcLYjkBslogOVQL+6FCdAgqrdmshioIfPQeHjJBQ6XkX5VDJFJYrsaTq?=
 =?us-ascii?Q?nAqnd38SrJJA0VnpnV4PJQJSA87jaM7P592I5ty7ov7aC5U66uTeHPHp9V8M?=
 =?us-ascii?Q?P4TbDpYAmIRpsaCBzzxujuqJoWakHOPrnWdgvrUPoyVX9xbtuNPA0Bw4k/AL?=
 =?us-ascii?Q?ZivaY6huFF2+53g06C8cTt2GFk1veNwE3tHS6JJQEiX20sFIXXA1+Gh/jb/z?=
 =?us-ascii?Q?ogV/lHkaC02+m8FVkxMBM0cNwgGzyxet+9fdnxVv0wDXfaZ7qf0dG/7Mcq4Y?=
 =?us-ascii?Q?hKRU5B9QTTnJb/S8rN+sHDFjXOSDJyir2oMtyRJMSd6ZTbR+V1pKlOXBkRQO?=
 =?us-ascii?Q?a4QoWfhOaFoJb4qKr9pG9Es+BF0j8mlubQiRKRrCQTwuYU3rEIAi1u/IJR7D?=
 =?us-ascii?Q?eAJc7EY3O8ys5E+pvQmx212cL3NOSv5P1/ldduvQYqB2x+47VGNpYCHkG7oA?=
 =?us-ascii?Q?+Sf2gXmvph69WefxXyMbUouG06uTDyNdNr6b8uj5XuJr06da?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: UBbcP1mjFMTO9OSgcNJRWGifMvYTop7v+kFYzX1LRIWro/JAZ2xgKKXFL7E7V2fyCh3iIHxD+q33d/cbOWET5jPzKjrfSwuS3KAInifF4lw6FxQLlTNm6uEb9iHxGVFT0AU7LIpahFB+qjqS6Zo7SGEYFLRdg3c7Osm9FSn/AK6kvQLEXS9hFq9wujjNvbj0E6sPiyQaD6XUk2G2Y1Y4zilkayNjzCOzU7tmFF3RrpnsJlIcYsXcXVDeS8Bc9ks1adMqH7aLYGjhzRg35LYvskekvfiRhayDVdyffaPP804BahcE97srFbZwHmZIeG1db6V144/t28psOAq2vEk3tQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a8a0efc4-9e9b-4aec-aa3f-08df5425d322
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 05:49:14.2398
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RxrPBd3LlP1gOH37Nsw+xFFPNz5nh1n+oquKIy/y0sXBplMO7Fm1KngzXky1YtYQoNqxBJ+ylTgnJjeOQa88iQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF5DFCDEDFC
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_214924_289783_8FA6E65C 
X-CRM114-Status: GOOD (  39.29  )
X-Spam-Score: -5.2 (-----)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Jacob Pan <jacob.pan@linux.microsoft.com>
> Sent: Saturday, December 5, 2026 8:29 AM
>=20
> Hi Kevin,
>=20
> On Fri, 4 Dec 2026 02:49:22 +0000
> "Tian, Kevin" <kevin.tian@intel.com> wrote:
>=20
> > > From: Jason Gunthorpe <jgg@ziepe.ca>
> > > Sent: Thursday, December 3, 2026 11:54 PM
> > >
> > > On Thu, Dec 03, 2026 at 06:42:51AM +0000, Tian, Kevin wrote:
> > >
> > > > this patch and next intend to put that constraint only on the
> > > > legacy usage, probably based on the observation that there is
> > > > only one tsm in a platform so one tsm viommu can support all
> > > > kinds of devices behind different
> > > physical
> > > > IOMMUs.
> > >
> > > That won't be true for ARM or AMD. Any viommu that has a direct
> > > bypass command queue to the guest must have viommu 1:1 with
> piommu.
> > >
> > > For these tsm cases the viommu driver should be selecting if it is
> > > compatible
> > >
> > > And maybe that is the proper generalization, make all the drivers
> > > work that way and the physical drivers simple always require 1:1
> >
> > yes, that way we keep the current semantics. No need of various
> > backing tags as done here.
> >
> > >
> > > > We have two options here. One is to inherit the current uapi
> > > > definition for tsm then abandon this patch. otherwise to not
> > > > break the existing uapi we'd better introduce a new viommu_alloc
> > > > flag to explicitly mark the viommu as CC type which then can be
> > > > defined with a different semantics from legacy.
> > >
> > > Not sure I see the uAPI issue? The VMM basically needs to know the
> > > rules for the viommu it selected when it selects it. If it is a 1:1
> > > with physical or not is baked into the selection, I Think, or should
> > > be returned by one of the driver's GET_INFOs ?
> > >
> >
> > the 1:1 restriction is written in current uAPI description, while
> > this patch seems to violate it for tsm viommu in iommufd core.
> >
> > I'd opt for inheriting the 1:1 restriction for all tsm viommus. It's
> > simpler.
>=20
> I think mshv/pkvm use case of viommu may present a subtle exception
> here.
>=20
> In case of attaching device to a VM with hypervisor owned S2, it is mshv
> or pkvm that owns the pIOMMU, so host IOMMUFD has no visibility into the
> mapping of 1:1 mapping. As we discussed earlier [1], we could fish the
> viommu ops from partition vm file. viommu is per VM[2]. So in this case,
> the iommu_dev is synthetic, does not represent a physical slice of the
> hw iommu.
>=20
> I think this restriction "device->iommu_dev =3D=3D viommu->iommu_dev" sti=
ll
> works for mshv but just wanted to see if there are things I missed.

yeah mshv could still fake a per-vm iommu_dev to ease it. I guess having
a valid iommu_dev pointer may be helpful in other cases, but no concrete
example now...

>=20
> [1] https://lore.kernel.org/all/20261109184901.GQ663069@ziepe.ca/
> [2]
> https://lore.kernel.org/all/20260925190742.1575380-3-
> jacob.pan@linux.microsoft.com/


