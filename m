Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CDA606A680
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qxGnVa+/;
	dkim=pass (2048-bit key) header.d=kwiboo.se header.i=@kwiboo.se header.a=rsa-sha256 header.s=fe-e1b5cab7be header.b=cRvpflEJ;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=LI0pH0cr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZSFI3RsS3aePQEGWM6QZdCptE8Zx/90iR/sQQO+o8Tc=; b=qxGnVa+/WTL/49
	MJRWIvCWsIS4qQPFd9kEhlPQEYYOTUecgJ88YxwwLlNF1Dz0Kr0OdY0RXy/LHKnjCN563nFQISYaK
	F7NfsdXaAj9jigDOH2V4GGzXdL6UumP/mQffclfspLJHWsvUf3JeKD8TjyuTwI12RqsProTmwx1mn
	w+cNbUOpGnwslgqC4vy2m5Ezk+nmLqroyg7JQnem/xVJSbffEoZlsuYuw7Z1dREdX8SRE1ejGMJAX
	Abff+R8KJYeIW57zbXG1XEeKUiuIxZivyFvDq1wneFGL9SWheKKBToSEZAlNkyM2qu4U18L1LZNIL
	3UEB4PaMsEylg+IBYnGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUFT-00000001o7S-1RaA;
	Fri, 18 Dec 2026 09:27:35 +0000
Received: from smtp.forwardemail.net ([121.127.44.66])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUEt-00000001nOQ-2MLb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:27:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kwiboo.se;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-e1b5cab7be;
 t=1797586014; bh=ZSFI3RsS3aePQEGWM6QZdCptE8Zx/90iR/sQQO+o8Tc=;
 b=cRvpflEJ1fkb6RPYDjrEwRqwwojVjZmrd1XuoX7LF56dHlyIRlVrZq3AS64otODB+TRH4JSN8
 Blj4etQ0uhouTjMvHvkc3P9E1b10MktgClAEyjJHtrjNPfEWO1bGk8OmXzUB0t66Vrvx5pcg6e9
 zcn80nUzlvI5yFX3WFQa5b1w+pHWsm/efj5uDx/yuLeYxARCMa5JWHgeCpkfHFeWrySH21pV4tm
 f+0W18Ct5RDaKEVyjUvL6gAuzxBeB0VEPtZDh4GoG1PSSFoZvKEj9N9s8/WKDK8KhLRPtMhUBC8
 tz0JCWNrQRVI/fwU2DcmjW9HCtD4oWiLuwusK9O8qyJw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: Content-Type: In-Reply-To: From:
 Content-Language: References: Cc: To: Subject: MIME-Version: Date:
 Message-ID: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1797586014; bh=ZSFI3RsS3aePQEGWM6QZdCptE8Zx/90iR/sQQO+o8Tc=;
 b=LI0pH0crwDOkIZqabnW7X+YsRiRZnxHxFpCg97Ei4ejVPIr8/xPxC+JVgsGukOXxciVnWNZRW
 np4MY7Lmtq1mqY+9VWPS0pY5PdAD8j28LSzD5tRkVpRD9bkYXYf5Nc8wxhDoECtm52RhdUrxKtN
 FrU46nyODqnzxMuTANk9VTc=
CFBL-Feedback-ID: 6b24fc59683c95212928beb6:ded536d64ad2593630f0bb370a1e3045
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b24fc59683c95212928beb6
X-Forward-Email-Sender: rfc822; jonas@kwiboo.se, smtp.forwardemail.net,
 121.127.44.66
X-Forward-Email-Version: 2.19.56
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <8e786f4f-b64f-4d0a-b365-5411c681bfe4@kwiboo.se>
Date: Fri, 18 Dec 2026 10:26:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 13/13] iommu: rockchip: Keep RK3568 v2 IOMMU page
 tables below 4 GiB
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Heiko Stuebner <heiko@sntech.de>, Oded Gabbay <ogabbay@kernel.org>,
 Joerg Roedel <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Simon Xue <xxm@rock-chips.com>, Jiaxing Hu <gahing@gahingwoo.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
 <20261217001735.3242899-14-midgy971@gmail.com>
