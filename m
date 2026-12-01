Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4347B606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tP5x1LuI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=UssuveDH;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KT5cbs8x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O5XJiYuitzdnaY4QWcXxVUMGzSowi0hHkmZjNcthnvY=; b=tP5x1LuI8p1kvSndplTrbKMbFj
	y5n1S0KnuQblsQOnb6AlWT+hN9w1fzXLf/3RCrYZiWUEsqq4FMEa2RGGtetd0YjV2QbXjzv9z/sTS
	yYaeZVdbVfqsBWlV1fnSD4WERvAJPmfJbeIyDb39PJ1uHEtA9jdDbcc4Ucq16VB+hlEdP/8cw6dJG
	LhbrONA9XZyiNKm2qiCh8Ey7k9Nt1rMjAJY/QUP/6HutGVuODAPeR4ysDLtyL7mvk9ZJQ+n9lhvv8
	E6Us50CIeKS6Vd6qXmnaIKc/VA7ejWfts7Qq3rSKzP3N90OI/CCTSpJiROfLJoTGDNjXMmjdxU+E9
	IIO1Znyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRas-00000008uzI-1kjs;
	Tue, 01 Dec 2026 17:24:42 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRaq-00000008uy8-0rSI
	for linux-arm-kernel@bombadil.infradead.org;
	Tue, 01 Dec 2026 17:24:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Content-Transfer-Encoding
	:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=O5XJiYuitzdnaY4QWcXxVUMGzSowi0hHkmZjNcthnvY=; b=UssuveDHZTaD5x4n3TI1yAKzw+
	p8cbqIO4vVSBhvWcWdvHxcOQ5rIH6dzmpsztpVmHf6WyA7qJG8MBtTUcWJrNRu5zNm3KizwgfT/2X
	FA4A5eIZL/1wXDC2F/a7LAa34c/MZeziozuZsrHdw/uUiy+UcXbpIMuOUnhjDmaMhybsviRxuGaDC
	gPifz//5ory9Ukm+CrB2vcw9XutyDruq0v1bzgG5igFO4r2/5Xbs/rSBsyFjVYutT2gDD6Yb3Ofb3
	QFVNRPE1xo5rDE7MlFYmk4J4un3TaAOPZksipnLAGI21CNudUmRirIUPiHDHasxKAQ6x5VpKauK1g
	R3jkuBWg==;
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRan-0000000BK35-0ur7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 17:24:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HiQMb1VfhFSfF/EGFusBdZ4uXw6rGGbBqcOCzLYt27zqCZR6sxBYGX7194VHgj6pkiRL9Ey4j8tKTPQJKV54NUWRNcggxydBHAX3qW35G7ZZgaZ/I69QYd6Qe4d1feMzFocc+zY2BE4+bGTudWrIyzBlH++ek4cHX+Yh74BJvpGrVgEofgEwd1vAsdR4hjdEP+IMschBPcUjJ7MUI7vpfXLS6C/l7H2c7EDWSX37SdfsDmdfX6owJjnYlEAQQyYZtczx68dIk9vSohG2zkqbo8JdJ+6vh5c9jb0lUtgjhnPx+aMXu0ziEwNjPii5qVAjHtf3RDF1yMWflS/r8sUF7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O5XJiYuitzdnaY4QWcXxVUMGzSowi0hHkmZjNcthnvY=;
 b=lUa0xLjAybyAeck98T+/Lj2hTPWJ+mz10l+v4T//x11vtDsYvOMq00YIf8W10q88nv/tjjRRVforWl1WaQcJQnzsxCBqbv+rZn56s7W9wpfxO4Sfpepl1mYyyQ4ZE5xqYjCP8F9Cs8VXQypSw7dvTvTBuyZHbr+Jp9D6dz9cWyAjJx2fwUtu94GfND3PL36HbVg3pieiSACsuv39TirE7oZ6uNOqMXinyJ9hWGMUA/R7RvxY4KO19t1lv12sn6gI/X/X9fMZFK6+1j5umlaWecllHjvW+BUs73rqmHpTt3XK3rv7o0tfZgPewwY8reePZ36qemb0j+Y3/pmxAhjnEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O5XJiYuitzdnaY4QWcXxVUMGzSowi0hHkmZjNcthnvY=;
 b=KT5cbs8x3V3TaC0Gm61ceMZUp/z+nFGYiTuykSLRst01udEwT8CATd/y5piLHpNPk/+ckZ1UEnhPy1MaHGiixnGRsjN2tzFWPqzIOXeeyxkh5cDxQojdb7Ycj9iTa0bmNRPVu5LRPt8Dd9FK+Br7rUQB+uBG4rCv4T0m4d9SdF4jQtNF3AzPV/2YCEnzzQqdx+gfyUSvEA8LtKfVKTiaeSywd79Fs9Bs7xKuxhUAJ0pO2muTOrXr054hHqZFMj9Otn+O+yIq2BSV5a43RZjFDa7LnSskXR/f+HFhmaRiwkEHzYU2QIim0sXBTAoL01uvg3gDtdh3eYE+VUr+H22t+Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7745.eurprd04.prod.outlook.com (2603:10a6:20b:234::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 17:24:33 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 17:24:33 +0000
From: Frank.Li@oss.nxp.com
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	shengjiu.wang@nxp.com,
	daniel.baluta@nxp.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	andersson@kernel.org,
	mathieu.poirier@linaro.org,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	p.zabel@pengutronix.de,
	linux-remoteproc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	shengjiu.wang@oss.nxp.com
Cc: Frank Li <Frank.Li@nxp.com>
Subject: Re: (subset) [PATCH v3 0/5] Enable DSP device for i.MX8ULP
Date: Tue,  1 Dec 2026 12:24:25 -0500
Message-ID: <179614586133.3024140.10222091942916653269.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261111031808.570680-1-shengjiu.wang@oss.nxp.com>
References: <20261111031808.570680-1-shengjiu.wang@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH7PR10CA0018.namprd10.prod.outlook.com
 (2603:10b6:510:23d::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7745:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d57c1ae-ee90-4042-2eeb-08df4fcff708
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|921020|260925021311599003|260925022911599003|260925021911599003|10067099003|56012099006|261028144727099003|261026121527099003|261022113327099003|261026130827099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261022115727099003|261021130227099003|261021135927099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: UXvLA7ZQip/hmHVMb9EoJnPloWj5wWTyFm8TDsl6iiViUzV2TBtW3dY9vxntHt1x1O57lpGLTyIewAjxsIUZLQ6yv1nuI4wMjx9zv5u1KkSJhbVJOCTWkH7XAXnUh78/J+70NeG/I4dQ0sgR4BEP5SmFJlL9+tJ9mVQ2kRI+eMwg6b+yvb3AgzKHZZd93+PanoKnOdFPLsD2GuJAaqpd7sbQXLmn8o8AgV+TiAugqTaL95+z2ddYIzWKRNhf56nM1F4a6p8VbeyExA/w67qAHFIHbrnL5pFOnAWvaL1Y59FoVr1qX0xOaF1vnTddLyXYazdBdgbMXA21+CVKM3GPoIcMF4M1m3CNoGx5+Wt2kk2grkPfWd0/ChxT4uItq8kg5pmt5BvUSVD6DMww87gs4fe0jfhNurYwOzDiTUTGaU3DCtQIMmJ5nCdTa+o7J4AeE8RM09mx0lqAfA+kkz6EHU9o+sUjYSsjapbtYqPwoCXOiKnXGVjolabFGn9RrjU0G0xh/WkNI7Vz/xkEQhPtpmhgN7Wx30HRa6rlrI/LMHhuw+tmfpufspBkQo8B2LXtaIWHiPDcYq2dIQP97qRpXecsF8xhL88l0d2bZeIQSIz5D/xamefasdqYGze0UPFzW/dgxkHOYnCicbsJlIdXgWk5r7aYLkw08kA3xeXB2su6LU5basolxBnUVuJG7o9hFFk5YtYnmc2m7NPepQPd3A==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(921020)(260925021311599003)(260925022911599003)(260925021911599003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022113327099003)(261026130827099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261022115727099003)(261021130227099003)(261021135927099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q3l6ZXRwSkVaMDR6ZWI5SUwxRmJ2WFBQSndRbFQrRkZNRFl0TXM0azFqTmQr?=
 =?utf-8?B?YktYU3BXWWNLNXlRWXlldC9PVFhlUS9OUXNLNlVHaWYwUE9XMGUxRDlSdHpV?=
 =?utf-8?B?Ump3MUJ5SnlCMzRhb1NjV292RnpiOGZBemRTQk9PQk02R0FzMTlTNDZnQzZu?=
 =?utf-8?B?YVRpTEZnckxwd3ROWTNWdVpVRXlFelZyamxsSVg2VERkOHkxRWRpdnhzR0E0?=
 =?utf-8?B?Z1MyNzBCR2d2UVV1MTZGTll5WHBoaXUvWmgxTUZHTGE1WXZBaTlYTTRrKzU3?=
 =?utf-8?B?MkFvdjdUTEFqbjRQc29wbDRYSFpUbXRiRWtvQWJhMVBwRW9nYnd0QkxvbVMx?=
 =?utf-8?B?QWx0eklBellZd0hhWUhTMkJ3bWFXdUtHd2lKSGxYOFdvcjdpRmRXd25IZWdz?=
 =?utf-8?B?UFg5L0VUdGkraHp2TGY1ZjF6RDlMNDE3UWEwWTlsRzBPRzZsU2ZRanY5a2dX?=
 =?utf-8?B?eFRTUU5XM29sUkVVN3Q0OFNpbytiN0VxM1g0YjFYRUR2My90QVBFM0U0M25W?=
 =?utf-8?B?UXhrNXRSQjB1WnNJS1FxTWtaTWN1SWVPTjFDeWVvMWlSSHJjbStLNCtaMTF0?=
 =?utf-8?B?MGwyUlpRbFN3Z2ZXYXZUajhoMzl1WGdDQVI1cHpxVjFZZFdrVllJcHF5enpP?=
 =?utf-8?B?b0lRaDhSUlFzWFgySGYyaHY3UmFZamduT2pHbUdrZjJBVTBJYk5rTVFTdnU2?=
 =?utf-8?B?R2xWUDNIditBMHFOWS80UGJLWjc0VkdiQUdCWTZFQjJ0NDN1TnZMMGhuS1F3?=
 =?utf-8?B?RHRHUnRtMFAxNGdUL2ZxOWptNENvenZ4cUpCWHRXSG5jTTc2UjJJNFhsYXpt?=
 =?utf-8?B?RHBJa0RsSHNpQ0lFRzR4Q3ZiSjhYVk9yR0d0em15dDVZL1A2Ui8xRkJPMmtp?=
 =?utf-8?B?ejg1QVQ5aWhoaDVmVzZnR1p2azA2RmpnODNFeGtXMFZ4ZnpxQ1NCUXNTeGlX?=
 =?utf-8?B?bGlLNjJUSDJRWW43bmtpVzRqK2VIdkJmVFM0c1JoZFFRTHNyMHpXMFUwWGVi?=
 =?utf-8?B?OXNVMzlkUGwrekNJeDhGNzNzOHQ2aU1ZUlJTSUcrbFdRTkQ4Njhjd1VUd0tO?=
 =?utf-8?B?eW40Zk9hS0NuM2RIMGFtSm9FUXZob0lURzY2NGs1NXYrQnNJdHpkMnRLZTVM?=
 =?utf-8?B?WktKb1JkMmUxOHBJa2NwWHBkNkxKK2hRRjZ0TFV2QnNNejZwZGxEK2VJWERJ?=
 =?utf-8?B?c2pHc3FIakVjbTdENm9vWit3SVFVekN2UUdrd0h0blF0NjJvT0QrSUlNc2NS?=
 =?utf-8?B?QWtDWXNCU0Jxb2ZTQy81cXZRckQ3RGcxV0VmdC9KVlYwZ2kzN3JqNkhGQXNz?=
 =?utf-8?B?aW1naktzeEI4Q1dEaUlobzVmVG0wL1FVZFBvSHVnd0RJcFl6TFpYS1QvVXdZ?=
 =?utf-8?B?M29MRXZ0TzVKbW9pVjY0TXBwaElOdjNBS3ZVVVYyQmJPQnNESndydjloQUF5?=
 =?utf-8?B?VGxBaVZMNVUrZ3hSNlA1WndpTnR0ZkRxNXZITURENGhEOXpVVVorUjJOUUR2?=
 =?utf-8?B?U29HdHJlaUZkVUdwY0JGWmQyYzhHYXRtVENVTXZGUExpZ3pXeWVyUmhEMTZ4?=
 =?utf-8?B?U05qU3ZCSitpRU1ic2I5d3RCRE1uUzVsbVk3YWRTZTM5aVplbnp1eWExcmdH?=
 =?utf-8?B?a2tzZjZpV09mK0dzQ1VEQXo0ckE2dXE5ZGVMdUZRdnh4a0RkcFNlVzFka3Ns?=
 =?utf-8?B?RlF1ZE1GalpQeVEzd3JBL05xdXBHSFVDTU5IS3lmK3VXWkNFRHJMOCtJVXVh?=
 =?utf-8?B?d2FINE9nL2lyZkJZdUh6ZWVmTmpoZFFHeURBZ1VwK1BqY0hDK0VaS2J3eTda?=
 =?utf-8?B?R0lkaXJHZjZ3TnkrNEFObmxzT01qZXIvQ2xMNnVwWlQvdzhRcHU2Q2toRDVj?=
 =?utf-8?B?L1d5aVBuVmZTVU9SV3pYLzJsSjRFMWxDR2pNZUh5R21kVkNjOHVYT3ZCclEv?=
 =?utf-8?B?YlZ2Vjc1MWpEOUNxSnVUTWE4Mnh4WkM2aTRqTEY4Qnk1Y25BYUtGOXlvWnVD?=
 =?utf-8?B?cGtlenZjRlB0UUlaREtXeitXYkp6SUMyTi9XWWEvTElxalpYZ0dhamhOeWNW?=
 =?utf-8?B?b2g2SWpWRFFzUVgvM2E4bWRlUW8vcXZIcElZSHpKN3JkMjlsZXF2RXozTWlU?=
 =?utf-8?B?Z0MzQVBZL0RNV292UXlHTVlvVjA0NC9qV2JPUVJHaVRic1pZdW9xeUkvUzhs?=
 =?utf-8?B?Z1Y4Qkl3L3d4MVJtKzhCMS9YZmkzU2V3MGR5c1RHR1F5cFJYcklXY1YzSTdK?=
 =?utf-8?B?MisrdVFtcWtpd1lOeE9oZm5nMnNOSWRyMVQ5NFhZdlNjT0gwcXRiVlVnRmdF?=
 =?utf-8?B?Rjd4Y2pWTmdKYlFMSUhxSlUvV1FPNnlOejZVakk5dk1OVTRUMTA2Z3VZQ0Nw?=
 =?utf-8?Q?W/PrhSg/G1zH1CUybmkA1hPcOEEd2GRSgD9AS?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d57c1ae-ee90-4042-2eeb-08df4fcff708
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:24:33.2373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LOebcVnmWmQmsJCSKaPVMFXdwrwXcDW6204HpxXLh557VB6m49uSoOIbZO2pVgEPtzHD0laevm5I/Jxch7suWd1ZSY0SOf1wByuW4LFu+WInv8cC24Zw/7O9Bsh1G+AI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7745
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_172437_281582_1852A9DE 
X-CRM114-Status: UNSURE (   9.43  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.9 (+)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Li <Frank.Li@nxp.com>


On Wed, 11 Nov 2026 11:18:03 +0800, shengjiu.wang@oss.nxp.com wrote:
> From: Shengjiu Wang <shengjiu.wang@nxp.com>
> 
> The debug reset control is one of the HIFI4 DSP’s reset mechanisms used
> by the debug interface; add documentation for the optional debug reset
> controls and update the driver to use both the soft reset and debug reset
> controller APIs (the soft reset is already documented).
> 
> [...]

Applied, thanks!

[4/5] arm64: dts: imx8ulp: add HiFi4 DSP node
      commit: 0373a9ce02687562269d6a8f0434c639d151bbea
[5/5] arm64: dts: imx8ulp-evk: Enable HiFi4 DSP
      commit: 18f516f5371994251eaceb6d2edd17adbaff05cb

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>

