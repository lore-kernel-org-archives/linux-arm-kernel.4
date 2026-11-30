Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09BA606A320
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gio2UmUZ;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Nkn4Ggac
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G7I2h1K/VVyQ0cZAnmlW718DoBhoWp8s3ihDgCJPlc0=; b=gio2UmUZdYEq9ve/ad7CD/wpv3
	gqvL2uB80wpWC/FRrTzb4+gee7IAcGwtO2c+zN6tMLK4OGZFIhDDM8LmGlsUoFk6QkF3wCoB8KlIq
	9B+Kqz2a7WLG3g17yajxmpQ6/rM8gdwxJk3uCLUNfmHkbrZmQpctEMg2H4lWvc5eHzAMsAeXA5Yix
	oE0SUkeswwqyMgB9cXRuC8okmvjjS31KoYO666BTv5XIwmQEy3gi7v2K5bhiowYJAAuesRmwFzZ/U
	Ln8Wdo9J/EPiaCXZb9F7MakRmawk3fJaVqs6f0/togTbIU3RNlga+0HAyaG4ON0wsNzMLQliU9M9+
	8R8aGm1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7mC-00000005n77-1DNr;
	Mon, 30 Nov 2026 20:15:04 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY7l8-00000005mxv-37xC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 20:14:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sXlzQXoe3vO7f+I23nj7gwiOLCYBKM2JBroYPAw7WVRN3g2b8JQ2jIOjMoLDRin3NVBAfon3AA/YuzhKkxJZF+2aDVOjYpewMQBlTjEwY/ZRtadQU7q5yKD7jtQyCCA6bEMRw36p3pLjNuaku7lh7Smks+ezLK9+wbFuA61CEOeXGHZ4pAOQiq35c43Yy2QAjL4kkObZ/sufNmBAFl0tuys59H8tz0Z3R1Zl14ipTvU6YXitGUFRYIaT9/1KlOWGrkipjBQ1b8gvkqfbjT69Qa7Ugf81O4OshCmLGQBCy4Fdx2NAUpkstX8AM88KYOTocZZQ6JFJrbMPxC8Yh83RIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G7I2h1K/VVyQ0cZAnmlW718DoBhoWp8s3ihDgCJPlc0=;
 b=mgewHQxbmawzWRbdsTTQJaFQ/Yr4V7hKJq+hN+/cIOwBN/lH7FPEIxKMv/tGwI5aPfNsdiLmKofb23SEvd7d8U7tprGn94He7a83766CTF8IDh7rWVgkw3M6R+UKQYOPUJP62c9F6Ms6RmD4Q2Uqa0P3PHHu9WaHJ8IQ90v3njq/4pLcJYTMzfmdbO0KX7pjD/dMjiLQp9sJFzNVHZKCqsJfWx5+rox489NO7KLfNkToiVaYZNUaOFMJbjzUK2naeGL4YMMuwPOnoNm89p/ovUW1yRijx1ZLwvBjMPotNVmSfNYglGhTjX4LOup82GTSIyO11yg419P9ytVXO+3fcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G7I2h1K/VVyQ0cZAnmlW718DoBhoWp8s3ihDgCJPlc0=;
 b=Nkn4GgacUKwDE53RvDEeL2xZCZrKHnb1uC8dS/QubZGJHufEelkyyePdKPs3/z3hJS5Wocdxr71zQJ5Fy1b3Q+UC4dgz+Xys1roSSD4dK/vJBtqbO7jQVJbA6ORL0AurcdvMzpAswvuTEJX1onbnrmkzBzgG1ut9gHfD1BxBKoSipmcLUbyPcT/yW+gpopCaOGg7mTXMcQIwxYEbMje+Is2x26pXhX4b8F7yM0lk3AwtrgR+wf6Y5cgMcNUUQKfGzZ57Ap2Q3x7XHKMxzNoNQlNGH17TIt/DWlNSVj6UvowOSWAFGrdwk7idg56W0Od7paKXB5bMvQgufc02nJ9cyg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB11640.eurprd04.prod.outlook.com (2603:10a6:150:2b0::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 20:13:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:13:54 +0000
Date: Mon, 30 Nov 2026 15:13:45 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Lukasz Majewski <lukma@nabladev.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v5 2/3] dt-bindings: hwmon: Add National/TI LM77
 temperature sensor
