Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B515C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 10:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UzLLkZlT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=m9ul/1FP;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=JrBDbhup
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LC064u62a3Q5h4Y0Dsy6YsSaJcFl/EgW7kz8DmBLO3U=; b=UzLLkZlTgI6nRspgcuvn7cH//n
	J4JPnXmQZDvahhLPLGzmWTe0f6QZ3PvPB13c2bJueG3r64+AxIOdX04A2Sv849TRihnE6BeuOhrzi
	0FXLlxppCy23q+9aZVhNFuOuD458CxM02dBxqW/yUi132DSf3lBquyJ7lL7A0gxIw7nJ+Mz+omQvv
	FgMvPngb8VETKDPf6LV44GtYFf4+C5BhfZH7+/Vdd5csGKW1On8XSWljiGhClBqWnhRS+GDbguKRd
	bkVhvHYqak0/88EKaUZ40eoj0EdUPc0WAEbToACakQ/1tm5/yeNjyrg19lMQnWyM0Ki3g1XL1+/d0
	ZTMWmRAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmWr-0000000DSZ5-0LaE;
	Wed, 16 Dec 2026 10:46:37 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmWq-0000000DSYs-2D9l
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 16 Dec 2026 10:46:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=LC064u62a3Q5h4Y0Dsy6YsSaJcFl/EgW7kz8DmBLO3U=; b=m9ul/1FPQtrs3eDODYm8k6My+q
	S6VdTBLVgz/AA70o00Zz/McptDjOeOMVZ3TMiLO02NusLrwrEWriw6xAu3AKD5sEy6pdmQjIABJyU
	peKZQh4/Q2RfdlfBAnG9pmEvb9/oBVNY3hS+MU+cmnq+0rodPTbH1zyu6RKjK9wPO9tUJ5S3eDwLB
	zFjx/ryP2vwa7uAE9RRqKwEFw0Y8hggRZ7uBLpKU/SZlheZagjtm0wIOopZXZcaz51tm5OoFz01Nl
	hgxl1G5WEYXXQCpRI20L4uR/dc0lbfOBlu4W3PSaHRBxIwBW/B7tIUiMDnmwvHbE2+ZaAJVigSPq5
	C2COjnFw==;
Received: from smtp.cixtech.com ([140.207.15.114])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmWm-00000006T3W-1xtC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 10:46:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1797418080;
	bh=LC064u62a3Q5h4Y0Dsy6YsSaJcFl/EgW7kz8DmBLO3U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=JrBDbhup57aQjmN2bptAah6cq0cCiemj2I7kqqfH2StEwetQ+SCWCVyRO18TWjGV0
	 uNgKMa140TFmvSLM034+vXnHmBlx5QEPxsRXOuptTLiPXxw5ve8rwEq0uSuzMp3QCV
	 tX8F0xX013uVJz171osOr0D/EaAUfFfL/gi8HcXIvGx/Ju7IuqaU37p/HTlLo9Lhht
	 tW4ul68GdiNr+BsenrVM62I70rOmzwcybPvKKJebPfpcsxme4RMBGHXcqjezVmvN0N
	 4kj/shQm32UzryFLziKPba6MhclezczQA7sj8p04gM0Tb7nqzcTmesOFyz0wgMT2V2
	 Ot6c2lepgtFjg==
Date: Wed, 16 Dec 2026 18:45:57 +0800
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: Will Deacon <will@kernel.org>
Cc: boris.brezillon@collabora.com, steven.price@arm.com,
	liviu.dudau@arm.com, robin.murphy@arm.com, joro@8bytes.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	gary.yang@cixtech.com, fugang.duan@cixtech.com,
	daniel.almeida@collabora.com, aliceryhl@google.com,
	p.zabel@pengutronix.de, daniel@fooishbar.org, akash.goel@arm.com,
	karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com
Subject: Re: [PATCH v4 1/6] iommu/io-pgtable-arm: Support PBHA bits for
 AArch64 stage-1 PTEs
Message-ID: <ayJr5cvD3BzQ_4cP@cix>
References: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
 <20261208094420.1363742-2-cunyuan.liu@cixtech.com>
 <ayAUI5iDhXGD_vRi@willie-the-truck>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayAUI5iDhXGD_vRi@willie-the-truck>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_104632_782047_1FA28C01 
X-CRM114-Status: GOOD (  21.56  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 16:06:59 +0000, Will Deacon wrote:
> On Tue, Dec 08, 2026 at 05:44:15PM +0800, Cunyuan Liu wrote:
> > ARMv8.2 AArch64 stage-1 page table entries provide a 4-bit Page-Based
> > Hardware Attributes (PBHA) field in bits [62:59].
> > 
> > Mali CSF GPUs (drm/panthor) use ARM_64_LPAE_S1 page tables and can use
> > PBHA together with GPU SYSC_PBHA_OVERRIDE registers to control the
> > system-level cache (SLC) policy per mapping. On SoCs such as CIX Sky1,
> > display and other bus masters cannot access the SLC, so GPU mappings of
> > imported dma-bufs need to bypass the SLC while keeping GPU L2 caching
> > enabled. Clearing IOMMU_CACHE would also disable GPU L2 caching, so
> > PBHA is needed to override only the SLC policy.
> > 
> > Add IO_PGTABLE_QUIRK_ARM_PBHA for ARM_64_LPAE_S1 (rejecting it on
> > ARM_32_LPAE_S1) and define IO_PGTABLE_ARM_PBHA() and
> > IO_PGTABLE_ARM_PBHA_MASK in <linux/io-pgtable.h>. Reject non-zero PBHA
> > bits in arm_lpae_map_pages() when IO_PGTABLE_QUIRK_ARM_PBHA is not set.
> > Keep these definitions in <linux/io-pgtable.h> instead of
> > <linux/iommu.h> because PBHA is an ARM-specific page table attribute
> > used directly by io-pgtable users.
> > 
> > Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
> > ---
> >  drivers/iommu/io-pgtable-arm.c | 21 ++++++++++++++++++++-
> >  include/linux/io-pgtable.h     | 13 +++++++++++++
> >  2 files changed, 33 insertions(+), 1 deletion(-)
> 
> We can't really support PBHA, as we don't have a clue what the bits end
> up doing and, even if we did, it would be an SoC-specific property that
> would need to be described somehow by firmware.
> 
> Will

Hi Will,

Thanks for the review. I will drop the io-pgtable-arm PBHA patch in v5.
Instead, I will disable system-level cache allocation for CIX Sky1 inside
the panthor driver(by configuring the GPU SYSC_ALLOC registers to NEVER_ALLOC
for cix,sky1-mali), and drop the iommu recipients from v5.

Best regards,
Cunyuan

