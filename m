Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DE2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 04:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vzwGwquV;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=B8+RUn+r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cm/8Ulfw/H0+lVRv9gdoYilmZh9dzbmPBbkZygiaGQk=; b=vzwGwquVra+itjhDjgbX56jKGK
	TEb2nJu48yCfVScR3KcSrAHbWfcZ7ci37QTxI5haGva4gna/Dj1ADleBRlb05ee4Mx5qEXYC0ExQE
	lgvhuQZTIC20DW4La6RG2tDwVGRzFRSjV0wouCHN6LuvkXXkfF6n07sSJ5aR6nAKeOZjchGqPNvgU
	PRJCyUQW9pFej6x0EMpW4O1u2rmsXM48OiZilVwd6Y+jCOxqnkcZrKzAXuKgSSpXaZVNm5sMwQwY4
	TDl0Lgy9ssntciy+ahl6Fe5xzgwyuhtq+CeGmH2VT82C0JpRjMnRIuDyJkfg6KmQM4lFjRyZwsxIa
	EmPhKDew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbVUQ-0000000DqCt-31Oz;
	Thu, 10 Dec 2026 04:10:42 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbVUM-0000000DqBz-3g96
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 04:10:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q9ORlm+PoKS/z8+YTNI7ta421zG3DAGjlJvU9+9cautfzTaVCGzF4zQp4KCnqzOTxPb8rt3jQG984DOjJzQ9WqQdTRKOeObOynZVN38bvOr5vkHdq40oU/6biWnmO5EbsyBUrR4vr47+9cCstYqfLunwH5CHKDd2WTdzoiA3we6o6zRZHy24dQhkkojIPWm7/HOnYdEQ+zIOdI3zNTIfaG6UEC3vO0dPRKW2VzPkrXQ2yinU51YdvdTp9Lk1hvzHC9hwQtcgOh6nKsyJmZuoiGRi5Ar/yJLUnmHm2NIx/YY3CCQ+a7B8BsWaWBFbov/p7c+NM/s6/vcQ0F3Rf8GqZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cm/8Ulfw/H0+lVRv9gdoYilmZh9dzbmPBbkZygiaGQk=;
 b=dC5ZGG79ePsynIrcbUIXkr8RGJuV085OUqUoBBXGcYIDp9IyX0KeGuOho2feYnsdyQRTr/piNvyIp6qfzyMFTuKyVj6tJOmuNm3H66jU93DLfGvpTQz1uG6Fw8YiW1WPRBf/NBylZ7Yos+SzAbh2TWPMWxtU6kj6dvGcdszGCa0CA2cM/I3TcIfHK5M4Clu0EeqGHncP7cEJBMZUqpBHQnGpchddt2J3jpMvozLPauPXcPXFIPKPsL5fcR0aGFNvQ2wGZOF7nbYm3axArtzaHU7FkZjOQUan/AZ3/tptNEfY7q2wamRhAymxpmozrauFnWih2qyLIL6DFv8FVc1Cyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cm/8Ulfw/H0+lVRv9gdoYilmZh9dzbmPBbkZygiaGQk=;
 b=B8+RUn+rMeNChUTfzf1EDCtIV4yud15V4P7k78ahLBISCL73s8TEa3OVUlFNmMpctUWsKbzCsRGgFXuplp5i2VeadUDBnty+MsDEtLt85Cz1tXGVIubWWFJbDkLFa46MtSyDsgIceL2CUnei/0uf4NDdHRXSqDR4TCQZyRd7qqOF9CxjWVB5Dtq7V5WayIp/JqJcoB00y1h+N8m7Dit+Shi9fTxUuzPH5kS9O9eOEz6RD+al2KgdMBq3nkUS7q9kt3x8c+Ieu2sXMzysIg09+Z142pi1ah7DWhteoULbFcWS5VEq87lIlbva9vdZs5u2r2gmtCTv1Ujp90/ILjr9eQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI1PR04MB5807.eurprd04.prod.outlook.com (2603:10a6:803:ec::21)
 by AM7PR04MB7094.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 04:10:34 +0000
