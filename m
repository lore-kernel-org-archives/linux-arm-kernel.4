Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0D1606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z8rct6/1;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ChB7zeS9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y/u8JTMz9rD0YhsgjArlxRtQV2Wjwhi5XK25d1Imr6E=; b=z8rct6/1iYk1z8xN2x7bYcPYEm
	AVmnIsWaUFkmi12kZnaH5LjTqyI8mqgRux+kH0d1VdcyV5RWvZt73DJ2bpaQQtmymserdWkchHldN
	Mo3qgDpmob5dFLYhzBWkDIF42GgYlPc8J333/gj27d89mfqNZjJnY3QEguLDqhTO28xNWERDvr4vs
	M15rGSNqJD59Av9oiumjAwDG7V8rXzgIs6dG+4Yxg4ZkDWYEhiLE8dTzRKS36jM/eUZvc41VV5fPb
	a3eyPfdek47wGnWu0KQ7bo8UER5v1dEP02d4WZmZp857WzciThPldgiYxqH2Sy+kQuMgj5CggWdjJ
	3NGYVeRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsIU-0000000Csqd-1dcu;
	Wed, 02 Dec 2026 21:55:30 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsIS-0000000Cspp-0Z0r
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:55:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cSdmqqlOWXK7VJGCK83++lqIL6ciTInXnFvvlhGqNpYCOLOnQllGDrfJWUhgK4msNWjP9dJDe/qz2t9WAUqgz3dVOsFg9UIyJV2g77wi7PrDi9wNcwR+wFmiFeVPpfYc51M8/SJfkdZrcP37v9Wqe753f+jy+hcIa57kxO8GO4LvpHeyc/jFmCbDiD4FxGPtq79kkPCie/ouVH24UohN6kbGo5YzdSGTw0BUVTrE5RgcoiTHaoFIOuhP/8C+OFr6PW/F8mnjxVtkMx/C1Tgh+iQdy1yU4BPBB6kwxaJ5p+1uxMvO53owmeHxOnmYcvWVPI3nwF2kxDargccrEsQDKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y/u8JTMz9rD0YhsgjArlxRtQV2Wjwhi5XK25d1Imr6E=;
 b=X4QZZcpOQ8+tYh3MgFbGF0pEyHO5EKDnDU0myQImmmpiwDeAF3W+CR0+b7307lhoh8dsyawMJOXRg/sDgPjV1qA2L37zviuCsVbuv3GWku+bPED5FWUmL79MX12+3Mm08Sn3y5KZKyXBqNmDQqUA1ROi6KBzTuXEbyrTGNssxICx4RlN0Fkf/3u0p4tHu27THGoU0MIavlcSDvkJkLE/hgQppG8t/YJqR57COlF1DuTjcTNqRrw49RyOTh6fore+g13FT9V1s7n/GphtAtQ6iuzUHMRlKp5UFeKcQPtl4huiuL8K3FUJWiM79xfswD0dpZW7R0sT6SrAWA/CZufRhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y/u8JTMz9rD0YhsgjArlxRtQV2Wjwhi5XK25d1Imr6E=;
 b=ChB7zeS9hAHqcCrEr5PNkjvuu/QZkajWcQOeg2xnD1sQFEsp7E1c6TpcNX9P84tnS0U2Yt9ZmuZhxFUnW8R2Oo8GNgSyPCopNBa7Rx3Aq4szDcl8ZWwgGSLl4cc2HLUOCjgVSnqklgToEFn0u9vWgw9TnPlH7VlVyEYGHJ4kJbtN4czRvvXKzjbG38bjimJZqTnWkhXwJ9fNq+B0djT4zRyHV2z/bqN/TQvScR6R2BR19HNPQK644BwI2pLCqemHmXxRrMPiR1miF8vR0UAz3fQN9jyBsZOlg4vJ35rVbzt4W/W+kyZofembCaOB2zFYaCH46E4u/IxHZ/ADBXMt/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MA6PR04MB720532.eurprd04.prod.outlook.com (2603:10a6:250:53::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 21:55:24 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:55:24 +0000
From: Frank.Li@oss.nxp.com
To: Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andrej Picej <andrej.picej@norik.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de
Subject: Re: [PATCH] arm64: dts: imx8mm-phycore-som: Add CMA reserved memory region
Date: Wed,  2 Dec 2026 16:55:18 -0500
Message-ID: <179624851554.66600.11326485039259224864.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201110441.3741481-1-andrej.picej@norik.com>
References: <20261201110441.3741481-1-andrej.picej@norik.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPBP307CA0019.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::7)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MA6PR04MB720532:EE_
X-MS-Office365-Filtering-Correlation-Id: 91428304-a78f-41be-e83f-08df50bef7c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|7416014|376014|366016|1800799024|23010399003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|11063799006|261022105027099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: dTjamLESmesxggcjShx5DPSKEjOvvGuIJTZq4DD6Xj3FMld/vg7g0lxkFoYFkFx1CsweywQ5ml3Sn1RHcNYmMF1b15L0yMcBUbz4hMZmfP055XOIizD8PaFtRag2CG9dSLA7DfDcmBjVhamt93O3Dl0zhpaOeEsklWO01OYgKymbq8BmbK6UF72nqgWzSzFgPyzpQD7DKZxqUFKYcoFR0wQjV+ZfSOVv3RAsU8VFjrPCaO/AoN1TBE9m16uAm4NNYs/iKjVMp53lHvNrB4fajRE49lk3bOm2KWZV8fvC846h6ROzwv6+r/2aw8S6yivX3alReZz+Qm15Ip7NUZrkb+Uhwio81kqUnzM3nb/W8LaWOtz2HFLpJfIF5j7pXTW3+XiN7vvgkL9djvHM1hTUjC6x5vwPWZL+kA09vKMC9F0U7xoiJvXJCrDKwNDieRclC2lhZI5D1/FGmJM9pfveO0XvOEna/5eRYAoLkDGahpP/oWaqPPM5zOVNXBdRjR4u1jKC3A9CP6IJotaaEzeW5G6yH9HbCIjCW0TlCGKiQM3Tppg0LmS+ozy5seKqLxYv24L0o6rYzFLgZ+2ZLrj3Lk9Z2UWRctUeySzAZaFffa+O4Kd3u7j2w2zRqMV1kZQmc3uhTAO31REgbOoIeXlAUmP9Dq727q2H/xpC/gW/nWU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(366016)(1800799024)(23010399003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(261022105027099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OTd0OUFjY0dKQnV1Y2hjZXlTZjZWbVRMSlBVL2hNMER4aHZKRHM1aVQ5YzV1?=
 =?utf-8?B?dFRITVVnM3VZMU1JNTgwZ3JuemlqbVZ3d3dIMmlWclFDcFBScC9vTDQ0YTFD?=
 =?utf-8?B?cmlPNUQ5TWk2MGhwNTVJbDFRUFpYelFZTy9iSzh2eWVvQ2tXRDEvWWxCbGdv?=
 =?utf-8?B?RzRNSWdhbW9FZ1VaYjQ3L3gyYXpsNWtrNXJ6UTRaOUNQcGVQNG5HM1lUcmc5?=
 =?utf-8?B?SHpabmFhK3JlT3ZtOU5CNGZyWEpsWkgwaCtNR3JCNFgycGJyMjN6M25TWWR6?=
 =?utf-8?B?REdTL3NrZ3JZK1Bhc2Z5dGduYWt4RXZMWTVBWHVtZHR1cVFFS0FzV2tmWU9R?=
 =?utf-8?B?Rk1yamNuVjZqRFlyL2ZHK3NMV2I2bW9FR1h2aTFESkl2TlcrazRXL3I3QzhI?=
 =?utf-8?B?bUwvT0EyV3VRODI3WkxrK0VKZlFRTWNRZGxHY1NNdG9uSW1rR2xNZWR5NWl1?=
 =?utf-8?B?S2hPOGcvVGVFOWxhSlZjK0FmMEswMEZnaXhhSjhOYnYwZWU2ZEhVVmlJVjZ2?=
 =?utf-8?B?RWdoRHZrMDRBT09OV2ZQM1JlbmNKcDhXNzc0RG1EaGFyRS90b2RuVXdSMTBD?=
 =?utf-8?B?OEUzcUhXZ3NrWE5ON1hXbU1NVERrcHZVODNVNkc1M0NVSHhVVVJWUGJaQ2xn?=
 =?utf-8?B?VWFnOGh0a1V3blBVdjZJdndmRVROOUh6bElIZm5jVGpLRGFIeGtnVFAxVlFx?=
 =?utf-8?B?ejl5dENNWjdtRDZCVitiWmV0ZlFYakFaOEszOEJKK2FQYWVGcFRJaTdBYVVV?=
 =?utf-8?B?WFR1andSN2lhUnBLV0xleEpJVU5DTjVnWUVrZUFia3ZLRWFpOG9EOFVsZzAx?=
 =?utf-8?B?TlliaFZIWHNWZ0hnYklrRnNrbnpRbGY0MkZvanp1WExxUkV5c3llZ25YK3pn?=
 =?utf-8?B?YmEyMXlaZ0t4a2o2Wk1qSTZUN2JqTXE2dzNvcFl0aTl6ekdzODdqNXlXQXJa?=
 =?utf-8?B?Rmc0c01lVmx6Y0dDVk9zVUxkcGJjVDQvbk9HMmJIR0Y3ck8xczdlTWpvakF2?=
 =?utf-8?B?d0JuYXBzMkhTTGliRGovZDNjb1NUREdZTDE1dHBBc3hROTlqTzFzS29LL1hp?=
 =?utf-8?B?RTBKc05wU2xHcUtxbmp4VS9NMTRUSHUrQUhpeTd3YWRKNkx1UmM3emgxNnZX?=
 =?utf-8?B?YWhJUDNSb2x2V2EwcGJOQ3lCaUt1OTNJZnpCVGFJUjllUVJlYlpTbDJmVDRq?=
 =?utf-8?B?aWptYmhaWmxMZ3FZYmdlSUFYbEoyTTVVTXNMcDROaXh4ak1DRUhLK2tIemNk?=
 =?utf-8?B?VDArL3VOL1pyQVNjaStid0dmcUp1b1lJdElLOWtiaEY0VisxeXRHMWt6WVFB?=
 =?utf-8?B?cmFPWWM0aXovVWtNWWIrQlV3TWtCSUZQRTQrSHdva3loejUxNmhLQVhMSmQz?=
 =?utf-8?B?d0xLaTFYQUNhbEVkem55bGc3MzJvbk8vL2xvdHN5c1I3d0JhakN4V2x1Y09P?=
 =?utf-8?B?QThUWFBRWDZwK2V6NEFsdGxja3BSclJkSUczUVJTbUFEWU12VERNelNrZHlR?=
 =?utf-8?B?U2J1ZDVzQUs3UytodGRycm5BamJ6SEhUZ3FCanZ5Z2VYbmZnMEtjS1d0eHJL?=
 =?utf-8?B?SG1qWXBtTC9zQWlNYXlUSkppUW5vRWtJYkNLd05DNkFJMTd5L1pna2k1V2dK?=
 =?utf-8?B?Q1Rha2VPMTdZd2UvRlFhaFBPWTYxeG5NKytZdVQ5cS81a0NYRFQ3VTEzK2w2?=
 =?utf-8?B?MFhUS1hkWkpEVFBzdWlhVU9Mcml0bk03Q0UzcU0wRGR4bmwzbWl0ZDBBVzFu?=
 =?utf-8?B?eXB0cnBUOXZ2V0NiRDJzb3NkVWhyTUVzSmhlRUhYNno3bWNwenFkWDZkQ3lB?=
 =?utf-8?B?RTJRZU15ci81bHB1Y0tOU0lZazBFenpOV2t4Um1Sbk5iVUxVekpjNmJ5QkdQ?=
 =?utf-8?B?aXViT3J2U3JjMGpESXdEZjIzUEZJU1hIVjh4emtiemwwMlVCdDVJK0RMK0pw?=
 =?utf-8?B?elRiNmFCVlhrRnMxbjl2NnJuL0pNQlVZSnl4RnV1Tk80b1hlUVZtc0o0TVJY?=
 =?utf-8?B?bzh3U1NPUXlka2h0MW10Tjg1anNsTGI3eUdTNk9uQ0IwbFIrc1hDV3VCZFlh?=
 =?utf-8?B?bnkyYTIwRVB2SmQ2b3U1ODdjT3BQMXVNQ1VpNFNORjJTWm11dmtNWEFISncr?=
 =?utf-8?B?dHJvYTlYQ0U2UVZlcVZqcWZJNWFNOWdud3h2Tll4R0s3emdiV3c5dWx2a3VV?=
 =?utf-8?B?YXBPMjhabWs0SlhOdHd3WC9hQlcxWmVoRm9YaWVlZWxUVXorUWtJdWNZenRZ?=
 =?utf-8?B?cjJjcXUxVXJrcmdZcDhtSmNDMlhFS2xXYnEvbGZFa2RpUkhiaXRVWUNVODN5?=
 =?utf-8?B?MmpEdmVMZ3U1YnorNXQxTk91VDdvNTBLZEp0ODd5ZHVOMkJkSjA2M3NvRFhB?=
 =?utf-8?Q?rYN8bwGZW5tR/JYEL3DTxJkjSe3U1udT5u/As?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91428304-a78f-41be-e83f-08df50bef7c8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:55:24.1645
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ayZL4eBDKzhN5OxaECR/81DALq7SEI8pXLlFEmua5KubT3F8Txd6dp0UpcA9VHco0nwYgl+G4tuX0S7v1jehhJz8KMqASFSPETGNhcw/Erh5tkhR+uxQn6BX6wAcs9aS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA6PR04MB720532
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_135528_194894_7508006C 
X-CRM114-Status: GOOD (  10.88  )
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


On Tue, 01 Dec 2026 12:04:41 +0100, Andrej Picej wrote:
> Without a linux,cma node the kernel falls back to CONFIG_CMA_SIZE_MBYTES,
> which is only 32 MiB with the arm64 defconfig. That is not enough for the
> display, GPU (etnaviv) and VPU (hantro) buffers and leads to failing
> contiguous allocations on phyCORE-i.MX8MM based boards.
> 
> Thus add a 256 MiB default CMA pool. Allow it anywhere below 4 GiB, so it
> fits all RAM variants of the SoM.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: imx8mm-phycore-som: Add CMA reserved memory region
      commit: 44759f047bf683b29e471e7f5bffcdeefd64a61a

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>

