Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26446606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eIY9//sw;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PMK+/5ru
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uVgCD/g+vxKKIKywtDNm/X1sosQg2B5HwQgIkq+yIYI=; b=eIY9//swv7oN6qPcry5cVBFWmo
	2YWdb4I11JDvCTbmxxc+8bDpbgBb3NTdj2/7TrwzsjGBzDP5iu9ExR/yTgFGqjNWdTFUn3ScZBGp+
	iHflaPtHR3qSiaSbUVSSbY9x9bc9vfENtVpiWL8pi5nIuP306sSFKL2e1qJs+6Lqy/XUmfyKw3oaI
	ux9maDu8UC4YFHXXFk38dd/2BvjWy2oRPtVhcewaHlSE0mpVUNxSbiJZAtOO6F25h7kBkjrmvNHph
	aI24AYAL42Y0RDZgHTEfR+EIh+EdfRTsfPjsShXNztJHSfVjaKVOzXTZAR4HxakZ5FsJdpSGUfd/I
	ZRZjhPWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxSJ-0000000DMwB-308D;
	Thu, 03 Dec 2026 03:25:59 +0000
Received: from mail-westeuropeazon11013020.outbound.protection.outlook.com ([52.101.72.20] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYxSH-0000000DMtm-0sVs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 03:25:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fvyVPba9KVv+AI6q4ZufClWWWYnrZSYj2dVdf+sDIfOyHfzaVV17NFN3dgpCfvBM24O67gNIFpixsy4gksAPl2NVnJXlJ5ifAL1XIPuHLLz3zToK0TdHmxlEq7o3y1MKDKk7rUIRpz5uGjD8X+Ece5rUkfvDMOvebIBRgNaTiesLYH+SlF4x5MWoH5q5Z36jQXLXJAiHimJ/k7Pa/t/GCWnOasVwi8K/CZmNmlO+FrRzafNLn2p/tcoL/fH8GrZH+sGH1D8gpZUtNNHltVrQro0IuSlbHv+Lf9BCQq2kEH3BINhwttUdJHyS11Lve9CB5u8VgelPBC9G5n+vfDNONQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uVgCD/g+vxKKIKywtDNm/X1sosQg2B5HwQgIkq+yIYI=;
 b=xr5C6kZBKtbXRw/vt4b7Iye51seWuL45viBZSJm+2Dldjv5cZqJghWDz0XhbLlCdSdkRZfv+HvEhUXd+6ie3hSuQByWQdLJLheGloUT1uJEfBjjJoKv9GY+lrWLtzP4V+AqJO8YpnmIk46R6qHa9NNHJjJq58GemgLZ3+x8ObZtZ7BV4pmtbm0KFRHQqH+b12pNxRks9s95rszVIKjanvOehqPbLbmNMhARUTzBUW0yMMOsEdHcz8QDZ057sUxyXtNgTT5jb6hPWMY08XFvDgJkb5IEJUVwwvirOw+OypzA8qPfZSnrG99GU5fJgeAcW+YyW0VW5ajgFvatS2mPN4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uVgCD/g+vxKKIKywtDNm/X1sosQg2B5HwQgIkq+yIYI=;
 b=PMK+/5ruqfJrm/vHfojYK3X+xxe7kzRvbHQC4iGk28AqkVaPCdU74WddEtx0tx4v8Y44avLXlmFTDTAMu0Ajom9VvULHUP7ewjKqNXf1Mz57yXX6Fx2HD5AL+WtMfCgaaJeM0KjjdCO27pX4c/ofG7KlMZFetblatI2Kztl77ESdllpdDBi6sZoFJ3tuRWuQJa3SOafJrcEhcB+Yf9JLYT9UlGCDSzo9XOjNkB9e6LXe87aIiVHUQuE6prjEGK3385sezRI66V5zs9WFNvYKTjBBUTC/fzonIJ+dkuU43Gw9CJOvk4KJ6Nn6uA4LngJCh0vLyjQkWOVGpiiJl7VxWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com (2603:10a6:10:10e::22)
 by AMBPR04MB11717.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec
 2026 03:25:53 +0000
Received: from DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960]) by DB8PR04MB6667.eurprd04.prod.outlook.com
 ([fe80::e1b:d361:7aba:6960%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 03:25:53 +0000
From: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Date: Thu, 03 Dec 2026 11:29:57 +0800
Subject: [PATCH v6 4/5] media: dt-bindings: nxp,imx8-isi: Add i.MX952 ISI
 compatible string
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-isi_imx952_v6-v6-4-ec7be34825aa@oss.nxp.com>
References: <20261203-isi_imx952_v6-v6-0-ec7be34825aa@oss.nxp.com>
In-Reply-To: <20261203-isi_imx952_v6-v6-0-ec7be34825aa@oss.nxp.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Guoniu Zhou <guoniu.zhou@oss.nxp.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796268633; l=1620;
 i=guoniu.zhou@oss.nxp.com; s=20250815; h=from:subject:message-id;
 bh=hM7YNo+QahG2i8+Ibiv45XBkWtXGy+XAQaAAxvA2TIE=;
 b=DRQSmNvQ326ou2jP5ahJTj4v9ySyvwXWAAXwKDDU0Tc/6eF3vWl5AvI2twdE61sWY7xbwl7Ck
 G8+FfnwoSf+C0ME4SmBoDs6jbJwAM4/YCDmMfiT84pg+A87J9RuXbvx
X-Developer-Key: i=guoniu.zhou@oss.nxp.com; a=ed25519;
 pk=MM+/XICg5S78/gs+f9wtGP6yIvkyjTdZwfaxXeu5rlo=
X-ClientProxiedBy: SI3PR01CA0014.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::10) To DB8PR04MB6667.eurprd04.prod.outlook.com
 (2603:10a6:10:10e::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB8PR04MB6667:EE_|AMBPR04MB11717:EE_
X-MS-PublicTrafficType: Email
client-request-id: bff16cab-bf28-474c-9970-5fc69d63381d
request-id: c26a249e-668f-4986-e3a7-08df50ed22c4
X-MS-Office365-Filtering-Correlation-Id: c26a249e-668f-4986-e3a7-08df50ed22c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: msHZ6NaVkjfhyuQUZZiVnPIXaF2YV5fSubhXrMpQkFkhLrrREqraVNd+dlhv/cAymFns4Zasw7vXkTCCn1RA1CmWfbPilF5A7x9Wij4m7HCuhZ4pH0TiCPdICJWt7ArJKXWngvSdVTutiX4MIpp406DbAmRB94eVZ7BlXsJ4LQpFizCRw4qqw2rMRVatdHA+J/THV92r4fRibinWyakVaQFG9gfjkM9l2/iJiJm6qYkwir906kmSxcAPJMd2BG3LiRX0ioGUF8L9FxNLzyTfw348tUhpXEf1vb7d/Ob7isW7n4QgRLyNKSYOL9v2gDFz41DUEIvUzpuHayEMeVIgQ5YyqKMAFpcn5lhyBClq/okpWkzjolFeUm9b16qk1AxCMml9Sr3F38kCR76rEa9uU7PDOX1TrLx5XdymfPXPaI0YFoioxZd9NtLTkuTZf+k8v1f54gkZwfdgfayfgPbtWVruC66GyJvucTPsDGZBmzNJRdp077YXcebFTmjQS9HscOoL+k4olQfGSZgjOasqqQYUXxDcjcVjlkRAfrDBCt6JXnmFoXsJ1vb4RswNGMuGy8KoHGZWcS5M2g4F/JfrQq+kGTsuNmGI4HRxpxrH6MrskdluAjWWfWQYypq9UjBCywTFDfeoUeFZMs4qWDVd9o1+S2yLZXmEoZ7eGn0atuZKilRdd/25ymV8cZb7LzGmGbY4NwYLmoylfLlzao90sw==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Qk1LQ0FmTjRMRTNJN0RGYk4xZDY4aXVxdWFYT3dSTDd3MlNRUlIrbXY0TXVp?=
 =?utf-8?B?eTNwSUNuNVMraXd0WUt3VEtHWk1CY0lsOFlwZ0FSQWNCSTRkMlFNQm9HQVlH?=
 =?utf-8?B?WUZRUG5CaXFpNlA1OEZzaW9UbzBNQ2JheUUveU5yU0d0Zko1R2ZDMmxMMTJj?=
 =?utf-8?B?Ukdza2tSWjhFaklnMDFCVUZpZkFRTnpsa01QUFJqK2JoSVh2YUdPT2tzaytj?=
 =?utf-8?B?TXJtRWx1NlVLeHRzdWZvVUlNTzRDUWd1WTc2YXFYaEc5b0JDOHZyaE41d2Jw?=
 =?utf-8?B?U0ZSeHo0amVIMmp4QkI5SkJxMUQ0ZDhHUlJoRFVZbHNEQTA5cmhkSXo5ckh6?=
 =?utf-8?B?V1NFQ1hnODIza3JVbjA5RGRMK0M1SFBFbCtxd251czRxNGRkTUhQc0F2OXYx?=
 =?utf-8?B?cnJhd2dzbnhrMFZBVDYrOUVNVVVWMkovSmpucVJha0g5R1loS3VHOWxGUzRS?=
 =?utf-8?B?UzFmSVBFSWlYY3B0YWtDeUllcmN1QmFzdHRpb2N6aGo0Zzg2YWw0RktUU21k?=
 =?utf-8?B?Y0l1cnVIbm8vNFpsZkZqNHBIeWNIbitDZEZlbHdMQzVVUVgxYjN6eUtSN09s?=
 =?utf-8?B?Nk9TSURnWEFUb1pFK2sva21VSHJQWWJIQ2ViS0h3d1ZHQUdreTVZb09Zc2Yx?=
 =?utf-8?B?NHBGU3JGcjBrWitKbnpFbVhwbFdvZ0c5eWRUb0ZHUHp5V3JvWXBVdkhWTWty?=
 =?utf-8?B?K0ZJWmJDUWJMdjh1aXg1MnllT2dYU1RxaDI0bnZ1MTBNbURBOXoxVkx1V3pq?=
 =?utf-8?B?WFhDVk1TeVZZaWJaVzVNeEljbVR1YVBVYWNkb1JzTnpFYUlmZzZ3MjhlTnVI?=
 =?utf-8?B?bER0QUx4eTVhOW9BQ0g0WUNRQWJaY1pOTCtXR3ZiL3ZtZG1mVkVBYmllU1B3?=
 =?utf-8?B?R3FnS0tVTE14TlhlNVQ0ZGdOOFhtQ0g2L3BqaXdTRzQzYU1yay8zRkxZT3NG?=
 =?utf-8?B?MUlCQWZFSnJRbHRwUXBmdjBGZHdMbjR4VUFvRE92aWd1c3AxMjM5OElsbE8z?=
 =?utf-8?B?djhNM0lqRWp1VmY3MmZtYWZTeVk5SlJNQmpOSU1ZdW1odXNNZUFuWWt3UTNv?=
 =?utf-8?B?RENYV041T1JnZ0x5aW5UVVhwSEJLZVJQUGhqZGFPNDQwcDBFRkQ2blphZWNh?=
 =?utf-8?B?SEdLNk0vZlM2Qi82Q0VtcVBlUHRPbWh4YkFibXh3dGU1cWdUSW1kdk1tcjRQ?=
 =?utf-8?B?ZFp6em1kZm9jekY5bGY0YnF4VmhXME03dlI4N2FBckFENWlzVEpYMUNzbWpn?=
 =?utf-8?B?UkdiWklMeEdYb29XTnJteTFvQ2MvaFV4NC9oTWdnZUo1Q2paZU9IOW9DMFo1?=
 =?utf-8?B?VGw5SEZMeGRXQkppVTd4KzFoKzlWU2FXYVExRG9SaThuN1JORGJwbUFKMStF?=
 =?utf-8?B?QVQySlRsOEd0OXAxRlBUZVBseEdmeFRrZ1VERTI2cFlaT0FGL1JDQ1dSclNV?=
 =?utf-8?B?YzlOR1AvWkVrZHhYejZGQ0dLSkwwU0NqeWt3QmJvRVFiM3g2Z1Y1clN1Tjl5?=
 =?utf-8?B?RkE4OEoyVTZsVTZmMHhaTGFTUFgrZ3pwOEd6cnJsVXlPdVVGOFBES2lXc2E2?=
 =?utf-8?B?Z1BLdHBwclhENUl0L1dXbThqSyszZGk4Z29JN3h5bVpiQ2U5N1ZaNnJycURM?=
 =?utf-8?B?ODBLTDIrbUtxUmhKaHRnT0RwVXNTaXI1d1N3ZVBGV3FtZ3ljL2xxR0p6TGpi?=
 =?utf-8?B?V21Gdnp2THlJN0JZc21SUjlyS2N6LzN5YzZzdllnUis3aUlLNHc2OHFJYThU?=
 =?utf-8?B?ZTRIQ2hwWFR5cmxieFhVUlp0bHpKODVkclJRK3ZvNVNXUHE4ZmNNZVJvVEx4?=
 =?utf-8?B?cnZtR1BBLzR0VUpydmdPeTY5Q09zSUc4QlR3cmJ5VFhacHlYL1pib3VkVzFq?=
 =?utf-8?B?R3h0N0dOcDJqNmZjTll6ZWIwWTU3NTFkL2VEZmVMeUk2TCtsRnY5b2dqUWI1?=
 =?utf-8?B?NzdLS0pXYm51ZkNIczlWMi9GMVB5VnFjT0QzVUxDanM3RHFqaVJMaHZWM1dy?=
 =?utf-8?B?ZUdGaStPYm5xZVhXdFFxb2xJVVVMemNtQjhDK1dlUTU1RXBDaUJXem1XczNt?=
 =?utf-8?B?K3dEL0pJOG9XQTQvYXB1RE1yYWo5bU5Jb1hKZ1pwbmpTZWNkQ0Z6WVJrVTRa?=
 =?utf-8?B?UHozSlJRcTczNGsvVzFLUDJON3hqMHMyQnBYcG5XK0w3MExDRURSMTJVQVg3?=
 =?utf-8?B?VEtJazBCNGl0V0FVMzRMRVFFcGVvYnhqcTZJTjdxdTNvc081V0gzblpGS05W?=
 =?utf-8?B?VUV1RGhkRXJUWFR2bWUwdC9xcHBnZGxYZ09qb2lpbDl2ZEF5MGZlVUw2OFZn?=
 =?utf-8?B?SGpocXZwb3ZTOGxaL3A1TVpBZkh3eC9wNDE2RzBFOUo4T1hXL0s2T0t2M0tB?=
 =?utf-8?Q?+HW/XaAbvvNpMoNffxpYA9g/xsrNnCszoYdG4?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c26a249e-668f-4986-e3a7-08df50ed22c4
X-MS-Exchange-CrossTenant-AuthSource: DB8PR04MB6667.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 03:25:53.3237
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 623+CfzqcbTT7rBQtyRfpy3gV+N47UYpfVNHsR9ShASLbsQjK54E0nnd6htaiGIwWRQdR8ifKKuZZNZU/WGzARk2w0NgGuCMURr/fZ7p9AjuEvWtXkbLk4WOurnzOxvI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB11717
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_192557_271862_4F77E687 
X-CRM114-Status: UNSURE (   7.68  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The i.MX952 ISI is a minor silicon revision of the i.MX95 ISI,
primarily addressing RAW data alignment. The core functionality
remains identical, so the i.MX952 ISI uses a fallback compatible
string to fsl,imx95-isi.

Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
---
Changes in v3:
- Add Reviewed-by/Acked-by tag from Frank, Laurent and Dooley

Changes in v2:
- Use fallback compatible fsl,imx95-isi for imx952 (Frank, Conor Dooley)
---
 .../devicetree/bindings/media/nxp,imx8-isi.yaml        | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/nxp,imx8-isi.yaml b/Documentation/devicetree/bindings/media/nxp,imx8-isi.yaml
index 279c9cd3034a..d0a99f00a45e 100644
--- a/Documentation/devicetree/bindings/media/nxp,imx8-isi.yaml
+++ b/Documentation/devicetree/bindings/media/nxp,imx8-isi.yaml
@@ -18,13 +18,17 @@ description: |
 
 properties:
   compatible:
-    enum:
-      - fsl,imx8mn-isi
-      - fsl,imx8mp-isi
-      - fsl,imx8ulp-isi
-      - fsl,imx91-isi
-      - fsl,imx93-isi
-      - fsl,imx95-isi
+    oneOf:
+      - enum:
+          - fsl,imx8mn-isi
+          - fsl,imx8mp-isi
+          - fsl,imx8ulp-isi
+          - fsl,imx91-isi
+          - fsl,imx93-isi
+          - fsl,imx95-isi
+      - items:
+          - const: fsl,imx952-isi
+          - const: fsl,imx95-isi
 
   reg:
     maxItems: 1

-- 
2.34.1


