Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C06E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 11:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iJu4HTZg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BDtUWNkK0dfBj9mCdA7Wf2FFlib11Gt3uqC1ZmzGMnM=; b=iJu4HTZgcEWezEwUz5tDrSehE0
	9eX5oYDzmaK3CezgOdE90KCCIGBlM7bP+GjIsh4xz63mV/cl7gZwHzO09zwOXzjynsZNTCCz99Kmk
	meAJUc5Gk4vGWB8hOUrsC4XFv9cB9WtqiyIqNTtEKm/XD4kzpM2muapG3AkW+2oRPWvZakEUjI12x
	GvhJalHKBQt+JWcJ8RtEOKOynYHkokysD8Q80xwmYLJWxXDavicGaNdSh/axzkxB9zJySqoVXi6/D
	SnKkZlhCqGrokmi5uK+9KBBJ7Pxz+0B85IDiq+LoO8XW46ZMfIawLgenqzd2CN9GZvEN2iAKo4CXV
	YFTBs7yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWsH-00000005NNI-0RRR;
	Mon, 07 Dec 2026 11:27:17 +0000
Received: from repost.tmes-in.trendmicro.com ([3.110.59.179])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaWsD-00000005NLq-00uO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 11:27:14 +0000
Received: from 52.101.227.91_.trendmicro.com (unknown [172.26.33.163])
	by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 9340AC0010EC;
	Mon, 07 Dec 2026 11:27:08 +0000 (UTC)
X-TM-MAIL-RECEIVED-TIME: 1796642820.998000
X-TM-MAIL-UUID: 3254ff30-087e-45d7-abc8-a676e2f47a18
Received: from MA0PR01CU009.outbound.protection.outlook.com (unknown [52.101.227.91])
	by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id F3F80C000438;
	Mon, 07 Dec 2026 11:27:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QdLIkieoShFJrDVPkCB7UT4vespTQwBwWjEGpotmL8fShGegGD2UO51/5Ui6xsSV3NGaBkSZiZqG7RF3oyZUOdok9urXzsOrfc38KuefPxn765gYRL6pO7DyOK9UM19vWnJKn4E3FxaNbk1IEKyfvy/0l7IlobXx1i9BwzVRtumDHjYJnkYYangxSgdXNR8FZCTN5aodG+eYjlMZpQHlPjSQ+3mNsTfPK5wJ4Fpteo6vQ59s7pgtfvUde3bMCOY1bb1srb7anouIe/KO9FnXVrv+sVYbJHzwgVhl5m0Z7VtnbeeDW+wLindFn2Oy/qDweGvmKkrDEUffKcNgK6WhLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BDtUWNkK0dfBj9mCdA7Wf2FFlib11Gt3uqC1ZmzGMnM=;
 b=vxHUvjgjgk9aVhm1Qrlzbypj86YgTDSIhjXGzxA9fr8pNMwjHQXyjgzDGCEH4GTdVP3QehYs2A9drYNclmbu0zne2//rddm5TdccLBmf+1DNzjs+LCQSEIXRTgU5Eof9eoV7q/4QPcXmwNle/jqzqvx9qkmZqocjkIC2lhp81AgHHgIOepGS6A2CmSCT1OZtE9J7Yp4TtcBw2Jc59TtRlJSUzODzg4uVBsMbbVOb9XVnVgb+ibS0WAcLqy4UC9TIm4tr9Hzp8zN4/bWLuwu7VUBQpO/D+YNZiSUDMNfwgOTZz9FZ+RBAmrKZp8ShERGM3pHMQHuWv4L+hnV0a9+H5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by MAUPR01MB13248.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:218::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:26:58 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:26:58 +0000
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: "maxime.chevallier@bootlin.com" <maxime.chevallier@bootlin.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"mcoquelin.stm32@gmail.com" <mcoquelin.stm32@gmail.com>,
	"alexandre.torgue@foss.st.com" <alexandre.torgue@foss.st.com>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Jesper
 Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	"linux-stm32@st-md-mailman.stormreply.com"
	<linux-stm32@st-md-mailman.stormreply.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "bpf@vger.kernel.org"
	<bpf@vger.kernel.org>, Russell King <rmk+kernel@armlinux.org.uk>, Sam Edwards
	<cfsworks@gmail.com>, Nicolai Buchwitz <nb@tipi-net.de>, David Wu
	<david.wu@rock-chips.com>, Lorenzo Bianconi <lorenzo@kernel.org>, Johan
 Alvarado <contact@c127.dev>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: [PATCH net v3 1/2] net: stmmac: poll RX after the tc block callback
 re-enables NAPI
