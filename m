Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E85606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 00:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TTvtfICo;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=julbGvGL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=115jJ14lqOBcHKq0pmOpK+0ljfUqKf5kV7tChE8K93U=; b=TTvtfICoHT3ByR5KMNgl+fR/SF
	KR82CqvEJI2XmdfBR2FF7xcZixgiLqikyrrJ9GCZzQ+BOnWWmia4mVBYj4O1FxgQQfNqQGRb1cUow
	Oal8gXNuZI4vd+HXFQHpmPThL67PHoZTS/lxivgRYzBe410EbxXu/YUEbXohGs4q3Iu97fGDgRkk6
	6FvlZ4JDQb0PPWiRWsR+CI4lY9WtKXPKBvLtQ6yYFZZEiOAQShRLZ7EV91ICmQyBcT+A5RfC8ZNtT
	g3/wSIS8c3kshYuI+toz5xfdbPaJHyfVcsgyTDTVbLIozK2XgHUnr0V8vDaOQrUBT9LpJ2KM0LFDK
	eab8kQ9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfo4A-00000009P7p-2PaT;
	Tue, 22 Dec 2026 00:49:22 +0000
Received: from esa4.hc1455-7.c3s2.iphmx.com ([68.232.139.117])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfo48-00000009P7S-097g
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 00:49:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797900560; x=1829436560;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UCNq2/8ILU4T6sD6GS4eWYwK209PnfF4m3Im7mOHtvg=;
  b=julbGvGLt4Ghzp5Dwr2wejQdcFm3gKKkrHBj2DLfs291F7A9sPLUQbpn
   SXtOTL5krHFZnT2HlzVz1QOkmV3DxS7cW9rXmjY3LH9LR0cypgfMscByn
   A2sTHIWuV/l4Y8p5JX8UrXuyqn4QJsjP6rCYICF3XVwIohbV5/mxPJUaG
   UoDITMmucTWDX4zrPJd0Pg4nCVVYLON3TDNYtdRqkSTnxjToDO9qhFLfI
   tWNxDhV2aSPBhrlb7CKJlziBrypQORFM0ychaUFw8Yx2zg8KQIW3wodzE
   cQVPMvOhrXw2zvmhhVU2lxDHEOaopgc+tAEJGI18rrnJflNQxVU8tFGX9
   A==;
X-CSE-ConnectionGUID: KOj3Dz7ZRuupN8ZMiMy27w==
X-CSE-MsgGUID: xtLqBXQhT8ahfEwfxG2KDw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="265760343"
X-IronPort-AV: E=Sophos;i="6.29,118,1794841200"; 
   d="scan'208";a="265760343"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa4.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 09:49:15 +0900
Received: from az2nlsmgm1.o.css.fujitsu.com (unknown [10.150.26.203])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 80C421C000DA
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 00:49:15 +0000 (UTC)
Received: from az2nlsmom2.o.css.fujitsu.com (unknown [10.150.26.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm1.o.css.fujitsu.com (Postfix) with ESMTPS id E1F75C013C7
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 00:49:14 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.124.162])
	by az2nlsmom2.o.css.fujitsu.com (Postfix) with SMTP id DC3F71800118;
	Tue, 22 Dec 2026 00:49:05 +0000 (UTC)
Date: Tue, 22 Dec 2026 09:49:02 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Zenghui Yu <zenghui.yu@linux.dev>
Cc: Tomohiro Misono <misono.tomohiro@fujitsu.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Vladimir Murzin <vladimir.murzin@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	kvmarm@lists.linux.dev
Subject: Re: [PATCH v4 4/5] irqchip/gicv3: Add workaround for FUJITSU-MONAKA
 Erratum E#030003
Message-ID: <aynInJFN82O85Fx-@FCCLS0092175.localdomain>
References: <20261127-monaka-fix-for-upstream-v4-0-3395c415bbe4@fujitsu.com>
 <20261127-monaka-fix-for-upstream-v4-4-3395c415bbe4@fujitsu.com>
 <7c62cdcf-3c25-4b5d-8d79-c55ff76e6567@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <7c62cdcf-3c25-4b5d-8d79-c55ff76e6567@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_164920_391971_CECC961A 
