Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363EB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pk42Ka1w;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G2q0CkIq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kmNiJx33QLkmO0kMSaHmnIX5BDDeESlx6AhU9g4Tn4s=; b=Pk42Ka1wtxOyiR
	p8k4J6G4q0ir3/BoUPhKc7HOxHWa/oVW+GCbO10H+pbr2HTJUH2kSNjWmTY66vGYBDCDPOQ247ll5
	vwaM8NwuZyPsxBG38T/LX/LhoCCnnVIhozuXtvTyUCT97yFmyotoO2tBcIlF4Nc9/ghbpR9fXfmcc
	HwhmsqqJM0vulNquCHODYW3uwyi7bkODU96ZN+HgEaI4mYAR4CxWzb4+II36uAVRYhPudi+9yQbnT
	QiRVOWqBXivSQ8HW8AJSHGC/KyFuA4FZZEJaRKkiKwb8tQtSNb/XISot9B6l4xCICaVePwKqLEWia
	1opvyrJBEG392Ehx3YCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfyM-0000000Fi3Y-3mWX;
	Thu, 10 Dec 2026 15:22:18 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfyH-0000000Fi2S-0JzH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:22:17 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E1EF21476;
	Thu, 10 Dec 2026 07:22:06 -0800 (PST)
Received: from [10.57.54.4] (unknown [10.57.54.4])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 557A53F7B4;
	Thu, 10 Dec 2026 07:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796916129; bh=OtJUc1ZD968IMMWnr2T7ShC66aC2UQr7zBxSredlvYo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=G2q0CkIqWIBpoSTjLViQR0bSFKmP/QOc2p5OxnuPEG47N1g6xvLzbtLc+tcVd7Ck2
	 OKw211iOyVaZNxhO8ftL/rxk5XPJ3b6ZjFYbAjQzTBtNcUzNOCZuMd6OxXKWSA7YJq
	 tp9sI9R1Fd+wVOLJMC+l8+AE/rnoLyv3pftciXMY=
