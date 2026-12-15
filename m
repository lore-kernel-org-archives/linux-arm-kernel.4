Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE806606A689
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A8BAF34X;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KJMb40Dc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	Message-Id:Content-Transfer-Encoding:Content-Type:Subject:Date:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wi/HVtE3VHhA0ZoLAoxg39mLlAq526fPsIx0wwOlLxw=; b=A8BAF34Xuy2B1eFySG6Vsu/PNk
	aiWlJ2NKq+GYM2AC4e0NO7/Drbt1DmuvGACtC1rrIJgbcjqCh7B7RNG9b9PvwecxEnZWzHTkBouFQ
	jSL1Vj/ciNF048J2Ss/k8S8eZhwHHLlhVqMv4ebYbK6d7jLrN395fnzHvkYtCd+4h9iQVmw7IcaO7
	xol9G14hE4HSsv5YZgBOrPzIysE0ok/OqGe1dqx680wzGujEiNEkOQDQRWIezKbxenDkOWT7GBeK9
	DN4lFo/mRn4oEmECbR+Dvu5Wu0ARbyYOWLXtZFGWmVpobJbEK8bz/V3c4AzSR9fuDCsL5jltOXqk+
	xAnH3j2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdN6H-00000009oXF-4Bwp;
	Tue, 15 Dec 2026 07:37:30 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdN6F-00000009oWc-0g8n
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:37:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RQ9zGnU3xsPggoBT8QTHiknEHHsy4Nj8QKafcSuLj2EORDDZG0DX/HvlzAZeEhkS2N3+GK0OMbyu1HI6Kfa8NWAOPkRsnFJT653nPcyCidpiS0dQP43mjTnpIpkax01OHaEZCzkOmhisqwqkBXJmcN5jr7Zl9CQGNpgk1rUy4fuFhEiKaPqvAghesRGVIGxSV6BmRHS0FclfApzooD0qPSEg8RIycryL1AHSmRlgU+qcoyc4TqbN/YlqORmZb+A84sx+v5gE48luWB/3tr4EcjXBkEBLwgsusX71GRUdBG7X4JU/Cduq4rD3ifszNz+eHEH01a3Rni9FiSCGY5ghFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wi/HVtE3VHhA0ZoLAoxg39mLlAq526fPsIx0wwOlLxw=;
 b=vWeeoNRiEfnBpstXZ8u6xy9RtExG1GGBRuZos4424Rg2929JL0WOA13YjNwJhDG4rKDCngDkn+E/4L2Rbu3JSOhs6AispHraK8MRaLNf9bHJqKhbrCh9BuLlCjzPFvSzer2AvNX3ejyT8J3bGXkOe4zXDDondFT9H2dZwEpUeoBabM6fmFULbyXr6ZcxmkD6cCroEHA+3DKN5EjjtfD/VAd0E6ArxgEFLWD4tfOcrOlkuaFHzpJio4zbGJzbyc93e1VgCWE+dPNxIiLFgkATNgRjpIDHiYkFwHJJ4rSk48qBqYhjjTDIHzVTh5P2UpABxLjzwgR2n0cFOyp9md4jsw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wi/HVtE3VHhA0ZoLAoxg39mLlAq526fPsIx0wwOlLxw=;
 b=KJMb40Dc1xC9sivslmBlWA83fDCKKRZwh2WtBZHk9R/A+RWxTkqx/XQfXYFrMHMe6a7rFWCD8yBHvSp9hp+s1bHX4x3BzQbaWMGsdjbdRQvavNZPoUpvJAxGpg7uQ1hOZUKZ4BS0+0gtsggCzbEPx2Lt7g2YkjcPBw5izPonGcZJ3cEGRt/S4y+A76frNvOqiWTY1coULr6JQ3YU8G1ANvidsELuw6JRzSWroVYwSvXaIcP2fZfnRNfoyY9THTfCukHmi+5CE9Jnyqy2YabI3vCku1z5iJCIuzJ46xpwwR1vDgGh1lArED9sofshEnbXxuRP4rEgSIHZQ7ymdW5kKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by PA4PR04MB7677.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 07:37:19 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 07:37:19 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Date: Tue, 15 Dec 2026 15:42:12 +0800