X-CRM114-Status: GOOD (  36.97  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zenghui,

On 12/21 22:34, Zenghui Yu wrote:
> On 11/27/26 1:36 PM, Tomohiro Misono wrote:
> > From: Kohei Enju <enju.kohei@fujitsu.com>
> > 
> > On affected FUJITSU-MONAKA CPUs, the erratum may occur when an SGI is
> > generated by writing to ICC_SGI0R_EL1, ICC_SGI1R_EL1, or ICC_ASGI1R_EL1,
> > if the operation races with CPU interface processing triggered by the
> > arrival of a higher-priority interrupt, an update to a pending
> > interrupt, or a transition of the PE to the Sleep state. When the
> > erratum occurs, the SGI is lost and the system register write does not
> > complete, causing the issuing core to hang.
> > 
> > Guest accesses to these registers are not affected by this erratum, as
> > they are trapped to EL2 and handled without issuing the affected system
> > register write.
> > 
> > Work around the erratum by writing 1 to the bit corresponding to the
> > target SGI INTID in GICR_ISPENDR0 of each target PE's GIC Redistributor,
> > instead of writing to the affected system registers.
> > 
> > Accessing a target PE's GICR_ISPENDR0 requires its Redistributor base to
> > have been discovered. Affected platforms conform to SBBR, which requires
> > PSCI for secondary CPU boot. They therefore do not use the ACPI Parking
> > protocol, which sends an IPI before the secondary CPU has initialized
> > its Redistributor. With PSCI, a secondary CPU discovers its
> > Redistributor before becoming an IPI target.
> > 
> > Signed-off-by: Kohei Enju <enju.kohei@fujitsu.com>
> > Signed-off-by: Tomohiro Misono <misono.tomohiro@fujitsu.com>
> > ---
> > Changes in v4:
> > - Fix unused variable 'gic_fujitsu_030003_erratum' warning.
> > 
> > Changes in v3:
> > - Remove the unnecessary DSB after writes to GICR_ISPENDR0.
> > - Fix build issue when CONFIG_ARM=y.
> > - Add an SoB of Tomohiro.
> > 
> > Changes in v2:
> > - Clarify the erratum description and document that virtual accesses are
> >   unaffected.
> > - Remove the gic_send_sgi_via_rdist() helper.
> > - Remove the write-count rationale.
> > - Use the CPU MIDR instead of the SoC ID for filtering.
> > ---
> >  Documentation/arch/arm64/silicon-errata.rst |  2 ++
> >  drivers/irqchip/irq-gic-v3.c                | 35 +++++++++++++++++++++++++++++
> >  2 files changed, 37 insertions(+)
> > 
> > diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
> > index 01db1b906ba4..e6bbc54208b1 100644
> > --- a/Documentation/arch/arm64/silicon-errata.rst
> > +++ b/Documentation/arch/arm64/silicon-errata.rst
> > @@ -403,6 +403,8 @@ stable kernels.
> >  +----------------+-----------------+-----------------+-----------------------------+
> >  | Fujitsu        | MONAKA          | E#030002        | FUJITSU_ERRATUM_030002      |
> >  +----------------+-----------------+-----------------+-----------------------------+
> > +| Fujitsu        | MONAKA GICv3/v4 | E#030003        | N/A                         |
> > ++----------------+-----------------+-----------------+-----------------------------+
> >  +----------------+-----------------+-----------------+-----------------------------+
> >  | ASR            | ASR8601         | #8601001        | N/A                         |
> >  +----------------+-----------------+-----------------+-----------------------------+
> > diff --git a/drivers/irqchip/irq-gic-v3.c b/drivers/irqchip/irq-gic-v3.c
> > index 94873646d46f..c28447966158 100644
> > --- a/drivers/irqchip/irq-gic-v3.c
> > +++ b/drivers/irqchip/irq-gic-v3.c
> > @@ -80,6 +80,8 @@ static DEFINE_STATIC_KEY_FALSE(gic_nvidia_t241_erratum);
> >  
> >  static DEFINE_STATIC_KEY_FALSE(gic_arm64_2941627_erratum);
> >  
> > +static __maybe_unused DEFINE_STATIC_KEY_FALSE(gic_fujitsu_030003_erratum);
> > +
> >  static struct gic_chip_data gic_data __read_mostly;
> >  static DEFINE_STATIC_KEY_TRUE(supports_deactivate_key);
> >  
> > @@ -240,6 +242,9 @@ static DEFINE_PER_CPU(bool, has_rss);
> >  #define gic_data_rdist()		(this_cpu_ptr(gic_data.rdists.rdist))
> >  #define gic_data_rdist_rd_base()	(gic_data_rdist()->rd_base)
> >  #define gic_data_rdist_sgi_base()	(gic_data_rdist_rd_base() + SZ_64K)
> > +#define gic_data_rdist_cpu(cpu)		(per_cpu_ptr(gic_data.rdists.rdist, cpu))
> > +#define gic_data_rdist_rd_base_cpu(cpu)	(gic_data_rdist_cpu(cpu)->rd_base)
> > +#define gic_data_rdist_sgi_base_cpu(cpu)	(gic_data_rdist_rd_base_cpu(cpu) + SZ_64K)
> 
> Nitpick: these macros can be better aligned if you write them as:

I see. I'll update in the next revision.

> 
> #define gic_data_rdist()		(this_cpu_ptr(gic_data.rdists.rdist))
> #define gic_data_rdist_rd_base()	(gic_data_rdist()->rd_base)
> #define gic_data_rdist_sgi_base()	(gic_data_rdist_rd_base() + SZ_64K)
> 
> #define gic_data_rdist_cpu(c)		(per_cpu_ptr(gic_data.rdists.rdist, c))
> #define gic_data_rdist_rd_base_cpu(c)	(gic_data_rdist_cpu(c)->rd_base)
> #define gic_data_rdist_sgi_base_cpu(c)	(gic_data_rdist_rd_base_cpu(c) + SZ_64K)
> 
> >  
> >  /* Our default, arbitrary priority value. Linux only uses one anyway. */
> >  #define DEFAULT_PMR_VALUE	0xf0
> > @@ -1388,6 +1393,16 @@ static void gic_ipi_send_mask(struct irq_data *d, const struct cpumask *mask)
> >  	 */
> >  	dsb(ishst);
> >  
> > +	if (static_branch_unlikely(&gic_fujitsu_030003_erratum)) {
> > +		for_each_cpu(cpu, mask) {
> > +			void __iomem *base = gic_data_rdist_sgi_base_cpu(cpu);
> > +
> > +			writel_relaxed(BIT(d->hwirq), base + GICR_ISPENDR0);
> > +		}
> > +
> > +		return;
> > +	}
> > +
> >  	for_each_cpu(cpu, mask) {
> >  		u64 cluster_id = MPIDR_TO_SGI_CLUSTER_ID(gic_cpu_to_affinity(cpu));
> >  		u16 tlist;
> > @@ -1874,6 +1889,18 @@ static bool gic_enable_quirk_rk3399(void *data)
> >  	return false;
> >  }
> >  
> > +#ifdef CONFIG_ARM64
> > +static bool gic_enable_quirk_fujitsu_030003(void *data)
> > +{
> > +	if (read_cpuid_implementor() != ARM_CPU_IMP_FUJITSU ||
> > +	    read_cpuid_part_number() != FUJITSU_CPU_PART_MONAKA)
> > +		return false;
> > +
> > +	static_branch_enable(&gic_fujitsu_030003_erratum);
> > +	return true;
> > +}
> > +#endif
> > +
> >  static bool rd_set_non_coherent(void *data)
> >  {
> >  	struct gic_chip_data *d = data;
> > @@ -1954,6 +1981,14 @@ static const struct gic_quirk gic_quirks[] = {
> >  		.mask	= 0xff000fff,
> >  		.init	= gic_enable_quirk_rk3399,
> >  	},
> > +#ifdef CONFIG_ARM64
> > +	{
> > +		.desc	= "GICv3: FUJITSU-MONAKA Erratum E#030003",
> > +		.iidr	= 0x0403043b,
> > +		.mask	= 0xffffffff,
> > +		.init	= gic_enable_quirk_fujitsu_030003,
> > +	},
> > +#endif
> >  	{
> >  	}
> >  };
> 
> Otherwise this looks good,
> 
> Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>

Thanks for reviewing.

Thanks,
Kohei

