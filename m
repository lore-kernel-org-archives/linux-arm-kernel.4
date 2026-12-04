Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A92B606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 19:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VPF/A9iA;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=taHAHw6H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BYMPIGC3sqTtvmB4V/w1R+b8VIPLF4FfEQw32Ni8iNs=; b=VPF/A9iAxUBmVAYhI5VswQ1XI0
	BKM6CZ7JeVEGDCKT3GngM2xel+0onK71MD8gQQPFhxJICVxMatWTYlyXiOP9X4pyFsXZTRmWRZqZS
	Bu2HdKAxidUyd9mWc07rnsetjNJcwCQoljuoyoO5zq9jsJ7Jv2EyMlu6WXyPADcKrRvYTDPGWoq/a
	1w2UfRcFejvwYBz712TXXAttS1Rn9gdbUxDrzdkW0KG3MODThmRyjR5lz4SCQ+myYVkI0ummdWEaK
	WT6T5uHZos/wVlsjcIIpBzHpPXf/mGnudWqrLihEWRk5Wnxt5ht4+j7Ojb3b2dLHh28yHuXiFLBUh
	eQq1sOVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYlV-00000001G55-1pAj;
	Fri, 04 Dec 2026 19:16:17 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYlC-00000001G2i-2CyV
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 19:16:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yu+bU2P3rncmqIGFJLfZpAroF2LPU+65SzJcC/6tUyoDpdt/HreNDCjF46DHpvjCxZstW7hqueOQxmvc3Mg+OiVobiYRJdRjSPz+6e0+rJT2W9ev/jLHQaffTy8PKRwIukcI4R2MQXVyFmyahT/DMxq5B5FBBxyqu4hpVQcXPylC35z9/djyWl5GgvX3RcCkXgyuINtDJYam0GJ7KaPWjxViSdPXQbt+4H3g2HwW3KgktVuVl2PwYgduSJCq941QOWIEi0/7Px9ewWijY06VCGoLAZ0gfuwYZwdBbg4m0GFd1Iwl+5K4A8Y2feZR56HLubux9fKYDY5RfNkgGKD+Xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BYMPIGC3sqTtvmB4V/w1R+b8VIPLF4FfEQw32Ni8iNs=;
 b=YVYbYc3H4L84cYFkj5AhNYZDZfx9SY1XVnOMspFfvhBos2EYia9m7SdgWvrgSDUEtVlHFa5DWCMsHGoi6rDPRvTbgtHWU8Wt4zq6t2HyPLn6BioXKUNv0smf/QkwN7S3F5fI7Q0ndYk00+DuYtLIPOD2DuoTvEBidj76P7RTy5YMBxnXq1XGNQlK9y5l7c+FSMHXYtrKDiVjrzYnrBNK65JPZtDvhh83pS90LyBYOKqdF3CBDW8dDFrmfcS/KyMpF6m+S/FgVnOrofyGEZ8hZ1NLC7twxYa5A3F6YvDJITasY9HY6GdmE6sydRWq/doXvJgxIEso01lVb9CgTb/1kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BYMPIGC3sqTtvmB4V/w1R+b8VIPLF4FfEQw32Ni8iNs=;
 b=taHAHw6H4cWhPswNTRiTb3oxX9Ebc+gX9sPlKRAmFGGQ/s6IxBxmmnw4nZ2tvAC1aqAP+JDjlXg5gDhcZn5J40/JPDZQ43rkjJ8zfVfccMFsUIPsjU7uTwFKROT3x7Yfo43UaWewoa+9waOaF0gu3zT6Si0MbKZGaSz50DEMtmnI4n5hKcHDaaT3wpofR3FsMJaVDsop6zRW5By42RSRq0VvbWkoPDtKLavnGMDLM3NBfHrumKwcwGr195R851O0ly0Ai0iHSShpG/Z5sWew3zlgGnG/PVSikHDbeEVx4q9UWL8Nhy9txAwKACtHcsBVu1gsZNjyuPYSA1d4HfHxAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10615.eurprd04.prod.outlook.com (2603:10a6:800:26a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 19:15:51 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 19:15:51 +0000
Date: Fri, 4 Dec 2026 13:15:42 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <Jelly.Jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 04/10] dmaengine: arm-dma350: Serialize IRQ and
 termination state