Subject: [PATCH] media: imx8-isi: Fix chroma DMA addresses for discard
 buffers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-isi_discard_buffer-v1-1-afb861e19c20@oss.nxp.com>
X-B4-Tracking: v=1; b=H4sIAFPvIGsC/x2MQQqAIBAAvxJ7TnCNDPpKRGiutReLlSKQ/p50H
 JiZApmEKcPYFBC6OfORKmDbwLq7tJHiUBmMNhYN9qoaS+C8OgmLv2IkURa961C7brAWangKRX7
 +6TS/7welKL5wZAAAAA==
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Christian Hemp <c.hemp@phytec.de>, 
 Guoniu Zhou <guoniu.zhou@nxp.com>, Jacopo Mondi <jacopo@jmondi.org>
Cc: Dong Aisheng <aisheng.dong@nxp.com>, 
 Stefan Riedmueller <s.riedmueller@phytec.de>, linux-media@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Guoniu Zhou <guoniu.zhou@oss.nxp.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797320558; l=3806;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=P6W3lo+8+0eAzd2+hWoEjzkliyW3uZjjzK+h0F1GSJs=;
 b=OYI1NnUTX+nw7QBb0YN+ArzaA0uHwUXKSIz5URpfEtvlcETD8Rr8kPk/OLLrYiNuWOqwYVxCy
 f0QZavCtfF/AV+sOGM+GLi3EoDArypu29biCIP5bp9fF3/QhQd4SCdT
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SI2P153CA0004.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::23) To DB8PR04MB6667.eurprd04.prod.outlook.com
 (2603:10a6:10:10e::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|PA4PR04MB7677:EE_
X-MS-PublicTrafficType: Email
client-request-id: 06cc28fd-d4ee-4b2b-8afd-2edba5ebf6ca
request-id: 0e6343f5-9dfa-425c-1686-08df5a7e4000
X-MS-Office365-Filtering-Correlation-Id: 0e6343f5-9dfa-425c-1686-08df5a7e4000
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|19092799006|23010399003|366016|1800799024|11063799006|261022075727099003|261021130227099003|261009223027099003|261021121427099003|261021133027099003|261022115727099003|261021135927099003|261021123027099003|261022105027099003|261022113327099003|18002099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261026135527099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info: /m0CMAQqX09Zn6o2Oyc0/CdcpbvfM7jPkS2R4iYPHMIZ/5qdeFy2ZrQboC/0mimocwdtajlXDaUbrPYD3hhrxBrCheabqLk8puX3ii1o2ntnd185FuEyFqFfs7upSNxN6jdxzhDEt4RhtNU3oPgOqx4yOB1cXAfDRKt5kmSnEIurcPmhg8/R+mC3ZfCPtWwkA159l8snQ8hWpHUd3u1htIBMmigkyuHVyfeGmV+zi97T4W9peNUhhrfcP8JX+j2ab29sI3AdanlU+vQ9EsiOYWuNPxIcy+J87o+B/uIciOsbwVRe1F/tpeOUIgealiIfprWLDGYKnrWGFPrV2Ea4NPvc2drHw9o+w85VSkPQW1cQRJFyYFBTcTZRy2Nct8ysjOE78YB+Mb431+8rpuC3jvnAWEU1N8axovREBZNu2nOyfBCxnd5LDrYVgNp5//amplh/IYMbekvTY6fg13AsmQzNX2VZWG6+PxhlDIZhskUqYZt/+PHpKG1GHuyEutjUXr8M6Z4i2A/SymFNgwW9wYoG2ouHnmcbGA8oe6YTc0UjyCcBjD7fd0IRR6uB3tedi4myjZ9+0s1TZjkoyXlclE6NyxfXYM9Z8V4n1Y+d8aye9pZv5xrG4ZIzJbhK5Pt6nHbz9AUhopy1QA9uMPWgsgFAT9Hdook27an92SmKmGA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(19092799006)(23010399003)(366016)(1800799024)(11063799006)(261022075727099003)(261021130227099003)(261009223027099003)(261021121427099003)(261021133027099003)(261022115727099003)(261021135927099003)(261021123027099003)(261022105027099003)(261022113327099003)(18002099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261026135527099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YUlhdDhjNW1kRkJ0MEx0U0lpTC90T2M4eWZiTE0vVWUycWpkaGN5MDIxZXdO?=
 =?utf-8?B?U1ZoNVVoNzhsTWhhczBiSXc2VXgvNTlXMG11V2FBUE5Zc1AyYVZaVE4zMENm?=
 =?utf-8?B?a1M0TW1udHRKVmNIbE81RXdJK1c3aTJYVSsrUmlOVlNJcmpYaHY1Z3UvdHZ2?=
 =?utf-8?B?a0FjeEViTVdpd3ZURms5a3JzcVp4djZldmRqaWVTcU1rcEt2NGJ6aDVIWGNB?=
 =?utf-8?B?WU4wcE4yeVVZNEx2Q2VQdzl5ODhsb3M3Vk12YmlxZmRTdUZDbUNqd29FS3Ru?=
 =?utf-8?B?dXZGWkpoTWZpRnpzc0tHYkxJelFyMTdnOC9UNEhBQjNCVlRVVXgzL3d0b1Jh?=
 =?utf-8?B?Y0dka090UUgzdzBJa1RqNk1NNHRGb203dUc1S1hTOHVtVkpyWXd4aXBEWVlN?=
 =?utf-8?B?aVR4Ym5IWTlIbFo2OVN1eGhVdlJ6cVFUaTZRUjBQa3BiLzZKYlFnVy9iR0tS?=
 =?utf-8?B?bm9SSWpXSUhJbS9xa1owMnlONnVVT3BjUjUveW8rcjRXQUZWdjlKYjI4YTI5?=
 =?utf-8?B?VWcxbHgrWEVFdDF4UjZnOVRQaWZ6cFlvNVF1VDNPcFNvODFDdmd5WXA5eCtn?=
 =?utf-8?B?L2hoZmFta3Z5OXR2TU9pVEEwQ1VOaDZGWlhSZkxtMklZTHR5Tmg5dU4vd2F0?=
 =?utf-8?B?eThHWFBJb0JqSzYyZ3RObFh3elJ0YnBuUENkVmpzaFlXNkxNckFVcUZRdzMv?=
 =?utf-8?B?YXBOVFpVcjZveStrMWIvR0dRRnVwbm0rNnJxNy9YamZ0UTlPYzZ2RjVjR1Yx?=
 =?utf-8?B?cG9iQWpSd2JralJkUW5DWlVXTDFyQkRVVXMxS2gzeWZtYlBNeG5pcWVGS2tF?=
 =?utf-8?B?dzJKc0l3bXpFcldSZWMzNVd0WXQ5RFJJbC9CVHBHOVdIWlRXUDFvbDR3b2Iw?=
 =?utf-8?B?eWVxL3VVWEV2VDRpQ3BFL2lXc3hmNFlhdU5pbGlVcEx2Q3lHcUE0cjlNdDJC?=
 =?utf-8?B?OGZ4QmtHa1czWW02Z1JHZ1E5TEVvaDBEZ1RPVlE0SGZSSGloN0NJZGh3NXRD?=
 =?utf-8?B?d3B2UDc5dEhBZ3gxUnNtME9WK3pydVB2NWd3MXJjWjNFWkpDZzNUQzFvWWEr?=
 =?utf-8?B?YjJRRFExc2p4Z0hmakIzOC9FQUdKdWQrOEFRRWQvRWRacGQ0MUFNSG05QmVv?=
 =?utf-8?B?YTQzOFp5ZmlHUGNTeDVYZkJ3Tm4zdE5xWnROOUJRaTBkdno5VHorbllvQUJi?=
 =?utf-8?B?UE10bEZ0Wm5TR010Q0NmclQ3OEwxbkNRNzFaNStJc3gvbnJ3SE9ESXV0YXFh?=
 =?utf-8?B?SFVwUFhVU2RZV05ReUtBK1Vjc3B3VThtYmxIczlFVVY3UkFnQWJoNVRFNS9B?=
 =?utf-8?B?R2ljQ1BBNFRNZVRHSGFqYTV1ZnRNTGZCM0daeTROVklpdHU2V3ViSHkzY2xs?=
 =?utf-8?B?S3lnR1hsUVFOWVNKZ3cvMG40NTRWZnllSENldytPdmZTVVlKalhNa281N0Qz?=
 =?utf-8?B?UlB6aFVzVTFudXZ4NDczT2plWjV2QUFKOVdBSHBYTTBCM0liWVFCQ1czRGZl?=
 =?utf-8?B?RDUvSHRlL1QrSG9iU0xpWjFSbUlGbENhU0dzbHFyR2JMZkJ5cWZQSzE0aVpU?=
 =?utf-8?B?VVZJS3Bacmk4WkVBWk9WcjQ0OFUzOFNoa1V1QThsZ2dtc1BWVnlzMC9Qckdu?=
 =?utf-8?B?emhmSUg2a1pQb2Qvd2NaMHdUSkppTWpIK1hnS1kwSHJ1aDRVVEtsblIyMWZ5?=
 =?utf-8?B?dzdiMFhiQnRaaC9wSG45MTgvS1o4WDlvcW90MlYxMk1URGc3WlFkamxFdHcx?=
 =?utf-8?B?OFI3UGJpbzVvcGtrYWJ0dTU1N3F1OWNnSU9mczJ4dFpHNHZNdWg4WnVVL2Vh?=
 =?utf-8?B?YmkvUW4zWkJYSUJ6dGoxdHV1ZlhBb0JuUTczQkkwNTFkUFZPb1JaOGttZGdt?=
 =?utf-8?B?OEJqV3AyeTRobmJLK2RuRkFqc0hNaTV6bGZxWU9pNldmUFZXa3lrd0FLU2dn?=
 =?utf-8?B?TnU2QlduR2E0RG1XWHd2ZWl2NDYrcU5OSmt4ZVlWSlBSaFVnMVVjYVcwOXBG?=
 =?utf-8?B?bzd4N1FEOVZzWElpRjVSbWZsTzFmYUsrMitGQ2pHZkx4ZWVhdGpNWEU2WnZD?=
 =?utf-8?B?blAwQXEvdFJIdHBtWmdUVEZTdFlUZXFFaE84VzZ1Ujd2UWtKVGd2K2s0Y3R4?=
 =?utf-8?B?b2o1cHRJK0lGMEM0MmNmdU5FQjQra3hUV1ZnN3MzSGtGL0xOYitJeWgyTnN5?=
 =?utf-8?B?RDdmOU9ZRlVBN0YwUmVjOFUzby96N1JGU3JRYzh3Wld6V0RRbXVlcDJrOHp5?=
 =?utf-8?B?M0lHbjFRcTljZHNxRy8zem1hb0VzcExtaGpjTG5HRnpLeW9iQ1ZaS0hxM2hG?=
 =?utf-8?B?R2RHWGlENUd4aFk3cnBLQWNPcFU3QWdRZDRtN3RPUkRnZXJhT2xhdTluV0pZ?=
 =?utf-8?Q?UJnsH56z/lc/BhpZgXNv/wofSHsyLi3htiatc?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e6343f5-9dfa-425c-1686-08df5a7e4000
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 07:37:19.7186
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K54YyMs24ZwGbU1y9UfCoSOP9yk3RusRo0O/BhF1k9Jsa7q6UjlEb3Hrg/V81ayfiMW/0VFfshYiatKyupJSy3At3DQT8yP6peMd+MXSnJbHdOeJTj+9dOlLSuXZhsXM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7677
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_233727_208577_3FB91B55 
X-CRM114-Status: GOOD (  13.90  )
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver allocates and initializes discard buffers at stream-on
for use when no vb2 buffer is available.

For formats such as NV12, where multiple color planes share a single
memory plane, the discard path initializes only the luma DMA address.
This leaves the chroma DMA address unset, potentially causing the ISI
to write chroma data outside the discard buffer and corrupt memory.

Reuse the existing chroma DMA address calculation for both vb2 and
discard buffers.

Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
 .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 48 ++++++++++++++--------
 1 file changed, 30 insertions(+), 18 deletions(-)

diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
index af91bd65b2c1..439a16d9eaa7 100644
--- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
+++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
@@ -767,9 +767,30 @@ static void mxc_isi_video_free_discard_buffers(struct mxc_isi_video *video)
 	}
 }
 
