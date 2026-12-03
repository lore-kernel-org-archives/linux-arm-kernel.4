Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE1C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 21:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=elGprW3l;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VflkeSTn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DBbA5M6CmfQTJZNsk2bxVtc7dlfWpq2OJgVYSNTJmO0=; b=elGprW3lyhhzeKiuKguvIX50uY
	tUAiUrfGMX5SX1bUSDtscy9ZAbR0I4JBz7Bk3OhJwizfTsresjxc73hGXEUM4IKgzjOu4bH5YK305
	7JPzf16WbspXAbXaiE7YTcFi4isAEMH2MK5sigEeyKf5eConpfBj07w4lQ9S4LrCbs+TQc29TXt37
	fUPZuJ6MWJ2lrnZBRxy9GPWDa02NS1h+TESQogUqFN0ETU7eCUHgH6nUfmBrpbwg0mjhWVoN+zvoU
	lBAmVuOvuhRLhLIebqCwH1flGfkA7WDC99gq7BqttMYPAEmlkbkk2X6QMHPxykvDuPIaBEIlnXMoE
	+1mQmAJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZD3n-0000000FuLS-2N7M;
	Thu, 03 Dec 2026 20:05:43 +0000
Received: from mail-northeuropeazon11012028.outbound.protection.outlook.com ([52.101.66.28] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZD3j-0000000FuKo-3Swl
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 20:05:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sr44PmdILQZPmw+EWiqorDCgiFnDX7p2mJ5/cucT3puQoriqNT6LSh/1oBrCc+JJx3vjZVZ83VGLzvdqSLmZGhXnLsIq6wf+q7gRH8P79dTBMT/DkwIKV0J7QUqSORVjFV9gZLK44CcR0KsmdKkXt2K/r6vXKV111Tlr/ZsYgq32DcjvH8XB68Bro6U0lRGBoLt9WUDL+BVL9pUA11w8g1uGB68o6AsDA7FDWKMspjqfMsGYnU0R55trQcmsjrmqtpTwahsSPu1qfS8c8XzpYgvbtnndIP4x+dUknDCiED/RgttRmZqCX9KyAhgnxZYD8eUdXueE+dkOFucbgU7X6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DBbA5M6CmfQTJZNsk2bxVtc7dlfWpq2OJgVYSNTJmO0=;
 b=qO6rAmH3p+HMGdkutJMi01ujgAD1miiUHlH6MFnpF4F0kAQ839KmvlFCiES3o26n32WtEOoFRBdz76bXIw/8Hp8QZez9dU1p9PpTh70Fy8aPsTkOL/D/rYKVxsjWnLxGaV9f7g9TLb9KG4FNVekhNQfzD8ruwFlT6b/QnlJDIqjIFDKkZRzhx2ur+WR1vWm/qjXTmQ2WXM5/9ZiMtcP4ruLUhmOOZddBrfN18c7BRVxVz7SA4gbEc3LFAy2ReO/HyUNRg2BEC0l320P6tfd/dB5R1QTCIjRpdfma3x/PfKpHv00dfMyHnCdsnup/97/UH2vI/gvhXktnntd2RX23bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DBbA5M6CmfQTJZNsk2bxVtc7dlfWpq2OJgVYSNTJmO0=;
 b=VflkeSTnHCRI6WtjF0TD5evqI/1TkahnlglEvHR5vGZC6tmjKq0t40Vcg06QKs6W4yPVT3Wr/4uFoDqCLpFBadiQU7WI3ftG1HtL3ObFKbqRpxxZtL9DSRnrRO0pNuj06oNR0ndhq69kDX27dyEVBbX2avSpqhJCbaOST1ckOpLfXxKqcBbYqJIdGdYhtju1k19aF2k6tATpYAgcFXt8mAZhT8u3hdHMplt2yIsOTzlmuSt5hX6nyWKapMS5gKykOWnBfbOw+4hcC3ePsgDYlCwT4d3BXrm5ZyvWT6mGfUaA7iRksNbOKWScDK8/xyeBnmE4YITSVX4SnNmGoBqCZw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10528.eurprd04.prod.outlook.com (2603:10a6:102:445::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:05:35 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 20:05:35 +0000
From: Frank.Li@oss.nxp.com
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Yannic Moog <y.moog@phytec.de>,
	Benjamin Hahn <B.Hahn@phytec.de>
Cc: Frank Li <Frank.Li@nxp.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	upstream@lists.phytec.de,
	Conor Dooley <conor.dooley@microchip.com>
Subject: Re: [PATCH v4 0/6] arm64: dts: update imx95 Libra for the newest hardware version
Date: Thu,  3 Dec 2026 15:05:29 -0500
Message-ID: <179632832159.1022101.10442691774109153302.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203-wip-bhahn-imx95_upstreaming-v4-0-c5e940fb8e1a@phytec.de>
References: <20261203-wip-bhahn-imx95_upstreaming-v4-0-c5e940fb8e1a@phytec.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPCP307CA0012.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::13)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10528:EE_
X-MS-Office365-Filtering-Correlation-Id: 82157e69-be8a-4778-006e-08df5178cb0e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|7416014|376014|56012099006|261026140227099003|261022105027099003|261028144727099003|10067099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: n6GGolQWsF9ncr1ooA7mpdlRythaX7CHWwpojd0ZUGIcmJYva97Ulyf1W+tr6V/nZUbpfa2tfkzHiWvUL6QBmZawgB2lguGxtwzxn4ujDMP48avLiwcXC210TTm+6Ggv5lAhnqV18ONI8Lqt1vbxJrDWZZiGP78vtCUqUrgTRC/QsbMHKMXWLXvMZbItRg+yysAzUrVhnIxzy09UPA8lQBgsqMRq55bMVAco4dwp5eJ3/E6bcXh7sazVWHDWeC2JHdyaU5ESxIwDKl7l+phNYqgbRdFVjYId0i1kZwa5hoJRp09LPDvtRR4xxHecfPqj1YUGcuUvUfrZZuy8opnSLdWTXkPwioiETXXoX3eZA7RviE3KA3Soz8ML/Vet3qIDXDiUUFHPhaECh05ncF4JDUIwwpfvBR50lbdu0FVnCHzKglEtni1cY2/rR5HUry7FEZTcIrYjNXUCDLQkI/IxReD0BISsN4Sf3SnOvzK0VCnwInj+5rjldJaeeEKQ+Ab0PoHR2fUFdZPG1Y1b0PoqA5uJVW2zIRI7Z/cWoQuxC4XUc+U/Zvz9O2ZO+nF4PI3CEZGrvmgdpXnnWXAk9GFXoLU5jkM9x3CSldTufSqXN2WXpy+ZPEp4RvhJD+Yk+kgrC0+Zfkq2XVp3/Dw7F16ZDpsQpgtM376G2SBAa6kYYNo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(7416014)(376014)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WTkyeHl0Mk9iOFh2a0UrK09CRExlQ0FJQjBCZzVIZHp1enorTGRiYmwvRndI?=
 =?utf-8?B?NTZ5UXdPTkZkNFVIbUhqUy9IUXJCUkdGOWNhWVpRUHFwMklmS0UyVzBnZVh0?=
 =?utf-8?B?Q0d1djM5V2RHcnFDc1l3N1hwWXBJT2lTT0wwcGZsWlRpUnNyOTRrSDhLSnZB?=
 =?utf-8?B?TjJtMWd2cXE0SXg1Rlp4elE0Wko3cVhHUEp1dXpMMTIwSWk2UVdXeW54bHZY?=
 =?utf-8?B?ZEJTd2V0Z1BEYTRJeHJ3UXBGdlBrT2ZEaXlnQUVVczQ2YnlRSklXUlRIcC8y?=
 =?utf-8?B?Z2ZucTUvcGRmczEyMm50UkdySkkyV0RQV3ZvTTRzSC9Va3JpQlpJaE5qL1gr?=
 =?utf-8?B?MlVWMUxPN3greUw2RE16QkhCVnA3M1FlOVZFTGpxU1hJa0JOaWlYRDhsV25S?=
 =?utf-8?B?c3E3M01EcTg0RUJ1QUliSHVTbUt1T2RKbUNFK2tkQXd0QmJMN3Z2WUN1YWo4?=
 =?utf-8?B?MTRDcEV0dzg4RnIvSGlxNFZ6UlRXcUh4eXpYbmJZVndBd2pNNVYxTEFRK2J2?=
 =?utf-8?B?elRRdG5FSUVHR2ZlL01YYTFtK0lkUkZGeVFJOXpFWklxZktrYlJLUXo4aFVj?=
 =?utf-8?B?bEtVdENMa1ZBdjRyN0RRSGM5ZzJaOWxCdjErSjdNV2l3c1pLWlNkVW1rdUx4?=
 =?utf-8?B?TGNpVnRJbjhMN3pad0s0ZjZMV0ZBaU9GTHVKR2x4SWdtRHg1eTM0eUthVDMx?=
 =?utf-8?B?MlU5bThubktJWkhQNThoWjg2YUE1ejlNSVNiVEY2cEZuOFhBb29ycmVpc3VO?=
 =?utf-8?B?L21qeW5JNFhIck9TVVhVMFRZRTBhWXhCMkxlSmZ3djBiYzFSTnZJOThTTVpY?=
 =?utf-8?B?OGV6VXBrWjZkVkdTam1Fb0IvMnllVm9VY1puS3VzRFAyS3Y3SUhzQ1pTMHEr?=
 =?utf-8?B?cHF2KzJqOFYxQkxFaHc5b1IyL2lNTm9JUUU5Q2oxWVpZTlhMSmRRUWxnUEUx?=
 =?utf-8?B?T0JRb2Z4clBxT1J4enA5eUdwYWtTbWN0aFhmakdockN1Yk5aZFhQaTV3Ykow?=
 =?utf-8?B?eDRQWW9Xb2hGdm5ESjdJYWE4SlZNR1hHb2xROWE2RTI2WHJjb1NpRjlOQlV3?=
 =?utf-8?B?b25GM2hmUFVLN0lybnNUY2Vkd09SZTE1RXZLQ2JjQkw5bXd5YUZRUHo2OXFL?=
 =?utf-8?B?Mkg5UkZaL05Ec0Z4UjlrRDRMbkY2SVZjcENzR3JVd1FwTDJiUXZzbXN2U1hO?=
 =?utf-8?B?S0dSTHAyMVFObGRMUk51bGtqRytwbWxTbVN1TThzN1FPczZiL2FHaDBaakNz?=
 =?utf-8?B?cE5rQjErT3l5Yk1KZUUvTTZzajF0VERVMFp1RU8zVnZkZjJvU054bmQrZ3ZR?=
 =?utf-8?B?NnNHWlh1a3d6OFRKMTd1S1N0dGpRRlBWVTFCbTlFd25OdG1vOHpIekRXMlpO?=
 =?utf-8?B?K2dVTWpucWZkNklsekFReFVkZmxNQWpvK0dseC95RDBKTlpxVGRiOG9zY3p2?=
 =?utf-8?B?Z0ZIUVhrNk1IV0RZWXhhZFZHZDc4Z1lXTTBNUTloTm55VGNXL1F0RTFoc1lo?=
 =?utf-8?B?ZjNmMmdPbUJld0VzRENZOEx6ZXdSOUtlc3R3dk1adFNJQkQwSG50a3VDeS8w?=
 =?utf-8?B?TkZrMGdVS2QxRlJhUzZGb1ZMQjdlanJXZHpsNnVBVXRaZTRWeENOY0VBNVR6?=
 =?utf-8?B?dzY4cVA4VzMvZ2NRTDBQYnFYc3c1MDNVTmtQZHlLaTdPVnVXQmU1STFFSitx?=
 =?utf-8?B?SU1FK2NZNWtQMVN5czVxaWRERFhiampJcVMvOGlQQ2w4ckxFeWVBYjJmYnE1?=
 =?utf-8?B?SlRaS1QyZTk2eDZ2VGNuTGlCc25pWENzTTdPWmFPT1pxQ28vVlVHL3FjVlA5?=
 =?utf-8?B?ak1FMWRNUFlJYlBCTEJBbTlER3ZFQ1NuSUU2cWNXRHJrTnp6SzlMcEQzbFRv?=
 =?utf-8?B?dFU1dGhsSGZrNmVPV3lTRGx2UU1BZW5aRXlBaTR6YzBjR09NRWtEcHkzQ3Z3?=
 =?utf-8?B?M0FnUGNlZU9CTnZ3clNIV1dMN0g5c2EwSHBrVXhZLzZRaDVOQjBEWlIvMldk?=
 =?utf-8?B?dWVZbFpONGIyZ2Z4V2FBcmlCc0t3LzVvS2g1eVYwTkNrN3M5ZmFGenV6NlZx?=
 =?utf-8?B?elR5WGxUSit6cWU3TjFpTVhqTDIzQ1hxM2xJN2QvcjhCMG9lNEd1NG9hUzFI?=
 =?utf-8?B?MEloWmJLckp6Um9SK0NJK24xZFU1Yy95anIxVndTZUtPL0djbm56WWFmNjMw?=
 =?utf-8?B?YXZ1cERZb0tTWEZRaTEzTmtUa05OQ25nSjV3TUdEcDZVZk9lK0h2VXNub1NM?=
 =?utf-8?B?c0xLNVE0c1VhYmFBOWlLZWR4SithS0NKZmpoVCszYXFnM1VsNDN2QWVBT1JI?=
 =?utf-8?B?VGZ2VFkzSjA5M29sTlQwS1gxYnhvUGZHNUhyZEZCeEZUY3lsNDMyZ3RzUnBk?=
 =?utf-8?Q?ntMF7iqF8qsWbWOAzRMmReT+aj7bnOGmBRk+b?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82157e69-be8a-4778-006e-08df5178cb0e
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:05:35.5390
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4qYrryrKJ7ByA/RHJDhztROQAtpnDKldkgI4jv4KzRv3W1EWb1OHpjk7RnpxSYFMB9pGHRAoVsaOBLYWilYf8K4fI5El+wBPd8AJmrZtTosUTyAjDOinpId5AGDqejnn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10528
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_120539_875419_3D55AA74 
X-CRM114-Status: GOOD (  12.41  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Li <Frank.Li@nxp.com>


On Thu, 03 Dec 2026 18:51:19 +0100, Benjamin Hahn wrote:
> The Libra RDK and i.MX95 FPSC SoM have been updated with new hardware
> revisions 1618.2 and 1620.3. With these new hardware revisions they also
> got renamed slightly, as they have been integrated in the phyFLEX
> series. The baseboard is now named phyFLEX Libra RDK and the SoM is now
> named phyFLEX-i.MX 95 FPSC Gamma. Add the new devicetrees and bindings
> and remove the old versions. The old versions of the baseboard (1618.0)
> and SoM (1620.1) were only ALPHA hardware and are not longer supported
> or manufactured, as they were based on the i.MX95 silicon revision A1,
> which is no longer available.
> 
> [...]

Applied, thanks!

[1/6] dt-bindings: arm: fsl: Add phyFLEX-i.MX 95 Libra RDK
      commit: 0d0ba4714d2c086c129414660762b1b38b6bd64f
[2/6] arm64: dts: imx95-phyflex-libra-rdk: Add phyFLEX-i.MX 95 Libra RDK
      commit: def8b389c303623689d42d80d7f9d650bfd7f663
[3/6] arm64: dts: imx95-phyflex-fpsc-g-som: Add temp sensor overlay
      commit: d5315f1922c44a256becfa7046c1c1c723b3801c
[4/6] arm64: dts: imx95-phyflex-libra-rdk: Add M.2 Key-E 88w8987-bt overlay
      commit: 8789091fb6e7174a2042d7fb37d4e6b41e91a995
[5/6] arm64: dts: imx95-libra-rdk-fpsc: remove devicetree for old Libra
      commit: e271874572105e88a9855bd3e5dca7d0bec67bfb
[6/6] dt-bindings: arm: fsl: remove outdated PHYTEC i.MX95 FPSC
      commit: ee632742ae09863a6c0f2d6b12c3d20fd93fa255

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>

