Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6846606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 06:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eOADwxza;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aYCPtuy4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lVYvbqCbNfPBgBSvVP9SWvEcs5fR+tLH4hpKG/Btj+Q=; b=eOADwxzaD79kLESSuPACu4SRdb
	BrPATkLsKwsnAwMtg2Fm7+Um/0Sk0IKl1tfaUASKfhtpniFxE2Qve3jsP7XDUhXXI46lX5l6cSC4H
	SKmA2dAr67WOS8hCzEkaVrzefNTLW9okqwsGQO2xuYWqhxqUFz+Z1IIUB9/qYhja1Vniv+acfS3wO
	MC6uFMTB7Zya7YnVTliTAri5eZ3tvGrGvl9TGGWA6ETDm9Umtm+QU8bc8KU8uEzInXEiOfXaQUsuP
	b5naGVDnXzMXFJpysewHqoOOiZ6Cpu92HggI+7Fo7n6skkMwERfpQ79D874OWVxNGsh2Oh9PkYvob
	v8/AcgWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzvw-0000000DeJ5-3GaC;
	Thu, 03 Dec 2026 06:04:44 +0000
Received: from mgamail.intel.com ([198.175.65.20])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzvr-0000000DeIZ-2TPZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 06:04:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796277880; x=1827813880;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=lVYvbqCbNfPBgBSvVP9SWvEcs5fR+tLH4hpKG/Btj+Q=;
  b=aYCPtuy49/NI6r9LYZ4XPLoXtZGaU4TSNwYT4S5d2An+lW25aXfjMeO2
   MJxHjwfzAUsNGC8cPb9q4b9ZhsJgqlPPwYOhH3zUSS/606PRCuqnnj8Nn
   vqiA0IeYKeHi19k1hJtgmbRO3lOYVpzoOkxrtXZDFo7XBJqHnjQvBpOEd
   XSnOXmkyWDslo5IG5J1eYAyTmw14FypJjpIOl9Hmp9XD5uvN0UEFeBnmR
   LvSaUf5ZL3rRc00+kQt5CBkupGPuPokH1p8S3sJu0EMnsocSzAnwDxYWy
   PYY4l08CJ8figlkqfgtqCj/NMThkRbpl5xmJ4mSPVwY3+wcvpIo7QI+7k
   Q==;
X-CSE-ConnectionGUID: 4TyixRnyRSqw9l0t7q46Aw==
X-CSE-MsgGUID: 7V4ruBrHTe2A/uF2nwC3JA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5268325"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5268325"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:04:39 -0800
X-CSE-ConnectionGUID: nj6dANisR5iOzKdl+QY9mg==
X-CSE-MsgGUID: X1KNV1sgROqerkQnT7ZXzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13813479"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:04:38 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:04:38 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:04:38 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.46) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:04:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=enGi8k+56THzJ5uwSZRi5jrbiIM9X0nRSW9qFSR8kapJJjqYbjwXj0ujy26cy+Ib8blw6CmBRMRe+L9aNMT7VocQzO0RfhdgW3nQ9JvYU9IMmb/SEsqZzMYBwU/jWfZMMbj/UeEidj2M/yq1umJ1Ki9X6iWUX3kZtzc4UlHlStbOuDfuw0B/LE+L8jnWqqLijT2ay1epptHoV+h+4AaycMgIaSCQftCzhK8KRsKTQq67gpkJCrfaEFWvch75j3QQUzDRn0BYLargYLCRa/ul3rALUOlvQPc3n3dxu5Gh0i/8/3+8KclhRjFGyLa2vHbK6AQEV1wd2CtSGPs3ZSxdtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lVYvbqCbNfPBgBSvVP9SWvEcs5fR+tLH4hpKG/Btj+Q=;
 b=drpq0iW982RuG7ehPyiidrCyEcAGid96doYR33qgOJTGkE1CNcxzoLRnXE6xYB28jRoUHLkxwz+VXiqKl18G8vUHy3nxpUqbqyQfvtpqJGFOsqxyuKxZTxelTmtkg5LKFGYfaNZHsrV0Fmo0C04yjH5u1o2AR4+b18KGoY1jZKQsgCnSwMI1oXLrN7sA6NxFiTSYJaocpXy9TChR2nzqpbhl5mf/ljmZnmFL4+DFX+yEhkXevwV3eHQ3eZoH60l68SPNQOo5ny3dP1skGcesuKfyJ9OQPJOwXhxY9FVwMuE4zMnBOqY3KYJNbmpPXlNGgeusJ7x2uCwKzRfww/A9iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB4844.namprd11.prod.outlook.com (2603:10b6:806:f9::6)
 by PH7PR11MB8527.namprd11.prod.outlook.com (2603:10b6:510:2ff::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 06:04:27 +0000
Received: from SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb]) by SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb%7]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 06:04:27 +0000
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
	<patches@lists.linux.dev>, Lu Baolu <baolu.lu@linux.intel.com>, "Jason
 Gunthorpe" <jgg@nvidia.com>