+static void
+mxc_isi_video_fill_contiguous_chroma_dma_addrs(const struct mxc_isi_format_info *info,
+					       const struct v4l2_pix_format_mplane *pix,
+					       dma_addr_t dma_addrs[3])
+{
+	unsigned int size;
+	unsigned int i;
+
+	if (info->color_planes == info->mem_planes)
+		return;
+
+	/* In a single memory plane, the chroma planes follow luma. */
+	size = pix->plane_fmt[0].bytesperline * pix->height;
+	for (i = 1; i < info->color_planes; ++i) {
+		unsigned int vsub = i > 1 ? info->vsub : 1;
+
+		dma_addrs[i] = dma_addrs[i - 1] + size / vsub;
+	}
+}
+
 static int mxc_isi_video_alloc_discard_buffers(struct mxc_isi_video *video)
 {
-	unsigned int i, j;
+	dma_addr_t dma_addrs[3] = { 0 };
+	unsigned int i;
 
 	/* Allocate memory for each plane. */
 	for (i = 0; i < video->pix.num_planes; i++) {
@@ -783,19 +804,22 @@ static int mxc_isi_video_alloc_discard_buffers(struct mxc_isi_video *video)
 			return -ENOMEM;
 		}
 
+		dma_addrs[i] = buf->dma;
+
 		dev_dbg(video->pipe->isi->dev,
 			"discard buffer plane %u: %zu bytes @%pad (CPU address %p)\n",
 			i, buf->size, &buf->dma, buf->addr);
 	}
 
