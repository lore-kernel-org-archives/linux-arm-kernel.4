Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAA3606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 18:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MtgeGifN;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=thLjX3Lx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t2iqR6Ey6a+r8PN7YM+w9RXLDOloF0estjIDEjwntFk=; b=MtgeGifNkVAk+3
	yQS3mDrm5zvVS+woljccZ6AtNekc8lgcS9ztT4AeByFqZj7cLZQUvwlF/yRRFjwOQy4ro+30cTb+W
	kqENrGAIbNc4NXVWWHVTyP+kOspoqVGT/KYwGt8HMOutYxiM0GBNedNSJfur8jxQnGpM7kK7imjZZ
	9vRFclI/J900dxuZyf2VNwiT2cTdYdNOdBJmW36R/Bqj5AVCdNCEOK23WUPQeSIe8AGQSjjp3erW9
	Ar3JvDtpXAHKC8TX/G/gTH12P6xj22OGfMDbF21/yCOIoVJ1hJkzl1NJ/CkZL1Tdsjsuh5d4Qvnnh
	5bVXO7kTirCODf2aeESA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYVC-00000001EV5-0GNP;
	Fri, 04 Dec 2026 18:59:26 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYVA-00000001EUE-0M83
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 18:59:25 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1AD9A14BF;
	Fri,  4 Dec 2026 10:59:20 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A15A33F7D8;
	Fri,  4 Dec 2026 10:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796410762; bh=iGSM77hJYiDa3OvM5bZndkjGTKDQg3C0r5UQwMBME84=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=thLjX3LxYNbl5twBkDSJiwDUUUitjn+E9F2k76dIKiNItnu539x2D5ZPwFuXrEWL1
	 p0IVe1ing1oaVHwtF4yZ7SFkbdHvSYecfZGwnQjRDhatL9RjSEpznNRkZNdatTjLnv
	 srvY5djI0Sa3aFMps+rF9Q/EEMCaFLABfFOxJfC0=
Message-ID: <77b863a4-0809-4e67-832c-d8aca811c3cd@arm.com>
Date: Fri, 4 Dec 2026 18:59:18 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC v2 8/9] iommu/arm-smmu-v3: Add IRQ mapping
 -EPROBE_DEFER handling
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Danilo Krummrich <dakr@kernel.org>, Hanjun Guo <guohanjun@huawei.com>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Leo Yan <leo.yan@arm.com>
Cc: linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-8-7e854fe7aecd@kernel.org>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-8-7e854fe7aecd@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_105924_207661_62891C52 
X-CRM114-Status: GOOD (  22.05  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 8:54 am, Lorenzo Pieralisi wrote:
> With the advent of GICv5, IRQs mapping can fail if the interrupt
> controller the wired SMMU interrupts are routed to has not probed
> yet when the SMMU driver probes.
> 
> Handle -EPROBE_DEFER gracefully for IRQ mappings failures.
> 
> Signed-off-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> ---
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> ---
>   drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 43 +++++++++++++++++++----------
>   1 file changed, 28 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> index 6d4520c47308..602a31ea3bd1 100644
> --- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> +++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
> @@ -5779,13 +5779,26 @@ static struct arm_smmu_device *arm_smmu_impl_probe(struct arm_smmu_device *smmu)
>   	return ERR_PTR(ret);
>   }
>   
> +static int arm_smmu_get_irq(struct platform_device *pdev, const char *name,
> +			    int *irq_out)
> +{
> +	int irq = platform_get_irq_byname_optional(pdev, name);
> +
> +	if (irq == -EPROBE_DEFER)
> +		return dev_err_probe(&pdev->dev, irq, "failed to get %s IRQ\n", name);
> +	if (irq > 0)
> +		*irq_out = irq;
> +
> +	return 0;

Might it be simpler to just return max(irq,0) by value here? Such that:

	smmu->irq = arm_smmu_get_irq(dev, name);
	if (smmu->irq < 0) // can only be -EPROBE_DEFER
		return smmu->irq;

Or perhaps it's just me and the fact that I'm never particularly fond of 
output arguments...

Cheers,
Robin.

> +}
> +
>   static int arm_smmu_device_probe(struct platform_device *pdev)
>   {
> -	int irq, ret;
>   	struct resource *res;
>   	resource_size_t ioaddr;
>   	struct arm_smmu_device *smmu;
>   	struct device *dev = &pdev->dev;
> +	int ret;
>   
>   	smmu = devm_kzalloc(dev, sizeof(*smmu), GFP_KERNEL);
>   	if (!smmu)
> @@ -5833,22 +5846,22 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
>   
>   	/* Interrupt lines */
>   
> -	irq = platform_get_irq_byname_optional(pdev, "combined");
> -	if (irq > 0)
> -		smmu->combined_irq = irq;
> -	else {
> -		irq = platform_get_irq_byname_optional(pdev, "eventq");
> -		if (irq > 0)
> -			smmu->evtq.q.irq = irq;
> +	ret = arm_smmu_get_irq(pdev, "combined", &smmu->combined_irq);
> +	if (ret)
> +		return ret;
>   
> -		irq = platform_get_irq_byname_optional(pdev, "priq");
> -		if (irq > 0)
> -			smmu->priq.q.irq = irq;
> -
> -		irq = platform_get_irq_byname_optional(pdev, "gerror");
> -		if (irq > 0)
> -			smmu->gerr_irq = irq;
> +	if (!smmu->combined_irq) {
> +		ret = arm_smmu_get_irq(pdev, "eventq", &smmu->evtq.q.irq);
> +		if (ret)
> +			return ret;
> +		ret = arm_smmu_get_irq(pdev, "priq", &smmu->priq.q.irq);
> +		if (ret)
> +			return ret;
> +		ret = arm_smmu_get_irq(pdev, "gerror", &smmu->gerr_irq);
> +		if (ret)
> +			return ret;
>   	}
> +
>   	/* Probe the h/w */
>   	ret = arm_smmu_device_hw_probe(smmu);
>   	if (ret)
> 


