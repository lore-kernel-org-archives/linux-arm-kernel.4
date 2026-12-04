Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B88F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QWJISFPr;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EpjJ/7dX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ugRCiAvg0wNpCojrMISJxzldjHTzoeROk5RcwwOZ46c=; b=QWJISFPrHtjO9fjQxTXbqq9weF
	NYAR69/LWiJaEHOkVpctZ+4dDpdZUunBwe+rA8JWytA6mNI5GACAgdKZ8OzW9yepvnl/Kdd3+UTs/
	bKwiBq8uuNLQS4NgX0gDEs+VK+NKqPT0oZdVkNsGjDPQnYHlW8nFCuYYYx2gGs+OBemnRTLiVkhp8
	wHjogUqaCYUiegscRBzVYS6LqEWWNlyr93dWLLxDx98GzpJMD52iRGOac8g8mvMbvccNzhq3xdn2D
	UOINMbAALxzX3lDVJlf8fHbgyftkssZzadVt5aE7vC+Z/faqeOpY7i9RStkViaH6hCklP/aHU1/0e
	jngoDq1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVo2-00000000sUK-3ODS;
	Fri, 04 Dec 2026 16:06:42 +0000
Received: from mgamail.intel.com ([192.198.163.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVn5-00000000sLO-02WR
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:06:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796400343; x=1827936343;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ugRCiAvg0wNpCojrMISJxzldjHTzoeROk5RcwwOZ46c=;
  b=EpjJ/7dXa1JjEkW9Zysrt5j0emm8HMaYWAz6djBoXzsiwgxN2+C1xZgf
   ivWhzhxidQWN5L+DGiFMIyAiKa8dOrDQ2ULAro3P1KR0IQMhkxXhauthQ
   FevJ2dR69bXnX7RlcjaWVpR9nAqJaHkK31eGZMeyjlTcr+IRivt4tIMTE
   rJFJDVsaw4ZcgkpNcNUV5E1CaXA6L5ViDag58kZ4/uCIcTRGY/CFolpwt
   yj/BzEO+HlV/KCt89D33Bl4W/DkUs8j6QWDOkqBh8HDvfeEYe5g80XQZC
   bHHr9VbYpNXy1GMwPhUp8TwKtNfXfloC4fgXcFNOpslxAcuroveayL8Fq
   g==;
X-CSE-ConnectionGUID: tSpMNAvdSzGVSiF9LEC+oQ==
X-CSE-MsgGUID: c9oofLhhQFyl7J+wilcz6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5292329"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5292329"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:05:41 -0800
X-CSE-ConnectionGUID: 60pOa2I0SEmko+QcpBji+Q==
X-CSE-MsgGUID: 3k2FsFI8SDmrs3jIZtYq1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14016691"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:05:40 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:05:40 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 08:05:40 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.17) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:05:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PO9MoJHssCcF5KO5Zl1llUlAvTmlvsvVCOlK/GtQuETmJqExSD4kLzGhXjoHr5Q9ZYxqTPIWzAv2R79RqB84UzBUpscV/t0wMgZC9gHkXSsBZtuCk6jMA8QVUsJOZ1msXpMvOslUyX/7+bwhsd955D9mSCksNL40tZGOmVc+vmgsp85jF6o45rOk1l1fDgZCraXXntAlT7UuBM5sxUug/vQ306im/Psv1LOoSXeVtp6OIhpMa1eO9RBYAu194cT2+hbwhu2KJDGam1qX6nsZxmq2zxwFvTUnvF0YuPm0M9c7MxbRA14HDQ/1Za8ZJVBaQv+OjtvtpBvmD6jOpZVk9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ugRCiAvg0wNpCojrMISJxzldjHTzoeROk5RcwwOZ46c=;
 b=DeeXG5ik6SYloanzxrsM500VIO5kPxWeYIEN607ycy4SYTz99+gBRa4pYpcID8+Lh6r6y3Kd1tgDhzST14zFNUM9A/J+cW9NPLGtHGD1bHCR4OJjFwWluqRemqoVdAqApKDsIYefxqzvdIBpCVYNJagBSIGZM5jVWSSijgMA66IvvQpgoRZdIJEPrJDfSTBgJ6omBJt+/wlIUeo4qhxcMATL0Z9jR52AKVNe0uXZrv1mOfxx502FdqBzNFnroXmxSIXllAVznxj2Orwbz3AuddH5BTrZuHEnLKEMdDukJbUZvQ2vxW44hJ0i5k0qwWtZ5KfQbcFNvWPs6KIBoojtaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 (2603:10b6:610:32f::10) by DM4PR11MB5279.namprd11.prod.outlook.com
 (2603:10b6:5:38a::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 16:05:36 +0000
Received: from CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de]) by CH8PR11MB403433.namprd11.prod.outlook.com
 ([fe80::b087:96e4:50ea:b5de%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:05:36 +0000
From: "Luck, Tony" <tony.luck@intel.com>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>, Stefan Schaeckeler
	<sschaeck@cisco.com>, Borislav Petkov <bp@alien8.de>
CC: Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, "Chen, Ryan" <ryan_chen@aspeedtech.com>, Billy
 Tsai <billy_tsai@aspeedtech.com>, "linux-edac@vger.kernel.org"
	<linux-edac@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Thread-Topic: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Thread-Index: AQHdg4p3ZZQhA9iKYEaRiq+fLgyRy7dNCn5w
Date: Fri, 4 Dec 2026 16:05:36 +0000
Message-ID: <CH8PR11MB40343352584477366613868821FC4A2@CH8PR11MB403433.namprd11.prod.outlook.com>
References: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
In-Reply-To: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH8PR11MB403433:EE_|DM4PR11MB5279:EE_
x-ms-office365-filtering-correlation-id: e15869b8-db75-45a1-08d4-08df52206f1e
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|18002099003|11063799006|22082099003|56012099006|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: ZI8TEsw0pTidc2mAtRSTA4rCrbPqfDcAkPuOGtNHEab7M66/P0So0wv0GZ+GT7/Gc3YrNKpvTTbdHPg30beQMvOlZoZWpu/2rofupNFtc3XsZkym6OQc2Rgzh2b2Ytk1CC4dr9oI/oV5aS4H8cdgEFPd22PJh7vHdUmtbUCoBVo/x026I/XElySdE6jneoK8/vBXXEUy5r7CxpKUA+TiyzDfSslkRxolDHhV1kVsSxYdL+XGmmjHl+8sTEXr6TaNIB+aXcAGa9Myv7ljYkoJF437Ssve3ApOFuSrHT1SI8H7a9hDJU5D/HfWsWd8jExnOflUcu0bra20nFSRudhGmXFUy04usxtS9OikQN4hUYVV/1icolXmjIC/stml4BkzDpR9ggjCAkAzd/a/m/SPIo/7fWxO9n66qkXyF9FA8bgcrbx3kYW4u07B4R4Z0K+sGHRkT/w9sscEb4lQ0pUDglUv0i1v4FfXsMv4xtCmwBh966CSOeb+YRlX4NhyVKE5IgeoWEOcVPnrnXpgpvLp+CtnPcQDe8YkGrj4iaUoohpdF/loq2qYIKATYjyB1R6jj5Ug+XicAbrRM7BTkSP53XvRSd1zBN1FJY3dIeI975qCCdo8csVZuiOGLlozl45kaLTHIfVqgWQcmcTy6FcRD4KMCYBpuO9FRCIt8JZvmIDCmUbS+xCf0cnkRCUl4FDlPOUQhAOZUWxvAvrIt64oTRZac6wH+inuS8cmazhrg1M=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR11MB403433.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(18002099003)(11063799006)(22082099003)(56012099006)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?i7h/W9Qw2moN+dFwFhFd9ezTSyB3k9GOJqSHMYrTff26lzbaqfLkbL9v257W?=
 =?us-ascii?Q?I0990Kk8xk2BWmGMFHnIw5Is8TyC8sK9+HwqHvR3K5DffUB1AFgt/qfExkA4?=
 =?us-ascii?Q?qrmG80SkwRegNf2fwePOdtTUTgk+2bw4inTWUBf9AP0Yb7gK/xsV+JZTZwH6?=
 =?us-ascii?Q?0JsZHMFdl5zomt2vsPITvIg/GFOIpzqPHK5tw4yCAxlSZImheONKR2Rn58Dx?=
 =?us-ascii?Q?U9jof1f3QoP+Z11b7TnMGDmFVdDUcjXRVmiXC6qNcAOsajXy/h8fF3WEXu0m?=
 =?us-ascii?Q?qJZf6UYGwaz/74IlVtHSdWhFOE63ATqWJQsDLvSP9lPaKC0Fx/GkrB5V9Mjl?=
 =?us-ascii?Q?YEV8yUwZUxkBDZ4O0BW2z7wryaF1cjBcy2mIeWHJpOykeN6tTJ213f9Y3bbi?=
 =?us-ascii?Q?pq1RbCVdz4I6uO1lj7Zwbuy6lvPpz36XZpEr01v1r9UvY7EjU0IbvRzNdQ6o?=
 =?us-ascii?Q?01smUdTGlw1Dz9JudDBNd7C1yiPYEJIveypChyKzjck7zmsimh+GmZNKRHzE?=
 =?us-ascii?Q?EUtNdAm4b1pgQSoMqgsXCiOc5OFl9zVUt3JXqGKTBx7u0agTO2iV6zwh2h2K?=
 =?us-ascii?Q?z2X+j3u/FRI6M0HndbOmZMgvuNUJYMG3y3z/rVsC4Yc8XJOhRMTDCfzJCSBn?=
 =?us-ascii?Q?QxaWVpTXuuPOm8CUVMgwMo04pvO9I03lC896Pji8BIu0nE3HvrgpRwWD7Z/J?=
 =?us-ascii?Q?hHwf8NbzBi8/7JswSrs1zqoCVLlNghfcMCYnDa03WcNPuWcNLHIg9iXk+bgu?=
 =?us-ascii?Q?8Bt1UjUueO5dJS9yeyw0pfqJnk8g7FHFguEbou+PM2lcbrp4lFh4nNSelOEF?=
 =?us-ascii?Q?MMTZBesP5zSxmeAici9BBzW6sQvnwh1ZqvOnddkc5Pmum4DWipnwQBo2+hOJ?=
 =?us-ascii?Q?vk77ii663YnpYKeHclRLOPxMCzjHSEbMheIc9EQWQxZBBwBkqlEsvWQaK2i4?=
 =?us-ascii?Q?PYIh0CujuPQlsce04hK8+4Dwiex0kFFjxFO2Ohc65tFDa14r/NMy2AfzxZhK?=
 =?us-ascii?Q?/NM/6EKvEXyzmIj9zM/fR6Pmpyapn6uYZ0f40VAdU17lmgk2YDWwHeuE+XXZ?=
 =?us-ascii?Q?kulRvQWhd7ugKMQcaOc3kKIU+ixJ+v3WGyTGJjQNIiecxa+Sn2wibPGrRV/k?=
 =?us-ascii?Q?GIrEdAOqWQO4Paa2ewzKXjru90GurjRfiUPRpeZcWUy8PDRlUlPY9briCObH?=
 =?us-ascii?Q?kya2FFQsBm4qvUcTkrRLpHBDKx8dlx7ZMWjO9E+xmiXMNdp05Rc7RPXhpNhp?=
 =?us-ascii?Q?1wRzNRuvN6jmCs+kZCzdxnPALjVxhKKbINGjoCffUPNpiY9EBa1/3pPPDwYe?=
 =?us-ascii?Q?a/nf4o5HjvuxflX8IRL22+JBWskSBzO4jnKX+NRRDwKxKQlwRWK7iLtQgdFo?=
 =?us-ascii?Q?QMaN7PdYWlo7yZpCNb6kbyqw+GK9uP2LfF/oZU0sMDdS4lq8ySbQ4ouBv0oy?=
 =?us-ascii?Q?CwAxROm1wRwqgBOkYhGjVWqn3k/WrQdfdXxVKPOQNMxxzKhD0BcVL3YtK5cB?=
 =?us-ascii?Q?9CCjR50PkueXDr/B1giX8NfJMl5ZKu4J9CXi+LS6T9pkOs+SmM0PNN25UeRY?=
 =?us-ascii?Q?v2Z6ywqSqKReA5kElFwLBbKJNkJZIKIOGumRxQ/EAbPFjkNBvaQ8L4MjIjsC?=
 =?us-ascii?Q?BRLodBLR5RJN0dLA5gxHKpFDuBFQhG/80jICFXodMz+Tl/8Li7nmjRSjPCyx?=
 =?us-ascii?Q?kj+8FzwcSbZFiRpoJUp3yzYBylEHKxInt/FgMMY8fLevUb/x?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: jZ23q2vV318N1oSA5EKd40qwz7xibckV0CCFhgl137Z6U3WfnMCeM9toa8unA9vhrLzhrZQ0DXEQIctDR3Uj27M9Z9QvzQQKLg8BPYWLJZviVBieb4HxQgP2WtjxmAYayoaGcJDBtUvoA61xKzh0VrQ0VXtXee3bNePAIBqnPCYhoRUxqQlTW2EWw9Bke+HUVlJddFgXZT8FB+zzeb0G6cmCPceU2OtML5XsshviZmzDq3PovsogPHl9qPa5ELa7x8CkT6kQCX1tY5Jvb8g6Idyc/kbLNTI1ClpvBohn9Z8e2y0KCSNeOgGUR0yA6CUMR8PlIgwbNLL8iTbTzZIwJA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH8PR11MB403433.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e15869b8-db75-45a1-08d4-08df52206f1e
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 16:05:36.5999
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uPVNQmSMxLaheX6nTA9ZOXvXdji52mmUA3xl2ITc+edpo30g46iPDS0RBeWb4ANo1+qd9nPQTfPiWkFluXo+kg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5279
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_080544_865572_4046F778 
X-CRM114-Status: UNSURE (   7.48  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.5 (----)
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

> Running an AST2600 without DRAM ECC is a normal setup, but
> aspeed_probe() returns -EPERM in that case, so every such board logs
> "probe with driver aspeed-edac failed with error -1" at boot.

What's the use of an EDAC driver on a system that doesn't have ECC enabled?

Checking that ECC was enabled was an original goal of the "Bluesmoke" commu=
nity
project that spawned EDAC drivers.

-Tony

