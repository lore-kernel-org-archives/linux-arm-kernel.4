Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B60E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qs6jxVft;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DIuRXyVK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aRhqnJHOY7LklEhsgJcWPOkbm9HlGXoMDpuchjT6F4w=; b=Qs6jxVftty6Kof8zXQZmQIaIro
	Lun06eK4m+Q3hhGJQ5gOEaAqkcpfBp8j7eE3R3xFYJ9wQbHLYxfPx5PmdWWMBa9zzyGmacsSX46TT
	qHGcsmjWBtZoTFitvsLGbsgMEmimgkzm9j6KOzMcxsoWqf6bdxBUjxFqmwu998CP2Bjj9vD6HX4IV
	+xITfxSkl/lNVthcwI3eowHivUKdfNDpgUL7vtKULmLzE62a0gC637FKYjLed0QX1UB6XfbgL59LP
	l7eM2n9aqa1qOLQaVVGtuCncsnwlysaqUVsUDIXZcRdeBM8I4T9ZcitDC3VLuHUllNzaggn3HkZDL
	l/ohlKeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0o7-0000000A7b0-2N6Q;
	Tue, 08 Dec 2026 19:24:59 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0o3-0000000A7aB-2wpn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:24:57 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb6860f867so6995e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 11:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796757892; x=1797362692; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aRhqnJHOY7LklEhsgJcWPOkbm9HlGXoMDpuchjT6F4w=;
        b=DIuRXyVKiNUx2NiYIUz8JHITHZnN1jJ360TM/FdXddfxjPN+vUZ60eRbR0mJMdTEF7
         YOmQ2Rmg5sfIWFia2nyvNVFCjnzcFfkRCT2fDqKjRogPlZ7X21G/pWvIheGGJKUsw7DV
         WETMH8V3BjTV2rkAS24mS7KjvA0qEhDpY7UJSWt07R2BItxBcpaGmyIY6PHAJHX/7Ghx
         2IhpQHvo2G+rRuqNrICYHDjZTYJOtj0EyzR2N6PvXFNb2zxgfkFebW7FnR3+CVVUOZyN
         /63Fz2BMp8IgrSQurlBWSva+NLpQ6E/DJ19vXfjaa0YG0aQ1TSToTk5+dRkBHzQqCEIS
         G8iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757892; x=1797362692;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aRhqnJHOY7LklEhsgJcWPOkbm9HlGXoMDpuchjT6F4w=;
        b=nKND5lquxxN82hayFWzgl2NJdZImmKQAoO2wGiilEInLck1Y1gElJiyCMbh7Iq3pAz
         YcCMc0RF+NbOHxmN3tJGuuEx/4t+CcntJqdc3y1rJ93M2azyx7PAEN7jhrVhbZ7V8iJI
         /6bZx5yk625isdfQNBEjBIM0okpkzhBHQTdRM2wlQwJJzTx6qF4QKgAtPVifEpgj1+AQ
         P03XdsWI7MOOcF7b79tOfyVKIlRsH83jyX/eh9x5p6xyHFBNcgRPLqhanWAIqgnECfkN
         M0m6OhleEIkeNrYyW1meWo+qgFmZRuIqMiHKVVzJq9sbj2ca13QjvsL4zfQ8FAN0OQAe
         HLfg==
X-Forwarded-Encrypted: i=1; AL+hErHa6cKWnLz94/k7BoqFhPZPdePTRzCduDvENxhYPStYo3xcGRonQNtZyGeWgVIaJTd+JgccXc6uAZ5D1xpkBozJ@lists.infradead.org
X-Gm-Message-State: APuU4Z879OlUQo32UtZtrpPeyzaBeS08PpE5Qfo9VoocF7Tubi/8VQdg
	7LmHLowtjAq4F2QqK8DHB/dnXr2q0z9R5sp1/fxj400l+jiiF6NxNJVMD+Y7dNzdqg==
