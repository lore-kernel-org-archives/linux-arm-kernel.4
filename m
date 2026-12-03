Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30AA606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:28:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GHWiFR/2;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=goHrl7l9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RU+eHeGjR6NknwP3W0Tu7ZDkI1vFuhBVH4ef3HbsSTQ=; b=GHWiFR/2PhCj6sOTj2zlnfjoyt
	TossZsq1wNDA7sXKTTSP12xdK3L3U57veU6yX08rtAyb6wTNy/q8xvc03sv0YTK/jp0cFdFkTlMpY
	MY5mz2ZyMykmd0Hb/mS8ZYJtuK3FxzGbh3X6HnzpO4CqMEcPiaOgnYsBY7GWEmbn9glDezb0OBTdQ
	V+IWi8RpD9f+Lj4uV1JOAEHoiKd6YgwmEW3Pp/1MbQLCovB3wArEA2taQiwwJeSZmenzyADnRIZC5
	IAxHFLGpo9MmxdjcpgnZKT6/1nYef8voOkaVEtl8n9OocdYF8wYEWQP0YCS+AGg73Egr+ButQHv8Z
	mnxstToA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Ah-0000000Dqp2-33U0;
	Thu, 03 Dec 2026 08:28:07 +0000
Received: from mgamail.intel.com ([192.198.163.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Af-0000000Dqnu-3VSS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:28:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796286486; x=1827822486;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=RU+eHeGjR6NknwP3W0Tu7ZDkI1vFuhBVH4ef3HbsSTQ=;
  b=goHrl7l9WJFf0hZFCf0lF+xjIixoJOVtF8jjUrDf+xME6AIrehLKzit5
   duWK49WY/R7PyxuViPWm1fEyzQitKPM6cyOxZJuQx2CCtME5h6NAgpQ1v
   9j8iQM6eV04Ijzp7mG5TUf8YL6Qk0ziOeStyiwruNRLD+hKGVfHIJHTo5
   CxJNNPMnQslFjKclYpvupiEqFHZct4jqb5x8xMujIVo0tBHN7fio1bnZn
   jOuQVflIllEbt+5ZCA1E2TWHbZHRgARcDdaGcZkWLbZgWRNwXtpDcv1Dk
   M3DZHldF52oQMeXaSgNyMHIRwzgMSgA58LMSNxFPprLItIEHCkXzv3Ovt
   w==;
X-CSE-ConnectionGUID: wUXCE+OzRsSsP9oZiP2w2g==
X-CSE-MsgGUID: BBHH+4YLSfq31yeocJqjpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5096966"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5096966"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:28:05 -0800
X-CSE-ConnectionGUID: 1SP8vkohQKK00HB8noYiLA==
X-CSE-MsgGUID: JFoCJxUiSEa69bxwBYtpEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13953790"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:28:05 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:28:04 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 00:28:04 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.37) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 00:28:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rSYOhxQ+fPqM6lcaIH7SAOukTG7JElZ/+uvJWIp3fLuOSPh8ot3xFdSqdNxKKtYsr+WrkAcm597dW/OPEDqELP+CggGO8O+XjbEgKJlrHtWN3IXOs32oH1k1LDDiHHjczAY54Xl256A7SWe9xvRCIktUdqVghjy6lqNKAdpdbb2zKmwpQ9YSzTuO09YODrte4ogerfO4m0uTU/dT7v+MxbQQIVHnGRkU3FOS0yxptPddgMBwlVvXViDTBSyMKns1ipND3ycq7EBjXoLKrWQrc8iRX0RmVit3APtuGD23TIJ6YL2jfrDx98Garln/yalyCckHSAr3uFzbHrfjxk9b6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RU+eHeGjR6NknwP3W0Tu7ZDkI1vFuhBVH4ef3HbsSTQ=;
 b=ImaueT36O8ZVM1NCpbrB0ZI2WE6UWnaJz87FgZwVzsJ026z4vO8Wjw20XH7DA6FpUyXpHEVKPy6Rgl4ahsDJDG7s0ogNnGmZuI9E6asAhtagaV7BHYNoMJelOXJ82fMQaiWixdrrwAtsLWxvIiVLAjXwGxByfOJJdI8ScFTAyKsZ9DyUMNzDh7OjHY+BH1ACzUVz3srZ6QHRo7U3PM6UbMt+HGR8zDJRpA/I/zlT2A5gXpV9/x5xZpbymcYO/9tff2J9MW5vfOcrlyrXA/iN1QCdixBx41Beap5RHIpeQaPk/d/hsWgoa5QeA6pfF/JlQ6RTOLOzVQaG0ekFCX9Vhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by IA3PR11MB9087.namprd11.prod.outlook.com (2603:10b6:208:57f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:27:59 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 08:27:59 +0000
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
	<patches@lists.linux.dev>, Lu Baolu <baolu.lu@linux.intel.com>, "Jason
 Gunthorpe" <jgg@nvidia.com>
Subject: RE: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
Thread-Topic: [PATCH v10 09/18] PCI/TSM: Remove the legacy guest request
 interface
Thread-Index: AQHdfLTlYMhE9mnnI0WKkt16X0xf17dK3jPwgAAmXYCAAAHUUA==
Date: Thu, 3 Dec 2026 08:27:59 +0000
Message-ID: <CO1PR11MB483595B98783ABE4A12A15FB8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-10-aneesh.kumar@kernel.org>
 <SA2PR11MB4844593AA0FBB3F61577767F8C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5ay0a63hfe.fsf@kernel.org>
In-Reply-To: <yq5ay0a63hfe.fsf@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|IA3PR11MB9087:EE_
x-ms-office365-filtering-correlation-id: d3c1b181-e319-4ef8-e0a3-08df511756eb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|38070700021|56012099006|11063799006|10067099003|261022105027099003|261026140227099003|261028144727099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info: ppo7mAgWiTPa9l2TJ0UEQKwvqVQC/Zh83IOQhk61gWs9wnlEXvNzBlfVeON4F9WW65WMMpSzM3gOazzQkvbV6p85BhP4MVrm/xUdmuFCvspsC+ouG4pE7yvdmnG8IWXggdyHztzf8Vb3yB4eBYpt2tvVv4fCiWmnos+9IDYwm0mrLF54v86AzfW4ylkiu93Co1/m8Dx6ewXeLxPEnfnnpbDSFFturKii953EwbAr/j6T8XDogQl7OfsWTZneGot7GzUWObHW9wnIpakRZJYAeQUlqGy2zXTDWLe5j4lXYdJmXvvoeVFL2hqwikLjGMwf830H1zA3p8w9bZyZuw57ca2Pmrqh/8qGjIa1Jxdv5H3ViEObDEkOFIN0lKFedcjfUqWIqWxcooBbgGAhROW1XrOe9jb5P4/eHGnpdhxiPerUzoPrzFFUggjUBvjACqwNHIeOZMSe5I3zOKf/5FI2x2pRJKpVB0zUIx8QLiRm4ToaqFjW1fkfStM5iTTvJoWxkYXWDO7mMO+qbUslpBZs3oZJaQQ1x6wMd/Kk84CR0yPtnQW6i2VE1f4jSEy+gL1+NG6MvNBPoGPMGEO16q8vAs7DQc6FR49XkKx/AiaFMHHQnWzR6QFD5e0Zs56LUOwrjFDBukXTAA52NjORSxArUq3wCkNkDOupDMjGclzPbPjK/zAt1qYBEzciKUE5Akw7pocxLFdfabaqUIQK8tqbF6oJIPbLUOW4BWXoy+jcS6Q=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(38070700021)(56012099006)(11063799006)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?qfurBsi7+mcv1RVEWBT1PSG06D/yuMKQufpxIYi/F5xvRisyRNeBWGzek/ek?=
 =?us-ascii?Q?RugOMTKN09qq7sD5ie53wNk6CH5bA5/30rHbha8nWK5+bEIqU8RfMgDuqbtx?=
 =?us-ascii?Q?ZDECNQkGZ29tHPsCTrMNXS5eWDWVTvJPBcA5pNW3Ot/GNTyjyLrMVyeGzaPu?=
 =?us-ascii?Q?678gkHaK/o2FCcILC6NxwYUAtM+9xhnXRMy8WANQEBRdsKwjFBR2f4KfMqHw?=
 =?us-ascii?Q?eb8DR/1dHyKqv2jdRywuC10FWOGt0Ys1kq8CKnyDvKlAlC1aBl5U+P7vdf/M?=
 =?us-ascii?Q?SroGmhA06xe38M8aIW9wAf3RLayY9hSTZpju+kJIaYdrwtUIeTUidlmITcHn?=
 =?us-ascii?Q?T/bkcvgH9PUiOfhR5i1wYXV4+/yvLjZT/LRKgLtSyP8RYxI3AxVE48lPteGO?=
 =?us-ascii?Q?RhPCgPvHZsk+mB3iZyz+F1ozMuEjTYW4qkumpE6C5H4pW6iJ4XQERFCHDVYG?=
 =?us-ascii?Q?5uVEIuhxrWaEWPrg9/4OLluYT+lBtNgXU0mdKR+yDcFqM6amD06s5BED+/Ts?=
 =?us-ascii?Q?iAQE2WAMetB1pDvNFqNsPKjO0vdYJ9Gv5IBtQZ4lgKAPBR38yYLIcvc7PNmt?=
 =?us-ascii?Q?VJH8fMgvEcjWsUlLd6Y2JUMl1GlnwcYxVsQFoWcijm+V1dY+7F0jhXQMf9RA?=
 =?us-ascii?Q?XjpqnvE/opkQfTjHymx2J91Rcj+9xAeTkBwmffiB6G4Cz+103rz7jo8h4Usd?=
 =?us-ascii?Q?lzuDBDM11gEn+NiK2laTUkT6+1xMSuDEsrO9ygxs0LQK4Op1oR6os6FQSty9?=
 =?us-ascii?Q?+C1h3rzrDvBCA9dFOu3ZbCd1aKn6Kbb8uAWXHV4KgmZklLJHJ6F+Vjaz/u+k?=
 =?us-ascii?Q?FaCrMYzzeWNqrAhe+wzUHGMf5jFbntRP3gCyWlO3NkrZ0Xs2tT1oIYma0Emm?=
 =?us-ascii?Q?nXMfTCB26/2PaTnTD4YR9kgp7nSqT8i5zvZn6n16SAMlekv4hXgTD0ZH0VEE?=
 =?us-ascii?Q?+JW7+o4Up3fYHC6YQPqR+h48EQS9ORxQmfdUp9bZIEibKsjHOVQBtWSkeU2x?=
 =?us-ascii?Q?vjPh4G/MRqj7t9cuVuVSvrq8dY+oIO71phplsK24mqKp62t3RZAWzvitwRqo?=
 =?us-ascii?Q?XWJiCiIErvAPFw7bPzu0yPFGBUjT4dNc6O2jnQAxxIYc7O6O1ngEGcTDZwZy?=
 =?us-ascii?Q?UsydBPL9gCJM7Qd9nOZlghzC5dnugdHyfHN+Sz2kUi9kZJO2VH2w52LZwDVr?=
 =?us-ascii?Q?bX5OPvIb+NlUsQRG7NZ3/7lpV7RYhUK52N2aFA8JbZeBqexK9bW7KZAGW3Yn?=
 =?us-ascii?Q?vmAsET5+5ae55hQ24aLkkeuTatwfIgMnY45prtHId0uuwGiX9bVVxStgXRaE?=
 =?us-ascii?Q?95nm7hkcvTuIzK5GtRQJpsnVWYUeZHtRqt/wgGwXkaUXVfERVMjqy207kXrb?=
 =?us-ascii?Q?CfO7CtOl55u2OgaG/12rr2fYSW01wrG/ZxXgTPrWjwKu2tZzFJrl130iB+y9?=
 =?us-ascii?Q?+IwYdntqpx9LOOf9DVGi1M8nOdP8Ll1pSJGrn6/GHD5rp3DScGUSTWX1E8nt?=
 =?us-ascii?Q?rDSKKqntBcjt6PisJker/jLedR0d6+qVB1riM2abIiX6AiSc860ERORYYstR?=
 =?us-ascii?Q?hl0NgMszXJ9e+h66MH3QJBNaL4LS5te37/4gnd9Ok8qXay32CyyBeYQQge3u?=
 =?us-ascii?Q?gUNb90DeqhNPEUhOBrnLx8/rV+3e2aoj5C6EEM3BHXkf07QtwlL2WHSbPaLI?=
 =?us-ascii?Q?d/92mwoubAOF7rPwjRiHPJ8lhdih5I89ROSdSfQ9keCgvYC1h1FXywlz/yBP?=
 =?us-ascii?Q?s+yqmirAjg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: RblwCAd9UN5rdqk+q1aijWX5Z2rCAc213CUsetiDaKfBAfuOTm9bliv5aN+Iw/0UGJqiiJxTF3DDyPzenXcaqsqplsjjNUQP6TGQCB1zSxavSYe8MuGxzgOehdtXpNkv4EOMWMH3izfAyJIVP+NR7gZyDZLKkTvDGAtFbA0NzC/Dmp75jTy6clwU7ztbvk/B9NY3x9mPfLecK3r/taFLH/5h6LnXCD60bfnDkyv1gzJxajWLXdTixXlUjtnJjXKFiPgOg+algFs5OWFxRRPWBQwJ17ArNQVK9TVwCUN1cRHdJO3GutWfL33GQ4ymi52pwxsHhkDIK5aw2tlwDynWSA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3c1b181-e319-4ef8-e0a3-08df511756eb
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:27:59.4022
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: H3uZXD5ue3n/E9v0775XrlJ0fInUFG4zRzLjZbGaMsH5ygDVVmvkkAZxg3KU2VUS/NPD9mvXpy8ZzKZI8C0WPQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9087
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_002805_901170_478FB9CB 
X-CRM114-Status: GOOD (  13.36  )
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
> Sent: Thursday, December 3, 2026 4:19 PM
>=20
> "Tian, Kevin" <kevin.tian@intel.com> writes:
>=20
> >> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> >> Sent: Wednesday, November 25, 2026 4:11 PM
> >>
> >> Guest TSM requests can now be dispatched through the IOMMUFD
> >> IOMMU_VDEVICE_OP ioctl. Remove the PCI-device-based guest request
> entry
> >> point, its scope enum and the corresponding PCI/TSM driver callback.
> >>
> >>
> >
> > IMHO since the legacy interfaces (this and bind/unbind) has no user we
> should
> > simply remove them immediately from upstream kernel.
>=20
> Are you suggesting that I send this patch separately for immediate
> merging? I'm not sure there is enough urgency to justify that. Why not
> remove the legacy interfaces as part of merging this series?
>=20

Honestly speaking it's a mistake to merge code w/o an user. It's dead
so removing it is always welcomed, especially facing AI pressure on
reporting so many bugs nowadays...

