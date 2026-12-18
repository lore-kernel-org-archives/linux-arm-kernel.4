Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444D8606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 12:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jWuzbUR4;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WQSskiEj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F+EzJZF9+j0H2wLiqHied5q1Ae386ximDNyk0z1gCSo=; b=jWuzbUR4hL0RNoU9NIeWeBBBRR
	35pGKBWofUGFn5jtsRHCG/IWmh67Z+QIKaYS+dHcDSQ8nKBSf9l19L3fXEwN2nTAzhRaPIwYR+I/t
	lfQnOzA+SLwL5G2P67s+3opXtEbincd23DfaH/P1IPlmdnQM33/4Qpq2Tko2NJL9XQnrG/fx1EQWG
	6p8wnVzAfjAGkKgOu9ZrSjcgzvM1cXz4nanjy6Adfb7SLVwCLKaKGSAgN3wwmBTHe1yKeeBCi7wqA
	qtuiti3K7ligIu87iMLVB51vP1q5qBhzKdB9OC/a0LrM/DBq64ocB15fnr+DRBDw4y+1CrojyYu4K
	dxgBNhvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWin-00000002LF0-1yXB;
	Fri, 18 Dec 2026 12:06:02 +0000
Received: from mgamail.intel.com ([198.175.65.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWik-00000002LCW-12kJ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 12:05:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797595559; x=1829131559;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=F+EzJZF9+j0H2wLiqHied5q1Ae386ximDNyk0z1gCSo=;
  b=WQSskiEjaHov5upM4LFVBvgyBS8q8JfXhPd8NC3VPHnKI4XtlgDcmfmY
   a8DLd1waVrWwq3/0k6WGXdqArwmvyCwNLb87/zIRxY6tD9JPOdy7awpP1
   lkUvyW75WWn5BDGqlV0s1LAIjVtV/PS7eeQayknwEmoDyKdfr4WPxvPCG
   oW/bg4DJcmdZYs+XiSfb7sGVNVJmz7Hu/mhtnfs28bkgMZ9Bqf0vBh9Lu
   X1jFUGjAACvCDn5SNoJ7oTPMucwELj7AMrzkG4jwpN7GB0r63mAt1WPgL
   izl1i4W0cHxX8ONoNNl/xwxOD0W4oAwRxpeEwvuoKUNThvFR8Ad3OyRQx
   g==;
X-CSE-ConnectionGUID: mjvCJHRkTP+cOg2dYQVfmQ==
X-CSE-MsgGUID: mlSbXCIXQ528cX7e0yCFLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6757071"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6757071"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:05:57 -0800
X-CSE-ConnectionGUID: 8aZBtkdnSyWHvysI0PO0IQ==
X-CSE-MsgGUID: lk0Y4Q9fRuusY1KI3MS8PQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18049782"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:05:56 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:05:56 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 04:05:56 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.52) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:05:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T3ev9/phhSKSlICjdy4r4ycS3eLZKrK0l0+AK1UMq3QzCcGNYNOWKuPDRpV2aizOAmwXyfmsWaUxvyMg7dFAtM8E1QchE0LTlJ400JsGBdvNswuKz+SI9tfbWM6wNDKt0HBFbJNWPn4gHHx8279FnJICv0Q3FduqC6lYpobCYTeHY3oStpAgLJukNcHUFMlfFUIYTAfWEjO4QCOBOIZljEkVlUz8adhhIQ1X/Gp6HBtoXAmMrtk1UudCVNq5GWKZDUg8N5hU+uGVNGef/SXjgL8VEbVSkSZRl+sZHry7LeAByrumwrzpQIjiZZJxfOBI/89PwdrsntowyAFst4zUbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F+EzJZF9+j0H2wLiqHied5q1Ae386ximDNyk0z1gCSo=;
 b=F0miE9ATg/bosg9GWq8TLTGay7QS+V3jdZCfR0R7N3JVaXo/k8504ULLICVGRBgO9dHiTdQ4gZDNRsUTExTgx70z45dRFl4TCrb38FE9Z2Low2zegBaueds9nJyStnY647XwEA9y2DWNwRjCBjHeWbdkY15EIH/VA6u53b+Hq9YtQZdrJbdYsD4ZQ7GS3IR13TwwDcSZs0U1Ah3Iref7NrGgZLhOHl1EqTRsB9sXZbooNVxyAUC87jnIV82pT3WsMMEr6KkI56VFAa4+1ObeqCL7dahZev5ZZmOgh/U/0aL6cVQKsPjwLe+FPPjsrNGKYHUWd/AZ+rWLvNzoRoTClg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by CY5PR11MB6185.namprd11.prod.outlook.com
 (2603:10b6:930:27::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 12:05:46 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:05:46 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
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
	<linux-arm-kernel@lists.infradead.org>
Subject: RE: [PATCH net v2 2/9] i40e: free the frame copy when XSK zero-copy
 XDP_TX fails
Thread-Topic: [PATCH net v2 2/9] i40e: free the frame copy when XSK zero-copy
 XDP_TX fails
Thread-Index: AQHdjlabgDB1AhsSFEyWMV3zIa4BkLdis4DQ
Date: Fri, 18 Dec 2026 12:05:45 +0000
Message-ID: <CH3PR11MB5668954375DB0C298D7F8F56B5E55C2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261217184316.28888-11-gsmecher@t0.technology>
 <20261217184316.28888-13-gsmecher@t0.technology>
In-Reply-To: <20261217184316.28888-13-gsmecher@t0.technology>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|CY5PR11MB6185:EE_
x-ms-office365-filtering-correlation-id: 4697e846-a510-4df2-5081-08df5cff3f64
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|261026140227099003|261028144727099003|261022075727099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|261022115727099003|261022105027099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: KedYM5R4MqRdmEGH2dyX7HG11OPFzR7v4RrlpREyBunq2KggGXLmwSgFQsMFQ6OX9c1CZMR4Y6m8fFGmHG9Vi1fO1xkT/j7p/PE8mK4NtjaZHXqFTGsPXeicxXLDHo1Eag6qfl+I9UmJmEDQUy0k9tG33rOFvsmCW3OqARfCcyg5C/1x6aU9XWJVFOZLewGb1D3SmvPoI6DQ4yMCctLwI+vBKr4QXEzGXudfNKgPbULMKuLUx1AXPVnCmYm+j4qJrHYUA0BxKlBoLTdzdq3Oq/p7hAVAfipIw8wPoyHxIRFSdY+LfHCZjWc053Nfd/odZck8YnQbPm/FEX+2bl/L5t1l3sbjNTxubXobZCZ/NlW6ScIlNXnlSX/KAJjXZtEZlONDGnFwsr9/EGRW0Je08uqf+OzIh+dkhMGgDoFrGx8BlpEwIjlV890vTKddnAlvW38nhmmJmqftvSuBeOXwsn9Phc2plU5pMbxE0zmoFWF0kxUwx1QGCDm4w9d3xqH3Y9hNI5hk6ODd3baI/9GyxDQwuLFZEfb53sacsRxC6dJ8tHwL56+p0vFHrCeV+dwH9BXgmJpDpMjE6JKTfnChdqO+ZsI4NpeUh1xKltqH/ynHYD9qPo2dI4Iey3HXxKMEdlqI+2VnDteBLN0aMHAONi4uhpTRdiJBLuUglIWFI1n7gOQxj4p6YdJUTElyl/zRacmD/vyG4YVdxJxhuXmwEfBRLenIydvLxqBG8GKJmZw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR11MB566895.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022115727099003)(261022105027099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?CV+k4Mq4BdjiFxp7V48zTfWS3AMSnD0fmD41dmBC85su3wp5c6Fa1OHwDY?=
 =?iso-8859-1?Q?lPOS99fp3AfbiEN4KLLS8Co0CffbNd0v/Zt0IQDo5x1H0KIEzn1Y+79S7h?=
 =?iso-8859-1?Q?wjPW+mB230uL0+qCnwBZ+DOSaEyn1mQcm9lDjRc6z+TXUe0+xdIwjz2vak?=
 =?iso-8859-1?Q?XucxLJsJMHRQGWJEjHw7b3hieUGN+GU/AwUveddO/VJbAv4eAPHmp9tVXi?=
 =?iso-8859-1?Q?0yI/P8+nz8d6PyItWbOZT6wzq+QI0csqjHY3ZGv5F1MF6/c89l0omGlK58?=
 =?iso-8859-1?Q?KUf+e12xipRc6ucqO6E/pUQt7orlV0a6JAusq7EQD5xbngSk6Q51IJeZ08?=
 =?iso-8859-1?Q?WmRD2BJRuYhIQDn8+w4YlQIlOZgiYduG4D7JhjrmrvCauSFVPQe4dbScAr?=
 =?iso-8859-1?Q?Xjw4Gwn9g0RQU7K6Ujbu+nq9YY8re6x5fPiH3n+Vj63tbAoCzPAuo468Ta?=
 =?iso-8859-1?Q?gGiuk1VsDLtir1kX6Gs+yx0SoE9uUgizThJLCNi7h5WF3QmyJwSb/ZFR0W?=
 =?iso-8859-1?Q?5viJTyo8WZYkZ0BWhmZnaHcoe4R+vCArH5zcJycl1bwh0ngRoeziMczjwJ?=
 =?iso-8859-1?Q?Dl0SVmElfznjqKTxuFUHBz6n5z6AJozyrq4rAVJrwKfuhojeJFEbaAneNr?=
 =?iso-8859-1?Q?BA8MKgGa/bsSvRkD+Ygxlb6+bjCTfk4i6gJIdT/XOOEsXegkjc6K6MuvwO?=
 =?iso-8859-1?Q?sQ6M04Vo9ZDpIs4bOfmXz90ibleVBdMxBLky3H7xV7e5QbQX1L02lAzlI5?=
 =?iso-8859-1?Q?LsNuM9+v/RG/9y9EFeR+FlmFbW89xZsHTpVTHa8DUhIvN8ElfUj/B84qx2?=
 =?iso-8859-1?Q?H7QiA46HhOSYjpTGIxCI5QcCXmiaMLOe9qJSyw3hwV7z0xWCkSSSaXv2/f?=
 =?iso-8859-1?Q?+rDfuuldplEuXkwUQcD5zSF4MDk1aAyRgX6W2UpMkhLxQB3lHoK/bxwR2D?=
 =?iso-8859-1?Q?pdl5IBjDllV5OBU839bpZoO+FuuYp4wyaGOIb8K75GoZ/Na6uohwOUbXnH?=
 =?iso-8859-1?Q?TffuvliKEL7ktWXZELUZutwkz69c6hoK7inoIShqETYas6LIfn78BVwgpz?=
 =?iso-8859-1?Q?pGlE6uiHj2E/BmnKW+qO66ioS90iQQWxrVRvrQRsa7JTdoGv2PHSKwjKBl?=
 =?iso-8859-1?Q?IeR7HHP3AhVqXFg0xjNThRbk5+l5J83nNiajw76nOfOk4kgQIoMF2LS8bZ?=
 =?iso-8859-1?Q?3XSIvdd0aB1fVb2sBSdkDfXw0nlPVZaJ1O3mukA2/9AIzkBP7x1pAYWejz?=
 =?iso-8859-1?Q?8Kwp+nJxNgCXLsbBIXFHOnZgQC4WnoTjrTSLORtvSMPmlfT0kUtTmV5NDm?=
 =?iso-8859-1?Q?Et6Lp9VsewfrkCuZMBzGqMEOLhB8kKW5QCb0rM89SWhsbgYdMh6uETbsB6?=
 =?iso-8859-1?Q?D49y2P6uPpV7oJOrDSAbmcvvqb1aI0V4VAuMrzOiv8ytQh0lMQiDsin2cU?=
 =?iso-8859-1?Q?LJkVF+3CR6samvgANuPOzp8I4tuDgtBEmzoy9X4X617krvJyci4Klr9a2H?=
 =?iso-8859-1?Q?BbOyHVVIiFHCz8NO6QZejpBzlBCcrxprNdRekScbS2/iBd75fYmNOLznxj?=
 =?iso-8859-1?Q?ip/T/nb23TIaa5l9Ww8kS3tT/WgTAGNQiYlzrz1VttOhP3Mse5P7Y74QE2?=
 =?iso-8859-1?Q?RorW9HHhFbB2qEdIq1axhb+r4B3gKeSBxGTtGk8n1knyJr3IjjpYflyA3W?=
 =?iso-8859-1?Q?iQuPJ0Ut7T/b4N47xHB6/msKQCoc1R2A6mITQEVFvniZsCHG93FUzsrsOn?=
 =?iso-8859-1?Q?94fG1pjkuW4QY0TkDW+j7MlL1UyTXAr62GWKvo4fkGpm0mGaqd8nmb4Yt3?=
 =?iso-8859-1?Q?dvigMg1rZ2BrJvdWYHLkk9IMoVd+F2I=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: DTHClbe3vCS677NLtMuqfVXknAjBx+zy2iUglRqpfmkRDoBlncS2m4E6AOF9wF82TULSru+J5KeI51p9pVKK/iJjZCvp/jb9z7qFMBI6+WhuhddfVH2PYJPUpFjQst6HNFKo1Eh7TzxPTw55/sfEtQnZRXR8wWJr4RaSXze0EiueDCTkZreMdijM3jgeobbOtN0qWrS413kyRhvLYMeyf2dT08WBMNxdCjifXCQ9uAxwLf6ddrq0yVugDsPv1T/ETM3whDaWCtZdXeP/rq1iZ+6Uztq6sER4+cL3SRrskRbRU3QpjzkaTndWsSapsepUj35SYqjNI8Vg/Cfdjtb+qQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4697e846-a510-4df2-5081-08df5cff3f64
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 12:05:45.9584
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KDimRM/J4GlvnSx2V1yfMICYM2R4KvTJO8GOcL8IgTqekW5XE0aUnpqDTaAkqonVzeP80RhwQTToazmEBCTbGc3VHIABQe5bezYWSH/qs8Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6185
X-OriginatorOrg: intel.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_040558_352297_C04E84E9 
X-CRM114-Status: GOOD (  18.93  )
X-Spam-Score: -5.3 (-----)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Graeme Smecher <gsmecher@t0.technology>
> Sent: Thursday, December 17, 2026 7:43 PM
> To: netdev@vger.kernel.org
> Cc: bpf@vger.kernel.org; Daniel Borkmann <daniel@iogearbox.net>; John
> Fastabend <john.fastabend@gmail.com>; Stanislav Fomichev
> <sdf@fomichev.me>; Martin KaFai Lau <martin.lau@linux.dev>; Alexei
> Starovoitov <ast@kernel.org>; Andrii Nakryiko <andrii@kernel.org>;
> Eduard Zingerman <eddyz87@gmail.com>; Kumar Kartikeya Dwivedi
> <memxor@gmail.com>; Song Liu <song@kernel.org>; Yonghong Song
> <yonghong.song@linux.dev>; Jiri Olsa <jolsa@kernel.org>; Emil Tsalapatis
> <emil@etsalapatis.com>; Ihor Solodrai <ihor.solodrai@linux.dev>; David
> S. Miller <davem@davemloft.net>; Eric Dumazet <edumazet@kernel.org>;
> Jakub Kicinski <kuba@kernel.org>; Paolo Abeni <pabeni@redhat.com>;
> Willem de Bruijn <willemb@google.com>; Simon Horman <horms@kernel.org>;
> Jesper Dangaard Brouer <hawk@kernel.org>; Karlsson, Magnus
> <magnus.karlsson@intel.com>; Fijalkowski, Maciej
> <maciej.fijalkowski@intel.com>; Bj=F6rn T=F6pel <bjorn@kernel.org>; Nguye=
n,
> Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> intel-wired-lan@lists.osuosl.org; Joshua Washington
> <joshwash@google.com>; Harshitha Ramamurthy <hramamurthy@google.com>;
> Gerhard Engleder <gerhard@engleder-embedded.com>; Lobakin, Aleksander
> <aleksander.lobakin@intel.com>; Ruinskiy, Dima
> <dima.ruinskiy@intel.com>; Keller, Jacob E <jacob.e.keller@intel.com>;
> Jeroen de Borst <jeroendb@google.com>; Kurt Kanzenbach
> <kurt@linutronix.de>; Praveen Kaligineedi <pkaligineedi@google.com>;
> Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>; MD Danish Anwar
> <danishanwar@ti.com>; Roger Quadros <rogerq@kernel.org>; Meghana Malladi
> <m-malladi@ti.com>; David Carlier <devnexen@gmail.com>; linux-arm-
> kernel@lists.infradead.org
> Subject: [PATCH net v2 2/9] i40e: free the frame copy when XSK zero-copy
> XDP_TX fails
>=20
> xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
> and releases the original. If i40e_xmit_xdp_ring() then fails, because
> the ring is full or DMA mapping fails, the copy is leaked. Free it.
>=20
> Compile-tested only.
>=20
> Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
> ---
>  drivers/net/ethernet/intel/i40e/i40e_txrx.c | 10 +++++++++-
>  1 file changed, 9 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> index ce56fb32bcb9..2a51fd482033 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
> @@ -2246,12 +2246,20 @@ static int i40e_xmit_xdp_ring(struct xdp_frame
> *xdpf,
>=20
>  int i40e_xmit_xdp_tx_ring(struct xdp_buff *xdp, struct i40e_ring
> *xdp_ring)  {
> +	bool zc =3D xdp->rxq->mem.type =3D=3D MEM_TYPE_XSK_BUFF_POOL;
>  	struct xdp_frame *xdpf =3D xdp_convert_buff_to_frame(xdp);
> +	int ret;
>=20
>  	if (unlikely(!xdpf))
>  		return I40E_XDP_CONSUMED;
>=20
> -	return i40e_xmit_xdp_ring(xdpf, xdp_ring);
> +	ret =3D i40e_xmit_xdp_ring(xdpf, xdp_ring);
> +
> +	/* With zero-copy, xdpf is a copy: free it */
> +	if (unlikely(ret =3D=3D I40E_XDP_CONSUMED) && zc)
> +		xdp_return_frame(xdpf);
> +
> +	return ret;
>  }
>=20
>  /**
> --
> 2.47.3

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>