X-Gm-Gg: AZFdTZdIg2HqgOXld66jLO9+z94ZUgkM9UOPdLlCubs74NCeg9Te12TeoqDWlask/Bc
	iOTl09u255LfjDISt6898XWRzSPA3hxElj5k0kS0VMyZaqnDCDmb+Gt+TCS6J3VOCX5qTANdItJ
	B1b1DabhFr76SMPVilMVZuWBUkcGmKaM1S0ybVbTwcIvUsB5yOq8mjYpzCj7VO6szwBHf8PYXS8
	ulZd5/MNu97B8rqY5iox4qCCUXbbBRxmJCcj2E+9HIoaLBUFdu/458PVmMg/NHwmXR7e+dKLEpX
	kr7mNVVDnCIb4oybJ/PsPR4nETRAFAl6n4ztEfS8XqgbYwKZg0MQEL3f3Mwu0F9S8xNP/yLWWnJ
	M3p9F7sixku6m4aMGWrVMLmY3mM6/7IDuh4fMI/hQIJ8OUc9F0LejY8sy2qbtmx1ZIIOqwtExtB
	lVTRZXt9hPUENjGH8mKqhgEZi4TlWprhpbzgjsxoQINmykBSuyEKecC+PHPCMlk5dlsyUh4xB6M
	ZwFkkDRhCJHNDqMS2Ftfe7+O/QVon1aYJvK6WmJ11HV9QHTU4d3l2ZoV52OVYyYQNPqXZqcftyL
	Oezk9/GrYhnIuHeWt39Gbjy/db/c8Lk4+DDwKbwuVMPa6hOj+bU8+DM1iMJGIRUn7Oc9oNtNLvE
	Mwl+aQx/wKgtzlCI=
X-Received: by 2002:a7b:c7c6:0:b0:4bb:eada:44cd with SMTP id 5b1f17b1804b1-4bc0eef593dmr27225e9.20.1796757891280;
        Tue, 08 Dec 2026 11:24:51 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm1025743f8f.7.2026.12.08.11.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:24:49 -0800 (PST)
Date: Tue, 8 Dec 2026 19:24:46 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>, iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Prakash Gupta <prakash.gupta@oss.qualcomm.com>, praan@google.com,
	jgg@ziepe.ca
Subject: Re: [PATCH RFC] iommu/arm-smmu: allow per-impl capability override
 and prot masking
