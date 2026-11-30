Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7EB606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 14:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xoGI+IxU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gawD3MgF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nFVwGUBQejGElz+zJ3M4OJH8EzX8+UpNAvjSxgKKy/0=; b=xoGI+IxUt/03IFzOU3q0SwrKkt
	yAk3Cke8ad1Y/K3Wd/rqGUY2GYQQeyRK0vydafPvbOiHyfUnag782KmTZZDAx0MNdYAeEQjvzjLQk
	bgyT/Zv4Z4QcjXTfVc8a4YHAGp0yzZcIuPPhqBycivEVVdbvH/DFvoyyDpbYJ1uj2kvrqalRNxlQU
	G8Ji+oExu/oDRr4nIgVHET1fU17ba9ZL5VffkvZq8im95gi25Pbqh8TPw7D93lRjEpRql9+HQBo2h
	RP0H+LLl1gL1A1vIdHtWUHKyrOvP9xH7XJPWZeIOzCS44B97iWGx0G6MIOYKcABkDuLE4eoGUzqaG
	7V6gb47w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY27J-00000004q5U-0YQt;
	Mon, 30 Nov 2026 14:12:29 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY27I-00000004q5N-2w85
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 14:12:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66A8340924;
	Mon, 30 Nov 2026 14:12:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45971F00896;
	Mon, 30 Nov 2026 14:12:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047948;
	bh=nFVwGUBQejGElz+zJ3M4OJH8EzX8+UpNAvjSxgKKy/0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gawD3MgFD8aSJP8bjMLs/YqZMCbukxEGF8lvXntYx7S1hGmtjyV/Rw2d+vNWYsy6i
	 h+CDqlfKGdL+VL0bPGt5yp8+dBpBTXZzJEPlLewTKOxR6sO3xnxLVPV/eS1apSwel0
	 NP8VEsXlnr2JsdycW6DxBywVM+/vtbi8OEvZsueXcxUBGxeVivqdr/igtukhW4Oi7B
	 aKdmylwIqEdD7uPfIpsIKXGt9Cih+3Sh/+SeR6dWbRJiNpRfP0gMZIIaNyCN9owVDk
	 U95ZRUHQ2I1Dw0NY7OXrsaamslCa82RAgB6Hlt6fn0ShSxqRGZXXLkgGlOWCcX1akZ
	 aFhiMim6xh9NQ==
Date: Mon, 30 Nov 2026 15:12:23 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Zenghui Yu <yuzenghui@huawei.com>, catalin.marinas@arm.com,
	will@kernel.org
Cc: linux-acpi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	guohanjun@huawei.com, sudeep.holla@kernel.org, rafael@kernel.org,
	lenb@kernel.org, wangzhigang17@huawei.com
Subject: Re: [PATCH] ACPI/IORT: Use the correct ITS node in
 iort_pmsi_get_msi_info()
Message-ID: <aw2ER2JRdG_HlXEv@red-moon>
References: <20261130130445.1033-1-yuzenghui@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130130445.1033-1-yuzenghui@huawei.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:04:45PM +0800, Zenghui Yu wrote:
> The helper reads the ITS identifier from @node->node_data (the device's own
> IORT node) instead of the ITS node. The value contains random bits, so
> platform MSI setup can fail or program a wrong translate frame.
> 
> Use @parent->node_data, as iort_msi_xlate() already does.
> 
> Fixes: a97efa5ba594 ("irqchip/gic-v5: Add ACPI ITS probing")
> Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
> ---
>  drivers/acpi/arm64/iort.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

This must go to stable kernels, thank you for fixing it.

Can you resend it with a stable tag so that Catalin or Will can pick it
up please (or Catalin/Will can add the tag on applying it - please) ?

Thanks,
Lorenzo

> diff --git a/drivers/acpi/arm64/iort.c b/drivers/acpi/arm64/iort.c
> index 1020ac953e42..a0bc420ef48e 100644
> --- a/drivers/acpi/arm64/iort.c
> +++ b/drivers/acpi/arm64/iort.c
> @@ -721,7 +721,7 @@ int iort_pmsi_get_msi_info(struct device *dev, u32 *dev_id, phys_addr_t *pa)
>  	if (pa) {
>  		int ret;
>  
> -		its = (struct acpi_iort_its_group *)node->node_data;
> +		its = (struct acpi_iort_its_group *)parent->node_data;
>  		ret = iort_find_its_base(its->identifiers[0], pa);
>  		if (ret)
>  			return ret;
> -- 
> 2.33.0
> 

