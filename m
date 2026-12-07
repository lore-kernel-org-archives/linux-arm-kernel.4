Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B3B606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WK9Et1te;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HHNMbXtk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kBvlhAqdlUCll0k+LTiP2qfCmPPSqzCjLEUud9+2NDk=; b=WK9Et1telmyD3B
	Zu/risX4+0KlTl4c+A8cimkggEy4JwPRLfGop+1OL0GfxpNQSJdoy6NHoGAYyvscJERK7d4cR2Rqn
	/La79pnD/aEGwN4wpxysDkly6vif6c8Sa/Sq3IHIxVP/jMlmsc6vMsmPo2nj33yaO/lHEZ3Q1baK7
	rnujAkVuqjvLSwCSVbbJuLvlM5/UyRt2dxFdqnqXfCFhVvylaHd6SbwGiUiDNhO5+lGWhPyPVDbkx
	TtihSQFcplEG2+pkGgTo+pNobp7geSCNJtxvzUbaE7IItshXIggUpaomkrk/bQjIr/+WNmJE7Y/7p
	Up3Rm8vlzjAWbtco0GIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYYC-00000005lhz-3e2y;
	Mon, 07 Dec 2026 13:14:40 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYY7-00000005lfT-1oeY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:14:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796649272;
	bh=ip7moL2X7SmIFsi3RP20glN6jCt0XqwcmkPgGs9AiU4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=HHNMbXtkOQGM93CNoLAs7IOqiK3ul8oVlDNHZ8xk0cQ4KUTn89/SHWpPvVB9NBKxG
	 cBsMwtRFR7hdO/fb5mJ7n/v/XuqN/X5D8lc6LE1QzeabV7g2x7nAVqY85QSVVSMZfw
	 30/nuNl79/aEQ5boQipCgHkQ3StaK0JpleZElWSDWZ1N3yJCTqxWhw4d1S1247SF0v
	 RCVKYICVt2A6N+rXvYSDjtx14jFmh+2XvqPIhBXON1QCctTfyOxE90zkRDdI/Rd3XK
	 cfw9qTxxztxSY2QxP6ytKcrjwezKoIBEGoT3ylwpxi1B9qiPDnpVxTjBKLlzjv/hQS
	 M8m6wUOC+hqSg==
Received: from fedora-25.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 03AF817E03F1;
	Mon, 07 Dec 2026 14:14:30 +0100 (CET)
Date: Mon, 7 Dec 2026 14:14:23 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
Cc: adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
 alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
 dri-devel@lists.freedesktop.org, dwmw2@infradead.org,
 iommu@lists.linux.dev, jgg@ziepe.ca, joro@8bytes.org, kevin.tian@intel.com,
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, liviu.dudau@arm.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 oliver.yang@linux.alibaba.com, robh@kernel.org, robin.murphy@arm.com,
 shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
 suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
 wei.guo.simon@linux.alibaba.com, will@kernel.org, xlpang@linux.alibaba.com
Subject: Re: [PATCH v4 27/33] drm/panfrost: switch to iova_to_phys_length
Message-ID: <20261207141423.44f98a0e@fedora-25.home>
In-Reply-To: <20261207115651.989223-28-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
	<20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
	<20261207115651.989223-28-guanghuifeng@linux.alibaba.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_051435_634582_9F5693F8 
X-CRM114-Status: GOOD (  18.31  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon,  7 Dec 2026 19:56:45 +0800
Guanghui Feng <guanghuifeng@linux.alibaba.com> wrote:

> Migrate panfrost_mmu to use ops->iova_to_phys_length(ops, iova, iova,
> NULL) instead of the deprecated ops->iova_to_phys. Only the translation
> is needed to check whether a heap BO still has a page mapped, so pass
> NULL as mapped_length to skip the length accumulation.
> 
> The failure indication changed from a zero return to PHYS_ADDR_MAX, the
> condition is updated accordingly.
> 
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>

Reviewed-by: Boris Brezillon <boris.brezillon@collabora.com>

One formatting nit below.

> ---
>  drivers/gpu/drm/panfrost/panfrost_mmu.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/panfrost/panfrost_mmu.c b/drivers/gpu/drm/panfrost/panfrost_mmu.c
> index faa62643caf1..ce159ee3ef75 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_mmu.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_mmu.c
> @@ -519,7 +519,9 @@ void panfrost_mmu_unmap(struct panfrost_gem_mapping *mapping)
>  
>  		if (bo->is_heap)
>  			pgcount = 1;
> -		if (!bo->is_heap || ops->iova_to_phys(ops, iova)) {
> +		if (!bo->is_heap ||
> +		    ops->iova_to_phys_length(ops, iova, iova,
> +					     NULL) != PHYS_ADDR_MAX) {

This fits in the 100-char-per-line limit, so let's not wrap it unnecessarily.

		    ops->iova_to_phys_length(ops, iova, iova, NULL) != PHYS_ADDR_MAX) {

>  			unmapped_page = ops->unmap_pages(ops, iova, pgsize, pgcount, NULL);
>  			WARN_ON(unmapped_page != pgsize * pgcount);
>  		}


