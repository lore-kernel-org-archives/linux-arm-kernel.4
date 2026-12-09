Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB6F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JCdWboaF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VO8fp+Ek
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qI5R8rbOw+F0Rq1SyfIcsW6ack5TWOmZdvwXltl01VQ=; b=JCdWboaFDo7aVoyk+1mvGJHwxC
	W7HuRwWXMo4dRuQD2GsWDUhL2m2RkHlDA8MxBPBrehwo+xQqSkf0Y1WQ8vgHlWiJriVmigLnHc1Zt
	JRE6OxhJAPOcttQ1tlu3d/sJR4/CB64nm7PTZ7AEu0pw1ux/uHDs5BgkKCeq9XDnWEeICSnx89iM/
	N7FPs3/MB5oWOKpUinKXNyclEUxqNkG4Yf/g8TZJvYm3Qz5pD2dOsy4ScU3kWXGs6YTvIJVv4xN6A
	XumS2fQyI2tUUdBaWIxYd1jDNu07Z4DkkdG8IClTiWTkQnxpGi5nc5MIh1eHmtfPk4Z/x3sjfrePW
	fiCFyDuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDmk-0000000BLRG-1zBM;
	Wed, 09 Dec 2026 09:16:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDmi-0000000BLQh-3nW5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:16:24 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45B44447FF;
	Wed,  9 Dec 2026 09:16:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8141F00936;
	Wed,  9 Dec 2026 09:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807784;
	bh=qI5R8rbOw+F0Rq1SyfIcsW6ack5TWOmZdvwXltl01VQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VO8fp+EkWHkm0aKAnsvccSdzunCe4CBxzAJ7n5ODo6Jrcv1vXgDzOLfvu9uk9Yca7
	 eoTNh/1inmlGdH7lksckRKQD2z53i1se7idT6ZjWwwYbLuR91rQiQkS4PFTx50P7um
	 MJW5MTG9VHs2rzLvIEsNZMi4pBriXY929Fj8eq2jjwpO1Ns5rBosDxGCj+Tgp4/SQ1
	 eafQTWfK42b3DHgL8yt9PdU09+R8AOx763rjawLomYtOT8L4DLbp+IugQNLV9TMycC
	 1XjnUef4VJ5vx3v8Qob+O3UfYn3u4rktOB7rSCu6ViOVoA0gNWWBj+cHAO3uX6pIgN
	 lNVmqkT6cfFBA==
Date: Wed, 9 Dec 2026 10:16:17 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Leo Yan <leo.yan@arm.com>, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	driver-core@lists.linux.dev
Subject: Re: [PATCH RFC v2 8/9] iommu/arm-smmu-v3: Add IRQ mapping
 -EPROBE_DEFER handling
Message-ID: <axkcYXOX1VRWE5Zp@red-moon>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-8-7e854fe7aecd@kernel.org>
 <77b863a4-0809-4e67-832c-d8aca811c3cd@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <77b863a4-0809-4e67-832c-d8aca811c3cd@arm.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 06:59:18PM +0000, Robin Murphy wrote:
> On 30/11/2026 8:54 am, Lorenzo Pieralisi wrote:
> > With the advent of GICv5, IRQs mapping can fail if the interrupt
> > controller the wired SMMU interrupts are routed to has not probed
> > yet when the SMMU driver probes.
> > 
> > Handle -EPROBE_DEFER gracefully for IRQ mappings failures.
> > 
> > Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> > ---
> > Cc: Will Deacon <will@kernel.org>
> > Cc: Robin Murphy <robin.murphy@arm.com>
> > ---
> >   drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 43 +++++++++++++++++++----------
> >   1 file changed, 28 insertions(+), 15 deletions(-)
> > 
> > diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> > index 6d4520c47308..602a31ea3bd1 100644
> > --- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> > +++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> > @@ -5779,13 +5779,26 @@ static struct arm_smmu_device *arm_smmu_impl_probe(struct arm_smmu_device *smmu)
> >   	return ERR_PTR(ret);
> >   }
> > +static int arm_smmu_get_irq(struct platform_device *pdev, const char *name,
> > +			    int *irq_out)
> > +{
> > +	int irq = platform_get_irq_byname_optional(pdev, name);
> > +
> > +	if (irq == -EPROBE_DEFER)
> > +		return dev_err_probe(&pdev->dev, irq, "failed to get %s IRQ\n", name);
> > +	if (irq > 0)
> > +		*irq_out = irq;
> > +
> > +	return 0;
> 
> Might it be simpler to just return max(irq,0) by value here? Such that:
> 
> 	smmu->irq = arm_smmu_get_irq(dev, name);
> 	if (smmu->irq < 0) // can only be -EPROBE_DEFER
> 		return smmu->irq;
> 
> Or perhaps it's just me and the fact that I'm never particularly fond of
> output arguments...

Sure I will do.

Thanks,
Lorenzo

> Cheers,
> Robin.
> 
> > +}
> > +
> >   static int arm_smmu_device_probe(struct platform_device *pdev)
> >   {
> > -	int irq, ret;
> >   	struct resource *res;
> >   	resource_size_t ioaddr;
> >   	struct arm_smmu_device *smmu;
> >   	struct device *dev = &pdev->dev;
> > +	int ret;
> >   	smmu = devm_kzalloc(dev, sizeof(*smmu), GFP_KERNEL);
> >   	if (!smmu)
> > @@ -5833,22 +5846,22 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
> >   	/* Interrupt lines */
> > -	irq = platform_get_irq_byname_optional(pdev, "combined");
> > -	if (irq > 0)
> > -		smmu->combined_irq = irq;
> > -	else {
> > -		irq = platform_get_irq_byname_optional(pdev, "eventq");
> > -		if (irq > 0)
> > -			smmu->evtq.q.irq = irq;
> > +	ret = arm_smmu_get_irq(pdev, "combined", &smmu->combined_irq);
> > +	if (ret)
> > +		return ret;
> > -		irq = platform_get_irq_byname_optional(pdev, "priq");
> > -		if (irq > 0)
> > -			smmu->priq.q.irq = irq;
> > -
> > -		irq = platform_get_irq_byname_optional(pdev, "gerror");
> > -		if (irq > 0)
> > -			smmu->gerr_irq = irq;
> > +	if (!smmu->combined_irq) {
> > +		ret = arm_smmu_get_irq(pdev, "eventq", &smmu->evtq.q.irq);
> > +		if (ret)
> > +			return ret;
> > +		ret = arm_smmu_get_irq(pdev, "priq", &smmu->priq.q.irq);
> > +		if (ret)
> > +			return ret;
> > +		ret = arm_smmu_get_irq(pdev, "gerror", &smmu->gerr_irq);
> > +		if (ret)
> > +			return ret;
> >   	}
> > +
> >   	/* Probe the h/w */
> >   	ret = arm_smmu_device_hw_probe(smmu);
> >   	if (ret)
> > 
> 

