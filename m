Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3693A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 02:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LeC9285R;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gt9IYsI7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ifN2pfyj0FYXDMJBzsuY5eVQB8KI4tHlGjLEoCccUlY=; b=LeC9285RobFGuScSkDlH0vfsin
	DtE+0jdo8GIyQRBmqHnBY3DmYFeeQNpAOWWX9L/8XtROBwkTwRB0gufiE/6nz5BgdbODgBEAR1bov
	+O6xNE/wttVF67EvRTbXq9xOFSSJhEJrKbtsmizlje0OQaIznimZKPSMY6UoqWizynweAgwBUjY/u
	oITlT+GVCXcfOdToQ0aP53wRJCEksflhOStowF+iBMg8fS4wsO2Ple8e/qP8TQuYDC8NK54SDdaGG
	2O8FRIDfHdjCgFY1nfQwrCLuBEdv76lwggfczL22+ZJ1/hb4EwjaKt0lkbQwT+nxX04qh2yexRX3T
	By944YYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJHO-0000000GSCr-0cUf;
	Fri, 04 Dec 2026 02:44:19 +0000
Received: from mgamail.intel.com ([192.198.163.6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJHI-0000000GSBb-38Ef
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 02:44:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796352245; x=1827888245;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ifN2pfyj0FYXDMJBzsuY5eVQB8KI4tHlGjLEoCccUlY=;
  b=Gt9IYsI7b/tES6yIUN5eiEly//xhmksQwYLHDrHdh6mKKHovQRaQpxig
   BDChaqP+bePGa1TOYKwPGR9FDQEKvHT/59MPEX8rm1pMjbvDyGdbfUwdA
   L+Zan1KJB7pgN2FK6g0b5ywKLBih7GF9KepUztYY2lJR6ZC+3uTu8Lah0
   AhrAZUC7343YZuzKSAA5IYR6qsZSjAsRzzPVnhUfIbFh64JQo2IjIxxFP
   0N+72PQZPg2OoZykZ4IiLuQeqfeJnjBHypHgk8QRsaJLu4upi8TA2nRbY
   p0NCACDlwgF/cZ76iIag9y1UZshBYld3OFbDvGUKZFYHkBld9r6YmR9jv
   w==;
X-CSE-ConnectionGUID: i6W3xCI/Qxib1e3cnOaHPg==
X-CSE-MsgGUID: EtwoqwMFTsm4TutKT1NnaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="9991"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="9991"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:44:04 -0800
X-CSE-ConnectionGUID: CQYdr8y/SpSEGuv6vpjplw==
X-CSE-MsgGUID: eHBO2HVVS0qHpJT3mvMOdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14135622"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:44:02 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 18:44:02 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 18:44:02 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.67) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 18:44:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IJpZ6GNCKLrDXcwPCDYsmnIeuT0o8VhxIwxijPg2YiUCsEgi1qvd2Z+2toy+uJ0JPGhPYPWTE1rbPe0hqsxYMkYulJ0mtjXLY7+q2id7nX+isjdJBO83Z5aSiCscKmwELTJuT/f4sScXzzIqaVZYADur8FmuSRLToKgCylU8SOyzv4D132nzyCF46ja/C8hHajMAFVyqynBHuAE/DDlwSGGEr7KMptWdYXuItoooyaV+H/h1+GwG26fyn86DcfM0+qknVlW86bXaCEtPhGRVipXvyGFHGB26VamNczYGaIoNccXz65o4n5Dt4Dufwfi8UNO3Y2XY9sH+GTSguyhHWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ifN2pfyj0FYXDMJBzsuY5eVQB8KI4tHlGjLEoCccUlY=;
 b=fFrFEkfDz2hsu36vXb2tMOUQCLVKtWjAJLcGZr+1av438xvCs2vkz8kqR8GEQcaGJ6eoL2Al2hmXhgEfbVSOLHj/WzJSznF+LjNlfuKfLHqw7Ix9SxHKVHwFlm0EPPZ8bLF9FSYlcv740LOF4WYPLnFJnDprq1BOXgvrCh865D+SJhKJfbWoPoxavs1SeTIyyuBv8g5vLFcUT4BjRx2xpq0LyVRqlCS6ZFSE7aP//Nt8CCmppOXzNo8cGrdgefYi7XIJu8INuguzY749Lh5JJJMNboFYSTqG8MD7aiDI7syNVX/LZ2/DL6q+reB6Mm6qz9y0HATmi0nBS6BFh0PKCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by LVUPR11MB9833.namprd11.prod.outlook.com (2603:10b6:408:39d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 02:43:55 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 02:43:55 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: Aneesh Kumar K.V <aneesh.kumar@kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, Alex Williamson <alex@shazbot.org>, "Alexey
 Kardashevskiy" <aik@amd.com>, Bjorn Helgaas <bhelgaas@google.com>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Jacob Pan
	<jacob.pan@linux.microsoft.com>, Joerg Roedel <joro@8bytes.org>, "Jonathan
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
	<patches@lists.linux.dev>, Lu Baolu <baolu.lu@linux.intel.com>
Subject: RE: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
Thread-Topic: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
Thread-Index: AQHdfLTlYMhE9mnnI0WKkt16X0xf17dK3jPwgAAmXYCAAAHUUIAAWb2AgADY8BA=
Date: Fri, 4 Dec 2026 02:43:54 +0000
Message-ID: <CO1PR11MB48355F0AAB2F974D46378AF88C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-10-aneesh.kumar@kernel.org>
 <SA2PR11MB4844593AA0FBB3F61577767F8C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5ay0a63hfe.fsf@kernel.org>
 <CO1PR11MB483595B98783ABE4A12A15FB8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203134701.GL868208@nvidia.com>
In-Reply-To: <20261203134701.GL868208@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|LVUPR11MB9833:EE_
x-ms-office365-filtering-correlation-id: 3dc185d1-90d0-49b9-7f20-08df51b07049
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|4143699003|11063799006|6133799003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: 0i/lTmJc827UJnF8uBangLLTN0MBH8UFENYk8sqU2fOAgbsVgjrfxwepy0cqAeHDPAyUHPJifhMLTSG5Y9eBTJ6H2IGDPpVvxz///rt2JV1QWFYktvjVUh9NZJ3WaF5yVb/hASyS/4zqEZNCFrT76uVPernW0laQgQbB4o4HUJQ/NVtz3tdJ6sfb9RqXlLszhiLG52CBR1AJGYv6ncHjD4hY1bcXpQ0r4FWG080+FelgNVPMM89fYrRrzNwQ9bmV5/mCjILhdKTMFbvdxnJyDVq+z83jluNsJqCwtQCsy1AiRaiDEcnTcBzUVhd+DC6Fq6TKfXKIFatgCLkQ6AuNsoA5O0DxYVXOo9+LkYO5fvyB2tpPk5utzeN8ex3Y1S+4NKPkFDKyAziJMbAc37SuXRvmAC7ZqhvDQudUkpPOiGrBWAsqNPVRZ81k5v23Zex70OCd5sUuuADpWOceaGKCWfye21sJe91cBSEG9I48LJ/mhglwgR4TCdNlbe/U3CxIF8Ewrjyi6cspJQsBncJHEE7AunsweFaGFFNymy56EC85qw9l4HfJOSRn/hLmi4vePDoQoPZonjeRXd9yNoXA7Lpi3h/CzltYfpPQm2Zo4YUiLD8Lr6h3bLz5auVQpnOluT9TjHUn8/jj7qIq0xDENwN3lyPk8llzspUYazQh60ZhaZ9NOxlkolJ7eVtLJ4DP7IgyB5icMEVVZDhAfEvmgRBA9gIJXUhzUR24hXmaL60=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?5VZqk7dE3SH5Bswp1eBtiTaHvoe9UkIjLdM7I2vkDFfQlGT0ClslJSSh+FPw?=
 =?us-ascii?Q?nde90RlOAJ4nwCkAjRX+jOGpN7Ha48X+xlNhXGx/2ZxOeb5WpkiRZf2LYEjn?=
 =?us-ascii?Q?wM8mGfsqHgLgCXbm4ng00Q6CEUN6beujQZzdooQ0E4Kt9W87p0kHl9r0jkOL?=
 =?us-ascii?Q?/2FTMbqyEYJq4HVtkS2hIicdaFQcNBV7zll7XnNrZY/n6R/2/OEfkVpxdsx3?=
 =?us-ascii?Q?C10y2OENXl2ZswNNm2ai80nOqpM23w449IgupSbAmNkIhy7//7xSJ1gbq+mA?=
 =?us-ascii?Q?goAK0nR1ZTxGrv+v4RHgq9LelXvhcwB84v9uzqJ1sG0Kq3dV3SCg6Mn6ymJe?=
 =?us-ascii?Q?7abd8/Nd2jZG7pegrgZBmsYa7CF+Ni3UTan0+JrjBEe8phIaa8Z07uHZcDHk?=
 =?us-ascii?Q?1wYj2qKiWUo9quDlrkYNmd6pR20FkjzBf3Q2Py7zku+AcGrjHO01k3vOVGEm?=
 =?us-ascii?Q?LQSKvmCtdDevAGBzxWRswj2I3KHrKxrLGQHDU1eyeYOHNIUEEpFoVGjvDf9O?=
 =?us-ascii?Q?lI/pwzbgdX05dT3Ny0oYGuZyNOinqWZ/FIqm/VOlPUf1Fr/RSbCfWlf2S+0W?=
 =?us-ascii?Q?pdYei5LLzge9Gymm057404VZs25IbpHue5boj9ABK7U9Tn0yatEIxFFzoriy?=
 =?us-ascii?Q?oIuKGZAOBESBT80o0DewCfe9cekWrYfxmF8cnTpojD4TpSj6K/gEMhykKM9z?=
 =?us-ascii?Q?TjEpWtiZfyF27SlkXnE5KdibYDgi1vQUaaBXCWYTSqea6igXMrzcdo5uzrvw?=
 =?us-ascii?Q?rxJVIGXa49QZ79QqcMRSTue6Pl6T3fAyaf1zTYYV7TqV/kGBTbCdwLWsqovP?=
 =?us-ascii?Q?j0ZEyqhANIZYu1boQfBV/4TkNP+eFrx2Q3tFw7t14CrxWOehd9s7lHQWslK7?=
 =?us-ascii?Q?xaXWOIOVw5zKyY7VZ3jyMU4sdLS/aPcl4hGb972vzwCK7AfJ9nc+f6OGhDhH?=
 =?us-ascii?Q?/l7+yDb45D41OjqKrd0spk3Ltov/ZVi3K3Ugzx4+ZpzSOuUFVKRXHlEjheCx?=
 =?us-ascii?Q?UiIDK2JqRFzrmPh90hSS+0cGwSm33D8f8A/fIVylhNFAhFEct0BEkCmyH3CT?=
 =?us-ascii?Q?FMM8oxomF65iUAZf15rmD7ksWHyTbJsmA5RWqnVyCTXY4wbqnxtSnoV3dJ5y?=
 =?us-ascii?Q?ge9MZAlQRzlBYtUKggdIwBOx/3xuxfiemnSSo3KhMvLnzqUdS3j0ZVdAyFQJ?=
 =?us-ascii?Q?+IXZ0zCigzpZIRoYujwq8IlG9oAzv4enEOf3hpGIEyFuvj7XoyIS/oDL0MEg?=
 =?us-ascii?Q?+X8fyLMSNiUB/MZGU9LP2F+921OJSbsKtIWmZ6rKmkPROKbtse16vdjsp+2B?=
 =?us-ascii?Q?DO065+Vou2cRNtzSo6j5pxybzUIvUMkKK82o89GHt0hammRvjdQfe/UtpNJ4?=
 =?us-ascii?Q?YftlFSYfAbDX/qet2C0n1Z+/hN5jwaCrWdK1So9PZBdFyxyqFmQ8HEnxrg6Y?=
 =?us-ascii?Q?P2natcE0d45hUya1ZpYQqVAiKRkPMAjgnLT7ZbdfHyioxhPN2jLQMrDx31Nk?=
 =?us-ascii?Q?Mn4mlMVQKJFP2bLHJgbvjO1BxsU3HG6DDbqjx0LjQB8qkvtl4v8dXhjPmYcE?=
 =?us-ascii?Q?xoBdvgkBwEY2+e9XHv5ACKnokH/o6D/dKDSZ4088D72DZ3a+mkpislJW2rti?=
 =?us-ascii?Q?lVHjgoTMmZHDs4/TQ/RtcSv5JFnJ9mKJ0U6cc1cxMy+88XvTYXRhzJUm8IRS?=
 =?us-ascii?Q?MajW8yclJ3VK2egWolpRlScpXv7oeV6deLb6YXhUOVyli2L+QfSNeipgdQ72?=
 =?us-ascii?Q?+S8aw82vnQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: j05f92wA7FOBy0OL2JbccWW017e0akTeoEFA3YfcUSZpMr+X/jqz8anNNxu9DM+907/rf0v0ndYrcnArAuWLKtUJMDJT4WDxn9ws2z62yKujtFTUo33a3+GZGmi21IbbpjRxTxmPyj6nZpjcc1vkOaiJ0nPhQECgASxZFbULOVFZ3rS5+rM+tYVm8h1kmKnIUVvZeFMSyvY46KV7C3M2QC5kh3gP5QxFF0euGx9X61nWcf6K7S+MllqsJ+sXfTJJh4glDAgyHBkPFDtSCji+HIUL+l1QazRYZR3539DtPm3nNxMdU8dXLV2B2gAMkcZX/FwcqO6OoP+WhRAkINXbpw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3dc185d1-90d0-49b9-7f20-08df51b07049
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 02:43:54.9475
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 70XOb4GyKRWcAQ/+0HnQUiBYdBVsacNPU+XgQlFnTo+ocAIDofXerMh/NbmBhFaigX340ct6lVYkIdamgrOavA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR11MB9833
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_184407_270107_9B1BCA3F 
X-CRM114-Status: GOOD (  20.36  )
X-Spam-Score: -2.3 (--)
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Jason Gunthorpe <jgg@nvidia.com>
> Sent: Thursday, December 3, 2026 9:47 PM
>=20
> On Thu, Dec 03, 2026 at 08:27:59AM +0000, Tian, Kevin wrote:
> > > From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
> > > Sent: Thursday, December 3, 2026 4:19 PM
> > >
> > > "Tian, Kevin" <kevin.tian@intel.com> writes:
> > >
> > > >> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> > > >> Sent: Wednesday, November 25, 2026 4:11 PM
> > > >>
> > > >> Guest TSM requests can now be dispatched through the IOMMUFD
> > > >> IOMMU_VDEVICE_OP ioctl. Remove the PCI-device-based guest
> request
> > > entry
> > > >> point, its scope enum and the corresponding PCI/TSM driver callbac=
k.
> > > >>
> > > >>
> > > >
> > > > IMHO since the legacy interfaces (this and bind/unbind) has no user=
 we
> > > should
> > > > simply remove them immediately from upstream kernel.
> > >
> > > Are you suggesting that I send this patch separately for immediate
> > > merging? I'm not sure there is enough urgency to justify that. Why no=
t
> > > remove the legacy interfaces as part of merging this series?
> > >
> >
> > Honestly speaking it's a mistake to merge code w/o an user. It's dead
> > so removing it is always welcomed, especially facing AI pressure on
> > reporting so many bugs nowadays...
>=20
> Yes, but we are in this spot and so I think we should have all
> concrete agreed replacements for everything before pulling the
> trigger..
>=20
> I'm felling like most things are settling now, maybe in Jan?
>=20

sounds good.=20

