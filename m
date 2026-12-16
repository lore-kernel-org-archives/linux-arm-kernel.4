Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722B2606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PSbTHkGy;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=X07Uioov
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UThh684DHQywWTVICwj8nFiarPIzRXmCB/pvexaG9LQ=; b=PSbTHkGy1r0LDM
	Vz8rFyCKhhUrH0EnyjL0VhpRpgBPHGNgokz1yncfmhfH8//z2cFWiy+t75Mz/BZ0PEWhcoXJv4atM
	wuhhZDrfk8Mrjyfti8DABLYqJ0qTJ3Fd5NouIBvoEi9kUmS5TTtOOEm13bQqGBcZZRbxBFnW0SXQJ
	SB/lATH+l+xy4rUAvr5BEePG20+uQ8uHsK6ts35+M53Ur3B9UvrF3euAG/Dnlllf5RLfEph8EL15a
	Rv+xnDB28IspnYK7Cb1zTLOYNAyg34cFHtEV7YgbumVojhQlvDrAtOVSuB4X2cwretQOL/UsjschM
	bfzQRfs478NThAnzMqPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfwK-0000000CJNa-0fhq;
	Wed, 16 Dec 2026 03:44:28 +0000
Received: from mail-m16023653172.xmail.ntesmail.com ([160.236.53.172])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfwG-0000000CJMR-12dk;
	Wed, 16 Dec 2026 03:44:27 +0000
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71178f279;
	Wed, 16 Dec 2026 11:44:19 +0800 (GMT+08:00)
Message-ID: <8c3175d2-6161-44ee-bf70-15544c8adaa6@rock-chips.com>
Date: Wed, 16 Dec 2026 11:44:17 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 14/15] iommu: rockchip: Use a 32-bit DMA mask for RK3568
 v2 IOMMUs
To: MidG971 <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Simon Xue <xxm@rock-chips.com>,
 tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org, joro@8bytes.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-15-midgy971@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261215104332.1959585-15-midgy971@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa27cf373c103a7kunme649320c8dd830
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTE4ZVhhMQx1LSUxLS01IH1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=X07UioovTzHpQY3FXaU2Wwdeo7NS/cUqXeQc1xmmzkGIZausxnqTji4ch93uYOancu2R8w8KD4VqkPPS8lhrH3y1xI7ExbvoiAyarxU2pHhXu/eCYIyks3n2Omvfbc7iV9yhYB36JHhVTl4oveTgfvvYa8Yfc3oqqAH3y7DFTzE=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=UThh684DHQywWTVICwj8nFiarPIzRXmCB/pvexaG9LQ=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_194425_113586_55F5E695 
X-CRM114-Status: GOOD (  19.63  )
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/15/2026 6:43 PM, MidG971 wrote:
> From: Midgy BALON <midgy971@gmail.com>
> 
> The RK3568 MMU page walkers are 32-bit AXI masters. With the generic
> v2 ops (40-bit DMA mask, no GFP_DMA32) the page table is allocated
> above 4 GiB on boards with more than 4 GiB of RAM and the walker cannot
> fetch the DTE, so the first translation faults (BUS_ERROR). Select
> 32-bit ops on RK3568 machines; RK3576/RK3588 keep the 40-bit v2 ops.
> 
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  drivers/iommu/rockchip-iommu.c | 25 +++++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
> 
> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
> index 1fa3110b1..c967d4b64 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c
> @@ -1214,6 +1214,9 @@ static const struct iommu_ops rk_iommu_ops = {
>  	}
>  };
>  
> +static struct rk_iommu_ops iommu_data_ops_v2;
> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568;
> +
>  static int rk_iommu_probe(struct platform_device *pdev)
>  {
>  	struct device *dev = &pdev->dev;
> @@ -1233,6 +1236,13 @@ static int rk_iommu_probe(struct platform_device *pdev)
>  	iommu->num_mmu = 0;
>  
>  	iommu->rk_ops = of_device_get_match_data(dev);
> +
> +	/* The RK3568's MMU page walkers are 32-bit; keep their page tables
> +	 * below 4 GiB so the walker can fetch the DTE on >4 GiB boards. */
> +	if (iommu->rk_ops == &iommu_data_ops_v2 &&
> +	    of_machine_is_compatible("rockchip,rk3568"))
> +		iommu->rk_ops = &iommu_data_ops_v2_rk3568;
> +
>  	if (!iommu->rk_ops)
>  		return -ENOENT;
>  
> @@ -1370,6 +1380,21 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
>  	.gfp_flags = 0,
>  };
>  
> +/*
> + * RK3568 variant: the MMU page walkers are 32-bit AXI masters, so the
> + * page table itself must live below 4 GiB.  On boards with more than
> + * 4 GiB of RAM the generic v2 ops allocate the DTE above 4 GiB and the
> + * walker cannot fetch it, so the first translation faults (BUS_ERROR at
> + * the faulting IOVA).
> + */
> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
> +	.pt_address = &rk_dte_pt_address_v2,
> +	.mk_dtentries = &rk_mk_dte_v2,
> +	.mk_ptentries = &rk_mk_pte_v2,
> +	.dma_bit_mask = DMA_BIT_MASK(32),
> +	.gfp_flags = GFP_DMA32,
> +};
> +

Simon told me that although the DTE is 32bit, you can still use a 40bit PA.

Perhaps he has a better way to help you handle this:

Cc: Simon Xue <xxm@rock-chips.com>

>  static const struct of_device_id rk_iommu_dt_ids[] = {
>  	{	.compatible = "rockchip,iommu",
>  		.data = &iommu_data_ops_v1,

-- 
Best, 
Chaoyi


