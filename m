Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB03606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 16:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wIIFeFty;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O2QzaUvW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1zGmC640Vz5P3WctYtJfjjGsTMonb7UH4orFbC1pC2w=; b=wIIFeFtyMZ9rUM
	AUGQ/cW5ocXCTtAVPVbJ+GY6Pfq47MtjU/EHFRcZyYQJRtDUO6OIrKh1Jcw2DmpF0BQWkvHUP8EJx
	qSAZAFhZOFwtN0U+fj3+MTgaSXGEDbv+KCou5EM+szG1dA70saBcXoyp6eMLIGP6/nAruhgc1zGh2
	6BKgD73IXhorOBjkOKhnfKo2PAaPvQkdNHr28eUfyAC8DXaGxzpU9PDF0HGOAlgbYalzGEMjzrWL7
	dboerR0ToutcslSUWaS1hqa0h67SFA/bf15vktScuG3r1d0Kqz0hA3tN+mtqsALN3/FEppboj/uja
	VETdgKTjLYr78aol0T7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaF5b-00000003kDB-13Cu;
	Sun, 06 Dec 2026 16:27:51 +0000
Received: from out-138.mta0.migadu.com ([2001:41d0:1004:224b::8a] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaF5X-00000003kCi-1vCC
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 16:27:49 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=1F8b0TAbm+sfBqqVXw/rsQ7Jfha0ywK26OgQFBVwuSM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796574462; v=1; x=1797179262;
 b=O2QzaUvWH7QVYpGu0oEvvb81/eh+7Zl5J4tj7rkSPAguk4Mo8+T460uNybSFxe6nCcYnDO2A
 Wi13UFhaLfCE/y/1s1MaDTDCly5J468RQRQ15mhVmuo1xmiZwFNVExGcgCNDGtGI9nAxYADUz6O
 xiFZpz+lomaIwWzzSQzjQrtc=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id e6cf4293331b23f3;
	Sun, 06 Dec 2026 16:27:42 +0000
X-Mizu-Trace-ID: e6cf4293331b23f3
X-Migadu-Flow: FLOW_OUT
Message-ID: <15ccbbd3-88d4-48fb-8f07-2285a437264e@linux.dev>
Date: Mon, 7 Dec 2026 00:27:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] irqchip/gic-v5: Replace the dead linear IST ID cap with a
 build-time check
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: Zenghui Yu <yuzenghui@huawei.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, maz@kernel.org, tglx@kernel.org,
 radu@rendec.net, wangzhigang17@huawei.com
References: <20261204092042.1457-1-yuzenghui@huawei.com>
 <axKntDfq9JDCtyFg@red-moon>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <axKntDfq9JDCtyFg@red-moon>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_082748_367346_6A34D72E 