Message-ID: <axMRXozTQlWY0Jbb@SMW015318>
References: <20261117094335.1393735-1-Jelly.Jia@cixtech.com>
 <20261117094335.1393735-5-Jelly.Jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261117094335.1393735-5-Jelly.Jia@cixtech.com>
X-ClientProxiedBy: CPAP307CA0004.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::17) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10615:EE_
X-MS-Office365-Filtering-Correlation-Id: b9f1c1f9-0d95-4152-b979-08df523b02d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|19092799006|376014|7416014|18002099003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: Dj4lqOQPnAB7iz+l7k6XP3pLAPH6BE7iablvRNURC7UP9hyVbTzfvvkYzDDJcCkPKnKyNdMSZtA9M2KAnfmTT0Cu0hUncAo3DnbeWVcJEM8DwI82FvThFCZQx4hQlJt8LyWRCMfe97jjAQ0LIADPFg/9qJoFC1X4cOQSW6YKfCbL01FqQCscxEZ7uv4VVAbMFTu6LXnsCPB4Fk224fN8DJrZTB+LwGeE2Rm4r5uTEOHH3o39LbS+vsoKR2tSY2j+Ccft37PpxY7vh8qpb5NeguIop1V6bYB6SNrZT4cMIggLIrHnvPOEA8WCMGrOWKn+gcSMWyIMsdkqgXceXLQYe9vk1DafHFuRSwwq1Q7/Q15oE/EzN0zT5ke3zJ6yOnupNV3z5G/TsyagS4cbpXk+hSydt1DpRUZ6cAZs8OsWKbTGjgF4cFBf8SMMBw6H85eYfMO1UrVY5TSs8SnZ4iL5tluYDXDJmbEXYOAFTRaCi74pQ3sBFhnX2AkIPqtV9l46x1IoHZhbNnyagYDMGR3c/r3++QCodEgTItlgD33A3NeapABdI1CCZdDbXX5vGY4TgcmWuVa7j/iDVQfEtdHJ35Hc6MHrnmVo/wCNjBtcv73lNHUGkTGRiIBsPGRRlXc+HUG9rpz0vrJeXNEhprZ3z0jTsPPUXco9QKP59XXyXiU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?iqYTFfvqtypxqWLU8nPI7cvHpjvAhA1xn5xuTUF+OTH4kvFrP3pF80wblTdc?=
 =?us-ascii?Q?L00iYzHhVhA5IUDnSGYTWxhYZILJtHKFehqtBB5xoln+VzWIHxCTUX4+Yhpb?=
 =?us-ascii?Q?E7G/Ctr050LWsZptZ1egLV4Be09h8FEqT9Z8eHmou+yh5GH4pXFIfHgXrJnP?=
 =?us-ascii?Q?J0YCuBaI5vZmx8g76/yTqfuQ9iN2r75MWx72eOBNZ9MpCu8EQCQ2bZkUBt2d?=
 =?us-ascii?Q?RXcqXhZD+lRP1ILi/SF3tBcfT8+8+UfU5hkD8X7i6PlscZScr0MATwqwaoL3?=
 =?us-ascii?Q?IzOnkG1nwFI0MMWiCPfoQXRLq9PXzrwDYucdHgArA9otLkrN5LSwb3j2Ds/W?=
 =?us-ascii?Q?+ELVaPUZ7Ok3p7PhodiFQNGjBkoBKIB9QhT+MOQI/i6nZo+kxi+vbs3wbcm6?=
 =?us-ascii?Q?pQfJo3R/jA4y5FPak2ecOYdlWkU6R6oEqoQ3zh66MSq6WxrqQERirZKuwoUo?=
 =?us-ascii?Q?WzU3TQuS6VQQmDDqtn+VBtZlHrdzpa+LyJqTD1JCmOWgjCqNn8JlTV9KrU0k?=
 =?us-ascii?Q?61jsrU3wZFopdDjvsb9wGiYfKp12BWzDH3a5iEQzhC9fEUqzSCDJ8gRk3gK+?=
 =?us-ascii?Q?n1SXuOxW+WzZSVpB68h/Dab9QyLoZGt7iVviOSiY7oqBMcnmlam6mYw7xweZ?=
 =?us-ascii?Q?YYbUDcvkX4sNtOEK+peLahh9MxF8lhB4uH6TnLzYkE7W7rl5twYRC5cbI7Jn?=
 =?us-ascii?Q?7yIL8qsfVzjBGUwFcHPAVutKK0E7p5sEpp1gjElgCm7Irj4wIJHcrhiPD4dx?=
 =?us-ascii?Q?+UCTWDFcs2DkCwP7UaKfImw4LIX7QSzELG3WVhe/4eNq7UKxBEp0Jsg3kX5S?=
 =?us-ascii?Q?zyJ0/Mh1ly9G/zklBzMMzszvtH3qBX0CN/G/YgO7RV2wJrYkTJtKPSd3RN/Y?=
 =?us-ascii?Q?9+WvH5uplFeuNu2nu5IQ+rvEXV2S7qutDZFRI333sS2Uu68lFrbdCpxr2WVK?=
 =?us-ascii?Q?kW1foHnn7odipiwcWGzcKBw7rtxtqfcq/ktzodN/MYlW+Y6TmXPvEs+5aF1+?=
 =?us-ascii?Q?sIqWkaVQP3++s7tRtCu5wRx3IUqSvo6eQv9e3doXCmcqlYdHVoVG5thTYXIX?=
 =?us-ascii?Q?9yuBlwAslZRk0owrh1OWn3egt/oVd074vMG4dbz+79zJQ7Pcx1PmenGYjIqF?=
 =?us-ascii?Q?4qiAnIvtGSKqmSslK8IFbQJQ5x41HjPz/o/RUYigcT4guzV94MYHo95oZOD2?=
 =?us-ascii?Q?Nz1rHCHWcDIvoKQCkXkASSLK+EljqTsTSFaCsyyrjJR1wbB7KfnwigabT9Ti?=
 =?us-ascii?Q?ro7JSrGli0f1IvdzF3BOpdEvMJWa9+clPffKe4kogaVprhuMOk/HxRJURAAS?=
 =?us-ascii?Q?JpI9Y+W4LwXbLaVHe9mGPDv7ScKuEpN4W7GzKxRCUBxgbFYBGbVyeGjP6x6L?=
 =?us-ascii?Q?sydcbQji2NxNZbKFjK+i4Alty5kX39c9Sq4JQaA4XS1YWOudefcgRiB8teJ2?=
 =?us-ascii?Q?ZtH8RPvpnO7b8KBlecGOPgejqpGTj6S0YLoS0lJ4eRmEOJR0OdnbielkpiG/?=
 =?us-ascii?Q?eCh3ve2/hXexP5jQ34bCD0HSGethwVSwZXsiJMt9gtbjbBD7ThM1tEJtDsSw?=
 =?us-ascii?Q?G/eWGrlh5hRuFzBiOwqrt8/3jLi1Eswsw47RA21mFIls/s8+EKJgzXMyrw3f?=
 =?us-ascii?Q?8kHXPF1d1Gp3hQZqnXXB03yivo3loeUm/aJCEfdus0g2cilmMxW/yvBgTjPI?=
 =?us-ascii?Q?7WsgwBEF22hLdww8A0zLL+t+YfH97h3c02sDmT5c00tEaY64lLjaMS8dh1HX?=
 =?us-ascii?Q?UO7PeW9sUZr2xig6v3IcE4TL/PLgsXm1Q+lT26EqGrsHLDjovhaP?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9f1c1f9-0d95-4152-b979-08df523b02d1
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:15:51.5564
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tTQwLTi25i7cfhKFSdhlAQJg+5Jf/9rpLHfrmC8xGrRrfu56yKdYNEhX7BuOtF/aRClobWHUy4tdnkRKOG/mwoLVqskGYY7gVl1/3CyXi5aCkpY4ddw85W2SgbP14qav
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10615
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_111558_988731_584EBDA9 
X-CRM114-Status: GOOD (  27.69  )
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