Message-ID: <axhZfqgvg8D2Enkn@google.com>
References: <20261201-vfio_non_coherent-v1-1-0e6f78e111bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-vfio_non_coherent-v1-1-0e6f78e111bb@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_112455_992284_FC91F42E 
X-CRM114-Status: GOOD (  52.58  )
X-Spam-Score: -14.3 (--------------)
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
X-Spam-Status: No, score=-26.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:26:33PM +0530, Bibek Kumar Patro wrote:
> An SMMU can expose non-coherent translation interfaces while cache
> coherency is managed outside the IOMMU driver. Such instances do not set
> ARM_SMMU_FEAT_COHERENT_WALK, causing arm_smmu_capable() to reject
> IOMMU_CAP_CACHE_COHERENCY and preventing VFIO and iommufd binding.
> 
> iommufd also sets IOMMU_CACHE for its mappings. On a non-coherent
> interconnect, io-pgtable translates this into Normal WB-RA-WA,
> Inner-Shareable attributes that request snoops the interconnect cannot
> provide.
> 
> Add implementation hooks for overriding capability queries and masking
> unsupported protection flags. Apply the protection mask only when
> ARM_SMMU_FEAT_COHERENT_WALK is absent, preserving the existing behavior
> for coherent instances.
> 
> Wire the hooks into qcom_smmu_500_impl and mask IOMMU_CACHE for
> non-coherent instances. Export arm_smmu_capable() for use as the default
> fallback.
> 
> Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---
> On QCOM devices that are not DMA-coherent: the interconnect between 
> the device and memory does not keep CPU caches and device-visible memory
> consistent. Such a device can still support valid IOMMU translation
> and isolation, but the current VFIO/iommufd capability check requires
> IOMMU_CAP_CACHE_COHERENCY, which these devices cannot report, so they
> fail to bind. This is not specific to any one userspace framework;
> any userspace driver capable of performing the required cache
> maintenance faces the same restriction.
> 
>                   USERSPACE  (setup, one-time)
>     +---------------------------------------------------+
>     |              Userspace device driver              |
>     +---------------------------------------------------+
>         Discover / request              Request DMA
>         non-coherent mode                mapping
>              |                              |
>              +--------------+   +-----------+
>                             |   |
>                    ioctl(VFIO / iommufd)
>   -------------------------|----- USER / KERNEL --------
>                             v
>       +-------------------------------------------------+
>       | VFIO / iommufd device binding                   |
>       |  - authorize userspace-managed coherency (*)    |
>       |  - pin pages, build DMA mapping                 |
>       +-------------------------------------------------+
>                             |
>                  Programs translation and
>                  access permissions
>                             v
>                       +--------------+
>                       |     SMMU     |
>                       |  IOVA -> PA  |
>                       +--------------+
> 
>       (*) Only required when the device is not DMA-coherent;
>           coherent devices bind without this step.
> 
>               USERSPACE  (steady state, per operation)
>     +---------------------------------------------------+
>     |              Userspace device driver              |
>     +---------------------------------------------------+
>         CPU load/store +              (DMA proceeds using
>         DC CVAC / DC CIVAC             the mapping built
>         - no further ioctl             above)
>              |                              |
>              v                              v
>       +----------------+          +----------------------+
>       |  CPU / CPU     |          |  Device -> SMMU ->   |
>       |  cache         |          |  memory (translated  |
>       |                |          |  DMA access)         |
>       +-------+--------+          +----------+-----------+
>               |                              |
>               +---------------+--------------+
>                               |
>                               v
>                   +-------------------------+
>                   |  Memory / interconnect  |
>                   +-------------------------+
> 
> Where coherency needs to be applied:
> 
>  - Before the device reads CPU-written data (including descriptor
>    fields), the CPU must clean those cache lines, ordered ahead of
>    publishing ownership (e.g. before a doorbell write).
>  - Before the CPU reads device-written data or status/descriptor
>    updates, it must invalidate its stale cache lines over that
>    region.
>  - Cache-line-shared objects cannot be blindly cleaned or
>    invalidated while a neighbor on the same line is device-owned.
> 
> How coherent DMA handles this inherently:
> 
> A DMA-coherent device sits on an interconnect that snoops CPU caches,
> so hardware keeps the CPU-cache and device-visible views consistent
> without software cache maintenance. "dma-coherent" in firmware
> describes this hardware property; it does not create it, and
> declaring it on hardware that lacks it suppresses required
> maintenance and causes stale reads. Coherent DMA still needs memory
> barriers around ownership handoff - only the cache clean/invalidate
> step becomes unnecessary.
> 
> IOMMU_CACHE is a separate, page-table-level attribute: it tells the
> IOMMU what memory type and shareability to encode in a mapping, not
> whether the device's DMA is cache-coherent. It must not be set on an
> interconnect that cannot honor those attributes, regardless of
> whether the device is DMA-coherent.
> 
> Existing alternatives fall short of a native, isolated userspace
> driver:
> 
>  - AF_XDP: DMA sync stays in the kernel driver path; no native
>    userspace driver with direct device access.
>  - Generic UIO: MMIO/interrupt access only, no VFIO/iommufd-style
>    IOVA mapping and isolation ABI.
>  - VFIO no-IOMMU and out-of-tree non-cacheable remapping both drop
>    IOMMU isolation or rely on an unsuitable production ABI:
>    (https://github.com/nxp-qoriq/dpdk-extras/tree/main/linux/kpage_ncache)
> 
> VFIO/iommufd is not merely a conduit to the SMMU. It is the only
> kernel mechanism giving userspace an isolated, pinned DMA mapping,
> it owns the IOMMU_CAP_CACHE_COHERENCY check that blocks binding
> today, and it sets the IOMMU page-table memory-type attributes for
> the mapping - a kernel-only operation independent of what userspace
> later does for its own cache lines. Any per-device opt-in
> authorization has to live in VFIO/iommufd's binding lifecycle for
> the same reason: it is the only place that decides whether the
> device is exposed to userspace at all.
> 
> This proposal -
> 1. Keeps IOMMU page-table-walk coherency kernel-owned, unrelated to
>    device DMA coherency.
> 2. Targets the VFIO/iommufd binding check, which requires
>    cache-coherent DMA operation even for a device that supports valid
>    translated, isolated DMA. Removing the check alone is insufficient,
>    since the kernel must still mask mapping attributes (such as
>    IOMMU_CACHE) that the interconnect cannot honor.
> 3. Needs a handshake so the kernel confirms and authorizes userspace
>    coherency handling per device, instead of silently assuming
>    coherence.
> 
> The attached patch implements only the SMMU side of point 2 above:
> the capability override and IOMMU_CACHE masking. It does not
> implement the opt-in handshake of point 3, or any userspace-side
> cache maintenance (the CPU/cache path shown above) - that remains the
> userspace driver's responsibility once authorized, as illustrated
> by the examples below. This RFC is asking for direction on that
> handshake before it is written.
> 
> We are seeking feedback on an explicit, per-device opt-in model:
> 1. No change for devices/drivers using coherent DMA.
> 2. VFIO/iommufd exposes whether a device needs userspace-managed
>    coherency.
> 3. Userspace explicitly requests and is authorized for that mode
>    before binding.
> 4. Without authorization, today's behavior and failure mode are
>    unchanged.
> 5. Once authorized, the userspace driver owns all DMA-buffer and
>    descriptor cache maintenance for that device.

I have been looking into non-coherent device assignment with
VFIO-platform, and AFAIU, we need 2 things:
1) VFIO/IOMMUFD DMA ioctls to handle this case:
   There was a proposal on the list to do this [1] which basically
   does CMOs before/after DMA_MAP/UNMAP ioctls.