X-CRM114-Status: GOOD (  33.80  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 7:44 PM, Lorenzo Pieralisi wrote:
> On Fri, Dec 04, 2026 at 05:20:42PM +0800, Zenghui Yu wrote:
> > gicv5_irs_init_ist_linear() has a cap intended to keep the linear IST
> > within the kmalloc() limit. It is broken in two ways:
> >
> > (a) It adds @istsz instead of subtracting it when computing the ID bits;
> >
> > (b) and it only updates its local lpi_id_bits, so the caller keeps using
> >     the original, uncapped value when publishing the LPI ID space
> >     (gicv5_init_lpis()).
> 
> Bah. See below. Thank you for spotting it and fixing it.
> 
> > The branch is dead code, though. With the current LPI_ID_BITS_LINEAR (12),
> 
> Yep, that's a symptom of how useless the current check is, (a) and (b) are
> the obvious consequences.
> 
> > a linear IST is used with at most 14 LPI ID bits. On 1-level-only HW,
> > lpi_id_bits is at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS), and
> > MIN_LPI_ID_BITS is at most 14 as per the specification. On 2-level-capable
> > HW, a linear table is used only when lpi_id_bits fits in
> > ((10-ISTSZ) + (2*L2SZ)), which is at most 14 as well. A table with 14 LPI
> > ID bits and 16-byte ISTEs is 256KB, while KMALLOC_MAX_SIZE is 4MB on arm64
> > with 4K pages and larger with 16K/64K pages.
> >
> > Rather than fixing the dead code, remove the cap and add a build-time
> > assertion: the maximum possible linear table, derived from
> > GICV5_IRS_LINEAR_MAX_ID_BITS and the largest ISTE, must fit in
> > KMALLOC_MAX_SIZE. This catches a future increase of LPI_ID_BITS_LINEAR or a
> > page/MAX_ORDER configuration that would make the table too large.
> >
> > Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
> > ---
> >  drivers/irqchip/irq-gic-v5-irs.c   | 46 +++++++++++++++++-------------
> >  include/linux/irqchip/arm-gic-v5.h |  2 ++
> >  2 files changed, 28 insertions(+), 20 deletions(-)
> >
> > diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
> > index 9d60f474aa4f..79176a9a7c2f 100644
> > --- a/drivers/irqchip/irq-gic-v5-irs.c
> > +++ b/drivers/irqchip/irq-gic-v5-irs.c
> > @@ -7,7 +7,6 @@
> >  
> >  #include <linux/acpi.h>
> >  #include <linux/kmemleak.h>
> > -#include <linux/log2.h>
> >  #include <linux/of.h>
> >  #include <linux/of_address.h>
> >  
> > @@ -16,11 +15,32 @@
> >  
> >  /*
> >   * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
> > - * table. Systems supporting only a 1-level IST table aren't expected
> > - * to require more than 2^12 LPIs. Tweak as required.
> > + * table. Such systems aren't expected to require more than 2^12 LPIs.
> > + * Tweak as required; raising it above 14 also raises the size bound
> > + * checked below.
> 
> Nit: 14 seems to come out of thin air. Maybe we can move the two defines
> below together with the single comment (very clear) that you wrote below
> explaining the reasoning as a whole.

Agreed. I will send a v2 using:

/*
 * Upper bound of LPI ID bits used by a linear IST.
 *
 * On hardware that only supports a 1-level IST, gicv5_irs_init_ist()
 * asks for at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID
 * bits. MIN_LPI_ID_BITS is at most 14 as per the architecture, so
 * currently the table is at most 256KB (with 16-byte ISTEs).
 *
 * LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such
 * systems, which aren't expected to require more than 2^12 LPIs. It may
 * be raised above 14 as required; the assertion below makes sure the
 * maximum possible table fits in one kmalloc() chunk.
 *
 * On hardware with 2-level IST support, it uses a linear table only
 * when the whole ID space fits in one L2 table. The table is then at
 * most 64KB, which the assertion below already covers.
 */
#define LPI_ID_BITS_LINEAR              12
#define GICV5_IRS_LINEAR_MAX_ID_BITS    \
        ((LPI_ID_BITS_LINEAR) > 14 ? (LPI_ID_BITS_LINEAR) : 14)

static_assert(BIT(GICV5_IRS_LINEAR_MAX_ID_BITS + 2 +
                  GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
              "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");

Please let me what do you think.

> >   */
> >  #define LPI_ID_BITS_LINEAR		12
> >  
> > +/*
> > + * Upper bound of LPI ID bits used by a linear IST.
> > + *
> > + * On hardware that only supports a 1-level IST, gicv5_irs_init_ist()
> > + * asks for at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID
> > + * bits; MIN_LPI_ID_BITS is at most 14 as per the architecture. On
> > + * hardware with 2-level IST support, it uses a linear table only when
> > + * ((10-ISTSZ) + (2*L2SZ)) covers the ID space, which is at most 14 as
> > + * well.
> > + *
> > + * LPI_ID_BITS_LINEAR may ask for more than 14; the assertion makes sure
> > + * the maximum possible table fits in one kmalloc() chunk.
> > + */
> > +#define GICV5_IRS_LINEAR_MAX_ID_BITS	\
> > +	((LPI_ID_BITS_LINEAR) > 14 ? (LPI_ID_BITS_LINEAR) : 14)
> > +
> > +static_assert(BIT(GICV5_IRS_LINEAR_MAX_ID_BITS + 2 +
> > +		  GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
> > +	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
> 
> Nit: if I really had to be picky this caters for the worst case where
> MIN_LPI_ID_BITS is at its max level and so is ISTSZ, which I don't necessarily
> expect but this patch makes sense to me, certainly more than current code.

I had the same concern but I can only use the strictest form as a
build-time check. :-)

Thanks for your review!

Zenghui