-	/* Fill the DMA addresses in the discard buffers. */
+	mxc_isi_video_fill_contiguous_chroma_dma_addrs(video->fmtinfo,
+						       &video->pix, dma_addrs);
+
+	/* All discard buffers share the same memory. */
 	for (i = 0; i < ARRAY_SIZE(video->buf_discard); ++i) {
 		struct mxc_isi_buffer *buf = &video->buf_discard[i];
 
 		buf->discard = true;
-
-		for (j = 0; j < video->pix.num_planes; ++j)
-			buf->dma_addrs[j] = video->discard_buffer[j].dma;
+		memcpy(buf->dma_addrs, dma_addrs, sizeof(dma_addrs));
 	}
 
 	return 0;
@@ -946,19 +970,7 @@ void mxc_isi_video_buffer_init(struct vb2_buffer *vb2, dma_addr_t dma_addrs[3],
 	for (i = 0; i < info->mem_planes; ++i)
 		dma_addrs[i] = vb2_dma_contig_plane_dma_addr(vb2, i);
 
-	/*
-	 * For single-planar pixel formats with multiple color planes, split
-	 * the buffer into color planes.
-	 */
-	if (info->color_planes != info->mem_planes) {
-		unsigned int size = pix->plane_fmt[0].bytesperline * pix->height;
-
-		for (i = 1; i < info->color_planes; ++i) {
-			unsigned int vsub = i > 1 ? info->vsub : 1;
-
-			dma_addrs[i] = dma_addrs[i - 1] + size / vsub;
-		}
-	}
+	mxc_isi_video_fill_contiguous_chroma_dma_addrs(info, pix, dma_addrs);
 }
 
 int mxc_isi_video_buffer_prepare(struct mxc_isi_dev *isi, struct vb2_buffer *vb2,

---
base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
change-id: 20261215-isi_discard_buffer-61ba310a3766

Best regards,
-- 
Guoniu Zhou <guoniu.zhou@oss.nxp.com>


