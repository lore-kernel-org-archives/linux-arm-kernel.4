Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C1A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SNQ2msyT;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=EP0qEJpI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8Micpr4fLWJYAWH7eLqiMswcsLh0hHCxCDO0VILohCQ=; b=SNQ2msyTUOcDXktFP6q+HGrdGY
	w6Wrdn0oQNF1+6Uoz6ibdSOHAGiNSUTTPf2wLy4dC8jagoaVz17vi1IWOrpbwInliVQnlEr58vm/H
	2f5qWAfokqOJNUSf8Z0Szo9vD5usVy62BMZtpzYcZo0mO+PsLceF5kiphJ6BDfBPSBxXe2oXVgxRW
	i1VnwLJeXhZENGmBsKN08QtJDLYIoFRChlyZguzW4CBFgtwc+c3tS5BCeUmDuFiIwewqqI4coR2XR
	gIBZi+qgf/DMJx6BbO1fOgwVf5XeNsh3gMj2/QGkTS4PNVe8SQypwS7sHV+fhtReNiiFCfRyIJ//x
	FBShDvBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrVA-0000000CnPP-1J3k;
	Wed, 02 Dec 2026 21:04:32 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrV7-0000000CnOr-3Od0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:04:30 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KBTh+TPi4WeGzHdUCK2rUUjbpVz0Y30XNrg1Lk/aMc4iLXGUA4Xi1qdfxb+ti45kyl0zzDQj9UQ8b37s7iA7CislrjHvZJbQPnFROYZFUUJ3/YBPOoXYXlUAPyQsMIDJ0TYPEYnbHGGS2HVUiQ4xnFDJgTI3LdEp7/wzftEnUsFMNTqHJLrrc6xYNWGaBHAKfOrCsztjV++2ToiFzrH1VUQSK+kNpsTvdUE8bWpehgZ+zHCbgIjKb9PsboLRqJmyc33Mp7XrYCBWIzv2i3rBSi2D4YcZP4yoWgjjRVNQg7YPBP4RliOJ0di2qZQGxxTlGO1eoFvXzI/BysSLw9FhNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Micpr4fLWJYAWH7eLqiMswcsLh0hHCxCDO0VILohCQ=;
 b=sMLshRtubSv1maCi4eYLQ1rKn9BwOhxB0/V+pxinDjGimF7n/PhSH1oviOFDVWpQe6kCgVmrpQEsmmHjOYc43CUvMtxEIxlo6JuN4RV9ETrjoluWSxT0RbAF1u9/jrzdnLFPb47T791ANWwZ+WSWxmjS7QT4Gak2cPtXKfGfb/befv9cTbJADd5EtN0hcHzory5SvI7BB98yKZk7Fl/c59SohbNUezCp+hgK7/WmiuGzgSyh7hZu88nm8ey7QDHoqyN4xZxQK5hDShFPaQk/TnUYYGMJbistptgxC/qA6UnGbdtS7kiAdJhNC6NYerhOWRD+JujkULjCyqBIDBg+Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8Micpr4fLWJYAWH7eLqiMswcsLh0hHCxCDO0VILohCQ=;
 b=EP0qEJpIaK4ZHxgVJopqTsSgv418HTs0pvCDvJm29Xc1g7O0MCQRICshjEOQDdm8txUoCe4gffm1tkJt5Alzx9nu0Sl41WQdy9UZUXqVk4AEmQR/6gKaZzJVkx8opK7b3eFyAW3lqzEMn0luOZEr2UOPg4yOLq0QQ0W7n2gZQZoHtDlg1FcJmcfrfejeWtb/IGZeQvBoerpVKsWRzJPm9ekEWYbhwC8Q+zJwHfRfyrxcfraGITPyP+weeduyy5NctolCxx0wSNavkTCXdI0m5EpXfOJKWSRI9e+dTnn1RlZSSTsLPaqwc6T9poI/1Xn9BIV8Zh/1aD60Rb6vdiiRMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI9PR04MB637574.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 2 Dec
 2026 21:04:25 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:04:25 +0000
