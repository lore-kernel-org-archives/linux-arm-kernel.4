Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A08B606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P7vdAmlY;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cEedvBi6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rzwx0wSR7YNb78pHBG18w1xp0gORa8lwT91ijWPU/us=; b=P7vdAmlYkOC9yquXiGReaIYDQt
	CHeKy1TWE77SMTNFThvlf0i7KEQumV26mNOO7NqirxDv04HQWg8CHNzbytn68FVSYndZPehvjg01d
	eTGX44OSViVUycS+dlFwHzCYPZ8SYb+5+auIFNp3MHqPmoqujdflRZmSCjn7FuZb9eimvdw4ZBTJk
	nDDGjoiD/k7LQBY6aHdsgK5YV6WmIQ7QNqHTjCM+lzreJ1AzG8aFte1oVuCFaa6BNhmfWM/QGAku4
	UbLP4/xuhOYI6iG1qtBKgi6L72zaFGQk+CHdxR/pmop7zgqqniDmQuHPVyDTVOdRwe+5QOnfFRxY4
	XdQGnzVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8k4-000000089no-34yk;
	Mon, 14 Dec 2026 16:17:36 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8k2-000000089mm-29K7
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:17:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WhYLWt/hvciAfUvXLRaDa5PG/Rhyukx0PSzD5zZLrfXFfwXTYFPhdhxh3ydUJb+Ddav5/rogwB/8FQhI853gCqq/SY5nb2v9CI5KKbxO/gW+flK75xVyuEDfXy52sDkBYpIwKNoqN4TL2aIxbnaFQixbVWjNO3piK8u85O2BRcWS7efNXT5MPm1bjwu54vhE8xnI/IK24tqamAoAqRpjlN5UITzCXmuMMCQ5I23iFK3P1zhnxkCUBMGm19NmTwBRVJv0EJ7LyNxfeIXqhSP4XFfVvRfQE0RKdWW0WsEdYCwhLSjxrCVLwriewyRddv4CulKbhtiHzH1WBT1SgUoI9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rzwx0wSR7YNb78pHBG18w1xp0gORa8lwT91ijWPU/us=;
 b=bxhamWR6FcL1AvF5hfF1fzsNqNcoi2UTN6+m3/h44OdGjss5LUqB6/V6eO378/Z/Vqrw3KJF3Qo7FFPku8ErBXtZz0z9cisi3B4As4hqMEkY3iQP4LMHTSN4z0m51CNXxyecccQgzi0n8cfXQDCufQalb3SFE9DIcIRjWrLhe1KpYbG1syNgNr9x6sK4CjWokST/NsTStUvt+GhOoyJ14FEfg+N/TmUObauRC2DpXoaWjOQg5yqTzk6R44hqlPxzYkglPywUVV/76/4FsDe8iwct0ib9NUxtUv+5xqCAQsiV818AG+JfFRzjl5DFVA2N1/npp8jU3ISGKsBTBufsHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rzwx0wSR7YNb78pHBG18w1xp0gORa8lwT91ijWPU/us=;
 b=cEedvBi621OaHAyKuPaunig3oZ/S5Ima8tqXLy5oojswu4IhyVnwzDDzR+tiOJsBWuzhGr0/k9EjIhtnCrPD7HjhlDo0OlzU1C2LOLhYlbgL20JGUTAKu9VpvJymZ0gNVtYCVaoSY3qLqMgC51g5MgEyVEl9xKXw13zvDJ4aGyUzOUv86btR52vDzQL5lbbHBzqYxjg00zUTHGltqkEqkYMFcniHl6fykKJfhfCgZ7PmUBx4FiOhexJ7XhMGAyycG6t0EpSuzX3nKPM5dA2x16OShTvYufG33CBd7wdbvQKEQ8aTqjj57mBTSy/NDz7Yk5Ee8RNLDzHXki13LqgGcA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA4PR04MB7647.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 16:17:29 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:17:29 +0000
Date: Mon, 14 Dec 2026 10:17:22 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Jelly Jia <jelly.jia@cixtech.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, robin.murphy@arm.com,
	devicetree@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 09/15] dmaengine: arm-dma350: Use scoped channel
 locking