Thread-Topic: [PATCH net v3 1/2] net: stmmac: poll RX after the tc block
 callback re-enables NAPI
Thread-Index: AQHdhj3e+bnRK8OxgUufEY9ABSwc5w==
Date: Mon, 7 Dec 2026 11:26:58 +0000
Message-ID: <MA0PR01MB921759F0A11A1572939FD4CBFD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References: <MA0PR01MB9217FBE758C5792E5F413750FD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To: <MA0PR01MB9217FBE758C5792E5F413750FD572@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|MAUPR01MB13248:EE_
x-ms-office365-filtering-correlation-id: 5b911ebd-fa3f-48e9-67b3-08df54550160
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|38070700021|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|5023799004;
x-microsoft-antispam-message-info: CfU8/8i6bPanSChYBZhf42tqyzuJnLKgFw3VHjSBL1Us3iZPaaJRB5tFkoHGGRYbMWy9v1V70bzGQPkiQGsMSttbm4Zr4cjA06TOhxJ8K7ou5A+O8at9VAjzSPn71oWaKwlWLYHwcI2CbRZuM/xlr/czBCgZRXOiNVg8eiGwKkRRYvUumsKt/xOIUB8e7FoI9CP0B2iz0IGI2IUOO2u1EOGidwVNXIYoaD64RM7mCMUOryn5Flenp5g3TocOQbolTR3onRC3jzbwjqOdS1LoZjRy95+E4kpNwOY3EzsrPXOyOe7Q563DfO8Iuz7Y98M9QNHFrZYQwOSdRIgyB9LxfFmhJBXQIimzPCtUwfBk2ZrUKva/IGzA/ZD7TJeIn023i84rjg6Iy8uNyKqJ/Vfuydph6uKn/QcNSgxn48CzUoolSSVpyNkwCJPcQAQR1syNNKe2KGH5j9WutjHldvRB1QSX+/EXtBvtNiu4gKLHqiOM6f9a2VgPbP/VlbuYRjlJeOcUhUehOco2KnICH9AVKPZ1ao1BgIkPhRBCa2mGZe4g0ewOYfQ2sTB7tes3NOfhXuCsagcj9j/9Kwb7qPv1ku+0PFrYs7Vd7sVC0nuDFoyTekMp3BVkEUnxkFoVDDNNFNtGqJ1Sf2vqQ3nbp1UClvx8dJspYioryECWQqsQ6N0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(5023799004);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?jzc8Idj1QewMU5512QWB9uvTG2rLhWZPEb5uaWfcV3gIeRpJ4y/tpbIgSm?=
 =?iso-8859-1?Q?hv8V+NLxZUr0GSwZs7TGWM6aKhDvAZv3xXLKEiBGp8MD4mpPS44U6rwQeU?=
 =?iso-8859-1?Q?zo3CGXwZa/e2HIdq7633NCLH/uOqJa3dE1dwCXTsd2eDNPX7uqLSEHNBLS?=
 =?iso-8859-1?Q?LwqOGgBN/r/W9eA/kdacvAd5jawZcxQzplE2z0stR4gkmGhmH+RKZRLGT0?=
 =?iso-8859-1?Q?byPcQnADZtJ91Jr+35pJ9eK/qkw2DXLFhjfVn3179kZx1eXklkmqvdJO+n?=
 =?iso-8859-1?Q?/k0F1PoTZVqeUUGWJOYZHpj05r+OP1pSHdcWC6PZEeAbfUbn8w+pSkdxSa?=
 =?iso-8859-1?Q?Fb0/VVfv3/T49zZen7XWDWAB1Gyih8NLE/j0pIQW36xZfRHTl1ZtwC33fC?=
 =?iso-8859-1?Q?yFDXqWM61+N9HNpf1AB86Wyr54tA7+oV5XHM7LR0J+wyRfa78MClM3iC64?=
 =?iso-8859-1?Q?/GbUsQJDrLwtwo20yamFJRkSQOGzh+R+fjjDpIPbfUG3QF6oe2AuE793Xj?=
 =?iso-8859-1?Q?SiAhc7omVrYtKhY3V7C3GynLryUz9Ll6IpVNtn4N2ANwFsi15hthbtCdYK?=
 =?iso-8859-1?Q?XRZ65dzrhvN9+XT/XqeLk7sDyHjLMf/BJLBWMPc690dLVVKgQLD0IYR1xT?=
 =?iso-8859-1?Q?gY2yx1PMOqqxLXxFMbAZeLMp7rjusmnPLSR9oQriI75D0rnsnJebjiN0KH?=
 =?iso-8859-1?Q?cNr/3jIoXdOZefGYobAgM4xrIUwPeIhabTNnSF9RceqNIeNyczp7TBa/EU?=
 =?iso-8859-1?Q?Fekdg+MYfKDL43Vz72aoXXAkeaLV7NPjfNJ+a68d7cdSvzjNF8pod34B+5?=
 =?iso-8859-1?Q?r12++jXRYamXdfIDuKzhwG4efJdtazqzPn9MGabvPsM6dSGtskt4RBcToP?=
 =?iso-8859-1?Q?o99ke0/baFbeUYfFqskzuYBJoo5lcWEWkfnC+qLJMvsd2MfHM5lgnQFM03?=
 =?iso-8859-1?Q?DLBOWbf+SLfU5HFvshiZ8tabmfDFwEo0w5H3MZiDZEaZfi9i08FbfCYE56?=
 =?iso-8859-1?Q?2WrshdD63q7cGwRrFuQpXX3MW0ty1cOL7mN+cAA5U57rTr1c4dkV4VVsP6?=
 =?iso-8859-1?Q?mkdqKthTJky2Pea8sKroZMq6y/LroPzKkN+Q+lLqCBkObcwYrXZSICg7Hg?=
 =?iso-8859-1?Q?z0XGrT7/G18qXV6z7mSyzslODEIVpdnwnLK92CvvqVWsm/vWvSrRaKOpux?=
 =?iso-8859-1?Q?1/VjunYW/h9YyghLiFE5y90gLD5cZrej+VdIxNwIFVuDvqaXM8ZrrzY1dp?=
 =?iso-8859-1?Q?3wEaVbHgbn5pc9GRSBrn5GVivzVEBVYG9JE/yuWKHp3MIo50EOZn4TgqMl?=
 =?iso-8859-1?Q?SaINDDGLqzYJMpRdF9rM3Bkf7JpxNnGGcj4q10YWfmwwm34XvCz5OGjQxw?=
 =?iso-8859-1?Q?xIOIYIyt4ye2GtHFVMqT6cA5IirQLaCyZ7uhX1x7V4dHFvuLwtB6zTQTQk?=
 =?iso-8859-1?Q?+umWsMqbS12LlZOuNsptpMlIJ3CfOwwDPqf2C4jIhgNEFe5b+ZzkAh0itw?=
 =?iso-8859-1?Q?RHOHI6sa3wL07XnaLOI397VeLTxRdY4jZYAR4eLbt8fTkSqRRH6kCsibt9?=
 =?iso-8859-1?Q?J9juUkzBF8qbMl3TAaFZ8V6avSh7Qn2r/e/YLMvsx5h9tWp3kql7VNMHBw?=
 =?iso-8859-1?Q?V+R/xiOSb0BKX+xnc4UBaLBEETydTTGi4X9l0uRmxnbjOYr1sDI7emwlqh?=
 =?iso-8859-1?Q?uR5W3X27cAjTHzaLfyvCv1wUgxe9sZyiU7KQP23Ux1UK6v3O3k+G4GArJb?=
 =?iso-8859-1?Q?wN+T60NgPYGaSJIi6dkic3j31IM2Zm+Vv+Y+O1b8pW4PGIswfYIEQdXgvK?=
 =?iso-8859-1?Q?+sXqWcw5kKLycKSB1SCsdO4m+OT4rjtN9AT+CWF+1fWelGX+R/zQ?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: FFEhgZ8x2t9cIWG7Kt3M5gIccra7CJEIlXIVl4T6heKLCJF1jAoicYhgTaYy1zYrIn1mG6t6VZlHJLCPLuJdoyCi39Y4A2NO7+HlWQDVXP1z46+bMYuY/QSFrh1Vc5bmRbcOblnFgFYv9rcAu78VBnha0ux8POzwYL5g5TAdmxMy6QlJADMxfJopd992UE3XDX0c5D2b/rsfg4riXpTObQUQnXFls6KimWIAjTb/W8XJwMgwh254QfCI7zwqjlm8Sgh4yVcvAkkY42yRnUUHxy2gm5HhXH5HQLz3LQf/wt/dvmn1tkHBF1e+HswitmYS0G5IuAm4b23qRztA/3otxw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0: I2+YbygWT3w2GE0xQ3NogfeZ2RNiPW8zDga5crLBedrr07Y4gNGexxUXI/qfJVw6PiTVraQsR9wxJqf220D0PvTxrukTDCB83+iA5i24EgW60E0BGMi16BII5RLYyFvua44yfEUq0QLj8QTsrsygwyqUq6X3s1xE/JJaNhw4VgE0qxWhS9aC0o+s/232tbVgyjAu5bVY2NTtK9Q1mUvvmLJ1dG2kkT2QBRlcibAHVDgeXlo+JU6JhzczAlI20dqVHaK6PT7ylCqN7X/Le4+S+FX4c00Ww6YUTtkQKfMVmPjqRjfnNyRN13Y8Y6Mq56ATLHQc14zRa9lGXNr9TQjYVG5ANEiIQ2GNCqZGeXNVSaetFfX5MNMbnrdFabGFZkQTFA3yvUhLC9+t687Z/4zjsbA+S1v1W8XUIvaXrCnXxW1Oy50ZR6wZustxA7Hpom0sSFNIhXckYTu0RQhfwTF2QJxLtn4qemzue3MZSp2IrXtDi5hSZmjjBDzhEoI9CpO+hHzsuFOYMjPAf+obd8TmW6K6/Zc2RJFVWt3JMYUgQM5Eke81HDy+uPfFr4yaqyHguj1FmNLI7+SsgS3D4uXsJNDIkkI9kSP2DSwi0s1e2jY=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b911ebd-fa3f-48e9-67b3-08df54550160
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:26:58.1610
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: t0enng0ftUF8s8iwq2r/US4FdL8MK0PDsRxwD/rSxF0D+eF58RhCFml7jnIn9+L8BE8mytuIn6kqmhclmSqBKL0AVJtsu7Dv/qPQDqqwwgU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MAUPR01MB13248
X-TM-AS-ERS: 52.101.227.91-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30366.004
X-TMASE-Result: 10--4.141600-7.000000
X-TMASE-MatchedRID: /YV42eA3aXVbg4ynYvi8795YlloJP8oevzW3esYP4H7++3aH2Pplj7m/
	hy7DZLo+4b25L/N/T/Q7pHbL6WK+8JdgfqMsZEsRsZIjJc0QK/aL1XV7sbxdSHip853bfdtlXHQ
	P0VwZ3NEZ+O+6wWe+rfGGaxzeepQXHS3Ocryg46w5z9yWarHTmixyGILdQjmC0h2oAvGFopLttU
	Sm1o33+s3JRooSpbHIrT3PODv/RJoy1VoCzjXI2rIyl8KAIcW/JdsS+I9vj7x7mH82yD3tZA7ie
	812wXX0biMNy3vn2gFpF+5RBy6o1mDT+Wb3xgCrju2XlcEx9HQ3RfriMbLZ1j2o9FcD59i1iH8b
	/A43tlRoxSVJva0mMhTUxoxio7XnvEQ3AnZS8ISHSpOq1C5m8NztvqTn5fr3r21vwKk5y6o8rmp
	47E0wStLtxnbJAmLmTn29nkcqavi/JOqDDppuRKSYFFz3IpxkyfjF8MS6pxUKfRG6d6HFrK+eCS
	MeOiOkQF65QdqOJ5iN4P4XksxlVznxJqun3snz5niL7fqNiFsh4WWPHpPFyncB1cU5sauxHrPGs
	Nq4TTJq/ZxPX5q9qZL16elerz4zftwZ3X11IV0=