From: Frank.Li@oss.nxp.com
To: Sascha Hauer <s.hauer@pengutronix.de>,
	imx@lists.linux.dev,
	Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	kernel@pengutronix.dd,
	Fabio Estevam <festevam@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 0/5] arm64: dts: ls1088ardb, ls208xa-qds: wire up SerDes lanes and SFP+ cages
Date: Wed,  2 Dec 2026 16:04:17 -0500
Message-ID: <179624541408.26765.6989599615887838473.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127104820.1990733-1-ioana.ciornei@nxp.com>
References: <20261127104820.1990733-1-ioana.ciornei@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH7P220CA0003.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:326::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI9PR04MB637574:EE_
X-MS-PublicTrafficType: Email
client-request-id: 262bec5f-2504-4cfa-9cf4-ec26786b4cf8
request-id: 9a3d257a-46a7-4827-11ca-08df50b7d88f
X-MS-Office365-Filtering-Correlation-Id: 9a3d257a-46a7-4827-11ca-08df50b7d88f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|366016|376014|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: /XU3UPe2rCyXBOCDG3kgIqWRMrhuGURiE09aw/jq28PFvRYYigMgrsWhwPA+g8+uWt1DF87Mm+8sYHmAsqptt2Pr7dtDXXDPak2V1EiqRyEy+mmIkkEwTIK9Bj9z25Cy/6ZKwFl3/9rrU0QqD6nZeB6RatIZfbxev1o+11mgaBsFSGaux7UyrDbEkP2b8rwZpPe6bcT7+kjCSkjyvp24Eut1kPe8gnwY2u191ErvzUWwkgDDU/qb4Bc2ULjEtd3q26M3DplEO46Ot86RVNr3Pt/6Lu5pmsYAO6DdNqvU/Nz5zD43ZE9Lj8pYZaGk/Y3dnbwz/1QWnROYrWpiOSVdnf5bM04TXzXdyHDcWlaK103dyTqzXgLuHDZaaRRgUvIVbSJDswrRI18/Ef3QLhkn0OVK51Jv6folc+6E5qLm8M8ZJebzWiAmlSN9bRI6ZzQKycjs2eH1XceNJOzZrjAjIp9B+0onNHoSfv2owRz46u1ckRdJEEgMI14k0E5zdYuLcY9JXoLvRyUAM1ThyKxB8qjyXJpPKVq9LqmcKcOyX3TDQvxLcyPU2Td4gagSXtMTX62VR7XTzfkll8XEkSbRwZyQ36+u/L9jQhBdvzvPIXueLvxHX+HhuPLJeW0NUe5nAKIWkVG8doyLtyGOuKpUzLGuqcw06j9K3QgDZIpU2M0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(376014)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a1hGTHBsS3VmS1BRbG1pSE96aGxVQXJhZ1MzOERYYUNpYmx3UWZIWFhiNW1W?=
 =?utf-8?B?ckg5SUtLV1Z2VHFrQ1pBZllJUFNDL3ZIaTZqRThyejlFbnJvMm9WSW9KZURS?=
 =?utf-8?B?T05YSUw1czBHSG83NS9tMlJZdlp4T1FmYUZNdzJNU0M5Y1FwelpUd2c5elhB?=
 =?utf-8?B?OGtMM2dSRVdmeEdWdEpmd1BjVkNPb3FzelpHY0hzcGhYcnpweGRBeGtiWUNj?=
 =?utf-8?B?LzZEbktabmdjY1hYby9VYVFzNE5YWE52ekFDaWtBMk9pV04wdlQ3MDVGcXdx?=
 =?utf-8?B?dXcrU1JPZi90Z25LeU1vbVY1ZWpST2I5Q0svYnJnd0U4K1NWWHZ3cXl4b3dF?=
 =?utf-8?B?d3AySWFDTzY3UEtvdHd1dWxaMnBDSXJJRnMyc0c3VzczdHBtOFp4Qm84em9a?=
 =?utf-8?B?Zi84RUFkbStLOXlES3pTUWxKcHNkYU9wRXVhREJBdklzcTdtUUlpZnV3R0dT?=
 =?utf-8?B?YnBjdm5scGJVM3hrMjZlN1I2dkxMdXdWTzZlMDR3UCtTWnZhdVpHVVZwRlNL?=
 =?utf-8?B?NDNCTTIxZkU2VzdKMitmdFlOS2pwa3lQKzF5OUZRbE9hTmV2T1dYczQwOTR0?=
 =?utf-8?B?MTlUcnArNGtpanBYdXp0S2x5bTdwL1lscGFvUzBzQnoveHRVMGE1YjViYXJP?=
 =?utf-8?B?RzVxaWJTdEwxZmxhaStGMVljV1Nwa1JBUm4xcytqS2ZmalFMMmd0Ykp6Z09s?=
 =?utf-8?B?SHNSZ3k3K0xaYXJxb0Q3N29kWi9vamM3S0hVelRocHRpamptenFnRVhNUkFk?=
 =?utf-8?B?YURPQVNwQUlRaXM4dTFSTXZsaERPNUxVUGs1cDdMRDZrU1lYejkyU1k3dkdW?=
 =?utf-8?B?Y2k3VFZTUWw0R3ZzZE45M3ZKUTNZdFFOM0U3b1ZBSDJZTlMyRGhXV2twajNK?=
 =?utf-8?B?NE9iVE5RdmFoUGJSSStSNGp6TXNlcVJLQmZ1V25kZEVqd2YzS3dCZ1d3WG1z?=
 =?utf-8?B?SUFrZHdWb0tkQlgxalhpTm1mZmRKRWdlUkp1bGhmSFM0eUdmQ2VZTmV3c1pt?=
 =?utf-8?B?cWt6UXpqSVh5MUlBbHZPdDN5blY5Q0FlV3dFenVwaThkVkJWNjZCdUc4SFEz?=
 =?utf-8?B?N3VaSGFTd0dtZ3JTY0t2NTdwdE9CcFZUOUhoTkI2YmJKZTBOOCtCak9jODNH?=
 =?utf-8?B?cm4xLzBoUW4rRjQrWjhhQnNtd0Joc1hwSHFtZFRJZ3FWejdiVDZwQ0luM01x?=
 =?utf-8?B?WVZYZmJ1SGVJVzdKcTJXOE9zVmd4RkNWYmY1c00ycVZGaXFjMHFGYldHVjBy?=
 =?utf-8?B?WDVIRU9QbXJDbVZrSkxxTUt4NFEvZGt2L3FOZHRBdlYyMG93Q3RHTXltc05s?=
 =?utf-8?B?Q2ZhVDhZMGFLeklYV1hsSmN1RXJuaTllcldyZ3NucG9NU0FxS0JudkJqcTI2?=
 =?utf-8?B?elppMC92KzFORUhVSEIySFlzeTU3cmU4eGJ5bXNBVldOOXJsbW05VzdaZmh2?=
 =?utf-8?B?OVJ0N1pDS0VHNDVKVzdyUFVhRnNRUXJYRGs0dTlvZjQ2cm13LzFUWm9qdXFG?=
 =?utf-8?B?cTNubWcwcEhZSVg2QmZRNHJMQ1RScDBQemdNNVcyUlVSQ2lSUWJIRG9pNHp1?=
 =?utf-8?B?bVpVT2ljaGdqODJDSVprakJRbE42bGtiQkptV0ZkaElyeWtUa2hzRWdENjRy?=
 =?utf-8?B?aXg4Lzl1UXVGb2FRODZVcVl1WDZmVkVPZXZiUER3R2JLdHNQYUpHZzVKcVM4?=
 =?utf-8?B?T3dFaHhycEY4Mm9ZQzdLaEFqMU5xMUdTNWtaT3NZb1ZhYjA1RTJkVmRXdldl?=
 =?utf-8?B?NzYxY00xWjJQVW0vb3ZVYS91NmY2SGgrTUVBcllFd1NiZFZia1h1MDFJRWtI?=
 =?utf-8?B?QUZZTkFPR2s1WEJ2ZzArQ1RxcXhsa2JWWmM0TlBYeHVGN2x4N05qSHVWNkl0?=
 =?utf-8?B?SGlDVmtUeUt4OXdOamhUNitxeml0MkQva2N0bERWWXBsWWZWbUhuNDAxOVNo?=
 =?utf-8?B?SG4vQ3lhc0J2SWZaRE1mVjdYMUVRcWRmRk1rSDJZVFA0M05oSXB0MUhJdXQy?=
 =?utf-8?B?ZXBIVWduVTdMZzVGMDcxSnkvS3RmQVhEc1FsR29MOEZiUTRzTXZodHZ5K1l0?=
 =?utf-8?B?Z3dncnRHV0NiYnBJSU82cXM3MVllVWpKRllpaXpkM0Z1MXZmaWpnaUo5U25W?=
 =?utf-8?B?YWRvUk9haE8rQzhlaHR2Z3l1V3BvMmYwblN1QjNKa2JMcTlTRGJLTk9ITHV1?=
 =?utf-8?B?Q3Z2S2lnN2lCU1p3YWlwWmtDdklqUVNJNll0RVYxWTBFK0VJY05ySTBEeTBZ?=
 =?utf-8?B?RnN3M3pUMnFzQmc3RDFnYnlUZjJ0UTEwbEFOaGs0Y2xBZVVLN3VXYWhDbFpk?=
 =?utf-8?B?TFZpQUdYbVBZcHNFMjJmOFJURWZWY3k4TXBjZUNYN2I4RnRia25qWUNVUi9m?=
 =?utf-8?Q?DsjtGlzVQ+Us6eT/0ioYSvvk8WdgpytcVUgP1?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a3d257a-46a7-4827-11ca-08df50b7d88f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:04:25.3098
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IAk1Uk/w63AWPUZlqFhVuwJn6XLc3ph1h0Pz6nY8YjcVW7uqEF5sfz496alEaUD4eEVvP07z+j+QwqUvhlzjlNHVLU37yys8guWicrb2JIKhz/0YRIij6mMfFsuyShzn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB637574
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_130429_879914_5301C3D3 
X-CRM114-Status: UNSURE (   9.90  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Li <Frank.Li@nxp.com>


On Fri, 27 Nov 2026 12:48:15 +0200, Ioana Ciornei wrote:
> The Lynx 10G SerDes driver can reconfigure SerDes lanes at runtime, and
> the TI DS125DF111 retimer driver can configure retimers along the way.
> This series updates the DTs of the LS1088ARDB and LS208xAQDS boards so
> that they can make use of these drivers.
>
> On the LS1088ARDB, describe the SFP cage of DPMAC1, link all DPMACs to
> their SerDes 1 lanes, and describe the TI DS125DF111 retimer that sits
> between lane C and the SFP cage.
>
> [...]

Applied, thanks!

[1/5] arm64: dts: ls1088ardb: describe the on-board SFP cage
      commit: 9334bcf3a13641d7f5327060076849c95c91326d
[2/5] arm64: dts: ls1088ardb: add the SerDes lane to all ethernet ports
      commit: c96118b5ae1ff88a34208cdaf57da491fdc8be4f
[3/5] arm64: dts: ls1088ardb: describe the on-board TI retimer
      commit: ceb794377f8e1a8a1cd7c8ec23d21da06924ba05
[4/5] arm64: dts: ls208xa-qds: describe the on-board SFP+ cages
      commit: 9ee074edbd5f518639ef8f0bfce53a643a54c09e
[5/5] arm64: dts: ls208xa-qds: add overlay for on-board SFP+ cages
      commit: d149de64d6fe36a9d5a3f5d76e9e96d02a555ac5

Sort nodes for patch 5.

Best regards,
--
Frank Li <Frank.Li@nxp.com>