Message-ID: <ayAWksNJR00_lLm3@SMW015318>
References: <20261214105632.1938335-1-jelly.jia@cixtech.com>
 <20261214105632.1938335-10-jelly.jia@cixtech.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214105632.1938335-10-jelly.jia@cixtech.com>
X-ClientProxiedBy: CPAP307CA0002.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::6)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA4PR04MB7647:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6c4f7b06-e607-4595-9b0e-8fefdb0d2e6c
request-id: fceb3cb1-1749-46e5-45d5-08df59fdbfc4
X-MS-Office365-Filtering-Correlation-Id: fceb3cb1-1749-46e5-45d5-08df59fdbfc4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|23010399003|7416014|366016|19092799006|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021123027099003|261021135927099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261026121527099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: XVN6LMqvWMXd3eSOb5gRiLbf7CCVJ0w3sAPFlXsWcYlnkdhSqgREvPCx/Jh26n3veVv43V+OH6w0yPXTOEAUwaunHJ9sUq5pWCWIjZNwHYjZwPs6cwaSDkrR/nPZy+2pmgmhLiQToEs5049/i8UmqE73L/gqMX72dPT/fCE1WhspiR61jmkHcxGr5ZjANoD+yXj/Im/7uZW0DEw956xMeebAZdLHEQLXes+B/bfaSEkEAeLDLrEokK5/8B94hf+mEf6U9sklI32UaYU0bfdP3wmqfWejZ26ked77WQsY8ixOCpvp1GtRHn9cV77UgdDWbs0/ZlSqCTM5oDQ+Yt6rS6mvAa2Uz67m0P196yokbj8c3OuGfzZW4BuN7lNCEoVETLhLbTWt2+QOGIYtwOtEjqwNiOdEbmXlqk7sGnuYV4ER/2to2DxJi8/tq8q+B6gM1vVSPIyqt7YbZ4A/hwB3UEinF9d93jJenXz6BF7ufqA2aKyXglI6pRk8DZklGvudIS2dQUtQEHUyIa9VB01gf6eUYh/AW8R+AuHuzy4xhaTFtxzdMrfibAvXNpTZOqOX3bRDhtvZITHbNsdv29/crPMlA01W/YtKWhrYcdlOKXXQB9LKKphkY/01+BNK94qt
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(7416014)(366016)(19092799006)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021135927099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026121527099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0ubSnNmczuQYmIL9wIGtkRaJgJqsJAiBSmZn1eGbzsx8YVwxgjp/5k9Mqyg6?=
 =?us-ascii?Q?rPEivePAwVZhF8gLEhD6V5K8xR2rGTub48LD93YJVbMul60ohQreNLL3/T91?=
 =?us-ascii?Q?P9F57exa/rv+l2ZyaPgPOWIzA45o/B6g7fDUi8uYUijF79irMYuZb/W65mkD?=
 =?us-ascii?Q?KvxTJu2xm0zXcEPoSznQ4E2jshB52ge8xizVbVQeS/7TpED7PH/OJPNjbh4A?=
 =?us-ascii?Q?8/c2kUi32VV060GEfqIYHE7uyOOP4OVIrJ75elo4CI9gW5PkOGX5gAgSAWVh?=
 =?us-ascii?Q?07cHlPqWpWDMeScq30wfJ6819K35gOKLQK20jxuemLWxGlHfmopiSpO6FoOP?=
 =?us-ascii?Q?ezYmnhfEdnRWbsdPZ2LyOU9YnjC9JVNKmWAsq0PgSnTHgv2rJbHhHB+WpVk/?=
 =?us-ascii?Q?HjeP1/lKHq/R3Kb+IMTySEMAQ5WQcNfO0813EnScpJOIzBGoeo9aer1hzIZP?=
 =?us-ascii?Q?x546woyGxtPvnQwolUcbRHL6itbmBr/YDe+m+dAfqkay78IJmUT2MJ13UWKU?=
 =?us-ascii?Q?8bO8YSewBQ+VzCn2rVx7qGslt4TVT0PX5wj2JWNZVcs+fWn34V6Iuak0NDQ1?=
 =?us-ascii?Q?Asp386qWkEezNG1SuD7vUIWAaLrgsUzU846iiU+owcjdACK8wduVACkgYQYO?=
 =?us-ascii?Q?fXrWVMeNC/PcsdjePgRwCK7x/RYdeYm7VpSzwnOeGmxew+FeETcbp1NkEcMe?=
 =?us-ascii?Q?c9qsa7z8aQF2GNA5lvHk4RWp2j82RjQHJXbUN3viM7PB0EnSNUi2+qSqD01M?=
 =?us-ascii?Q?m/D82eqK5pHH2AXKcBENX9aT0XO4KpPUSFZrGAey/ENSyTHjyglKJR27B85n?=
 =?us-ascii?Q?/DlqXVsBhPKh/ysx4fPBonIctO83l2sLTBDOrqf7Rwz6Q7W2pWgFsFbBb8sm?=
 =?us-ascii?Q?8wIqYgdOd0p5cb2+QRmF3WVNosqlfV9h8R38KibMd8+0TvXyOMU3hJ+5EJ6I?=
 =?us-ascii?Q?Zw6nmqtJldjeKH8p44cizXlEwwJJGHPpIZxn6hB8CIQmZqTr2io20w1dtAtE?=
 =?us-ascii?Q?7WL0DbZmGbW5E9oLBJCYB+A45EN7zp/e3OkbZGp/89QsIXageYulDOnIUhSY?=
 =?us-ascii?Q?pl/bOCZ1fomnTggyQgXwQ2WcdmKkP2jSvmqozZ8/y4GZOngvgu1nExEJFgGO?=
 =?us-ascii?Q?BXNacpz4eQlwXnsHBtrV3WbW9sIai3vMa9CPy8uoMjiW5t2YBiyK5WnDVp6J?=
 =?us-ascii?Q?VDc4QaYpqZZgpi1xZrkB8dUrdnehAooNdtVCDVEGayhhOW0nAJ/l751tHJEf?=
 =?us-ascii?Q?qn7rNiOjtuQEC4xb5wSVjUfapxf0ZFJifGB9CgtjdIqh6FI49ysGWkC+91pp?=
 =?us-ascii?Q?CAitm4yBELJzg30G4qxyAGo+Ufsh+smSDpbTNK6llsEB6BRLSJF+nXRTSAU7?=
 =?us-ascii?Q?YPd1oAAmYX8RBJVjlXC+smc5TVd1TaDRMiSbNt0EMC2sEr0AprN/UJfvLUDs?=
 =?us-ascii?Q?FYxXCa6SzLTGXn+XU7UgXrs2YFaMnJu5rwVjlKuI+vSL7/85QBMpWpGRxBVg?=
 =?us-ascii?Q?Qjl3mov0RnHVAbh5MfkpQoj0D88dkK/I5BJ0HMC31kZw2rSfODNgDCuny1rC?=
 =?us-ascii?Q?Uzx2RepfJ+CySiRkrWhPhUbDOfho7oExmF2on75vB1Pfjufl/Be0WFJ0gYIA?=
 =?us-ascii?Q?1uWJYHEMN+1lu+5jTEEDRRnfZgbSOAZPvzuIwFq5Nc59KbbrMgHpWSdxNqdO?=
 =?us-ascii?Q?MfWDl+8i4JHtjne7eL1amRUPZ9Q6dPeEKR6xFHwQtWDzaWSIWyKF5WPh9Zcg?=
 =?us-ascii?Q?iyrild5k+RO0TYCt9OWVzX/NVbA4/7i9JYTgH3ieJO1Sx24pfNhv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fceb3cb1-1749-46e5-45d5-08df59fdbfc4
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:17:29.1064
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6GwNA5uCf5vMyHGDbRn5JVJmSKu0CKgH/XYPdjpJPPr4ZmL5jSCiKrI5uoaPzyklLwuGxDbyL0Y7jHp7rSt7/0VC0XZWgo7cdT+/pnMuzJwimtnZbi7z0HXEKyY+WxNP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7647
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_081734_552562_B08B2C69 
X-CRM114-Status: GOOD (  22.19  )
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