X-TMASE-XGENCLOUD: c4c96a6a-d9c7-428d-a97e-1c0f631a85b8-0-0-200-0
X-TM-Addin-Auth: KN9ePIRkCP2HGmrnab+B8joUVNmtTVt3yq42wXupilyPsoQ1p1mQ5JEqSem
	HxnMgxZYkWyWK6lE4Z6k/4VYmfdrlMscOLXd7Z+hMqBuj3sv3puBgCk56GUp9ycPlxZP68aLFzU
	532sjBebwv5DnwV0LSkgWp8RG04xqslO9YHnmPSPbBHX6mlTqAWB5PZFXZpSlFCS/o96D+zkuYe
	iUNo4HkMdTT3g1zyPfNaHOhw5ZklfRMdUJ6nlXxufOw93lluhOOeTxwaVVB7OslCTEoXzSl7Thd
	EJghWNyCzk6YgevBQ++294ZCGoSVS0+avHFzcZXh3kL3pwLggTnEJg9daQ==.lLcbUMchGsAui7
	2DARbsVzX8W9oOZT/m8B5z08B0bsCQ0t8103565h5Tjw7gBhnwWrW58/Blb53bZ2STM+zAtn1ub
	i0ieyE5HiSPjXUkHTqRbBgKq7dTEsuhk0i7IJh9WYcaGExirgjo5aQ1dvO4W97for7t9dNSfhvd
	mXGXu23URckVnjLWyaZ5halD7DQuaJBLdKEd7NS0cpb16Xkx/tPT53Ey0ZFdQEOUmKJ1745n/FA
	F5eCadhzJIXOqMVwiHk6IdeF9hilsw7lPWmuRVNX24AWZxQlozQ3SJyTT0mUXA3i2z/Mled5DFL
	sdIU0kUnvWqXBkPvv3TttzpS0Fnw==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: B48C22B5F18F0D923EED43D19D682438
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_032713_513601_64E8455B 
X-CRM114-Status: GOOD (  12.40  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

stmmac_setup_tc_block_cb() disables NAPI while it programs a cls_u32 or=0A=
flower offload, but leaves the RX DMA and its interrupt enabled.=0A=
napi_enable() does not schedule a poll afterwards, so receive can stop=0A=
in two ways:=0A=
=0A=
- An RX interrupt that comes while NAPI is disabled is acknowledged but=0A=
  cannot schedule a poll. If the ring fills in that window, the DMA=0A=
  suspends and receive stays dead until the interface is reopened.=0A=
  Commit 087a7b944c5d ("net: stmmac: only enable DMA interrupts when=0A=
  ready") fixed the same problem in the open path.=0A=
=0A=
- A poll that uses its full budget while napi_disable() waits is=0A=
  completed by the NAPI core without unmasking the RX interrupt. RX=0A=
  then waits until another interrupt of the channel schedules a poll,=0A=
  such as a TX completion when RX and TX share an interrupt line.=0A=
=0A=
Poll every RX queue once after the queues are enabled again, with=0A=
bottom halves disabled. Use rxtx_napi on AF_XDP zero-copy queues, as=0A=
stmmac_enable_all_queues() does.=0A=
=0A=
Sashiko reported the second case in its reviews of the RX refill retry=0A=
patch and of another stmmac series (see Links). The first came from an=0A=
AI-assisted review of the same code. Both were reproduced on an ADI=0A=
ADSP-SC598 (dwmac 5.20) running net plus board support, with a UDP flood=0A=
into the board, nothing sent by the board, and an offloaded tc flower=0A=
filter added and deleted in a loop.=0A=
Without this patch, each of the first three tc changes stopped receive.=0A=
With it, receive did not stop in 600 tc changes, also with threaded=0A=
NAPI. Kernel selftests were not run. cls_u32, multiple RX queues and=0A=
AF_XDP zero-copy queues were not tested.=0A=
=0A=
Fixes: 4dbbe8dde848 ("net: stmmac: Add support for U32 TC filter using Flex=
ible RX Parser")=0A=
Cc: stable@vger.kernel.org=0A=
Link: https://lore.kernel.org/netdev/179593407568.3146.3078773695061553580@=
kernel.org/=0A=
Link: https://lore.kernel.org/netdev/179650307649.3148.17022466268731706828=
@kernel.org/=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
---=0A=
New in v3. My reply to Sashiko said the poll would be scheduled in=0A=
stmmac_enable_all_queues(). It is done here instead, because the tc=0A=
callback is the only caller that keeps the RX DMA and its interrupt=0A=
running while NAPI is disabled.=0A=
---=0A=
 .../net/ethernet/stmicro/stmmac/stmmac_main.c  | 18 ++++++++++++++++++=0A=
 1 file changed, 18 insertions(+)=0A=
=0A=
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/ne=
t/ethernet/stmicro/stmmac/stmmac_main.c=0A=
index 39a65e9753ab..15c6fb531965 100644=0A=
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c=0A=
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c=0A=
@@ -6586,6 +6586,7 @@ static int stmmac_setup_tc_block_cb(enum tc_setup_typ=
e type, void *type_data,=0A=
 {=0A=
 	struct stmmac_priv *priv =3D cb_priv;=0A=
 	int ret =3D -EOPNOTSUPP;=0A=
+	u8 queue;=0A=
 =0A=
 	if (!tc_cls_can_offload_and_chain0(priv->dev, type_data))=0A=
 		return ret;=0A=
@@ -6604,6 +6605,23 @@ static int stmmac_setup_tc_block_cb(enum tc_setup_ty=
pe type, void *type_data,=0A=
 	}=0A=
 =0A=
 	stmmac_enable_all_queues(priv);=0A=
+=0A=
+	/* RX interrupts while NAPI was disabled scheduled no poll, and a=0A=
+	 * full-budget poll may have left the RX interrupt masked. Poll=0A=
+	 * every RX queue once to catch up and unmask it.=0A=
+	 */=0A=
+	local_bh_disable();=0A=
+	for (queue =3D 0; queue < priv->plat->rx_queues_to_use; queue++) {=0A=
+		struct stmmac_channel *ch =3D &priv->channel[queue];=0A=
+=0A=
+		if (stmmac_xdp_is_enabled(priv) &&=0A=
+		    test_bit(queue, priv->af_xdp_zc_qps))=0A=
+			napi_schedule(&ch->rxtx_napi);=0A=
+		else=0A=
+			napi_schedule(&ch->rx_napi);=0A=
+	}=0A=
+	local_bh_enable();=0A=
+=0A=
 	return ret;=0A=
 }=0A=
 =0A=
-- =0A=
2.53.0=0A=
=0A=

