Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176CF606A332
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 06:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0O8mEO8T;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CYOmaMx8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ArHLiMzp6u6aZ/O8z+hXw2LcJYU+9fhgQYvjK2lFjKs=; b=0O8mEO8T54NE7e2AZNt+zVd4og
	J/2sieUhde59OSfSauW2VTDjILjFu5Diabjfwd4b+nC5fWfiCX+41bXMgH6HCEMyauDIW7Z/7xFyy
	9TJeyuc0bwgdBuCkXbuTF2yrO9uwXewHn+o0SSp8JZltyg1P/eYdE6hzfYmpJmLULLaJGeuIN1Cvx
	tYwYV2Bs+LHnEpJnGpuTN+zdXmXzdsEMIkjcoZ8cQCFxbiAOY7EK0Pk0435gDZRDcJQZhpRICfcqp
	Ntn06X7CECdN/jJ8IS/I9qJt7fEqzdX969UFCeq+25kauEEScHKjhb1ssRoZbaqLrf/u3zaOMegMp
	951+HKFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ040-0000000Deez-1aZH;
	Thu, 03 Dec 2026 06:13:04 +0000
Received: from mgamail.intel.com ([192.198.163.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ03x-0000000Deec-36Y5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 06:13:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796278382; x=1827814382;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ArHLiMzp6u6aZ/O8z+hXw2LcJYU+9fhgQYvjK2lFjKs=;
  b=CYOmaMx8IaxvTTyyJX3AYKaOR1YgtGENSxbpJxnd9PbbXh3PpjKumrQn
   rxoOPd4RLg3o55lZ7u0YrPGx8aOhh/UiGbGLIaHoJIA+Ci8Vkhea2y5Ks
   AFYge3BgwTJKei33Ib9HfGKeYMIwxh12Fl0Q4RPosDYPJk2L5xTry5rAC
   LWuyMfiVk2kUx+PlPVznkdG9uAalRbDxTH3Lzq2ThBuk2uZX/3MonXRmT
   +SegJz8Ah6KEJRRKmPzVwSDTfTONP3YDTTrZe3Ck25vL4Iood2mAaAzy3
   8+1ib4uzz6II69mXCKJ0o6ffIZDyhLb1XzkbzIclS/dOEjMMQZv4tfzuL
   Q==;
X-CSE-ConnectionGUID: WgIIjks+TeK1uev8vKY7iA==
X-CSE-MsgGUID: uznHj14uQIy1HNtaV2oKpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5231435"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5231435"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:12:28 -0800
X-CSE-ConnectionGUID: eNVk4KwTRVe7TdTl6uJiMw==
X-CSE-MsgGUID: xrUF56+BSgq1uhQxtl6Ibw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15376953"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:12:28 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:12:27 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:12:27 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.58) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:12:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yahlcEFrorhC0h3Y3xcdT379UsKSXgen9sfB0msNDGQfpLLeYrRB32FOtX9toti9op8++nRlKTasMqYlzaONcAhVcBjhaac72DFA11IxDfTQbnAJYrP0JAYi9dwcm+GCVvYoxAFgVCBzzJTeCpQIuEvK5hFKmbcn6dhPjOIsKyAFfVah31bt1gaQlC7+lCjBwMW65LTD+W+ALPgSUc2TJM7iyup+xrxqwHx59NF0UyP2+w+eaC/y/GHUgF2sWOYSWRKDbogmC2b6k/WZ22VhXw2/hPHDFyWBQhQrWic1J3w+YgvWROlxxM5EUtl1fHQcdz0d4Ub77ZyBPgJU6WG/NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ArHLiMzp6u6aZ/O8z+hXw2LcJYU+9fhgQYvjK2lFjKs=;
 b=Qys9zBR+0mFtFSGeFnIH0wOO+xuc+3FAvOvdRweWLwO5dAc51pSahXd11OgxPEOxU2IvdXZPHY2xiNPDzgkiRPJPC2m4LmmkYvaWlzxGWihkJqjjD6Ybh3ejYADa4+Zdl2gQoJZophapgQaxlCNIHupg1gL9h+fJS/bT6lo0wFmpUJXkEb8kJkOpeE0758ttEI3mHOzXskb4bH3rheWzpgtlaPt8Vcm//GIQwjSDErr0lbS4WTqgZsRMAduSPEYDbAxXgPsypEaUCtabq6TSnE7pQEFBGp9EkkBMU/BymWx/NZztITeYlRnaF9IKpsRM6dG+91XR+pagk1MPYPcMxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB4844.namprd11.prod.outlook.com (2603:10b6:806:f9::6)
 by PH7PR11MB8527.namprd11.prod.outlook.com (2603:10b6:510:2ff::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 06:12:16 +0000
Received: from SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb]) by SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb%7]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 06:12:16 +0000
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
Subject: RE: [PATCH v10 10/18] PCI/TSM: Add helpers to prevent disconnect
 while in use
