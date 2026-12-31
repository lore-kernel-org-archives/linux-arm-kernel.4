Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED2F606A683
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 10:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pu6jQQXn;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=IrWK+44R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:In-Reply-To:From:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X1YNimGpu2BsRUXkRgJJ0DGzLQ0pn/aNi1vgGth3IGs=; b=Pu6jQQXn5TTIM4
	FqJLy3O7X2bnNt1oZ8i5TRvkjhPILDj492spKlwjSIaJDTxrjxjQu+ky/VCxMdObR9bTKMdaWj7BM
	7UdS3YLlbDkyLok3FWHXk0I3y7BXVpmB4pvEkGtEqsb5xNbpO40Y6zNP7wke1fXqLJfRXygrELA8M
	KnbTa5zMwEidEEfVbGWKQItwBREZOmNgajg3sZ8ac3g6GKmNW9NJit5oGKGa6evJotqhKx10pQ7Tr
	7d1lz95A+wT6PsdiPdXZtGH79sY3RCM8uKn/KhCnKzmw2+IbusddwG0O+oXteiGZQU7T8TY+24TuM
	nZXAyVMyGFxyrr4KL3IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDsJ-0000000014B-448J;
	Thu, 31 Dec 2026 10:59:15 +0000
Received: from mailout1.w1.samsung.com ([210.118.77.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDsF-0000000013K-0riC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 10:59:14 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261231105906euoutp013ae4e9d392e116fd7ea5aca26a100222~2UYgxHPkP0496104961euoutp01I
	for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 10:59:06 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261231105906euoutp013ae4e9d392e116fd7ea5aca26a100222~2UYgxHPkP0496104961euoutp01I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798714746;
	bh=X1YNimGpu2BsRUXkRgJJ0DGzLQ0pn/aNi1vgGth3IGs=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=IrWK+44Ra8qfwAG3K4BeP0ESGgPxGyH2Ta8e2ifFffR85n3A6RhT9kVdsSKLdShgN
	 tNVRy3yjvTZePn01nfMsOeF6QOA2YUmg0iMfdro1ClX0VFwYybKUkVEsIRJRN66rnQ
	 HMTZoObxhA3nY+VnwcMwy5r1xPmqc8w8LhhaRUV8=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261231105905eucas1p1e8cbcc4997c5d7c255bc3219e4fac154~2UYfqYxo41592015920eucas1p13;
	Thu, 31 Dec 2026 10:59:05 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261231105904eusmtip2abd46836ba3265412f42a6323c327996~2UYfPGv3a2651126511eusmtip2L;
	Thu, 31 Dec 2026 10:59:04 +0000 (GMT)
Message-ID: <aea06245-db8f-4496-9ae8-67dac49a58cc@samsung.com>
Date: Thu, 31 Dec 2026 11:59:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] media: s5p-mfc: Unregister the video devices before
 clearing ctx->dev
To: Ginger Li <ginger.jzllee@gmail.com>, Andrzej Hajda
	<andrzej.hajda@intel.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261231092659.856308-1-ginger.jzllee@gmail.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261231105905eucas1p1e8cbcc4997c5d7c255bc3219e4fac154
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261231092708eucas1p2d8ca8f3bec256c15686fce29a3fdde6d
X-EPHeader: CA
X-CMS-RootMailID: 20261231092708eucas1p2d8ca8f3bec256c15686fce29a3fdde6d
References: <CGME20261231092708eucas1p2d8ca8f3bec256c15686fce29a3fdde6d@eucas1p2.samsung.com>
	<20261231092659.856308-1-ginger.jzllee@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_025911_507919_C58BDF5D 
X-CRM114-Status: GOOD (  21.13  )
X-Spam-Score: -6.0 (------)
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31.12.2026 10:26, Ginger Li wrote:
> s5p_mfc_remove() clears ctx->dev of every open file while the video
> devices are still registered. Everything that runs until they are
> unregistered finds a NULL pointer:
>
>   CPU0 s5p_mfc_remove()             CPU1 s5p_mfc_poll()
>   mutex_lock(&dev->mfc_mutex)
>   ctx->dev = NULL
>   mutex_unlock(&dev->mfc_mutex)
>                                     dev = ctx->dev
>                                     mutex_lock(&dev->mfc_mutex)
>                                     -> NULL pointer dereference
>   video_unregister_device(..)
>
> The ioctls and the interrupt handler use ctx->dev in the same way.
>
> In s5p_mfc_remove(), unregister the devices before clearing the ctx->dev
> pointers. Also disable the interrupt before the pointers are cleared.
> Let s5p_mfc_poll() directly use video_drvdata() to get the device pointer.
>
> Found by an experimental static analyzer for concurrency bugs. The
> bug was further examined through source-code inspection. The patch is
> assisted by Claude-Opus-5.6.
>
> Fixes: d695c12c57fe ("[media] media: s5p-mfc fix invalid memory access from s5p_mfc_release()")
> Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
> ---
>  drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c | 14 ++++++++------
>  1 file changed, 8 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
> --- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
> +++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
> @@ -1027,7 +1027,7 @@ static __poll_t s5p_mfc_poll(struct file *file,
>  				 struct poll_table_struct *wait)
>  {
>  	struct s5p_mfc_ctx *ctx = file_to_ctx(file);
> -	struct s5p_mfc_dev *dev = ctx->dev;
> +	struct s5p_mfc_dev *dev = video_drvdata(file);

s5p_mfc_poll nukes a few lines later if video_drvdata() returns NULL, so this change doesn't help much...

>  	struct vb2_queue *src_q, *dst_q;
>  	struct vb2_buffer *src_vb = NULL, *dst_vb = NULL;
>  	__poll_t rc = 0;
> @@ -1458,12 +1458,19 @@ static void s5p_mfc_remove(struct platform_device *pdev)
>  
>  	v4l2_info(&dev->v4l2_dev, "Removing %s\n", pdev->name);
>  
> +	timer_shutdown_sync(&dev->watchdog_timer);
> +	cancel_work_sync(&dev->watchdog_work);
> +
> +	video_unregister_device(dev->vfd_enc);
> +	video_unregister_device(dev->vfd_dec);
> +
>  	/*
>  	 * Clear ctx dev pointer to avoid races between s5p_mfc_remove()
>  	 * and s5p_mfc_release() and s5p_mfc_release() accessing ctx->dev
>  	 * after s5p_mfc_remove() is run during unbind.
>  	 */
>  	mutex_lock(&dev->mfc_mutex);
> +	disable_irq(dev->irq);
>  	for (i = 0; i < MFC_NUM_CONTEXTS; i++) {
>  		ctx = dev->ctx[i];
>  		if (!ctx)
> @@ -1473,11 +1480,6 @@ static void s5p_mfc_remove(struct platform_device *pdev)
>  	}
>  	mutex_unlock(&dev->mfc_mutex);
>  
> -	timer_shutdown_sync(&dev->watchdog_timer);
> -	cancel_work_sync(&dev->watchdog_work);
> -
> -	video_unregister_device(dev->vfd_enc);
> -	video_unregister_device(dev->vfd_dec);
>  	v4l2_device_unregister(&dev->v4l2_dev);
>  	s5p_mfc_unconfigure_dma_memory(dev);
>  
> --
> 2.46.0
>
Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland


