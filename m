Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B109A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MRdtQ5rc;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pTSOMJe2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FcZt2/UQxCriw8pjId0IPVNWaRocw0QE55rGq3++XUg=; b=MRdtQ5rc3/at3r1BAwPufBkV2c
	iiUhhvyt8RZfTn8lNzs6gufpWpf7pflsqFvWiHVha++4KcXGhtZK0rJB/EcAtq1sZLkHAiRhT6fbc
	eAownpLaHPP1Z1K0M5QivHFE6NpXerjy8qX/gZqqctDmPuoPDrq0TSUQRsn3/WMq2pvLBWGrFvPRf
	mJU7Zu497mkmLlSMTMeGgXG/jnCYvgumRwwKDVSkP41JH2AvZKVEdDI/VJxwZtlyVj4X1CEKxKdKW
	0zE5CVOzKENZY3AuGF28HvxGxtL3JXj4Hg0c17UKmEzPxI7QfpAtTzFTeavGX5yBK2saptExpmUvm
	tyqdKvLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8ib-000000089UW-12nE;
	Mon, 14 Dec 2026 16:16:05 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8iZ-000000089Tx-1ikF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:16:04 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q2zz121l/z8dHUHd+aLeqFZRlGJr/0i6IRsIeGH5jMawVfXs8Qg0NRifok386pF75Z8gZID8zvyrqDecQrCStmwXX95YGDoKMI1XSNL8w/ANslliuz5um1Ov54+kk2oX0ZancZ9tmPco3nJbIX2l/JWptZ8IBXvCpq6k6PjNw/GBkfHUBQrZhbEe/j6fO5ZcxubKCBnGpHenejx1Pmxf1amLhERpS9HMPMQl5m4HSePAS6jsDQxRCgKlu/VChMsPypNX3gmIPDjIqozJ+Zn1neHGXEM7+mTWCTrokQkiKyWx0Gl/akftlz27iScojeP1Y5AXcKfUPWuZaarT5yS/wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FcZt2/UQxCriw8pjId0IPVNWaRocw0QE55rGq3++XUg=;
 b=DmLlyxE9mcaq94vKq7PoUFADxf2xpWJ1NS0OZUiY5g4KQQ4gBfC+Ph6rQ46+jGKsNAcOrfNWHEVvb6ekrz2CMz6HOqKKatsfzz8fGjaiM5gFQcvCRL7lX+TZOEXGcTRuIXmK+tlcvE4SKn6Uix0D1w1CFC4ZClU7PwOzhCnFIjpj3th3C59SzvWExfyDmgu5ExxC081bBUoo/JucPVA7zhCmkiHWSs18qK9IB9LKrzB/0/+FmPWTr0co6SmKAg/1DYleHwsxdJMGD8t57zjkt2c+QhjmQjJQ3ynwXPN2s8Ald0PypUeFWBMZA/cFtoBIAWbKLhIBHwftl4yfNBFUcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FcZt2/UQxCriw8pjId0IPVNWaRocw0QE55rGq3++XUg=;
 b=pTSOMJe2JMAS/G9rKT9f/t8YubWIkvmGOP7azP2MRLCWfD5h2IwiTJ4dVPy8uCn6Ct0m6CQTIxeX7OhxAjlAM3IPh5/XRacppaChvgoFkUr88G3zXAS5ieVgKfdZoYD+jpfx7DY/VPxdUM4ecCH2M0QXtGw4ZYTJYS5G8WYO4Kfh78UO9T7Zv0OBrr3GS9P9UiPbj5q1jZWXziRHrT7bw9VT3yvEQm4yCoLuB79YMdvM64isRE11vnd7ZGOOoJ5sWT/K6HeOBU61KMLQei3J77o9IR31Yqp1sDh70v1bYrkSeNVDeKmC3oRpIxE2ku0GP0HyeWs+nUxHylv40biQPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS5PR04MB9769.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 16:15:57 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:15:57 +0000
Date: Mon, 14 Dec 2026 10:15:49 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <jelly.jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 05/15] dmaengine: arm-dma350: Serialize IRQ and
 termination state
Message-ID: <ayAWNYca4utrOdSc@SMW015318>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-6-jelly.jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214105632.1938335-6-jelly.jia@cixtech.com>
X-ClientProxiedBy: CPH1EPF00000550.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::65a) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS5PR04MB9769:EE_
X-MS-PublicTrafficType: Email
client-request-id: 11803665-0805-4818-944a-dc0a32232d4f
request-id: f954a9b5-b0cc-4a6f-0daf-08df59fd88d4
X-MS-Office365-Filtering-Correlation-Id: f954a9b5-b0cc-4a6f-0daf-08df59fd88d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|23010399003|366016|11063799006|56012099006|4143699003|261009223027099003|18002099003|22082099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: vUrAZ3mEtYnUU4rsIPktpAMWqrEYZ0PJzUVt5wOakDj1QE1dflFjtqFAZNemkjbowwqdaSr0EzoPQcDiZ5ehWAFFyzmf1O6nzsxsZJwyMj96jWRNCeKcYtl8dicK0zDJN3OUAVZDpsOA8Qx2e6+SJzzqFrerebaZaKZh5E0/7+wvBiONtcjEIkBOMYDoKgnxXkB2NygNpdZHeXKJOGMtLzETfjjtfumwwI729+cBI+E7+XWrvv27g0/4jVkjGcu1115rbKTw/z7PEHDle+/gLS348+hy9vtj7jo4kj7edlI7V+PZQmkuGl4J26YpwKktLQ18he5Qv0JB1jSQr/Qic9WlViN8M6c4spJK5/yuf9xmUJCj5ifJqRHw0dKJUZt39Vio/CPEa/gOJeAAbKVb1i9IGjkF8z5wDuc1ZLJ6gVKUp/OzEHKfZM4d2fmYh4vcRh5SkfTEZNZfH0j3bid6RwYhSsUO/kezi6WbQZ/a7lRDAVG+/53ZhyRh36n3LzrFSo3ZmEvkCjrzn36FWeQwxaZ+pOOCSDVuH1/3R+0JVCgrMmBBLFqoONS9hT9m/drpAppn8FCl7kYWs2F6fzz3fylPTyZU4HU01T/LPwRxMTmZbJDWTQejLulZrqxuqWrwZs/8JhNt5Ya/FHvgtzSaOGwIrJDNxl25tcZB3c8TnqY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5cz6gAVgudB433TpkAqKy27z3skWDB7jHqKFmMpm/6dOlaIJTV6/90wLqw1S?=
 =?us-ascii?Q?xD/9JLXO3plMLlaul7bWRWCv0xzE/P9zSph++G/AYMFZ2WX6hlYQlwn3wEVC?=
 =?us-ascii?Q?+0pTnQ3mvbQTUXYULJ6xH4PckcR2JdWgJRDZVMd4BspLgpYIKDZIYBOpvrII?=
 =?us-ascii?Q?TWomTmKtVCnfzYHy0fU5nbqaMhKnapzwlpG4OnjqhY3SunXhlcLPf4uQNev6?=
 =?us-ascii?Q?swppYh/oXe09xF+weeF3wJhGNsM3hopfXgkXn7xzHa0LhPCYnBrAQL4TN4p8?=
 =?us-ascii?Q?6lHznVUFyXSwerLsBUxYp02wSfC4kNCtdqE2mrHsCC5pqxCTnQOTMFfJ6oZ9?=
 =?us-ascii?Q?9umCZrBjs+6+aPwx9Xh3KhTAHTKVebllA2/010MQnksoAFUB/B9dPaH0xXLa?=
 =?us-ascii?Q?oZCw0Apj+0dJ0B1K8KJ+h6CIVls3LWg+bR9yA4SGfkJlY5rTCT11CDsVm+2z?=
 =?us-ascii?Q?5yIujN5CQnnHMQgLRbkjTI7Sx4V/jDRoOiDIZZo2RZAWobzrAcmHI9msyAQZ?=
 =?us-ascii?Q?bad4HH9rfWTGxdtmN43TFykBswF4auJGqpg2UpmrsJttyaemPW/riTQLxCUD?=
 =?us-ascii?Q?Ez8rk1JwJJIAXvaR55dyck+Nypv9aQ6O8LnchZs8uOijMfEtcDsld/3uSIqZ?=
 =?us-ascii?Q?R7AAMg9B9jPm0ll0goZvBTOYAOQ4SzaG5K3Id8barFlawRcF5vHVVGK0RHNA?=
 =?us-ascii?Q?Uhg9JVURPF8UetF3VUDJEvF3cngCYnnNvss5Xh/9SOQLcEgrKSCl5Ath4q60?=
 =?us-ascii?Q?9Aczee3RZnXINhiG+XXVrXIngNOeI9or4QvM08Y3+7osvUVm2YZ9VCedfe4p?=
 =?us-ascii?Q?ECS3jvkkL9dthyaLFtHtyFMFYmKU6bfSC4lvqKFi2+hJ44I4vvM5EkmI7/vx?=
 =?us-ascii?Q?PWWtQoMPjYYL7VnlV0XRGMtygkGAdGFHiGStbLU6JxtsjcdpkGm+EZxFZljU?=
 =?us-ascii?Q?aNaJVIloPLYusewOhGEmqnCHB8qyig2mnI1E7wQjpRj75T1zuah12LH6jcrG?=
 =?us-ascii?Q?Jl0mgYawoYSoX6q7NCu9KBLZ7euNLuqMOc+xjlBXyBvcyrZKM9/xo8KSKi4Q?=
 =?us-ascii?Q?QoUu0wl0HmosVReBHm5oJmschd7PS+nc2UOwxTX5ylx+pPFBmhRY6ggAFF1g?=
 =?us-ascii?Q?aurSNED7IaZgjoW3qLF1lif09YTAre6bRW9q3zouZxkCZc/fcWYRAdUmaFJ/?=
 =?us-ascii?Q?qlULJrU7Lx6c8jNOmwEb5Hyr/T9vXvAFxNRKTWKhCS8qWuLbpYgoBfH9cIgm?=
 =?us-ascii?Q?LlkvNJ+UI3MGsg6u5lCMzmdPUzjyVUxalWW3k0MdrVwLufIJd0E4E88nZzT+?=
 =?us-ascii?Q?60m/A9uvE3LcvqQJp/EnCJqfBfN5KzolsXxaHAp2g7tFCtHsBdsqtdRlr2L6?=
 =?us-ascii?Q?qcqZ6JV68jKFtHXs/J2hHFzFyQZkazZzn/QDzwouIAJkvv6bh9ZnjFJm//sU?=
 =?us-ascii?Q?joojXwDjxgNJ6c8gA4QawDp4lg41s6ouaf5j5/W+Ics+YfsBhMra0jkSe70v?=
 =?us-ascii?Q?8bcNYdzsfHXVCHxGRys8u3kxHlUKqcSeCsEUB7c1oGQrH7AzU6K2lTOG1M3O?=
 =?us-ascii?Q?j81q/4gaJCOwLPU84VV7sot4rOSnBCHCtNmZoaBvKWF1E/jcNFj9psqZmks3?=
 =?us-ascii?Q?KQmcsb3XW7UFeV/NghME4pUcPEgHCcvn+7VltVik0lQocL7Dq8jSJWQpMx2B?=
 =?us-ascii?Q?F9KLk1USpnwSdKnfBdwWOsjtQ3BNH/Gn3Hyb+aGQ9/6L/W3sbl1MOKkrfOA8?=
 =?us-ascii?Q?CxGwhDQBGVpSjScMxr33pe/pmOU55FAmpKauTFQeMxxSxbVPkaEW?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f954a9b5-b0cc-4a6f-0daf-08df59fd88d4
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:15:56.9470
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XsFszg+aGDD52SHQqlNnTC6Iclap7iECX2NPaSCTyk0ZgMqu/LNbkEOFDGvVqrIw5tIAw0Illz46qLDiHfN+V212r0Ay4BLxfLxAeX+i0Xf5vmRk4qwN2BqgYIqUDNTS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR04MB9769
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_081603_457098_FFC71DC1 
X-CRM114-Status: GOOD (  15.56  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 06:56:22PM +0800, Jelly Jia wrote:
> From: Jelly Jia <Jelly.Jia@cixtech.com>
>
> The interrupt handler samples status before locking and assumes an active
> descriptor, while termination can detach that descriptor concurrently.
> Completion can also leave a stale active pointer or overwrite the status of
> a failed cookie with another transfer.
>
> Pair status sampling and descriptor handling under the channel lock,
> acknowledge only the W1C completion/error status, and detach completed
> descriptors. Preserve errors until termination resets the channel state.
> Use a bounded STOPCMD wait and synchronize the IRQ before releasing
> terminated descriptors, including when channel resources are freed.
>
> Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---
>  drivers/dma/arm-dma350.c | 86 +++++++++++++++++++++++++++++++---------
>  1 file changed, 68 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 78253460d241..cf3fa821b770 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -6,6 +6,7 @@
>  #include <linux/dmaengine.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/io.h>
> +#include <linux/iopoll.h>
>  #include <linux/of.h>
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
> @@ -47,6 +48,8 @@
>  #define CH_CMD_CLEAR		BIT(1)
>  #define CH_CMD_ENABLE		BIT(0)
>
> +#define D350_STOP_TIMEOUT_US	10000
> +

Add comments where 10000 from? enginering choose or from spec

>  #define CH_STATUS		0x04
>  #define CH_STAT_RESUMEWAIT	BIT(21)
>  #define CH_STAT_PAUSED		BIT(20)
> @@ -351,19 +354,39 @@ static int d350_terminate_all(struct dma_chan *chan)
>  		if (dch->status != DMA_ERROR)
>  			vchan_terminate_vdesc(&dch->desc->vd);
>  		dch->desc = NULL;
> -		dch->status = DMA_COMPLETE;
>  	}
> +	dch->status = DMA_COMPLETE;
>  	vchan_get_all_descriptors(&dch->vc, &list);
>  	list_splice_tail(&list, &dch->vc.desc_terminated);
> +

Avoid these unnecessary chagne

Frank