2) KVM hypervisor support:
   Series [1] had patches for x86, for arm64 it should be much easier
   as the hypervisor already does the required CMOs when FWB is not
   used as the guest CPU can map memory as NC anyway, so you'd need a
   change to disable FWB in that guest, based on
   kvm_arch_register_noncoherent_dma() for example, or fully disable
   FWB from the host [2].

   In Android I have a change to disable FWB for a VM with any device
   assigned [3], it's not ideal, but actually discovering if a device
   can issue non-coherent DMA or not is complicated, I had this
   discussion before with Jason [4].


So the direction forward, I'd suggest to be out of IOMMU drivers as
much as possible, and by making sure that the memory view is
consistent between all the parties, based on the changes above.
I'd guess this can be enabled initially for arm64 as it doesn't
require heavy changes in the hypervisor side.

[1] https://lore.kernel.org/all/20240507061802.20184-1-yan.y.zhao@intel.com/
[2] https://lore.kernel.org/all/20261023205610.1044532-20-oupton@kernel.org/
[3] https://android.googlesource.com/kernel/common/+/refs/heads/android17-6.18/arch/arm64/kvm/hyp/nvhe/pkvm.c#1017
[4] https://lore.kernel.org/all/20240820202138.GH3773488@nvidia.com/

Thanks,
Mostafa

