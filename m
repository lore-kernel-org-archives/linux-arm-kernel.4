Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C5F606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 12:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vcBFYAux;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B4br6/6z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sioZpeczgwK8cCBZ5sfvcEoajDkkqGi+WVy8VfCFY3k=; b=vcBFYAuxZLwBTPVTSEnSN3Fc5Y
	BFDJqcBGIUugEHi6DbygAn8PaR84KwZR+m3Vqyx5y8JkxnANZ36UkBCx0AdNbeavhJsrD9LvU8YFi
	m/sXOgvGgFNdhwoKdaTVmby6IjVzhkV3Q79C9i6NzdnGcQZBUot4Va3wTUmBAyn1OBbrXYtDpJWh/
	/yG9FmVBzmeqSqIaXtbosf5YOmYrmY2HFbFK0vCUQah8LRnCLWT4hEgTc+JZqINvS45lAlLJ4Af8x
	oEjfyCaZlV/p5wGJXUb+RKAXC1i18NbC55tQe3Q/ph6XSi0/rqWmt8SzREzt3Tefzme3ca5UYiSHH
	udXxHW8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeteX-00000004oF0-48Ek;
	Sat, 19 Dec 2026 12:35:10 +0000
Received: from mgamail.intel.com ([192.198.163.7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeteV-00000004oEM-0jZC
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 12:35:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797683708; x=1829219708;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=sioZpeczgwK8cCBZ5sfvcEoajDkkqGi+WVy8VfCFY3k=;
  b=B4br6/6zxc3aUJo7A+y/eJiRagrS5LUl4SVPYRF4gbZdyYu72RAxsBb/
   q5So0I5tMTGQ09vQWxeG0xFEvf55bXceq5O0AvPicAiI4zqpmXARoLg2b
   RP9a11ZUqoiXf3IQfBwVYcovtoPyESeGpD3BgrctTvQ1gM9wBCOL3MBMD
   j+UhTERIuxRnrv5auVo4FIdeHddzgfMG8Tw9ZiKEab619amLLU3n3UDKJ
   mN1Aufcyw8SM6HCFu36SrfYotOkevAQzCZh1BolWfsb0bSo00m2SMZkN7
   lAHRlTGS+3swBl6Vb8FN2sYNfg4fzVnWbqZF0i5rCAFIoOicNfEjUG8vl
   w==;
X-CSE-ConnectionGUID: e15vW9veSmei9FnBNUyB/A==
X-CSE-MsgGUID: yq+UHEL2Sc6iHSyZhl0pHA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6692677"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6692677"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 04:34:59 -0800
X-CSE-ConnectionGUID: d3jPKE8zRfeVJiFet4oyXg==
X-CSE-MsgGUID: 0DUAIy91SOuwPPsr0u/PzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18179391"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 04:34:58 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 04:34:57 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sat, 19 Dec 2026 04:34:57 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.56) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sat, 19 Dec 2026 04:34:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GNOoO9KekWZyZ8b9+phw5Ou32Bds7VlG9QmmV7edpuzZKVqsehbRuQp58WHiNnplkIbaX0N3Orsgg3463cQGyN0Ynj+ygrCBvjhwhZKJrhZocZvqkWj8kqJ9n/aXG20UaOSo7papaGMnFYWNDpFk+ZjKvdRf0AZiJ47XnEEcYUV+Iw9gNDUs4Jyi7fKnPDtR7UOTAaL3e7Vm6k0z5l6zG5kzslHSX0LpLOc4YyOaM9lVjsKZNvc9LGC8sHw3DEGs6RFkShd4a9w2+ZpH5JNTfeOvq6xUZCBTSco2N2Qe+kRCfAaLtGlg6FL/TgDvrHtqQwxDyKHsiFAr01GoxcbSGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sioZpeczgwK8cCBZ5sfvcEoajDkkqGi+WVy8VfCFY3k=;
 b=yfeuCMSx0SIt8IGnEAki8spGTwTtYw/HLNd5lMI/k4ESLIY8D3gkyagIDhrk04sUdAM63mOEY4diXbSiJ55ORQrmARr85Xv2X8PNP0aLYRu1J4Ut9dPnZ2FPf80obx+K9v7SWQgL/ir20W4JSLDMH5adOuezlsUMA1x7QolrFyhPhdERzlAyGyp8Z4TWNPGHTcbZh8IatJJneK8WwjqemZry0sgDkGvtdVDNnUtbICilpF+Mk5cnG3YdY6LKzNwsCFNWpPXnoM/T1VbTkdQzxyK9LSZsL46l2r0T7gBowWkKyibrd1dYC48EPdja0RYaof2wGx2w46Q2HLbbTrHKLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5493.namprd11.prod.outlook.com (2603:10b6:208:31f::5)
 by SA1PR11MB8393.namprd11.prod.outlook.com (2603:10b6:806:373::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 12:34:53 +0000
Received: from BL1PR11MB5493.namprd11.prod.outlook.com
 ([fe80::6fb7:3e29:db28:7eb]) by BL1PR11MB5493.namprd11.prod.outlook.com
 ([fe80::6fb7:3e29:db28:7eb%5]) with mapi id 15.21.0731.010; Sat, 19 Dec 2026
 12:34:52 +0000
From: "Temerkhanov, Sergey" <sergey.temerkhanov@intel.com>
To: Graeme Smecher <gsmecher@t0.technology>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>
CC: "bpf@vger.kernel.org" <bpf@vger.kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, "Alexei
 Starovoitov" <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>,
	"Karlsson, Magnus" <magnus.karlsson@intel.com>, "Fijalkowski, Maciej"
	<maciej.fijalkowski@intel.com>, =?iso-8859-1?Q?Bj=F6rn_T=F6pel?=
	<bjorn@kernel.org>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
	"Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>, Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>, Gerhard Engleder
	<gerhard@engleder-embedded.com>, "Lobakin, Aleksander"
	<aleksander.lobakin@intel.com>, "Ruinskiy, Dima" <dima.ruinskiy@intel.com>,
	"Keller, Jacob E" <jacob.e.keller@intel.com>, Jeroen de Borst
	<jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>, "Praveen
 Kaligineedi" <pkaligineedi@google.com>, Sriram Yagnaraman
	<sriram.yagnaraman@ericsson.com>, MD Danish Anwar <danishanwar@ti.com>, Roger
 Quadros <rogerq@kernel.org>, Meghana Malladi <m-malladi@ti.com>, David
 Carlier <devnexen@gmail.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, Lorenzo Bianconi
	<lorenzo@kernel.org>, Ankit Garg <nktgrg@google.com>, Jordan Rhee
	<jordanrhee@google.com>, Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: RE: [PATCH net v3 9/9] ixgbe: fix cleanup of multi-buffer XDP frames
 on AF_XDP Tx rings
Thread-Topic: [PATCH net v3 9/9] ixgbe: fix cleanup of multi-buffer XDP frames
 on AF_XDP Tx rings
Thread-Index: AQHdjy6qn3ArRpRr5UeUGKnaLt34GLdkRlLg
Date: Sat, 19 Dec 2026 12:34:52 +0000
Message-ID: <BL1PR11MB549322F3FC175FD676F531DC805B2@BL1PR11MB5493.namprd11.prod.outlook.com>
References: <20261218202953.3275-11-gsmecher@t0.technology>
 <20261218202953.3275-20-gsmecher@t0.technology>
In-Reply-To: <20261218202953.3275-20-gsmecher@t0.technology>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5493:EE_|SA1PR11MB8393:EE_
x-ms-office365-filtering-correlation-id: 58d7fde5-f9be-4b08-ebc0-08df5dcc7afc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|38070700021|22082099003|18002099003|10067099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|56012099006|261026121527099003|11063799006|4143699003;
x-microsoft-antispam-message-info: L0XMaAbjp7GWeDj7amtx5X2ZnEZoULqjTJWCAmQteEPizwgq/EeqzLKPivEHdjt7239otxEPJgs60ok3JoJub092rTqZb5HjrSBTSszj83JaUVoXu1W67KICTdGRD7mE0cQ1vhHBP25Pwq3JLgYRDfz14u6nuMW7TVvTvN+10t66WuKZ6H+Ig/5WDgCx0UiJ0Rxuq8hzwFXBf39drOXbQXWFJdQQKDMhgFbY4nTFIN/7Gi9FFC8AdLtPRag5JzgqbBBquD70f6vZI7aehUzRspMzTp+R8h5SQBr9SkDjH8Ps4lOFaClV2xscJKIRA69N5p6zKn7jdxFdYXHpm6v6HYBhWbQvvmHrHeDtFyL8EsOKc21JJwt6YZr9pfycsbCg56pSFpyuyLi8E1bO9x24WYMn/7XizYqPcaFQ9ynk73HIf+Io2gSaIsPYDv1bZlqwIWxaNLqPFgMz75NztHuFz0u/Fr96Hr1sWmT8xagWtshWtVZGqXtr1u9XdU2vCD2BzIuzw7BsaBOPvJZqk/pn2mf6kUG1gZNsmAe89p6Q69Dx3v3Dkt6COGEh2geMkfn7Z8vzrrl95enz1ha/e+Z9FIwCpWxY5Kmc/MHaru25UWtsCa1DEBmxVJBrVwK9s3a6vjVbs6+954fCfkwIYmXFCCIqI1kPiTuOd5ikBEBLepNkDb+fb39kBPBKc8Z28THZAL9qPb74+Ohe+dFYs+BzLOpiBBIGYRTBLrqdiddK8ow=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR11MB5493.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(38070700021)(22082099003)(18002099003)(10067099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(56012099006)(261026121527099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?f3UP0IIi2IYj9okvsdS4rBewEf7k2hoZgLs74LPGYAPl3NWf5rh34kvULj?=
 =?iso-8859-1?Q?IXKLyjIbUCQ9y67C1kc0dsdY7FEKDChtmYcTF0C8axpd7tP2OHEtsuNOVS?=
 =?iso-8859-1?Q?MpY0Nd5s8qd7CrGcyef/iNPWYUkwLV7X2GKyy3/vF+69ZaDODBZhWeMbBn?=
 =?iso-8859-1?Q?mItzhd2zBb9sJhfYPka7RUrT2BaLWiYn6I+gL6A6BkkExdGO41vr9cqdoe?=
 =?iso-8859-1?Q?A1puYMfhhLQwXd/0I7qh0wj3npjGRXB5cVcQk4yiee3QW4FjElbW6JCoFR?=
 =?iso-8859-1?Q?w+uAHl6/lshhGc1TLEIRnEdsOptHqok+F8xpEFeBljt0ZdphIv5Map1u+j?=
 =?iso-8859-1?Q?Ykvvr3T22hGCx8C0tLNybjTidalu9ZiSL4K05/DcWNPgNPHRNHh1Z6u7B5?=
 =?iso-8859-1?Q?QsD1lWbLKyBkZJfgWBQctKiIY0SLgc3gHQvyMAblYaHV3SwSJ3K5fFbTGx?=
 =?iso-8859-1?Q?XkzhRkvu6mt0gQvtJJ9jAZmAzdeigIS0RafTDIGrgyn4MVpuQk8N6BNf0q?=
 =?iso-8859-1?Q?ywhScwOvzMbdsVVUG5dRCxyHh7hgGxtkVemsvOZ7uXIUVAELhe82TLeiNC?=
 =?iso-8859-1?Q?QjNJBokOpzGpZRkYwQVhhgP6HywwMPeNoO+sW3ea3a+A+FGccIYZv4bV8n?=
 =?iso-8859-1?Q?q2/9Ii5Kr3kKIjWKzhOclOVzdk97WvTVKIz8p6X/H/YFVSW+wn7p0AGiMF?=
 =?iso-8859-1?Q?de48pygv4JSp9DN0L7ndLH+9tIXULAUgnP2pQAZwnJwww6s66vSIXGl7gx?=
 =?iso-8859-1?Q?VPh7V90fWY3IMRq0IU7JyGVPCKVRuMAVPRXNUBDwT/D6/SqHsXQpwAON/r?=
 =?iso-8859-1?Q?nc6fgX1gNIx8YSvbCf7jEfcbzKBBsPLILJi/8g0vLnsenocVO33gzhkvze?=
 =?iso-8859-1?Q?extT0ZVAncGnCA+YsJDRDWvySqaHkpGJS50CGz1uK/DdnwSk1hYnXIpnDu?=
 =?iso-8859-1?Q?aBQaX/3/jKYSTMKogLf45ceKGEaNgVi3NCDh5lWxzTO1pf7fdC/utTJA6j?=
 =?iso-8859-1?Q?oXhUUFlaO37Xk+bJRRgMOpwBzU4s8/HkG3IljqQb6nYHPzQ2xC+TgHFize?=
 =?iso-8859-1?Q?fOnXNM+LOCmpW3OY+iJIaoCvTSa0JBfKibtnulNfAlXPlpRN1dJlv/e3m4?=
 =?iso-8859-1?Q?RvGNdN1Gf1K8vmHbS01O8dodFTEKIATzj+AqLFRfDFEsoGJGap5jTZQJKn?=
 =?iso-8859-1?Q?NK4I+Mqbsu71tWc2UkJmAXm7z5NJN90HGJf57Vr2f0W68OINFoPNq/ROiD?=
 =?iso-8859-1?Q?DAXyGfyKpTvZVeFylty7+LCnzJ49KwjcKnEQaQxdY05yjKaqJrcueRsdEr?=
 =?iso-8859-1?Q?BqFOPliIFFv5VheuML992ind4HuWi8bQmJr0wfuyfVJUCEE2l0aSW4Ce9A?=
 =?iso-8859-1?Q?x05joXvMPrdresKFRhcBP3kiVrDy156mTxmBQ/pbfDgNPNqm0RscsiPE0/?=
 =?iso-8859-1?Q?r4fO+3iTUVzud+al8iaw6XU65h8Ruu8jC3ilPc1NhCD4rmnivptnNED25w?=
 =?iso-8859-1?Q?6pCDTS2DQS68PP4Td9k4h8G2GNVEzN8MPL38d6gImFhzCxbAJf2A3JlecT?=
 =?iso-8859-1?Q?Y+Xfr/9z777VP51tqgZr5iUXyc9BBC5+nocWdRHORH5D/A0jBFB/Dw6EqO?=
 =?iso-8859-1?Q?DG81RPWIVkhd5No/diQ6RJJWGkhOZNUB2PyYXCliMbHcq0PPxDjm/Iq9pi?=
 =?iso-8859-1?Q?4/yzaZ+kAVpFSrT16dnB+obXQS9NUtRbiSbPIeU2UaPYS9RQe4HXZQCOUk?=
 =?iso-8859-1?Q?sIeNK3WH7wWFgr7Otcnlb/1Lh0dfaM5LyB7/KHNSor2p43G7JWV743aEPS?=
 =?iso-8859-1?Q?s0IONieiIA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Rkcj5GFoWF+TKD4RMmnpXUUS8Cxk91rBw26etZ/Pgeuxb6mj8fpGSSiMZn3YVlciD+rYYUoAJyoD6YkrTnAACryWHnVBO1QwCrU5fvFWK5xDxSea3KYcxkgRVNv033tLZJhhw74NVt9J8VfpQlgboNcr7kI/CEmcXkcooqViQ/4/lfLzls+oyIgChzlgzi2O9bhpGRufbDPEj3UExx2leXYEl4ZBeq7tL4Fogss7VeUqO0Vz4VsbGGkxSf7A3IW6q1ZsqMcCd+jwVO37ADRCVZt+ajaO9GKW46Vl46cy+GatXXSQnQaN4gaXtI0U2JlnARCeuFhkHIGkYqPjgpcdmg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5493.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 58d7fde5-f9be-4b08-ebc0-08df5dcc7afc
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 12:34:52.7936
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XLfrDyzBrEWs3isc364Vz9H5r7gjpw50wUKfZMLlKfkkaWZ4nAvPByaPrqcSEZoTWaj1R1H84wcdKCCoHE9yy7iRPCsvkFfYHMtBMGAw/BE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8393
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_043507_346512_CA3839FC 
X-CRM114-Status: GOOD (  14.59  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Graeme Smecher <gsmecher@t0.technology>
...
> Subject: [PATCH net v3 9/9] ixgbe: fix cleanup of multi-buffer XDP frames=
 on
> AF_XDP Tx rings
>=20
> An XDP frame with frags uses one descriptor per buffer, and only the last=
 one
> has the RS bit. The cleanup for rings with an AF_XDP socket frees the fra=
me
> when the first one is done, and treats the others as AF_XDP
> descriptors: it reports bogus completions to userspace, and never unmaps =
the
> frags.
...
> +static u16 ixgbe_clean_xdp_tx_frame(struct ixgbe_ring *tx_ring, u16
> +ntc)
>  {
> -	xdp_return_frame(tx_bi->xdpf);
> -	dma_unmap_single(tx_ring->dev,
> -			 dma_unmap_addr(tx_bi, dma),
> -			 dma_unmap_len(tx_bi, len), DMA_TO_DEVICE);
> -	dma_unmap_len_set(tx_bi, len, 0);
> +	struct ixgbe_tx_buffer *tx_bi =3D &tx_ring->tx_buffer_info[ntc];
> +	union ixgbe_adv_tx_desc *eop_desc =3D tx_bi->next_to_watch;
> +	struct xdp_frame *xdpf =3D tx_bi->xdpf;
> +	union ixgbe_adv_tx_desc *tx_desc;
> +
> +	tx_bi->xdpf =3D NULL;
> +	tx_bi->next_to_watch =3D NULL;

It might be worth checking whether these NULL stores can become visible lat=
er than the values for the same slot
that ixgbe_xmit_xdp_ring() has republished. On some platforms the next_to_c=
lean store (a plain store at the end
of ixgbe_clean_xdp_tx_irq()/plain load in ixgbe_desc_unused()) may apparent=
ly become visible to another CPU
before those NULL stores are.

A frame >=3D 2 descriptors long is reusable as soon as next_to_clean advanc=
es past it, and ixgbe_desc_unused() then
reports m-1 free descriptors, enough for a new frame. ixgbe_xmit_xdp_ring()=
 may refill the head slot immediately
after the next_to_clean store then.

> +
> +	do {
> +		tx_bi =3D &tx_ring->tx_buffer_info[ntc];
> +		tx_desc =3D IXGBE_TX_DESC(tx_ring, ntc);
> +
> +		dma_unmap_single(tx_ring->dev,
> +				 dma_unmap_addr(tx_bi, dma),
> +				 dma_unmap_len(tx_bi, len),
> DMA_TO_DEVICE);
> +		dma_unmap_len_set(tx_bi, len, 0);
> +
> +		if (++ntc =3D=3D tx_ring->count)
> +			ntc =3D 0;
> +	} while (tx_desc !=3D eop_desc);
> +
> +	xdp_return_frame(xdpf);
> +
> +	return ntc;
>  }
>=20