On Tue, Nov 17, 2026 at 05:43:29PM +0800, Jelly Jia wrote:
> The interrupt handler samples status before locking and assumes an active
> descriptor, while termination can detach that descriptor concurrently.
> Completion can also leave a stale active pointer or overwrite the status of
> a failed cookie with another transfer.
>
> Pair status sampling and descriptor handling under the channel lock,
> acknowledge only the W1C completion/error status, and detach completed
> descriptors. Preserve errors until termination resets the channel state.
> Wait for STOPCMD and synchronize the IRQ before releasing terminated
> descriptors, including when channel resources are freed.
>
> The existing DMAengine terminate/synchronize contract remains unchanged.
> STOP timeout handling remains bounded and best-effort, as previously
> agreed; no hardware-stop guarantee or new recovery policy is claimed.
>
> Use scoped guards consistently for channel state locking, retaining the
> original critical-section boundaries and keeping stop waits and resource
> cleanup outside the channel lock.
>
> Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---
>  drivers/dma/arm-dma350.c | 133 +++++++++++++++++++++++++--------------
>  1 file changed, 87 insertions(+), 46 deletions(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 266df7923d7f..af1b030b955f 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -3,9 +3,11 @@
>  // Arm DMA-350 driver
>
>  #include <linux/bitfield.h>
> +#include <linux/cleanup.h>
>  #include <linux/dmaengine.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/io.h>
> +#include <linux/iopoll.h>
>  #include <linux/of.h>
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
> @@ -47,6 +49,8 @@
>  #define CH_CMD_CLEAR		BIT(1)
>  #define CH_CMD_ENABLE		BIT(0)
>
> +#define D350_STOP_TIMEOUT_US	10000
> +
>  #define CH_STATUS		0x04
>  #define CH_STAT_RESUMEWAIT	BIT(21)
>  #define CH_STAT_PAUSED		BIT(20)
> @@ -127,7 +131,6 @@
>  #define CH_CFG_HAS_TRIGIN	BIT(5)
>  #define CH_CFG_HAS_WRAP		BIT(1)
>
> -
>  #define LINK_REGCLEAR		BIT(0)
>  #define LINK_INTREN		BIT(2)
>  #define LINK_CTRL		BIT(3)
> @@ -147,7 +150,6 @@
>  #define LINK_LINKADDR		BIT(30)
>  #define LINK_LINKADDRHI		BIT(31)
>
> -

Avoid involve these unnessary changes.

>  enum ch_ctrl_donetype {
>  	CH_CTRL_DONETYPE_NONE = 0,
>  	CH_CTRL_DONETYPE_CMD = 1,
> @@ -294,14 +296,13 @@ static struct dma_async_tx_descriptor *d350_prep_memset(struct dma_chan *chan,
>  static int d350_pause(struct dma_chan *chan)
>  {
>  	struct d350_chan *dch = to_d350_chan(chan);
> -	unsigned long flags;
>
> -	spin_lock_irqsave(&dch->vc.lock, flags);
> +	guard(spinlock_irqsave)(&dch->vc.lock);
> +
>  	if (dch->status == DMA_IN_PROGRESS) {
>  		writel_relaxed(CH_CMD_PAUSE, dch->base + CH_CMD);
>  		dch->status = DMA_PAUSED;
>  	}
> -	spin_unlock_irqrestore(&dch->vc.lock, flags);
>
>  	return 0;
>  }
> @@ -309,14 +310,13 @@ static int d350_pause(struct dma_chan *chan)
>  static int d350_resume(struct dma_chan *chan)
>  {
>  	struct d350_chan *dch = to_d350_chan(chan);
> -	unsigned long flags;
>
> -	spin_lock_irqsave(&dch->vc.lock, flags);
> +	guard(spinlock_irqsave)(&dch->vc.lock);
> +
>  	if (dch->status == DMA_PAUSED) {
>  		writel_relaxed(CH_CMD_RESUME, dch->base + CH_CMD);
>  		dch->status = DMA_IN_PROGRESS;
>  	}
> -	spin_unlock_irqrestore(&dch->vc.lock, flags);

These kind replace spin_unlock_irqrestore() with guard, need use seperate
patch to change these only.

>
>  	return 0;
>  }
> @@ -342,28 +342,46 @@ static u32 d350_get_residue(struct d350_chan *dch)
>  static int d350_terminate_all(struct dma_chan *chan)
>  {
>  	struct d350_chan *dch = to_d350_chan(chan);
> -	unsigned long flags;
>  	LIST_HEAD(list);
>
> -	spin_lock_irqsave(&dch->vc.lock, flags);
> +	guard(spinlock_irqsave)(&dch->vc.lock);
> +
>  	writel_relaxed(CH_CMD_STOP, dch->base + CH_CMD);
>  	if (dch->desc) {
>  		if (dch->status != DMA_ERROR)
>  			vchan_terminate_vdesc(&dch->desc->vd);
>  		dch->desc = NULL;
> -		dch->status = DMA_COMPLETE;
>  	}
> +	dch->status = DMA_COMPLETE;
>  	vchan_get_all_descriptors(&dch->vc, &list);
>  	list_splice_tail(&list, &dch->vc.desc_terminated);
> -	spin_unlock_irqrestore(&dch->vc.lock, flags);
>
>  	return 0;
>  }
>
> +static int d350_wait_for_stop(struct d350_chan *dch)
> +{
> +	u32 cmd;
> +	int ret;
> +
> +	/* STOPCMD clears only after the channel has stopped using commands. */
> +	ret = readl_poll_timeout(dch->base + CH_CMD, cmd,
> +				 !(cmd & CH_CMD_STOP), 10,
> +				 D350_STOP_TIMEOUT_US);
> +	if (ret)
> +		dev_warn(dch->vc.chan.device->dev,
> +			 "channel %d failed to stop\n", dch->vc.chan.chan_id);
> +
> +	return ret;
> +}
> +
>  static void d350_synchronize(struct dma_chan *chan)
>  {
>  	struct d350_chan *dch = to_d350_chan(chan);
>
> +	/* A stop timeout must not skip IRQ or callback synchronization. */
> +	d350_wait_for_stop(dch);
> +	synchronize_irq(dch->irq);
>  	vchan_synchronize(&dch->vc);
>  }
>
> @@ -378,24 +396,26 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
>  	struct d350_chan *dch = to_d350_chan(chan);
>  	struct virt_dma_desc *vd;
>  	enum dma_status status;
> -	unsigned long flags;
>  	u32 residue = 0;
>
>  	status = dma_cookie_status(chan, cookie, state);
>
> -	spin_lock_irqsave(&dch->vc.lock, flags);
> -	if (cookie == dch->cookie) {
> -		status = dch->status;
> -		if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
> -			dch->residue = d350_get_residue(dch);
> -		residue = dch->residue;
> -	} else if ((vd = vchan_find_desc(&dch->vc, cookie))) {
> -		residue = d350_desc_bytes(to_d350_desc(vd));
> -	} else if (status == DMA_IN_PROGRESS) {
> -		/* Somebody else terminated it? */
> -		status = DMA_ERROR;
> +	scoped_guard(spinlock_irqsave, &dch->vc.lock) {
> +		if (cookie == dch->cookie) {
> +			status = dch->status;
> +			if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
> +				dch->residue = d350_get_residue(dch);
> +			residue = dch->residue;
> +		} else {
> +			vd = vchan_find_desc(&dch->vc, cookie);
> +			if (vd) {
> +				residue = d350_desc_bytes(to_d350_desc(vd));
> +			} else if (status == DMA_IN_PROGRESS) {
> +				/* Somebody else terminated it? */
> +				status = DMA_ERROR;
> +			}
> +		}
>  	}
> -	spin_unlock_irqrestore(&dch->vc.lock, flags);
>
>  	dma_set_residue(state, residue);
>  	return status;
> @@ -405,6 +425,10 @@ static void d350_start_next(struct d350_chan *dch)
>  {
>  	u32 hdr, *reg;
>
> +	/* Preserve the failed cookie's status until the channel is terminated. */
> +	if (dch->status == DMA_ERROR)
> +		return;
> +
>  	dch->desc = to_d350_desc(vchan_next_desc(&dch->vc));
>  	if (!dch->desc)
>  		return;
> @@ -458,28 +482,44 @@ static void d350_start_next(struct d350_chan *dch)
>  static void d350_issue_pending(struct dma_chan *chan)
>  {
>  	struct d350_chan *dch = to_d350_chan(chan);
> -	unsigned long flags;
>
> -	spin_lock_irqsave(&dch->vc.lock, flags);
> +	guard(spinlock_irqsave)(&dch->vc.lock);
> +
>  	if (vchan_issue_pending(&dch->vc) && !dch->desc)
>  		d350_start_next(dch);
> -	spin_unlock_irqrestore(&dch->vc.lock, flags);
>  }
>
>  static irqreturn_t d350_irq(int irq, void *data)
>  {
>  	struct d350_chan *dch = data;
> -	struct device *dev = dch->vc.chan.device->dev;
> -	struct virt_dma_desc *vd = &dch->desc->vd;
> +	struct virt_dma_desc *vd;
> +	struct d350_desc *desc;
> +	u32 residue;
>  	u32 ch_status;
> +	u32 irq_status;
> +	u32 errinfo = 0;
> +
> +	/* Keep the sampled status paired with the active descriptor. */
> +	guard(spinlock)(&dch->vc.lock);
>
>  	ch_status = readl(dch->base + CH_STATUS);
> -	if (!ch_status)
> +	irq_status = ch_status & (CH_STAT_INTR_DONE | CH_STAT_INTR_ERR);
> +	if (!irq_status)
>  		return IRQ_NONE;
>
> -	if (ch_status & CH_STAT_INTR_ERR) {
> -		u32 errinfo = readl_relaxed(dch->base + CH_ERRINFO);
> +	/* INTR bits are read-only; clearing W1C STAT_ERR also clears ERRINFO. */
> +	if (irq_status & CH_STAT_INTR_ERR)
> +		errinfo = readl_relaxed(dch->base + CH_ERRINFO);
> +
> +	writel_relaxed(ch_status & (CH_STAT_DONE | CH_STAT_ERR),
> +		       dch->base + CH_STATUS);
>
> +	desc = dch->desc;
> +	if (!desc)
> +		return IRQ_HANDLED;
> +
> +	vd = &desc->vd;
> +	if (irq_status & CH_STAT_INTR_ERR) {
>  		if (errinfo & (CH_ERRINFO_AXIRDPOISERR | CH_ERRINFO_AXIRDRESPERR))
>  			vd->tx_result.result = DMA_TRANS_READ_FAILED;
>  		else if (errinfo & CH_ERRINFO_AXIWRRESPERR)
> @@ -487,23 +527,19 @@ static irqreturn_t d350_irq(int irq, void *data)
>  		else
>  			vd->tx_result.result = DMA_TRANS_ABORTED;
>
> -		vd->tx_result.residue = d350_get_residue(dch);
> -	} else if (!(ch_status & CH_STAT_INTR_DONE)) {
> -		dev_warn(dev, "Unexpected IRQ source? 0x%08x\n", ch_status);
> -	}
> -	writel_relaxed(ch_status, dch->base + CH_STATUS);
> -
> -	spin_lock(&dch->vc.lock);
> -	vchan_cookie_complete(vd);
> -	if (ch_status & CH_STAT_INTR_DONE) {
> +		residue = d350_get_residue(dch);
> +		vd->tx_result.residue = residue;
> +		dch->status = DMA_ERROR;
> +		dch->residue = residue;
> +		dch->desc = NULL;
> +		vchan_cookie_complete(vd);
> +	} else {
>  		dch->status = DMA_COMPLETE;
>  		dch->residue = 0;
> +		dch->desc = NULL;
> +		vchan_cookie_complete(vd);
>  		d350_start_next(dch);
> -	} else {
> -		dch->status = DMA_ERROR;
> -		dch->residue = vd->tx_result.residue;
>  	}
> -	spin_unlock(&dch->vc.lock);
>
>  	return IRQ_HANDLED;
>  }
> @@ -513,6 +549,7 @@ static int d350_alloc_chan_resources(struct dma_chan *chan)
>  	struct d350_chan *dch = to_d350_chan(chan);
>  	int ret = request_irq(dch->irq, d350_irq, IRQF_SHARED,
>  			      vchan_chan_name(&dch->vc), dch);
> +

remove these unnecceary changes.

Frank

>  	if (!ret)
>  		writel_relaxed(CH_INTREN_DONE | CH_INTREN_ERR, dch->base + CH_INTREN);
>
> @@ -524,7 +561,11 @@ static void d350_free_chan_resources(struct dma_chan *chan)
>  	struct d350_chan *dch = to_d350_chan(chan);
>
>  	writel_relaxed(0, dch->base + CH_INTREN);
> +	d350_terminate_all(chan);
> +	d350_wait_for_stop(dch);
> +
>  	free_irq(dch->irq, dch);
> +	vchan_synchronize(&dch->vc);
>  	vchan_free_chan_resources(&dch->vc);
>  }
>
> --
> 2.54.0
>