> 
> Two examples of the userspace-side mechanism (neither implements
> this opt-in contract, and this RFC is not DPDK-specific):
>  - DPDK stmmac PMD, ARM64 DC CVAC/DC CIVAC at ownership transitions,
>    under review:
>    https://lore.kernel.org/all/20261114145539.2470711-1-pkiran@qti.qualcomm.com/
>  - enetfec (DPDK + UIO) cache maintenance:
>    https://mails.dpdk.org/archives/dev/2025-October/325443.html
> 
> To conclude, the intended outcome is not a general coherency bypass.
> It is a narrowly scoped, explicit, per-device contract that preserves
> IOMMU translation and isolation while allowing an authorized userspace
> driver to manage DMA-buffer coherency on hardware that cannot provide
> coherent DMA transactions.
> ---
>  drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 ++++++++++++++++
>  drivers/iommu/arm/arm-smmu/arm-smmu.c      | 18 +++++++++++++++++-
>  drivers/iommu/arm/arm-smmu/arm-smmu.h      | 24 ++++++++++++++++++++++++
>  3 files changed, 57 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> index 795e8ec7e8fa..264f554ea7d3 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> @@ -608,6 +608,20 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
>  	return ret;
>  }
>  
> +static bool qcom_smmu_500_capable(struct device *dev, enum iommu_cap cap)
> +{
> +	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
> +
> +	switch (cap) {
> +	case IOMMU_CAP_CACHE_COHERENCY:
> +		if (!(cfg->smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
> +			return true;
> +		fallthrough;
> +	default:
> +		return arm_smmu_capable_default(dev, cap);
> +	}
> +}
> +
>  static const struct arm_smmu_impl qcom_smmu_v2_impl = {
>  	.init_context = qcom_smmu_init_context,
>  	.cfg_probe = qcom_smmu_cfg_probe,
> @@ -623,6 +637,8 @@ static const struct arm_smmu_impl qcom_smmu_500_impl = {
>  	.reset = arm_mmu500_reset,
>  	.write_s2cr = qcom_smmu_write_s2cr,
>  	.tlb_sync = qcom_smmu_tlb_sync,
> +	.capable = qcom_smmu_500_capable,
> +	.prot_mask = IOMMU_CACHE,
>  #ifdef CONFIG_ARM_SMMU_QCOM_DEBUG
>  	.context_fault = qcom_smmu_context_fault,
>  	.context_fault_needs_threaded_irq = true,
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
> index 798ab2ed5369..324a9e729112 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
> @@ -1271,6 +1271,11 @@ static int arm_smmu_map_pages(struct iommu_domain *domain, unsigned long iova,
>  	if (!ops)
>  		return -ENODEV;
>  
> +	/* Non-coherent walkers cannot safely use cacheable page-table attributes. */
> +	if (smmu->impl && smmu->impl->prot_mask &&
> +	    !(smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
> +		prot &= ~smmu->impl->prot_mask;
> +
>  	arm_smmu_rpm_get(smmu);
>  	ret = ops->map_pages(ops, iova, paddr, pgsize, pgcount, prot, gfp, mapped);
>  	arm_smmu_rpm_put(smmu);
> @@ -1394,7 +1399,7 @@ static phys_addr_t arm_smmu_iova_to_phys(struct iommu_domain *domain,
>  	return ops->iova_to_phys(ops, iova);
>  }
>  
> -static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
> +bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap)
>  {
>  	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
>  
> @@ -1416,6 +1421,17 @@ static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
>  	}
>  }
>  
> +bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
> +{
> +	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
> +
> +	if (cfg->smmu->impl && cfg->smmu->impl->capable)
> +		return cfg->smmu->impl->capable(dev, cap);
> +
> +	return arm_smmu_capable_default(dev, cap);
> +}
> +EXPORT_SYMBOL_GPL(arm_smmu_capable);
> +
>  static
>  struct arm_smmu_device *arm_smmu_get_by_fwnode(struct fwnode_handle *fwnode)
>  {
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
> index 26d2e33cd328..edeb08fb33cf 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
> @@ -455,8 +455,32 @@ struct arm_smmu_impl {
>  	void (*write_s2cr)(struct arm_smmu_device *smmu, int idx);
>  	void (*write_sctlr)(struct arm_smmu_device *smmu, int idx, u32 reg);
>  	void (*probe_finalize)(struct arm_smmu_device *smmu, struct device *dev);
> +	/**
> +	 * @capable: Per-implementation override for iommu_cap queries.
> +	 *
> +	 * When set, arm_smmu_capable() calls this hook instead of the
> +	 * default COHERENT_WALK / DEV_DMA_COHERENT feature check. The
> +	 * hook receives the full arm_smmu_master_cfg so it can inspect
> +	 * smmu->features (e.g. ARM_SMMU_FEAT_COHERENT_WALK) to decide
> +	 * whether to override or delegate back to arm_smmu_capable().
> +	 */
> +	bool (*capable)(struct device *dev, enum iommu_cap cap);
> +	/**
> +	 * @prot_mask: IOMMU_* protection bits to clear in
> +	 * arm_smmu_map_pages() before the flags reach io-pgtable.
> +	 *
> +	 * Applied only when ARM_SMMU_FEAT_COHERENT_WALK is absent on the
> +	 * SMMU instance, so coherent platforms that share the same impl
> +	 * are not affected. Non-coherent instances set IOMMU_CACHE here
> +	 * to prevent arm_lpae_prot_to_pte() from selecting WB+IS
> +	 * attributes on an interconnect that cannot honour them.
> +	 */
> +	int prot_mask;
>  };
>  
> +bool arm_smmu_capable(struct device *dev, enum iommu_cap cap);
> +bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap);
> +
>  #define INVALID_SMENDX			-1
>  #define cfg_smendx(cfg, fw, i) \
>  	(i >= fw->num_ids ? INVALID_SMENDX : cfg->smendx[i])
> 
> ---
> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
> change-id: 20261201-vfio_non_coherent-7ad5a9908d1e
> 
> Best regards,
> --  
> Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> 