Message-ID: <aw3Y-RR_CX35sv7D@lizhi-Precision-Tower-5810>
References: <20261126124402.3015577-1-lukma@nabladev.com>
 <20261126124402.3015577-2-lukma@nabladev.com>
 <1c56cd6a-18f2-4104-9d5d-1c6bff6dc848@roeck-us.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1c56cd6a-18f2-4104-9d5d-1c6bff6dc848@roeck-us.net>
X-ClientProxiedBy: PH7P220CA0131.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:327::33) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB11640:EE_
X-MS-Office365-Filtering-Correlation-Id: c98a5f7f-4362-4c1a-d359-08df4f1e74ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|366016|23010399003|4143699003|11063799006|261009223027099003|18002099003|22082099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: /Jjdr4ZKQv5zzhVXMPOLGK8yNz6oDZY1AetoqFU5a35hs/Bfah6IxUU+TbiLG2ptfciWNBHN1LJlxFz4oZB8w6N1iFJlj9gSGLMb5R2Uq2bhM0IU2bQ8F/YNd7q3XUBffdx9BxpZymLDmJ5X1VIkBs9pJeJZAW2Hk2oF4yO2UVa5NFBCUGk7xKaJHw+nQjG+75CU6hVFV8sUHJ+nRJiDsKyzK/LKNyqn2X0KOqjXVicBbpI9Z+/p8Tul1U4vMOUxiYIs1InOrG20lqm76tCuJy3e+srWqakPZ8VQYVyyeziPsYmFpKFV8AOM5RiWfjvltJRoJO4BWhOYObFRRJ9lJW/cfR3IIryqEx7muTfKhnbfn/yrht7uF3hm2Hm1VrCIjqz3X8ZUbj8Nrvqw0DeOQG5N5iNK4GVKB9T5QS6X7IT8FyzviwcEYu/PezGteAghnunQzbf7yZ9s3LCVGm8XgOhmNCzXG+4zZnZNRXyyeN2o4yeYfDPS8mCdx2WwOJk8mKZTnyrHU/OcDPZJMmzMje9/rrRWy/Y4KxzeIGxJQTxCYhDPSsaBJrNWAzkybhkF8yNCBWGAOWG70ITDks8N3DmJ97ijLtK/VvWFUy6IhiGT5uzsXIbEvm/8gqoZL9yO
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8ZWjYWXGu3A0eBGdRCEwQdUffD0m/KRVuHzzw1akOKX6Kb8fHZEytUl+56Da?=
 =?us-ascii?Q?q+vBrAl6IU74/7n/HylQQEcgf6cgVLZyXazlYdssGN+kD1eghW/S4QQJLDni?=
 =?us-ascii?Q?5AhBbO2AoVhc07xJockjIXzKSJmvG3CyAYw9VqoxLebQyxQ9S5HEd4lOUqhR?=
 =?us-ascii?Q?mJwnZ6C6NnC02Rs6i2gHdcLkPZHa0AIztN2S07aJXoccMtrbEyOeggB+XkuK?=
 =?us-ascii?Q?RrC5eXDsnDWSLXnv7VQ8BP9PBxqaDs1c86M+XVJgRgH2FLJYOvBybI5xKzVd?=
 =?us-ascii?Q?2HBBaM1kUPj47uWDzTkOlJTenC71agN/mBhNFp9t5+iw37M5V3WzaRhOsHJY?=
 =?us-ascii?Q?YeZl6pIGwzvoAq9CphsvVbYuCwePgkoTf+UKYh4i6MotDlp8uKTCdpD36Drh?=
 =?us-ascii?Q?3ezd4/VmmxfMnwdJXYOLZeLsvat56gQrb7ia/NXXGIV40BfNklr3oH6Phyhe?=
 =?us-ascii?Q?3gBBPhPuJO5QFu7k6UnCu/AMTxDVc1j8psPuds3OJ6jpwbkh3HUCUMsTBq45?=
 =?us-ascii?Q?nTGymuVaurOeVLJBJfo7D5/diFtTTJqCSprLj5YClPQJzXlkShGEW8yur7Gm?=
 =?us-ascii?Q?ziw2JNmel63s94SswGS4J0/Vl0kdtDZJFiOQR29g9+0HGdk4dp49Deht9qjj?=
 =?us-ascii?Q?3zHeDkPfXPU0z5dw7U2hLBTGjvgZq605ZBo5JijC2CTMIhPmEu312KPF44f+?=
 =?us-ascii?Q?77rcfj94nLBKvsGEO1VWOE9k8c/0B75YogQ7KVPTzDczb/xafUhKmATaFGTA?=
 =?us-ascii?Q?at+zLEoBqdwuZwYVRgY09lB7G/E3x+ENIp3IHJ7vqIGkv3qQtDpRy+/B9y+F?=
 =?us-ascii?Q?TuPE9sL947AKk3fLAmil8EbqYHFPOVskppsh/rD3EwXZcLAubAELsGGnO9mK?=
 =?us-ascii?Q?d5Wu8zJYreucm9Aet6uT4Q2KYJ8PUeKIgQsuPxaA3gxxabBrnwRWT/nSs2XT?=
 =?us-ascii?Q?Mf5w/rim5/+Aq+l19jeLZm80Im+i3hcOSUduFMvjMiq7Dh/O+/1aCULedypt?=
 =?us-ascii?Q?tpVZhcY416YLswAA0eLtdnCfma7JGkxaTwwD56Gk+8hluwD5U6zw/kmetZ42?=
 =?us-ascii?Q?YC8w+OcEmytMRxrTxzcfQq33w3IqB16am1ZCMfXY7oH1iN4+eAWU6t8IDNr0?=
 =?us-ascii?Q?KtP1GshpV6YH6ufsbh0rZskJfOVLpYywPP8N06FsHejF16VC2v/OclGuCL3M?=
 =?us-ascii?Q?1ogSdZmp9Le+u23fxgwxwsqiemNjGf7dskK4HnvLxiIXdW5tjKFOXTiRDmnh?=
 =?us-ascii?Q?0yPlGsrfGK8rXTEd0O7PA3pmXoddiEYwK8e7aClMKMcghBZr8p1Bvv0+3U67?=
 =?us-ascii?Q?BA1j48n8CmHt7i41VF8Yn8fcBMzKV7/zc7+xezVJPId3EC+7QmATTJHc2aas?=
 =?us-ascii?Q?+XGgR+FjQagDZl7whCZ9AMoSEnJf72yoFDyWOcGylQPU3+PiM7aUVWO0x/U0?=
 =?us-ascii?Q?jiii9i1TvDO+oJoG3J4CZWaMCV+IVl/od/s2wiicHw39bbGXMAdxQmuLVd0Y?=
 =?us-ascii?Q?92ZazBQclxnPmyEr9ofK7fRB7dbJ2Fg1yozCOClTyrKkIjsnW9D8bYi+S682?=
 =?us-ascii?Q?JDXuON/0nigBaKdNPQ/nrDSMX9SrOuN9iWj87YbdcYqEkYDl2zCIhTmGNGG9?=
 =?us-ascii?Q?taOcR0hdsgwZK6XCSslcG7isDk2++bG+SMlgi9fGCkXuym1oCwFtPK/XEAzA?=
 =?us-ascii?Q?vasgWDG42k3ojAKBW99T7jOOoj4Q8ARKWogilsvZ8FZy1qibz2ZPErTV+hRF?=
 =?us-ascii?Q?HeOGjwk3L1nyRR1wWjE3NWrFaqXmgi1PSvnTy7QcMhj3CpKXWhXb?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c98a5f7f-4362-4c1a-d359-08df4f1e74ea
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:13:53.9889
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bDVco3Gs1WThhdPoBDL1YhXyBcHJRklhycDniH6Lu9Hqx1e1GhAsjSeT9CoL7v+qOByL9F+HsGy/gQyrsamHgfm9eTPnesDREYjIQEisTB/iepX3I3LxLDi7F1K5g4WG
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11640
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_121358_790886_2B577D3E 
X-CRM114-Status: GOOD (  13.71  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 07:38:11AM -0800, Guenter Roeck wrote:
> On Thu, Nov 26, 2026 at 01:44:01PM +0100, Lukasz Majewski wrote:
> > Add binding description for National/TI LM77 temperature sensor.
> > When compared to LM75 - it has two output pins one for interrupt
> > and another one to signal the critical temperature alarm.
> >
> > It also has only two I2C address pins (A0 and A1) - possible I2C
> > addresses are: 0x4[89ab].
> >
> > Signed-off-by: Lukasz Majewski <lukma@nabladev.com>
> > Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
>
> Applied.

Guenter:

In v4,
https://lore.kernel.org/imx/20869dbe-f47f-424a-98d2-2c61768790f6@roeck-us.net/

You said this patch was expected to be applied through other tree.

Do you expect I drop it from my tree?

Frank

>
> Thanks,
> Guenter