Message-ID: <ee186ca5-4523-40cd-ae9c-a3e414e7562e@arm.com>
Date: Thu, 10 Dec 2026 15:21:57 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] iommu: sva: allow SVA without PASID
To: Sven Schnelle <svens@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Hendrik Brueckner <brueckner@linux.ibm.com>,
 Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>,
 linux-s390@vger.kernel.org
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-2-svens@linux.ibm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261210144240.351272-2-svens@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072213_289162_2CE1138A 
X-CRM114-Status: GOOD (  39.68  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-10 2:42 pm, Sven Schnelle wrote:
> From: Arnd Bergmann <arnd@arndb.de>
> 
> On devices that are tightly integrated with the CPU and use the regular
> page tables for synchronous commands, the PASID is ignored and the
> actual ASID is used in its place, on Arm CPUs this is in TTBR0_EL1.

This is unhelpfully vague - how does a device "use" pagetables for 
"commands"? What is "the PASID"? From an Arm perspective, "devices that 
are tightly integrated with the CPU and use the regular page tables..." 
immediately brings to mind features like SPE, TRBE or especially the new 
CLA thing[1] - which it sounds like this kind of is but not - that don't 
have any obvious association with SVA or PASIDs at all.

> Create a new iommu_sva_bind_device_no_iommu() interface that lets device
> drivers install an iommu_mm object in an mm for such devices.

Why? The first paragraph has just gone to pains to explain that whatever 
this is neither needs nor can even use a PASID, so why on Earth do we 
now need to do all this hackery to set up fake SVA just to allocate a 
fake PASID to then not use?

> As before, multiple SVA devices can be used by the same process as long
> as all of them are able to use the same PASID. When a device without
> an IOMMU enables SVA, the process will still allocate a PASID that can
> be used for any other devices accessed by the same process after a
> successful call to iommu_sva_bind_device().

The code appears to imply quite the opposite of that, since it 
apparently allocates the fake PASID from a range many orders of 
magnitude larger than the largest real PASID could be (in PCIe at 
least), and that's before we even consider that devices may not even 
support that much. Thus if anything it appears to have the maximum 
possible likelihood of _not_ being usable by "any other device".

Yes I'm being pedantic, but things this non-obvious really warrant being 
explained properly.

Thanks,
Robin.

[1]https://lore.kernel.org/linux-arm-kernel/20261015142552.4128028-1-ryan.roberts@arm.com/

> Signed-off-by: Arnd Bergmann <arnd@arndb.de>
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
> ---
>   drivers/iommu/iommu-sva.c | 33 ++++++++++++++++++++++++++++++++-
>   drivers/iommu/iommu.c     | 21 ++++++++++++++-------
>   include/linux/iommu.h     |  8 ++++++++
>   3 files changed, 54 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/iommu/iommu-sva.c b/drivers/iommu/iommu-sva.c
> index 9827cb804363..9ca2026bfc5d 100644
> --- a/drivers/iommu/iommu-sva.c
> +++ b/drivers/iommu/iommu-sva.c
> @@ -29,7 +29,7 @@ static struct iommu_mm_data *iommu_alloc_mm_data(struct mm_struct *mm, struct de
>   	iommu_mm = mm->iommu_mm;
>   	/* Is a PASID already associated with this mm? */
>   	if (iommu_mm) {
> -		if (iommu_mm->pasid >= dev->iommu->max_pasids)
> +		if (dev->iommu && iommu_mm->pasid >= dev->iommu->max_pasids)
>   			return ERR_PTR(-EOVERFLOW);
>   		return iommu_mm;
>   	}
> @@ -156,6 +156,37 @@ struct iommu_sva *iommu_sva_bind_device(struct device *dev, struct mm_struct *mm
>   }
>   EXPORT_SYMBOL_GPL(iommu_sva_bind_device);
>   
> +/**
> + * iommu_sva_bind_device_no_iommu() - Bind a process address space to a device without iommu
> + * @dev: the device
> + * @mm: the mm to bind, caller must hold a reference to mm_users
> + *
> + * Allow the use of shared virtual addressing on devices that transparently
> + * use the CPU's page table instead of an IOMMU. A global PASID is allocated
> + * in case the same process uses another device with an IOMMU later.
> + *
> + * Must be called in from a driver that owns the device, typically from
> + * ->mmap_prepare() or ->ioctl(). The iommu_mm permanently bound to the mm
> + * and does not need to be freed separately.
> + *
> + * On error, returns a negative error number, or zero on success.
> + */
> +int iommu_sva_bind_device_no_iommu(struct device *dev, struct mm_struct *mm)
> +{
> +	struct iommu_mm_data *iommu_mm;
> +
> +	if (dev->iommu_group)
> +		return -EINVAL;
> +
> +	mutex_lock(&iommu_sva_lock);
> +	/* Allocate mm->iommu_mm->pasid if necessary. */
> +	iommu_mm = iommu_alloc_mm_data(mm, dev);
> +	mutex_unlock(&iommu_sva_lock);
> +
> +	return PTR_ERR_OR_ZERO(iommu_mm);
> +}
> +EXPORT_SYMBOL_GPL(iommu_sva_bind_device_no_iommu);
> +
>   /**
>    * iommu_sva_unbind_device() - Remove a bond created with iommu_sva_bind_device
>    * @handle: the handle returned by iommu_sva_bind_device()
> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index b486b8bbd1fc..1470bb9c1ca8 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -3827,17 +3827,24 @@ EXPORT_SYMBOL_GPL(iommu_detach_device_pasid);
>   ioasid_t iommu_alloc_global_pasid(struct device *dev)
>   {
>   	int ret;
> +	unsigned int max_pasid;
>   
> -	/* max_pasids == 0 means that the device does not support PASID */
> -	if (!dev->iommu->max_pasids)
> +	if (!dev->iommu) {
> +		/* no IOMMU but capable of enqcmd/st64bv0: pick any PASID */
> +		max_pasid = IOMMU_PASID_INVALID - 1;
> +	} else if (dev->iommu->max_pasids) {
> +		/*
> +		 * max_pasids is set up by vendor driver based on number of
> +		 * PASID bits supported but the IDA allocation is inclusive.
> +		 */
> +		max_pasid = dev->iommu->max_pasids - 1;
> +	} else {
> +		/* max_pasids == 0 means that the device does not support PASID */
>   		return IOMMU_PASID_INVALID;
> +	}
>   
> -	/*
> -	 * max_pasids is set up by vendor driver based on number of PASID bits
> -	 * supported but the IDA allocation is inclusive.
> -	 */
>   	ret = ida_alloc_range(&iommu_global_pasid_ida, IOMMU_FIRST_GLOBAL_PASID,
> -			      dev->iommu->max_pasids - 1, GFP_KERNEL);
> +			      max_pasid, GFP_KERNEL);
>   	return ret < 0 ? IOMMU_PASID_INVALID : ret;
>   }
>   EXPORT_SYMBOL_GPL(iommu_alloc_global_pasid);
> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index ef5043752a36..131595da295f 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h
> @@ -1663,6 +1663,8 @@ static inline u32 mm_get_enqcmd_pasid(struct mm_struct *mm)
>   void mm_pasid_drop(struct mm_struct *mm);
>   struct iommu_sva *iommu_sva_bind_device(struct device *dev,
>   					struct mm_struct *mm);
> +int iommu_sva_bind_device_no_iommu(struct device *dev,
> +				   struct mm_struct *mm);
>   void iommu_sva_unbind_device(struct iommu_sva *handle);
>   u32 iommu_sva_get_pasid(struct iommu_sva *handle);
>   void iommu_sva_invalidate_kva_range(unsigned long start, unsigned long end);
> @@ -1673,6 +1675,12 @@ iommu_sva_bind_device(struct device *dev, struct mm_struct *mm)
>   	return ERR_PTR(-ENODEV);
>   }
>   
> +static inline int iommu_sva_bind_device_no_iommu(struct device *dev,
> +				   struct mm_struct *mm)
> +{
> +	return -ENODEV;
> +}
> +
>   static inline void iommu_sva_unbind_device(struct iommu_sva *handle)
>   {
>   }


