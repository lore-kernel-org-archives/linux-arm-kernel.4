Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96324606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a40qtbCH;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V0shIt0r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PpvbSOFJkuNSK2YnEHkVqB+/vRnK/ZL/RVSnWJI+znw=; b=a40qtbCHfrt/yW9UjBr/J1YOTC
	VwE0lxsqj/953HNVr3e1vYX99dCxAO4o/WtMPk61F33Ki7fyPjfmw/NDgl/E4spN9ozGhD1ytiwv1
	ZBcxGm5ESpDnGyDniO9JR4jaESd37CCCqN0XrWWetGlQncpyJYHaKiVTozhXYraNJO9YS7IdvrJiK
	kvDxCUlnpcspfjYjx3Gh2ER4HTA59ssAmDxjNJCoIrXItKRw4+U8ZNa0KonMQVNGUsqu4CQFeyZzD
	gpXQ63q7NCU22qYMs5esjqlViDtBGxY6i7z/EkbyTjLFF1zw7emPba3VoMjXKUUYtoXhoVGFEK78W
	uRr7kLPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ28e-0000000Dq9m-37Tb;
	Thu, 03 Dec 2026 08:26:01 +0000
Received: from mgamail.intel.com ([192.198.163.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ28b-0000000Dq97-0NQQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:25:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796286357; x=1827822357;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=PpvbSOFJkuNSK2YnEHkVqB+/vRnK/ZL/RVSnWJI+znw=;
  b=V0shIt0rKyV1PzF0+15AADSZdGNOMMXKx2FQF1EmbMhoahjHw9s867x2
   eJHZnSl1nxXq8VW7sWhtF629qbaPyCcYNSwsJgHZmmU1rvrPxS38kp7eM
   LInC3DsSHMxcutpSN6Rljp1g6SOfHqnIeWfVUn+CHX/6y/gXTBO167INH
   J1e9O2rmHhNyM9nI2swZH9m2wwyeVzHBEMY+8KKJA/tsbABO6dqvFLv1d
   OFWZEw2ZXjnLXY0UZMr63BYGW/dQqlVlpLkvlqeu9MsRqFcSP8n+qiOcw
   K6zBhJbnRHfaa6l5AoF4HYUi/GBZcbiE4EoQLsTohPkVoYQ+MeRou5rkT
   w==;
X-CSE-ConnectionGUID: VOIv0mBFSSOtyUQkcdKfeg==
X-CSE-MsgGUID: WwX7TMvATJa+HIF1toreRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5096570"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5096570"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:25:56 -0800
X-CSE-ConnectionGUID: lV/Bhlg8TU+9J+Rmpj580g==
X-CSE-MsgGUID: fHogG4j7Sm+m4DcQkv1Q4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13953206"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:25:56 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:25:54 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 00:25:54 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.50) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:25:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y/Y36+tZuaNdEaYNfJaRqJ0MMvXRaYkBi4aoRdoNCe6zPfazSiYXt8utqJzKYgCkDAvww/do+RudlLmoAzviRuLAVURa6GeLirQ9zs9q9vIwtzVcZYw5X41GAmY3gJ8WYVqpdyXt5/DIzb3pNVU8Q2xhJ4bmRgzZ5R3cIUJyX2Y7wesVUAqzTbvR8rETPFRf25a5Tlmk4OJ2DiREEcc1xMgAKdJaLAWw8Ud9Eh7dujPeoQbm/h2dO3CXYoQ+MnrcVjoOv9lkCd95IYN7njjoj+GxEb2zjaj6tHAUJ68+h6kdrgGpN28pGXBMSjH9Ew/MeFBQI71Uba6/fC2t8aawPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PpvbSOFJkuNSK2YnEHkVqB+/vRnK/ZL/RVSnWJI+znw=;
 b=txsxfBstA5sT+najYT3dfzPUof+CD138ou9e1GPj08ZUgWEn3Bu5wCgaxdjrNVYmOrQMOS6QsyBaTXV2MGPkPJWZNjXQdzTSU75sGn1iVyrkA0qplvXlHDWk/s02xX3nSjGZ9zh6TTxv7ZgjhRDmbZD/1f6MOwrYtuIB5teVsb3ndb0we3yPLQ9TLbUQN5THJll/PagyJwrL76LLulY86Kkeze7k07HS6dWW60Bl6gha0tdx7Dr5DIelPx4FaVNS4xgMn9qsnxe3zRncc9oNBrRU46Lr+O0O+OhI9WpytWgmn6QLHp2oEfBnryLyPHtfmbPcNqv7ObgIBoF0tjp8og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by IA3PR11MB9087.namprd11.prod.outlook.com (2603:10b6:208:57f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:25:44 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:25:43 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Aneesh Kumar K.V <aneesh.kumar@kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>
CC: Alex Williamson <alex@shazbot.org>, Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Jonathan Cameron
	<jic23@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, Krishna Reddy
	<vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>, Nicolin Chen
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
	<patches@lists.linux.dev>, Lu Baolu <baolu.lu@linux.intel.com>
Subject: RE: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Thread-Topic: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Thread-Index: AQHdfLThHjZTsJyR4EO3e7zffgWnzrdK3QAQgAAm8ICAAAH2IA==
Date: Thu, 3 Dec 2026 08:25:43 +0000
Message-ID: <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
In-Reply-To: <yq5a1p7y4w3k.fsf@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|IA3PR11MB9087:EE_
x-ms-office365-filtering-correlation-id: 9eeb4d3e-327f-4da1-b814-08df511705f4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|38070700021|56012099006|11063799006|5023799004|10067099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|22082099003|18002099003|4143699003|6133799003;
x-microsoft-antispam-message-info: fqr2RA7pQki8D1BfnUviSEKPVwnmzag+bir6N3/G1m+ZCFu7PCdoa9kIYdwVXqriBcn0ZFg5HWXHfQhXPz/XWQbPVUrxfEm8iAjyxeg+qh9l/5cN8botjEb84zthckaPpxTCniYAXORpz1DsMr6zhccFUMtJmBWKhEPiErIcostd3WHybdqMhxLCyf1pfVO6VbjmnMCLruQFU6ez+Xfjd5H0Dke33D+oIiP4cV6bYgp22ODfq1ttZ8jTiyinqDk/B4K/JfFsJE2GSJbrFiabyfe7WzGrHI1X3UpJyGx8zMkZ2nHwWCOdwIBKtKQe8nS5btQmdpynsdlIfooSMxA3kGCt5aY0woUYP0UoomjPLL+x9A7dGOMeQM8NbShS4L1w3+vNLoi/lyl1FwoqNc4Iw4W2wavoPYMChua3O42dbU6DCfqd45KmUJxuOpgSOf2sl+78UThGVZGy1SKy3kWNRU9075vXaMVAE5GLIHE/E4Zt/wsVU+xxZibv7BKv6uz0EHxHZ7Wf+oYx1kENNnDrO+el15K1WZK1LFPMjTz4YgMn/av5UMdVZdhPJEg9BC7bOwHY1Tb3RHnj9pHMLHbfZmoS9ZuM4CYFqcnETeytvb+2jQy7U9wAtsYNNkGMkzCyLDmsWi23j8+H2oVRfj8vXXl7+4ARGEUCum43m5BAHqKBX4xLmNgC9HHWCaQ4SZ9fOPrbD1nctDtwIBY5HMOEzqHOS9AwolaPPmykTXikqpw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(38070700021)(56012099006)(11063799006)(5023799004)(10067099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?N3016viPw4IrN+qbysPahx5+Cunlm0/uJghNKUgXob17P/NCK4R2S5vllNeC?=
 =?us-ascii?Q?GLYgBxLli+4+BqJyYEAc3dCvj+rATPcn8Fz6G4qGnAiVsNmiajXZUWW1QIBc?=
 =?us-ascii?Q?E1YHa60EZqu1ZaaSoQ4ItYuLE9J5a3kAkTB/B4H3mnbXuyZc5nnSqeuytGj9?=
 =?us-ascii?Q?hDAzkOn7OEMGVp3WyY2qWTtW1PY7F0HWJmvb9MNM2ZA32akfsUcHtEwEdc97?=
 =?us-ascii?Q?I2tSuBVp68LFKuaMHla+94UeWKhLDf7uSjQb0f2C7eWQmWvmLCjMYahhkqgr?=
 =?us-ascii?Q?1Dy6SWVJVlYruEZL0Uu/DwjyKERH1GM28Bd4tcU9jj8+j5oFTHU/xJnqZmWE?=
 =?us-ascii?Q?hGZ6Rl6zRlpxyY2yWz83IM+vDvdthUOhm8IQ7NskGb73nw2IbBNMjYwkv0aO?=
 =?us-ascii?Q?7c6hWFvyn+uTN+j7b9KuB+VMMI/d2qqJ7w3deVRBLkJZNvMEv7fGzLisLthF?=
 =?us-ascii?Q?nTN7JoS0lXwneZ9ymqzkmKKALMB4EQzd2pQkqnamTRO1ZVi/hU6KaZ9CFWrC?=
 =?us-ascii?Q?kN+VZsJoyOJEh2svEjNv3Tm44Ur7iqld8rRNbCcfh1BwYYzY6hpA91A7m77x?=
 =?us-ascii?Q?hbq57jVnQQoZi1RH+kGZMcFUUcqhGGTlGEC9f2JvzFDKg8zd7IraMjxZTAMY?=
 =?us-ascii?Q?GQe00pqeKW98bdXNtvqhV0tFwoH7HWl7STIlwXVbfzbP+T65XwGyFaBYs+Y3?=
 =?us-ascii?Q?oQGLPDfePb49y8+KMQhqZTRFESg9avLqRhG12FdfkrTSKnsOh4/jOa9SIeCl?=
 =?us-ascii?Q?o9OIkn6yxxMOHfoUuBke3IZXod7HdDe99ju1Ifkp4fSyYmtQlF+FTcZ1kQTA?=
 =?us-ascii?Q?4fJ8+KaDBKAuVUemQESsmn4sV4X67X1tPNkmiy8yqlslU4Vz1VQVIkVnwg86?=
 =?us-ascii?Q?NJ6qcI3omz+Hue3JGEsoHcsVbvv5wU+pmK+vQLxgZ5//tXnWCIG0mciDM1u/?=
 =?us-ascii?Q?CJUt928RCnRi1yiDG0bXUgHZV/pnWXkNnVcQNoIzksJTN681m+/m7s/MqpU1?=
 =?us-ascii?Q?Em6fxVg9X0Fx1lNeh1qfm1KVUJP8VsV5dZfsvrnzQ1hqPmorU/AGP2UF/GWk?=
 =?us-ascii?Q?ib9iPEw10qnctNlf7UzGxR18aI+3QacjzKP8zmAKU2aLy6NbQNebL43nTNMN?=
 =?us-ascii?Q?Be+pfAJbhx9pKVdRs5HJbsMP2udU7jvQ+J/gVQiBhmdYG7uohjYyStV9Ukrn?=
 =?us-ascii?Q?2JZO1nNXcM1kYS1hnvn8OAPqYAg/McV5L0XY8oHBBhoRc4PEhYglPHBCBTu3?=
 =?us-ascii?Q?Y4YTLqdYpMChK+pl3wybFUBlU261iiM18ZKpBogk5s3KNi0VJw3RtpcDY0We?=
 =?us-ascii?Q?LY+qugSwuquWgtjNHEAvjtbu0yljFKTpsNP/JYfjyvewF0cjuiWMz2OOGZuv?=
 =?us-ascii?Q?g4233LHmaS/GiV9oGqSvwqKgDOmC4LQy0aVEUeIjo1EnLWiKx5AuZyBHxKB/?=
 =?us-ascii?Q?abzugIIkIXkZzViFwTrholvR2zHvp/nrqFPsmAmgYTXWTJDpyMDKTuzy9Pdo?=
 =?us-ascii?Q?c4/MP6q83CWPwnUjIgJas3tnC6tnM8KdZ5nekg3Dlm08oAv0ilarMREqeweL?=
 =?us-ascii?Q?TnxQHryL/cc3wndKme5XgMgj7D0vFM+O+xI5HGZ/UqSxO7kPlEtnmh77ZiuI?=
 =?us-ascii?Q?fkHzx7yZUeWC/dFptuj6/n9yEAH/FLv4gAgoZ5GHAwAO0nWPM7HZiKifegAN?=
 =?us-ascii?Q?nAz7fbe7k/udDzJiswe76auoKPye9S9SEx0MOV5MNkB7QKHW?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: NGAfQlDkiczem9tLwht6PRB8PNZpVX8u0uKSe98402bmESoPT+0pDV/eI+io78bymrck4ho5eJc+LZC25O+ID6IwZy0NnDqZfb0irG5VlDgsD8RDbZzkT3LZSVBFxtJJ6y8eA80DeLUBIjbZIT0Niryofif1XfSOu+JDmiPfXujYRqzzQlSMVzOV2Mbn6U/VEltrWgays4GGoOYnYc9N/173Vb2nwib0UyIdK0j/1Grc3pdtHN+YN6SCaC52bJujxUFvCw/tXiYK0GoyC57dzvEWs7yxtsI6a7Ox7n8k7Sn5exwlZ2atIV8nishBP9joHfYMJ+OmwAQby0JZgW/lnw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9eeb4d3e-327f-4da1-b814-08df511705f4
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:25:43.5595
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: riBT2EFnKMeyYzA79tDRl3aHM58m1+s+cIAkB/c0si7bUcvw0uwKAWlO0kdSb/hw2logEL7OecHCIDcGipSVjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9087
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_002557_169403_BA8758DA 
X-CRM114-Status: GOOD (  19.33  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
> Sent: Thursday, December 3, 2026 4:17 PM
>=20
> "Tian, Kevin" <kevin.tian@intel.com> writes:
>=20
> >> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> >> Sent: Wednesday, November 25, 2026 4:11 PM
> >>
> >> Add IOMMU_VDEVICE_OP to execute operations on a vDEVICE using
> >> separate
> >> request and response buffers. Each operation defines its request and
> >> response formats, with response capacity checked before changing devic=
e
> >> state.
> >>
> >> Look up the vDEVICE and check its supported_ops mask before
> dispatching
> >> an operation. Reject out-of-range operation numbers before testing the
> >> corresponding bit. Backends set the mask during vdevice_init().
> >>
> >> This patch defines no operations. The default dispatch returns
> >> -EOPNOTSUPP; later patches can add operations independently.
> >>
> >
> > Given this is a tsm series, it'd be clearer to include related ops defi=
nition
> > (e.g. IOMMU_VDEVICE_OP_SET_TDISP_STATE) in this series instead of
> > leaving it to be dig out from your cca repo.
>=20
>=20
> The conclusion was that the required set of operations is still unclear.
> We initially had multiple operations to read or regenerate different
> SPDM objects. After switching to an attestation-based interface, the CCA
> series now has:
>=20
> enum iommu_vdevice_ops {
> 	IOMMU_VDEVICE_OP_SET_TDISP_STATE =3D 0,
> 	IOMMU_VDEVICE_OP_GET_ATTESTATION_FD =3D 1,
> };
>=20
> This was not included in the series to keep the interface open until the
> TDX and TIO implementations help finalize the operations list.
>=20

this series is in-progress so nothing can be considered ready. IMHO
including it helps understand the overall picture. You can add a note
that the actual definition is not finalized.=20

