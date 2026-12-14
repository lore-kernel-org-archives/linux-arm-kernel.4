Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC25F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jPCeIZOZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xn5l/9GG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2gwUrbyu7c75hha//7J2wZD3NmeIaZsiMUD9EtszSBg=; b=jPCeIZOZxBprmLFAUQjXKpPq4S
	Y/pJMYhiQnx3GpFhYht5h1jEve6aOwg/vZeYIsHIRGd1elyqWpKq9cMoZC6aLlgXZa3kdFTpwDAnr
	TeT66wzlEKW6EJluNjE37TG0qxYNRwjGNIKxjokojfbmlO4XpqW/CamtYkqPB7NOy8cc4YMfMLRXT
	H+4+oBaXSsyVXzvIUeGyMRSNygtVXTiom+dTieF8tGyQyAbvTAIQJpqRB5pny7IOc6AnlCBm9vLnd
	Lib7FOgIFrxAIn7jzJYh9ZkSGJjlySlD8K7VWsXdd1RS7ErmlUgRXgNRecwrPhSnhENDFuAL1i9WU
	s3Kd6uWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8ZY-000000088Tn-3G28;
	Mon, 14 Dec 2026 16:06:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8ZX-000000088TU-3gag
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:06:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EE11460D7E;
	Mon, 14 Dec 2026 16:06:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E121F00936;
	Mon, 14 Dec 2026 16:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264402;
	bh=2gwUrbyu7c75hha//7J2wZD3NmeIaZsiMUD9EtszSBg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xn5l/9GGYwLNTEka23DK1cOx/J3OkAX9voHGMSx2FdU6la1aK7IYeqow5YH9lKBxs
	 boKP3oZRfHEUsvU5HDlwkZQlirc26lSlwznQBNR41iK269qjD4KOVso1JiYSjGWY4a
	 4LAjfnZykpi7Pa3RYyeHBXclExEVLtuFFyebPmspDsWOW0GTDGdUptU8cEwzGOO/Bh
	 k9Harr8H4kQz77z7XZCS18AzBq6EOv4Kz38QGLKlX709F6t6eF7qpbvvvPJz0Ybv5p
	 X+yefNPjymkHYBjJmOOJwG2o66dDYV2JzBN5V3relSIxZxP3U8tlybyLjPGmDMXxaF
	 GVBC0STMgMr9g==
Date: Mon, 14 Dec 2026 16:06:37 +0000
From: Will Deacon <will@kernel.org>
To: Young-Jun Hong <nirvanah@nirvanahyj.com>
Cc: stable@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] iommu/io-pgtable-arm: use inner shareable for Mali
 LPAE on a non-coherent GPU
Message-ID: <ayAUDT-JMKQjWHBn@willie-the-truck>
References: <20261106054210.2893230-1-nirvanah@nirvanahyj.com>
 <20261106054210.2893230-2-nirvanah@nirvanahyj.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106054210.2893230-2-nirvanah@nirvanahyj.com>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 02:41:48PM +0900, Young-Jun Hong wrote:
> io-pgtable marks every ARM_MALI_LPAE PTE outer shareable (SH = 2). Outer
> shareability is only meaningful when the GPU sits behind a coherent
> interconnect, i.e. when the page-table walk is coherent (cfg.coherent_walk,
> which panfrost sets from the dma-coherent DT property). The vendor kbase
> driver on a non-coherent Exynos 5422 (COHERENCY_NONE) never uses outer
> shareable: its PTEs are non-shareable or inner shareable.
> 
> On Exynos 5422 (Mali-T628 MP6, ARMv7 LPAE, not IO-coherent) the outer
> shareable attribute hangs the whole SoC when a large GPU buffer is first
> used under GPU bandwidth load and memory pressure: 0 of 22 runs survived
> with SH = 2, 3 of 3 with inner shareable. Non-shareable also avoids the
> hang but breaks global atomics between the two core groups, so use inner
> shareable for a non-coherent Mali; coherent configurations are unchanged.
> Sustained GPU copy bandwidth also rises from 6.3 to 7.7 GB/s.
> 
> Tested on Samsung ARTIK 10 (Exynos 5422) with panfrost and Mesa Rusticl:
> hang reproducer clean, OpenCL accuracy suite 96/96, no GPU faults over
> several days of use.
> 
> The analysis, the code and this changelog were produced with Claude
> Code (Anthropic), a coding assistant.
> 
> Fixes: 7618e4790982 ("iommu/io-pgtable-arm: Improve attribute handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
> ---
>  drivers/iommu/io-pgtable-arm.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 476c0e25631a..0e7b2edd9ca1 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -565,6 +565,13 @@ static arm_lpae_iopte arm_lpae_prot_to_pte(struct arm_lpae_io_pgtable *data,
>  	 */
>  	if (prot & IOMMU_CACHE && data->iop.fmt != ARM_MALI_LPAE)
>  		pte |= ARM_LPAE_PTE_SH_IS;
> +	else if (data->iop.fmt == ARM_MALI_LPAE && !data->iop.cfg.coherent_walk)
> +		/*
> +		 * A non-coherent Mali must not mark its accesses outer
> +		 * shareable; inner shareable keeps atomics consistent across
> +		 * its core groups.
> +		 */
> +		pte |= ARM_LPAE_PTE_SH_IS;
>  	else
>  		pte |= ARM_LPAE_PTE_SH_OS;

It would be great to have somebody more familiar with Mali take a look
at this. It doesn't make sense to me from an architectural perspective,
but when did we ever let that get in the way of a GPU driver?

Will