On Mon, Dec 14, 2026 at 06:56:26PM +0800, Jelly Jia wrote:
> From: Jelly Jia <Jelly.Jia@cixtech.com>
>
> Use scoped guards for the existing channel critical sections. Retain
> their original boundaries and keep stop waits, IRQ synchronization and
> descriptor cleanup outside the channel lock.
>
> Separate this mechanical conversion from the IRQ serialization fix.
>
> Link: https://lore.kernel.org/axMRXozTQlWY0Jbb@SMW015318/
> Signed-off-by: Jelly Jia <Jelly.Jia@cixtech.com>
> ---
>  drivers/dma/arm-dma350.c | 63 ++++++++++++++++++----------------------
>  1 file changed, 28 insertions(+), 35 deletions(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index a273c41053ff..271e014d0a19 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -3,6 +3,7 @@
>  // Arm DMA-350 driver
>
>  #include <linux/bitfield.h>
> +#include <linux/cleanup.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/dmaengine.h>
>  #include <linux/io.h>
> @@ -302,14 +303,13 @@ static struct dma_async_tx_descriptor *d350_prep_memset(struct dma_chan *chan,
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
> @@ -317,14 +317,13 @@ static int d350_pause(struct dma_chan *chan)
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
>
>  	return 0;
>  }
> @@ -350,10 +349,10 @@ static u32 d350_get_residue(struct d350_chan *dch)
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
> @@ -364,8 +363,6 @@ static int d350_terminate_all(struct dma_chan *chan)
>  	vchan_get_all_descriptors(&dch->vc, &list);
>  	list_splice_tail(&list, &dch->vc.desc_terminated);
>
> -	spin_unlock_irqrestore(&dch->vc.lock, flags);
> -
>  	return 0;
>  }
>
> @@ -406,24 +403,26 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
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
> @@ -490,12 +489,11 @@ static void d350_start_next(struct d350_chan *dch)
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
> @@ -509,14 +507,12 @@ static irqreturn_t d350_irq(int irq, void *data)
>  	u32 errinfo = 0;
>
>  	/* Keep the sampled status paired with the active descriptor. */
> -	spin_lock(&dch->vc.lock);
> +	guard(spinlock)(&dch->vc.lock);
>
>  	ch_status = readl(dch->base + CH_STATUS);
>  	irq_status = ch_status & (CH_STAT_INTR_DONE | CH_STAT_INTR_ERR);
> -	if (!irq_status) {
> -		spin_unlock(&dch->vc.lock);
> +	if (!irq_status)
>  		return IRQ_NONE;
> -	}
>
>  	/* INTR bits are read-only; clearing W1C STAT_ERR also clears ERRINFO. */
>  	if (irq_status & CH_STAT_INTR_ERR)
> @@ -526,10 +522,8 @@ static irqreturn_t d350_irq(int irq, void *data)
>  		       dch->base + CH_STATUS);
>
>  	desc = dch->desc;
> -	if (!desc) {
> -		spin_unlock(&dch->vc.lock);
> +	if (!desc)
>  		return IRQ_HANDLED;
> -	}
>
>  	vd = &desc->vd;
>  	if (irq_status & CH_STAT_INTR_ERR) {
> @@ -554,8 +548,6 @@ static irqreturn_t d350_irq(int irq, void *data)
>  		d350_start_next(dch);
>  	}
>
> -	spin_unlock(&dch->vc.lock);
> -
>  	return IRQ_HANDLED;
>  }
>
> @@ -564,6 +556,7 @@ static int d350_alloc_chan_resources(struct dma_chan *chan)
>  	struct d350_chan *dch = to_d350_chan(chan);
>  	int ret = request_irq(dch->irq, d350_irq, IRQF_SHARED,
>  			      vchan_chan_name(&dch->vc), dch);
> +

Remove this unnecessary change

Frank

>  	if (!ret)
>  		writel_relaxed(CH_INTREN_DONE | CH_INTREN_ERR, dch->base + CH_INTREN);
>
> --
> 2.54.0
>