Content-Language: en-US
From: Jonas Karlman <jonas@kwiboo.se>
In-Reply-To: <20261217001735.3242899-14-midgy971@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_012700_162313_1E016571 
X-CRM114-Status: GOOD (  25.79  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Midgy,

On 12/17/2026 1:17 AM, Midgy BALON wrote:
> On RK3568 the v2 IOMMU page walkers fetch the DTE/PT through a 32-bit
> bus, so the page tables themselves must live below 4 GiB; with the
> generic v2 ops (no GFP_DMA32) they are allocated above 4 GiB on boards
> with more than 4 GiB of RAM and the first translation faults (BUS_ERROR).
> The PTEs can still carry a 40-bit PA (per Simon Xue), so only the table
> allocation and the DMA mask need constraining.

Is this correct?, I recall [1] that rk356x incorporate two IOMMU
revisions. One that does not have this limitation (i.e. VOP) and a
different revision that have this limitation (i.e. NPU).

If I recall correctly there was no issues to use DTE/PT in >4 GiB for
VOP, are you seeing this issue with the VOP IOMMU or only NPU IOMMU?

The rockchip,rk3568-iommu compatible is for the revision that support
40-bit DTE/PT. What you likely want is to add a new compatible to
describe the iommu revision that has the limitation you describe here.

[1] http://lore.kernel.org/linux-rockchip/5663593b-2c53-4632-ad2c-db9efa8e9ab2@rock-chips.com/

Regards,
Jonas

> 
> Select the ops through the match table instead of overriding them in
> probe: the RK3576 and RK3588 DT nodes list "rockchip,rk3568-iommu" as a
> fallback compatible, so an of_device_is_compatible() check in probe
> would downgrade those SoCs to the RK3568 ops as well.  List
> "rockchip,rk3576-iommu" and "rockchip,rk3588-iommu" explicitly (plain
> v2 ops) alongside "rockchip,rk3568-iommu" (RK3568 variant: GFP_DMA32 and
> a 32-bit DMA mask): of_match_device() picks the highest-specificity
> compatible, so each SoC gets the right ops.  Matching on the IOMMU
> node's own compatible also covers RK3566 boards, which share the
> rk356x device tree nodes.
> 
> Fixes: 2a7e6400f72b ("iommu: rockchip: Allocate tables from all available memory for IOMMU v2")
> Signed-off-by: Midgy BALON <midgy971@gmail.com>
> ---
>  drivers/iommu/rockchip-iommu.c | 28 +++++++++++++++++++++++++++-
>  1 file changed, 27 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
> index 1fa3110b1..53f74fbec 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c
> @@ -1370,13 +1370,39 @@ static struct rk_iommu_ops iommu_data_ops_v2 = {
>  	.gfp_flags = 0,
>  };
>  
> +/*
> + * RK3568 variant: the page walkers fetch the DTE/PT through a 32-bit
> + * bus, so the page tables must live below 4 GiB (GFP_DMA32) and the DMA
> + * mask is kept at 32 bits for the same reason.  The PTEs themselves can
> + * still carry a 40-bit PA (see rk_mk_pte_v2).
> + */
> +static struct rk_iommu_ops iommu_data_ops_v2_rk3568 = {
> +	.pt_address = &rk_dte_pt_address_v2,
> +	.mk_dtentries = &rk_mk_dte_v2,
> +	.mk_ptentries = &rk_mk_pte_v2,
> +	.dma_bit_mask = DMA_BIT_MASK(32),
> +	.gfp_flags = GFP_DMA32,
> +};
> +
>  static const struct of_device_id rk_iommu_dt_ids[] = {
>  	{	.compatible = "rockchip,iommu",
>  		.data = &iommu_data_ops_v1,
>  	},
> -	{	.compatible = "rockchip,rk3568-iommu",
> +	/*
> +	 * The RK3576/RK3588 nodes list "rockchip,rk3568-iommu" as a fallback
> +	 * compatible.  of_match_device() picks the highest-specificity
> +	 * match, so listing the SoC-specific compatibles explicitly keeps
> +	 * them on the plain v2 ops.
> +	 */
> +	{	.compatible = "rockchip,rk3576-iommu",
>  		.data = &iommu_data_ops_v2,
>  	},
> +	{	.compatible = "rockchip,rk3588-iommu",
> +		.data = &iommu_data_ops_v2,
> +	},
> +	{	.compatible = "rockchip,rk3568-iommu",
> +		.data = &iommu_data_ops_v2_rk3568,
> +	},
>  	{ /* sentinel */ }
>  };
>  