Subject: RE: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
Thread-Topic: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
Thread-Index: AQHdfLTlYMhE9mnnI0WKkt16X0xf17dK3jPw
Date: Thu, 3 Dec 2026 06:04:27 +0000
Message-ID: <SA2PR11MB4844593AA0FBB3F61577767F8C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-10-aneesh.kumar@kernel.org>
In-Reply-To: <20261125081121.379481-10-aneesh.kumar@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB4844:EE_|PH7PR11MB8527:EE_
x-ms-office365-filtering-correlation-id: c7c50802-728a-4db8-0220-08df510349a3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|38070700021|10067099003|56012099006|11063799006|18002099003|4143699003;
x-microsoft-antispam-message-info: ZgA/PIwBkP81Jbl6IND9hvP5jXXTAQjuK99YP25C93H2lry5qbMzZ3tKxK3kssVl59rvg8YX1kus6Zx5J3SWTGiGdBK1uyq5TWvQLHjtH5rSy7GAV/zxXsk5nvtcBuljCVGTy9l8pqnlYsyPaikbjW8x9NcaUbSiqATbm1B1ge12/tZdeIp8WoVzykX68+8US7+B+YHJnHM0DJtIbqZJRGii9Z/G5NWueqjLvxpqiHPyzB8okFVQz+sG2u1CWqAPAvKL58jXbs3VeSZ2V3z+/TFqWY15lDdk1agyjYPGbuYINxbVBPdaLS+zy4wi72Eq7BBeujoWDyi9PFLLuOinpjd5EZ2OfzvZkO7a1k64A3iSxx4WnZQe2yXxENI04TTJTLzormAfFq2Js20fAc7UdA0BHp60LODDXeRPewjUadhvyjKXL7fCfYFTbt90Q+bgcdip7WPqWXZSLfqEPgOG/9Ymt//gOfaUipv7zDmrbVaP4oUIR0v4LYIwoFYOfgklo4MGzU4OCjlj9xYsNkZCsYMKlSnFrmWCcWYocu0riPxzlAVz17mqNBtPunBijvgs0FDMAzk/WckWmvlpneqkZGT4uxj3MZtN9wCJRDpmezWwXbkDVYweUYSl4ZafpOutetVSek1JMeJlAAWhzt4N6qyWld/i9ZwOyl4OVtomDwh7Vg/TE1Sm0oAujqWdrqTDTGXQ7KBtMJ4XjMHUanGBH0e6SAExipfOvXGzhiM+I1k=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR11MB4844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(38070700021)(10067099003)(56012099006)(11063799006)(18002099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Uzkhqo0lbzc0dOY8c58xMuxGTFWniHiABj2vOzx7NhEM5U+is8LbaUwiQPCA?=
 =?us-ascii?Q?1ZGZ8B+NwLDLKOwxzelSuW4fgiqtOgBhbhiRHHlUT8QUJMM3JoxTPalHGoD2?=
 =?us-ascii?Q?KAF58CwB0k8SmOVm8n/+V0uEZnJRJqnUsNMMepgdDPHE2GqBYp6LZVazzD//?=
 =?us-ascii?Q?1PzESNHt2R4tUYA9/ZG2atpLl8Q+EaWf5yps9JohVC07NenN0JnNuGFk1SRq?=
 =?us-ascii?Q?GNWCxcknR3XoQxsNQ0387Y1q43HAP84szsq5zH7TDmylu278O2yplT9uAGP9?=
 =?us-ascii?Q?c7ATa8yEP99S22iH0K+/a7OLrYNDwQz5YH8UIhhgfAFgmfPLFbOOxMVHr6it?=
 =?us-ascii?Q?yrJe1elamvi0UlOU0NBezjjKvI6teQrarmDnwHNuR3v6QaMEmr8QObqvqYyS?=
 =?us-ascii?Q?LK5Lr3DQpVk4tahgpbM4Gu9KQMwXK5GNSrzpnlQgj67S2WxwR9fadTjPuaLf?=
 =?us-ascii?Q?yDeI6Yi7+H8ZK5BcgxHGfXurlgkYP48UJ9evIPGH5FqkxDbup3FR39wB/5qB?=
 =?us-ascii?Q?aL8PrzMsIrQYHTqRSUnqBS2IEuAOmFEoEfIWbrHgKn5LMDZyFzgyAmjMUVyL?=
 =?us-ascii?Q?KoIZ0Ao2R4SEW48CmghXNDfIIunJZFP8hFJU+253TF71/p+TTXyDfwyAqIj1?=
 =?us-ascii?Q?BU4vYf0FVDKFWbzOy0gOi2rPrdY8nnGS2muY9iya+kQjxBMKCh3l4GVDWimL?=
 =?us-ascii?Q?8gPbm+UGSnyXErGnI/ctQdKX0p340AylgAOR0FyUCXV6nE6ceifioUB90+8I?=
 =?us-ascii?Q?awp0xuTugWP05/CfVVzSUDr4jbHajl+CNAp2kkBy6dJ3G/jkI9QUbuQUcVwg?=
 =?us-ascii?Q?coTwlKCZVY+IsRc/nzyLaGhvpIOnz5kpTKolGhOy4uKT1NVkz7BxkcsOeRc2?=
 =?us-ascii?Q?gwIAvq2t7ILtsyvVVrR2SFrsKWifI4rD07j2JHPvgooEEHi6LU8yZw1HcfVS?=
 =?us-ascii?Q?u+HfDI2E23cMA5WBEkaPHe1k3682pAOgkZxeKI3tXmCNmCWOtzVKulCQTemQ?=
 =?us-ascii?Q?NjgcCQNmiFfWFPgl8kBZ9xieBGOWkzu5S2/oe9kaItyoPbxVh50r+i1UcRWY?=
 =?us-ascii?Q?OYOUFb+upGyQY+aQbwPmI2mstRbNYy6PmY+7svlwBLIGRoA8vmUAup5c1+1z?=
 =?us-ascii?Q?9ijjEuqIKsLMWYoEoNT17FWRH+NgRdC/r2D9HfEtqJBASfa0UzMkgEaCymEV?=
 =?us-ascii?Q?wB0atX7q+90dCc1jO6l8b7kkJajLAr/hGvG4VZu5nTCttdrj2tf3Jp5tpJLV?=
 =?us-ascii?Q?BTr1AzvABcSSWTeRQJWMRQBzNrBzki3UnkdjQW0TxXAEFhis+YBYJo6mQmBn?=
 =?us-ascii?Q?thXxAzk2EJGzZdJskvujCPq8HGkcIAVY9EaVPe9Pt1GhqMEZDjA44u8nEEUI?=
 =?us-ascii?Q?kjPDiNXGmUktdcCae7ccNXApAeJmEMfyrehH3Y2FRoc2slE64K2EAcXavFU+?=
 =?us-ascii?Q?1muvyCOUnBh6NTCJ4q+xxPN4DL7oZ7Tf/7fj5D37QZd6eEdh7VzAiQDmfx0z?=
 =?us-ascii?Q?La/O6299ZSp+CyiN/f4LO/fNb4Og6UOrke4ByG0Pd/mpgLmcI7OwYD4rhBxT?=
 =?us-ascii?Q?QgL6n+F5o9MLNo/a0s7DHoRj3WV+Idc0T75qJXiNVkKC1qhV1DQWPB19WYRI?=
 =?us-ascii?Q?nWtHeJsPblmYnwgSyMFFeit+oq+RPi1X3dt05zaMD+tqbmZl+/MH4VtTpeja?=
 =?us-ascii?Q?LDkR+UE/NrdSMDzZBOS9A4nWy8T8xCA5MPcmb5LxURGACAe3?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YBYxA3elRP/R07w2AFVcWZX629kpNhIXcFunO/Kj+51q9Hmx4w2d6w4tfD920wXftyqi5QrSl5v874N9A+pkAwJf/X9SYROuyLTQGXvk3KNDs+aYQI4mFSSJzT0ygFsCnoJgLH+suCcVLxXCyLYa7KqmLuB3k4L8KzD65jNWCSAWU3Nlr9dTZtNz90cUHQWP/KdbD6JUA+au2wbRYstX/f+jiGjMubMqDxXdPFHulNeYjVN7nLQhw7FCmjFJVdr0u8jRD0oQVlK82sO0/YcT1CL46B86w1AvhpEAUWRd5AiYpE+SDVhYLOLG0tFgxuWRkTXxgyKEpNPgZaMbS/ABRw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB4844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7c50802-728a-4db8-0220-08df510349a3
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:04:27.1068
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RcWqVizzV8zcIOJ533Lbyz5DG9WkXnCL+4IW3fz46f011o36YUG4Xm/agTcYsOy7JyqDG/RGmf9r59yhW8sh6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8527
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_220439_669794_B9B45B3C 
X-CRM114-Status: UNSURE (   7.85  )
X-CRM114-Notice: Please train this message.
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
> Guest TSM requests can now be dispatched through the IOMMUFD
> IOMMU_VDEVICE_OP ioctl. Remove the PCI-device-based guest request entry
> point, its scope enum and the corresponding PCI/TSM driver callback.
>=20
>=20

IMHO since the legacy interfaces (this and bind/unbind) has no user we shou=
ld
simply remove them immediately from upstream kernel.