Thread-Topic: [PATCH v10 10/18] PCI/TSM: Add helpers to prevent disconnect
 while in use
Thread-Index: AQHdfLTz4/8cIrMqe0ikgu4oq2dpNLdK3y+A
Date: Thu, 3 Dec 2026 06:12:15 +0000
Message-ID: <SA2PR11MB4844865AF97FF7F85B5F6D928C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-11-aneesh.kumar@kernel.org>
In-Reply-To: <20261125081121.379481-11-aneesh.kumar@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB4844:EE_|PH7PR11MB8527:EE_
x-ms-office365-filtering-correlation-id: 6dfddff9-74e4-418d-e5ca-08df510460cb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|38070700021|10067099003|56012099006|261026121527099003|11063799006|18002099003|4143699003;
x-microsoft-antispam-message-info: MrIN7QG6N/eqjRN5GqbygXKiAhYlHW3dLDGW1BYO7+C+TviOAZPshEdfgYdL6qe4wVcI3EXHtlN5K4GVaVq7MxzA1+dFmJ1DMXX5uAAgrY8jeezcXO8XHbqOe90IQsnlREHbKP1X48332r34wyOYGmV+zAAmsIIs2UJ7AnjCUyG08Xmecgy/DJaYtjo1/O4OuXYsK+JZYKZB7S5GrBwfpCQMoNDv9aTMoa7tD9CFAdRNNKoBLxyPu/VFoG1JDw5ltxUAEsbAQDSm4M7M55uqC+iKaqIF+0tV57rSdXA/0IUNYoyfWD1yLYyUsJ94SA4jUqElUzC5RVBpJrRX7h5hNBhSW9a8Q98bZ6HsIvmXJs3onqrusqDUPj+ToguJptmpgxqSQdn3GXhjhYbgaEmKGR6jd3je0VFD2D7r5q7jyH21oh+HXkTvcRcK3gZLJDa9kyDhbGtAs/K+QJIgr3mEdhC/ICjDXOoN97FkRCr48BmivNMUh6xsRZtMEwmq2Av0PVyD31/QjYKqM/Q5Gl41jhZFKk/E39pTRGcdTj4x6tkCcHw9Renq85lXvON/GzZ0q06Hz5Vdo72SYqSegq4T/YRfWc1I5GGozP/r6NEVBm5mUTxl5JIDOhc4PxY74tSjlTFs8i9e3eu9+3S2ZIGZXJah1TuR/nQ7O+FpbcvbAGirnY6EqrFf3MM+gtxG70iCt8Bj/Y66Oj9jbZcIlvceekSfa4NN8JJuNJLlSRa3nzQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR11MB4844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(11063799006)(18002099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?YAT6rc7vnu34EE8wGuzmYys5ljwBwm/ekVplyWh0xeIwvF3UkNWGb5NBXs2I?=
 =?us-ascii?Q?TpgMb8wRDzeW5O6NWP6suKRyXt6fqGrkZqys9+ccJ0spw4IQzqhsXbApIewS?=
 =?us-ascii?Q?lh/Fy+Jj0wgPA/+pYDOcJfIIbmV/ArK9Z2H34WCclpm9jyt0Gv1mz4YtqBMn?=
 =?us-ascii?Q?+A54SxD849ZYUZW+vNmiv64ZKVARcy8pHLVDuNtZMKpYY8/m15MYUBE8yNov?=
 =?us-ascii?Q?Ky8K7BEo3/wqXDtvYwh+qOAAtkeA3o/ye6aNxSFtwhignbF4ICY79ezehFxP?=
 =?us-ascii?Q?da9jxHtygfQ40Be3T4iYOU87TRWssJUtDmanb8jYSu5JL/k7Xzrdu/ZQ876g?=
 =?us-ascii?Q?gE7ynl6ITq0NKozyDicgqLbHCB5q2i01UhPWz0tu3K5Lqh7PDFecw5CG/Opw?=
 =?us-ascii?Q?eERuNYkEvYJOhOmWA2aUM6AYpxVB3xYQTtM1TsTzwUlyiZuNhD2dX33jEx9U?=
 =?us-ascii?Q?mbeHk+dybxZ84WfoPoxxhLX+4hpY28XunT1OIvnQOSyHMqEg3T8tdPbUDQh4?=
 =?us-ascii?Q?hi4XIRPiwzQmGOv7oR0lEa1Ia+InlSzQDGr9jGwTJ5Xghts4xgeTU+hQJ6uL?=
 =?us-ascii?Q?5eeHlMX/Tm6qrMB11LYjr/8VuY7lhUaEpnrrxKnRwS5UiabhPOtY3Kkise1c?=
 =?us-ascii?Q?piUzxQt6DkSH0pwqTHjvqKIgdp1+GvZwOvPI8ayIkxRNHvb66FbUR9oLJlIG?=
 =?us-ascii?Q?QaQVkidMPVcpmMfsqnx23zLX19smWYsDdVL11ROSVmiCFdXuS7XGGkFaLRQf?=
 =?us-ascii?Q?mERskhG4FyruJ/M5GWWMt2rCwlxwxkf4+JXFnmpjwR3tTdSM2M8DtUCxAsaD?=
 =?us-ascii?Q?8H6a8yBhkeTcA6pxlvoIHzvePll32RwX7d63NUB6Mi8QXhxr+if298F3p4UF?=
 =?us-ascii?Q?fuWcTNUpxTDf+kMcNY5cednLkX9oWg0HwIrXCHyi1uiefPNNmS33Y0svOvaZ?=
 =?us-ascii?Q?2Q0ikz929qQ5CXb5mfs0DmDfKU47zlDnVBPFfqtlrhN1lQ1K4FdMTlq2yVxH?=
 =?us-ascii?Q?9TAW/NDOjFwskxZU0u13rTgRsfqdnNaTcBDiacZKELXUhVydSxuyOnyx2cB0?=
 =?us-ascii?Q?ZnFU5Clvdy0ojgZ9EZRYm35aWLCRvptjKl9cb4OzS099VmsmfLIWi0SqB0Pz?=
 =?us-ascii?Q?8B8qXwmQR4/z+4cuJjPEpoZ06fwXKIkwLpTX+5XT//+6NvkCdLMsEcI2lfEC?=
 =?us-ascii?Q?CSChiXaklhAguHzII2S13K9Oyln1oO0I5uAJmSHudVKxOZxEHGXjhbunCMfD?=
 =?us-ascii?Q?t8w/KL9M6oOX27u8bzLBJ9tuyA4Av4FTvMAlg0P6mAT52pj1nXwChK1uinps?=
 =?us-ascii?Q?r41gd+Jqah1xBmMuznwnAFd/tcFfqhc5e+h32lvcTjmHdMcqnLbxh8mDo3sK?=
 =?us-ascii?Q?lw8o0Yhy2XjZ6xJGruJ0MX1BdMra0lZg0YwmE/tpmBpYZOI1smgzZQ1K2hn+?=
 =?us-ascii?Q?yRQsjL6oGJ1RVNb0Oace2ZL6uj6xmN+foEpx2gaj6mhH3c0NphauI07ciqVb?=
 =?us-ascii?Q?JFOsGKCZkLMpywtmwBN5hite+3nPLZWkmN/BknjOY2n+1cEsHueCzsIcylxL?=
 =?us-ascii?Q?dzcMlJFIO9D9itAsYBcwIbgR9DfOYGjeNZQHE07LLXpAsuF3IdJDJhPqAUHk?=
 =?us-ascii?Q?0Dh2JzrhSE/3zT7+mnmYQzltGOt8FQfa2lYYK7bnWhqNEC+htxFZiTFclD4v?=
 =?us-ascii?Q?eNa3HUPtvp1uleoShXFAMrICcO5X4K3y61iQkc2eGwj+C/BQ?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: JxnKpXXz6+asMcmPW00lVoMk6dfoNRSXpeCPCCpBpFwuiUIy5oNcnpinrqwqqtSxVSS1W8q7kJA/Oq7VaUz/+b93UiE6n8dTMlvD/z+FPTnQxg7lO5wplo9WhiyTeEePzHH1e41vqcuTK18F35oQO/YDr5HuUh3/meE4Ulj1VEbzaR+6mewhGmDmw4x4KRunM5OpQEjwjUqx7rkszbj4a1S/20SXoJYtsq0FiJpugigL8G9YV0S/v/+YWyAvbzbbPlvFS2tIPsJSfeDok9VH3zqgvV67XjIjvcsbYh3grctc1cUvvPaoCMf2n/E4U7Ay80VKHjRR5pdpr5TTcFSofQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB4844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6dfddff9-74e4-418d-e5ca-08df510460cb
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:12:15.4960
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rcK4FBzBaBPfXofELWKNUpuOPWvJ8360nPzj2KyuepF0MKQ2oFT2Ra9Is/8MLpiDpXu5i6MLvImWVQyuKWQDJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8527
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_221301_802047_8409CAB1 
X-CRM114-Status: GOOD (  11.59  )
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
> Add PCI TEE Security Manager (TSM) helpers that prevent PF0 disconnect
> while a function is in use. Validate the function's TSM association and
> increment PF0's dsm_context_users count on get. Find PF0 through the
> same function and decrement the count on put. Reject disconnect with
> -EBUSY until all users have released it.

'context' is confusing here. what about 'link_users" as the real purpose
is to reject link disconnect when the count is positive?

then the related helpers can be renamed:

pci_tsm_context_get/put() -> pci_tsm_link_get/put()

>=20
> The caller must prevent removal of the function between get and put, for
> example by keeping its VFIO device open. No per-call allocation is
> needed.

closing the VFIO device doesn't remove the pci device.

not sure what 'per-call allocation' means here.