Received: from VI1PR04MB5807.eurprd04.prod.outlook.com
 ([fe80::3da4:2827:d637:37de]) by VI1PR04MB5807.eurprd04.prod.outlook.com
 ([fe80::3da4:2827:d637:37de%7]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 04:10:34 +0000
From: Joy Zou <joy.zou@oss.nxp.com>
Date: Thu, 10 Dec 2026 12:15:26 +0800
Subject: [PATCH 1/3] arm64: dts: imx952: Add A55 and ANA thermal zones
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-952-thermal-v1-1-40ad2068ea44@oss.nxp.com>
References: <20261210-952-thermal-v1-0-40ad2068ea44@oss.nxp.com>
In-Reply-To: <20261210-952-thermal-v1-0-40ad2068ea44@oss.nxp.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Ye Li <ye.li@nxp.com>, 
 Jacky Bai <ping.bai@nxp.com>, Peng Fan <peng.fan@nxp.com>, 
 Dong Aisheng <aisheng.dong@nxp.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Joy Zou <joy.zou@oss.nxp.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: SG2PR02CA0139.apcprd02.prod.outlook.com
 (2603:1096:4:c9::15) To VI1PR04MB5807.eurprd04.prod.outlook.com
 (2603:10a6:803:ec::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI1PR04MB5807:EE_|AM7PR04MB7094:EE_
X-MS-PublicTrafficType: Email
client-request-id: 610d7a8c-5036-4b34-a76a-dc844369a9b7
request-id: e3edf801-19a5-4b3d-ffac-08df567389d2
X-MS-Office365-Filtering-Correlation-Id: e3edf801-19a5-4b3d-ffac-08df567389d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|22082099003|18002099003|921020|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: MeW7SAziJENUbGFWSefFnIoclZrjEMHov9+7AdtjUM7gMcXxEPGZNPdBGY6RsHE40XYFg2cB6H8AIOyOqk8VfJft31Xxt0W8yjH9f9wwwSk/9DAPLs9Idrt9wzwL3dpScXAvl46KhsVUFohFzKVaf41KuGYpsROHr/DPtV6osLzZdupSuDDqlceMVt0vJRbKDKCMlBuMl1mIzAbLiR2ul8k3ZaQSII1qw0a664PHgGp25oy0F+JgYXlT4R6rexGeeRtcLQSbK8WqXoHoIDeGNl+1xSFR8covFLtZeutUsh58L2+hhLsgVdoYd87pbdClsA27KehW/p9JjO/FWW014ZBM4VVk023FqFDPCt0L9v6ls0D1p+qhtLtsmeeRVymBFiM40JBaGJ3oNwLHI4MbhctoVTaCPOmbvVUCz/hcjJMe6Rkufh1vnLusFipyZxY1aixoWMVwEYrRg0oCk0A8Z8TuvIjq8chGE38Y/FSvPXhI62N3zchhVl0mARTNcHbGc+waOFcmrmXLMvsSxjH5v/J2qcJ5lZyyygBrbvQwVe8cl0wg3Gmcbmyw2EHHdIai+lcizuMzi6prjRpnBZ334BlmAlmFXuwgFDU2vyUHW+2aqHr69AxHy0XkwuL2gyLar4MlkLSPTFx35NOCjiTyg7Yk3xmrxPiI57fBVmU4sJ6Pw1O6PbyHiLkYxAo+Mi3BiubQQmwrQM0ATMsnHfkWGA==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(22082099003)(18002099003)(921020)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WDNTUzE5Njd0cWk2OVhVVDVGeU50cXJtK1FZdndnU2JzbVgwWWZnUlB1ZVhO?=
 =?utf-8?B?RG50Nk5WSzRlVytsTlQzcnFDNVpiUkY1RkEwT1RybVlhZjJDRzNXZEM0MURt?=
 =?utf-8?B?bW9PMWtTNFpZaWRhSkpsNDkvSDJQQkRyekpyRWxMY0dOaE5rL0JvT0NGMEZj?=
 =?utf-8?B?WmRXWGprcEFTaTBqbEZoWmt2ZnN4bXBFVHEzdHgzNk04UkF4Z2c4Nlo2NFBY?=
 =?utf-8?B?WTR0bHFDVkx5VzRLdTdOUzYxNWFYekFxcDQzblRzaVhLWjBpb3NUeU44RVJM?=
 =?utf-8?B?UGkvQ1htcm5SUENBa0pJNEFvNEpJYXpKTnVJNE9FcEhIQ0t0SktJMC93cExo?=
 =?utf-8?B?M3o3RHJlNnhJRmgrZDRNRnVLTzZRYUcvdys5SlNtSmRGeWlJOE9CMHhoZjJ6?=
 =?utf-8?B?VnFWWC9FUVY1bHZmR1krSXoxZWxMaDlIWGZ1R0NFbDZ5QTdzQ1oyY2hLbnJW?=
 =?utf-8?B?SzhROTQzZjZFUUxLazhSQmdDdHBrMjI5MGFtbEM0MkJ4Mm9OalhodVc2MDBv?=
 =?utf-8?B?QUsxNlVqL0FrQWdWRWxEU0M5OGRUNU1sNDYzUXhQTWhMV0c5dDAyUUg1K29n?=
 =?utf-8?B?UUpOazdMVzFEL0NNWUFnZk1PM2NETVV0YTRFOFI1SlorN0M5VDVaUEp5Z0Fo?=
 =?utf-8?B?YjBOYjlYdk9ZdS9CNXo5U0EzcksySlpkWklCM0M0Mit5Vm9VNEUwWURCNktJ?=
 =?utf-8?B?aFA4NUwrZGFLT292TTY1Ymp5c1BrRDZ5VENBQTIvYzMrUkJJVGhVNlRmdURI?=
 =?utf-8?B?TDkzRENDRjBwM2k0bm16aXdVR1RJYllYNEREc21qSXY5YmN2N0w3QW83S3Jt?=
 =?utf-8?B?dzFkeHBYNkdWRGwxWWJUQm5CQ1RJOENHTVNBbGwra1BYK2VoUkFiYTJaNWYx?=
 =?utf-8?B?d1BaYjhmeFlsSXh4NGVSa3Z5amF1OWwwdW1TU0VFNjZYQW9iM2hVNUxSR3A2?=
 =?utf-8?B?Y0xHVTNiUkQ3d0R5LzNiT0gwaHVGWnhWVm1keUJ2SzVJckFtZ0lQMHVuQ2tq?=
 =?utf-8?B?c0h6YWhpQkJLclUvdkkza3pQeVRZRmxzU25XTEJPUHMzZU5LN2pYcFZQeE1Y?=
 =?utf-8?B?YTRwUzI1SXRONSt1WHZZb29Ta3hoNEFrcVFVYzFnckhsQk9NdUpGMXBJZzZq?=
 =?utf-8?B?anJWcVRqa3FOZHVmeXd2UEJYYTI3UFR1ajVtTEJBOTg3ZVJTVHBYdUt1TVB4?=
 =?utf-8?B?SU9Pc0VmQ1hrUXBvRTFmMXh5MGtDTUpBbm5seUFpVStlRDZjYXA2ekJUanBk?=
 =?utf-8?B?aVF1SFRQNWdzTXlGaUk5Mk5nMkFUU2F0dVdIajRGcmFhajZlRWJzd0dJUEdi?=
 =?utf-8?B?Z0xLMGxVUTJ6emR0WlNiQWxxWmo0bUYrZ2RWUDBVaU1vOTZBYnVYaCs1ZVVz?=
 =?utf-8?B?N0tpdUJ3djhtVHNVcjVyUWRiWnRDMUVHMnkvVFZwSFA2N2t0ZTJ3SFVqdDRE?=
 =?utf-8?B?SExnRVpQVVZvcUkxN3FOd2owdnB4OVZBWWRLZnJIRVdmd1hsaHRaQjV1b0U5?=
 =?utf-8?B?bjUrOEtKR1pGVWk5WFA1NDZyNVRNWUtZRlA5L0RsMVhXa0drMDdGL0w5VGVp?=
 =?utf-8?B?WTNqejRBNnl4OWNZVUFtbjVUcVFaaFdoUzB1c2l2T1RmaVlBL2Y2cWkybDI1?=
 =?utf-8?B?RWhNOUpLK1hIa2FBTzBwV0hkMDM2aHVia2FlVXJOSGU3aE54YmRrcmpXMUtM?=
 =?utf-8?B?czYrN3F6VjFZOVU4dlUvRXVmUkFxOFJCWlNsYURKUjJZL2dTMWY5djYxUVcv?=
 =?utf-8?B?MytweWxYUnBGYXkvcUU0TkxNWm9xajVjYVB6L2o2NFQxYXJIeXR0R0RjVDRs?=
 =?utf-8?B?ZEh5Y3BCQmRtdTdOYzcvSlplS1lFVWxkcWFnMEp3K3piVzRLS2daU29SODRH?=
 =?utf-8?B?UExxY1o5Wk10UFZvcU9FU2VsZmtXSmtodWxQQXk4eDVOcDJnR2hCa0E5VnMx?=
 =?utf-8?B?R2ZyUlFEcG0zaGNYTE5MbHBZcFBvWVJvZjBSYjJlbTRPQ0dFODNwQ1dIcWh1?=
 =?utf-8?B?TW5jMlo4TkZZUVlmUlZmVDFxMUt3NXVLTkxZV0NlcDhuMGxld0hoMmExdXZW?=
 =?utf-8?B?ZlJ0elo2MTQ0alI4L05SQWRYWVpLUXBtRXI2Vy9SVVd4QWRPajh5aXpaRTJU?=
 =?utf-8?B?cC9ZaXB2NU03M0YwN2dUT1F1bXorL0x0NU1RQnlFMUZJNlB6ejcwejdkdExx?=
 =?utf-8?B?WFZxTUJtVG96c2Q3endSZDNubXR1MG80VE84Y2xzRDBFeDZtYzlJTjVFcEhm?=
 =?utf-8?B?Y01OcmsrTWs4WFNZb1ZIYlRXMUxzTXFIbVA5b3EzRzd5MEFEeTI5VHhvUHh5?=
 =?utf-8?B?d0h2REU4amhTanVqaGpEa3BOcUhVQU9ZZlE5VUx1aHFpOS9xdlNWTkxCOGIv?=
 =?utf-8?Q?MofcjF2osa/cBhonIZzdP2fZ1o3G1ov9e5SG+?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3edf801-19a5-4b3d-ffac-08df567389d2
X-MS-Exchange-CrossTenant-AuthSource: VI1PR04MB5807.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:10:34.4813
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nmFMvS/Hg/m8Hlc0b0kQk2CS7SX9/IQCCyTRPs0n33DHI3i5zk9OD/fVbTs4s9e2CNjNBOYPEKJoj+B/+eYymhv3SwpQGn4kopxLvttC2WA1poy2DTCDKJUpAP6z+Qwv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB7094
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_201038_924287_F2024F7E 
X-CRM114-Status: UNSURE (   9.80  )
X-CRM114-Notice: Please train this message.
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

Add thermal trips and cooling maps using SCMI thermal sensors.

When the temperature reaches the passive trip point, the thermal
framework can throttle the A55 CPUs through the cooling devices.
A critical trip point is also defined to protect the system from
overheating.

Signed-off-by: Joy Zou <joy.zou@oss.nxp.com>
---
 arch/arm64/boot/dts/freescale/imx952.dtsi | 63 +++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx952.dtsi b/arch/arm64/boot/dts/freescale/imx952.dtsi
index c561e654a147..6cb2219e3f3d 100644
--- a/arch/arm64/boot/dts/freescale/imx952.dtsi
+++ b/arch/arm64/boot/dts/freescale/imx952.dtsi
@@ -6,6 +6,7 @@
 #include <dt-bindings/dma/fsl-edma.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/thermal/thermal.h>
 
 #include "imx952-clock.h"
 #include "imx952-pinfunc.h"
@@ -301,6 +302,68 @@ psci {
 		method = "smc";
 	};
 
+	thermal_zones: thermal-zones {
+		a55-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <2000>;
+			thermal-sensors = <&scmi_sensor 1>;
+			trips {
+				cpu_alert0: trip0 {
+					temperature = <105000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				cpu_crit0: trip1 {
+					temperature = <125000>;
+					hysteresis = <2000>;
+					type = "critical";
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu_alert0>;
+					cooling-device =
+						<&A55_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+						<&A55_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+						<&A55_2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+						<&A55_3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+
+		ana-thermal {
+			polling-delay-passive = <250>;
+			polling-delay = <2000>;
+			thermal-sensors = <&scmi_sensor 0>;
+			trips {
+				ana_alert: trip0 {
+					temperature = <105000>;
+					hysteresis = <2000>;
+					type = "passive";
+				};
+
+				ana_crit0: trip1 {
+					temperature = <125000>;
+					hysteresis = <2000>;
+					type = "critical";
+				};
+			};
+
+			cooling-maps {
+				map0 {
+					trip = <&ana_alert>;
+					cooling-device =
+						<&A55_0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+						<&A55_1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+						<&A55_2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+						<&A55_3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
+		};
+	};
+
 	timer {
 		compatible = "arm,armv8-timer";
 		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_LOW>,

-- 
2.34.1


