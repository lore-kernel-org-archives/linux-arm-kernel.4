Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011F2606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 07:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dry8/09W;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AnB+RteP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WuzdcaoXzxvCZ0tMTHG/4JNQItvXzBVx69IwCImYIw4=; b=dry8/09W/hI/+QLfIBkre7xwf4
	rilJPb/QCF+8bQYl5Qzacvt3duW1Qu5BuXT+aMjNEqIGqxrocWaOah3qspR3w6nB94EdHkuVco3Z0
	BF10W9Wz3b9icDaSiA98Buv//+t03LISYAez/3Qg99/CDDQCkJ6H6DS4WeXeKUJ+QiAE7cYcfEJJG
	xt/hFMvzzEnHJt1vNcOFqBqjCaf3Am2RdP8XspjvbnsVsfvEDJau9OHA7uqSThaPHGi77MeSNX6G8
	BEECCDDcDth11md7lN7N9ddrCuiThIwyw3Pvav+QZBXyo3UusHXcH0kXe+dpbOURLY7GXGnWc9jVv
	qRBAkkdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0sn-0000000Dj4H-1Nj2;
	Thu, 03 Dec 2026 07:05:33 +0000
Received: from mgamail.intel.com ([198.175.65.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ0sj-0000000Dj3Z-2Eu2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 07:05:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796281530; x=1827817530;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=WuzdcaoXzxvCZ0tMTHG/4JNQItvXzBVx69IwCImYIw4=;
  b=AnB+RtePczBxQwOymhMsBAbJpaxEXHmsUvBS0EwrBP2fHqvRERVQ5Z6n
   SkPyEM8FxuT54DudyzZt+okPD1ClADLSCezWdQ6AFrJOUtKa7F5qdIq8v
   G2UJQaPWPIvuje+dHLuHL6C3I0LDv9RAz3mNhh+9/Hv060ol+OIKpD/rY
   VD1M/yWZd2sgcoktStEGNtOFbVWllZvkvHmiY3q3fj1oEHAg6L3DQM7As
   PJWNLgeQUMvf3NgETlPZ7VdvjUkHizQqLpC2GMSs4ke9KAmUhpAs+qNVv
   CudoxQGJc2xVpz+bKONvHgvJlNfog3r/M/tmkmmMB3ChJGETRNkDLGKo4
   g==;
X-CSE-ConnectionGUID: z6I75wqDTYuxC28ZuqZfIw==
X-CSE-MsgGUID: l0ZdkwFWSvqVzlk7dXPbgA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5141132"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5141132"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:05:28 -0800
X-CSE-ConnectionGUID: acTTOungS9+2ghXUKMh16g==
X-CSE-MsgGUID: kzOllFfLTKu1KVWmLCDvSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15485907"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:05:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:05:25 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:05:25 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.20) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:05:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xMfxS+mABBHiImvInzxIArDrT3cioXGZ0qT+rHijt/Miym54QawRehlc/TkQYwXcDXry88nIiQ5oYUoueU5uyJtRCTDy5h9jS5IulT0ABQWjpy1LkZqm9xh2hypJfWky6hZDPulOFOiDcL3S4p4mBwgq0gbtyyDAF15QpPs9L8SacesXSzi3nZro/Ekdg4ZjSiMjmWKpLfJ6T7RI8LSAjOBCGHFnpylD2LAq0YBZjgwPOHIlb8xQ6RNwrU1w7JctSBg5sRDpUMNOiSdtQlA8fgxG0DnLrDTYQv5cXA/TYxjYaly/wCYpfcHrGmRP8wMJ2iXeTx65VzO7ecb9WIcFzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WuzdcaoXzxvCZ0tMTHG/4JNQItvXzBVx69IwCImYIw4=;
 b=v2kcno3CtNyjcZLGeyyjIDrGRNfQGPjHatVKqDFRCWHvqwLcAV/5jmvWIJkSjc8aYRq9nXrCDOEEkJFjERRCoUXZaxAb84QiNbfHqq7bpCBapjQisxyTlpFN6rGkbrOxlTI3KK8ZYIh2oUwGODCQGKu24T6dYG1KuVyTe4TbDEjk9tLo3T/uVXzKQaSWqeIz3WSsr//K8qFlDLFOFwoQIno1hqw80qwaRlK+JCkPWJWzkwji1iMWrqYchs/OLiC8J4IvdkyEDfnHEq5r5q1q7cK5OnchVkeBWbdGUTFZ/DZgQC67KGbhzEb7ywvMTqBvZFBSiMJHgKOLGwKRar44Dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SA1PR11MB8573.namprd11.prod.outlook.com (2603:10b6:806:3ab::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:05:21 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 07:05:21 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>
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
	<patches@lists.linux.dev>
Subject: RE: [PATCH v10 00/18] iommufd: TSM-backed virtual IOMMUs for
 confidential guests
Thread-Topic: [PATCH v10 00/18] iommufd: TSM-backed virtual IOMMUs for
 confidential guests
Thread-Index: AQHdfLSjtJxRSL2Vw0KQeqz8/RB++LdK7bzg
Date: Thu, 3 Dec 2026 07:05:20 +0000
Message-ID: <CO1PR11MB48358B0901B2AC99625A48038C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
In-Reply-To: <20261125081121.379481-1-aneesh.kumar@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SA1PR11MB8573:EE_
x-ms-office365-filtering-correlation-id: 003be590-8f74-47a6-6b67-08df510bcb84
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|3023799007|56012099006|261022105027099003|11063799006|10067099003|261026140227099003|261102123227099003|261021121427099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: u7eeV4JuoaoCMCnLzGMkU2oWAY8Y/O6H70h06+aoAYCCTzn8filE0a7mGZtCXNOb2N+WRpJsxGo6jlD5oLpEQKbLmf51lDvpmW1d1RuXYeVuVb1BTVmTNiSBCA7rDGT7DZglH5sv2Je5sOOJXc9wqQRLqNlM9urG3BhhTNU3x1AgVtjwrFgyaXfOeKeIFGgJlafvI2zZPJ6fFeoDF3RTrD2qk7ESC2yv97wVVXXpg4oUekmB54UxkXSRXSFfp85tSnkG4II4hEo47M1sUrRb4JDr4QOYb1VVwJARfRa4kW//Klx+PtbnoZQBhSfHrqsXxUCm1s4II98kNzF2e54xBsa9Rx4yvXKFdxgQHMKrf9deygwWaDuwegp8VxUS8SmWnB6IH1e4xSIMEH6dNyv8JnI4wqEE9AnEEqF0iXOBIMealyn4I3UBts56xZE6BYmW0AYaqzok8xAHbssIH+mJdesC/0+AcTkuQG5g96aAXW+X4TUkjbH7U9fdJ6SnQpavk1UlA9qzgXlwpQarPUyJosBvxCRsvtLOQVrEe08A6ka5kJAd+kFAsdPahJDRqbzhitr0UMnemLAzDgCUl7P3ZfC+tsSgUCrJsguAm8yoPGZUfS3gCDrTOFHL0OUxV3UiskkaJMl2v/uvJsjpvoVfrWCDoyalMsB6o+80mAB4F1w=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(3023799007)(56012099006)(261022105027099003)(11063799006)(10067099003)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?7AHCOifvoXGWwlVvcGq909rCus6+KOl+MbFipSveZJDdzQfWFJ820dm2wVVq?=
 =?us-ascii?Q?5PYqKaK6Jab7NmhlZh+xwnGcRJC4bk7zQir3CbzGNRnY04QN7GAPDu96P+g+?=
 =?us-ascii?Q?1N666yO2fP9rNU7n+KCdVqMPIpKBIzOrARyxXjgU54KyGFTj5W509WXR/T6I?=
 =?us-ascii?Q?LdDpjSGnniGHLYlhmL+HDT5LZzY+4Y2hz76kZLDQ8UkZKRc+ijN5YOlNF95I?=
 =?us-ascii?Q?yAemNXEVNFvTenwigvHj3+fAlyhMk5rP4NsqAXpO5oVp5ItYPQPlCIxbR+gs?=
 =?us-ascii?Q?jVg0zKYB2Fu8KaknNrf1PfiWlqnU4wEYUU3vJYFugL8LmNK5gCRg4pqqz0hE?=
 =?us-ascii?Q?IN/36cqP9tD5GrhAdrqDsRSZz6lwn4J34E3/zMBoMXWzIbkuj2fSh2bxkfu1?=
 =?us-ascii?Q?Lw4A3QRv7Rcj5sOlAzMVUs6uSf6Sb5w1QpfJ+tK0fAhtwTWdGB+uL8042q8N?=
 =?us-ascii?Q?VcO9k0rSbVpOBRN5PXaYvXKZaPWKMZhp8viY10iSpmIy9TBfdYp/l9ZL6nhu?=
 =?us-ascii?Q?+OMtdf61aEeKNqKnyTGMoHiqWTrqrsh6bnYa6GmRsLSqRFh4af9YMkrh86qK?=
 =?us-ascii?Q?aEXzJxF0R7DNQUH1dhFxwUHgq0rKhlBv6yiFXunaVRC1lwhtG0eZFMVl7mo+?=
 =?us-ascii?Q?A5zj6BiDJghbIwTU+yVElePRoGvW58EDa1G94Wo9FpGj9wwpJa6pTy3Ovc1H?=
 =?us-ascii?Q?qZK2J7Xe6ZO8bff8UeX6EFH65QQSQDKzS6m5ZrTdYNbkXI12bKeU4/t5g9zy?=
 =?us-ascii?Q?3mL2ICfwQWWghn9rG7eIFr0dY5bjcrmUNuTxtdB55CvIJ6M78SOFhmlN2i4t?=
 =?us-ascii?Q?zD1tZ4qC7lnginmSDEDeg6cATL2Sz96oZ4wYE1qWlMQwcI+NU9hVxeP6P26N?=
 =?us-ascii?Q?G/QTvFzgfyYjIoKBecZQnXg8r49bev7o8AYgDtGrO3bCtk1NxslGViWu0AIw?=
 =?us-ascii?Q?zL1NKNDrWNBsfa2rcXn0w4FQV5+BqR31q6yaDFuouZzIKoJLJnw5CG47U3ex?=
 =?us-ascii?Q?CXi2snK5h9+RRqXxtBiJ5upNDmBzngxlVfFRXnXbAakP4bKiNDFLolFG3Xl5?=
 =?us-ascii?Q?71TmnsuCJcFnGpeJ7vWt4M60M+Lzt4vSm9uVJfDp9XarlPgRb3FcMG21SRKw?=
 =?us-ascii?Q?/jtLIYXUj8nAm8tFo/JOT8E6qZjO7rhotJnGCKKUmHB811wbTZn8ypl/JoJw?=
 =?us-ascii?Q?XbBHEETCRt7NZgSCslGbWaTBg4mfdFtLoocCmFgDm2OAe6IvsF19nCjnyMHB?=
 =?us-ascii?Q?ZrTq5hS2iO00WXl0JdC/1ImX25mHydKyDdKUPbqJ0UYJOsnPFKTzJ2/b61KC?=
 =?us-ascii?Q?tGlsijRoNeSj+Wths6YHhFnxi2V7NC0t/m3SXGo/2BorxqWzSsdx4vaaM03O?=
 =?us-ascii?Q?gg0d91qXO3TUbQxvg03CUSWJjT++hs28KZ/Swy7IN4y66ny/5j9AE8hwvIx4?=
 =?us-ascii?Q?Nq6jLKKamgfYCKjooO0sC9J0gBnxIGkzNtWIO6s9J+uca32uOkr8h99rujIf?=
 =?us-ascii?Q?zZB8wrSpwXEn2neiPnn+9NuFYEKB0A9uoJWRqDV8rFJ1BNiaj6nOiSDNzjck?=
 =?us-ascii?Q?LjWrKzyHHUVYIEWikfWAh37+usEuE60K2lz0PS3JdztUNMLQGx/aHrUDxAka?=
 =?us-ascii?Q?vm784owvMCpU+LAjC2Fxge+rkQHAbkIxvMJ6LzK8cy1hvjaScLsqVn7QKK6L?=
 =?us-ascii?Q?EFMNwpGQRSug3KVyg2FbLsZAWNPQ5a95EygDarnE2xgXNPGy?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: P6x0xplepFzsIq76ddlRfuJEEQV1LkySIVB6JgFfCRWGDFIO5L5130AnkBN27cDINwjsCg+FNj69hCDNNLcSxsAr5eoQXYCKFgksyHA9KjBZZikCqDOt3Ri/n7Kz6gdqwi0aO6M3VjtrHnWocS1TFdVlHWLNTMej5C2NKUhgzBB24euLmMTs73Isw8MXsypUtf+FlDwMOoiEbwPkQY+K4yNr3r0tVL+Pf6GKe0nDOXs81bK4FZ6tCTpMFPl+1In7UqOxKK8RCQBLrhL41A7M2W4wyoOWj6MQpTVKjpSN67KlFtONHREdGr17Lr8nDChXIhS0352y88EGaBI6ehXThw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 003be590-8f74-47a6-6b67-08df510bcb84
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 07:05:21.0342
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DtCu+2DW3JMLs1F/cDX0rZ6wFLGI5FISJ4KplKgQPjERZmoCEnO9NMNMM/ndOE2nwrcbevI3tpiOF44LJ9UoBw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8573
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_230529_628927_DFC74052 
X-CRM114-Status: GOOD (  17.17  )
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

> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> Sent: Wednesday, November 25, 2026 4:11 PM
>=20
> This series adds IOMMUFD and PCI/TSM infrastructure for assigning PCI
> devices to confidential guests. A TEE Security Manager (TSM) can provide =
a
> virtual IOMMU (vIOMMU), and an IOMMUFD vDEVICE object represents a
> physical
> device within that virtual IOMMU.
>=20
> The series adds a common framework for operations on vDEVICE objects and
> updates lifetime management to keep the VM and device-security resources
> available while those objects are in use.
>=20
> The Arm CCA backend is provided in a separate series, together with
> operations for TEE Device Interface Security Protocol (TDISP) state chang=
es
> and access to cached device-attestation objects.
>=20
> The full series, including the Arm CCA backend, is available at:
>=20
>   https://git.gitlab.arm.com/linux-arm/linux-cca.git
>   branch: cca/topics/7.4/cca-da-integration-v2
>=20
> Notes:
> * Codex was used to assist with commit message formatting and code
>   rearrangement.
>=20
> Changes from v9:
> https://lore.kernel.org/all/20261116081935.85372-1-
> aneesh.kumar@kernel.org
> * Split the PCI/TSM get/put helpers from removal of the legacy bind/unbin=
d
>   interface.
> * Split the TSM lookup/reference helpers from their IOMMUFD
>   callers
> * Replace allocated PCI/TSM contexts with get/put helpers that update the
>   DSM user count on PF0. Remove unused context accessors and
>   pci_tsm_is_configured().
> * Add a tagged union for the physical IOMMU and TSM pointers in a
> vIOMMU.
>=20

I think this is respun too quickly. As Jason pointed out there are many dep=
endencies
here, so it's still far from landing. It would be better to allow more time=
 between
versions to ensure receiving as much feedback as possible from key stakehol=
ders
 (Jason, Alexey, etc.)=20

