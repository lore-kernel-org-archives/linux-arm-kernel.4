Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345A1606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 16:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qmf09lym;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Zw5Kw2IC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VruOI/ajVHHj9FYHzJvL8YDGj/cU5o6Qho2mjLNhKQc=; b=qmf09lym8rHkDUz0kCNtURhJB0
	qZypp7ZCFBlRAeqdVaHFee4DpqaZeNN8ejcb9nJQkueAfclUUumMXYFf3zBQbXIhL9+KFy0R+DmHu
	LK0Ja/2PCBVM8vzYDOnEZujtqDKIiyiI1L78WhRhxVHl5MyhsELYueyxgPyuaOYDr6ebZf3YNEkVy
	xxx7SixRzj8RftR+bcOLm8jE9KJCdatd2GHbK0xtDQXFAUCZPRkE87Sa9XLWvfbhzh/VgXd1WoCm9
	s0NFYwkuhzKU1l5nCJqIJANyLthvt4lfIFcveSqT2mEI/EBDscqq/t6oxmVq/8PpOHSIdlJ9kmRpS
	Cz/z5/6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwpl-000000063ne-0Eq1;
	Wed, 30 Dec 2026 16:47:29 +0000
Received: from [213.167.242.64] (helo=perceval.ideasonboard.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiwph-000000063n5-3wVP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 16:47:27 +0000
Received: from killaraus.ideasonboard.com (81-175-209-152.bb.dnainternet.fi [81.175.209.152])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 0075FC25;
	Wed, 30 Dec 2026 17:44:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798649052;
	bh=B3To83khTLUIE0foSAoATvVAWP49biYksEv6OsXuXJo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Zw5Kw2IC2F2m2Mf0yhlE8AvZ07F8gYamzxKCZkOkmbm9dbHEi/wmEfYhoxcgBJ2eQ
	 bNRHTykriblhvwm7D7gQPVtHhwGewdd1nVnwfcQR54TDsDKTMiZ5aAklhKFXbgQCZl
	 80UkVptO+wTHQZcF4LXUKwrDQ+gAk7GmoNtwHWT0=
Date: Wed, 30 Dec 2026 18:47:10 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Christian Hemp <c.hemp@phytec.de>,
	Guoniu Zhou <guoniu.zhou@nxp.com>, Jacopo Mondi <jacopo@jmondi.org>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Stefan Riedmueller <s.riedmueller@phytec.de>,
	linux-media@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: imx8-isi: Fix chroma DMA addresses for discard
 buffers
Message-ID: <20261230164710.GA274457@killaraus.ideasonboard.com>
References: <20261215-isi_discard_buffer-v1-1-afb861e19c20@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215-isi_discard_buffer-v1-1-afb861e19c20@oss.nxp.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_084726_155342_48885994 
X-CRM114-Status: GOOD (  27.18  )
X-Spam-Score: -1.3 (-)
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Zhou,

On Tue, Dec 15, 2026 at 03:42:12PM +0800, Guoniu Zhou wrote:
> The driver allocates and initializes discard buffers at stream-on
> for use when no vb2 buffer is available.
> 
> For formats such as NV12, where multiple color planes share a single
> memory plane, the discard path initializes only the luma DMA address.
> This leaves the chroma DMA address unset, potentially causing the ISI
> to write chroma data outside the discard buffer and corrupt memory.
> 
> Reuse the existing chroma DMA address calculation for both vb2 and
> discard buffers.
> 
> Fixes: cf21f328fcaf ("media: nxp: Add i.MX8 ISI driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
> ---
>  .../media/platform/nxp/imx8-isi/imx8-isi-video.c   | 48 ++++++++++++++--------
>  1 file changed, 30 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> index af91bd65b2c1..439a16d9eaa7 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-video.c
> @@ -767,9 +767,30 @@ static void mxc_isi_video_free_discard_buffers(struct mxc_isi_video *video)
>  	}
>  }
>  
> +static void
> +mxc_isi_video_fill_contiguous_chroma_dma_addrs(const struct mxc_isi_format_info *info,

That's a very long function name.

> +					       const struct v4l2_pix_format_mplane *pix,
> +					       dma_addr_t dma_addrs[3])
> +{
> +	unsigned int size;
> +	unsigned int i;
> +
> +	if (info->color_planes == info->mem_planes)
> +		return;
> +
> +	/* In a single memory plane, the chroma planes follow luma. */
> +	size = pix->plane_fmt[0].bytesperline * pix->height;
> +	for (i = 1; i < info->color_planes; ++i) {
> +		unsigned int vsub = i > 1 ? info->vsub : 1;
> +
> +		dma_addrs[i] = dma_addrs[i - 1] + size / vsub;
> +	}
> +}
> +
>  static int mxc_isi_video_alloc_discard_buffers(struct mxc_isi_video *video)
>  {
> -	unsigned int i, j;
> +	dma_addr_t dma_addrs[3] = { 0 };
> +	unsigned int i;
>  
>  	/* Allocate memory for each plane. */
>  	for (i = 0; i < video->pix.num_planes; i++) {
> @@ -783,19 +804,22 @@ static int mxc_isi_video_alloc_discard_buffers(struct mxc_isi_video *video)
>  			return -ENOMEM;
>  		}
>  
> +		dma_addrs[i] = buf->dma;
> +
>  		dev_dbg(video->pipe->isi->dev,
>  			"discard buffer plane %u: %zu bytes @%pad (CPU address %p)\n",
>  			i, buf->size, &buf->dma, buf->addr);
>  	}
>  
> -	/* Fill the DMA addresses in the discard buffers. */
> +	mxc_isi_video_fill_contiguous_chroma_dma_addrs(video->fmtinfo,
> +						       &video->pix, dma_addrs);
> +
> +	/* All discard buffers share the same memory. */
>  	for (i = 0; i < ARRAY_SIZE(video->buf_discard); ++i) {
>  		struct mxc_isi_buffer *buf = &video->buf_discard[i];
>  
>  		buf->discard = true;
> -
> -		for (j = 0; j < video->pix.num_planes; ++j)
> -			buf->dma_addrs[j] = video->discard_buffer[j].dma;
> +		memcpy(buf->dma_addrs, dma_addrs, sizeof(dma_addrs));

As the data will be discarded, we could set all dma_addrs to point to
the beginning of the buffer. That would allow decreasing the amount of
memory we allocate for discard buffers. The only thing I'm not sure
about is how the hardware will deal with concurrent DMA transactions
targetting the same addresses. Can that cause a significant slow down or
any other bad side effects ?

>  	}
>  
>  	return 0;
> @@ -946,19 +970,7 @@ void mxc_isi_video_buffer_init(struct vb2_buffer *vb2, dma_addr_t dma_addrs[3],
>  	for (i = 0; i < info->mem_planes; ++i)
>  		dma_addrs[i] = vb2_dma_contig_plane_dma_addr(vb2, i);
>  
> -	/*
> -	 * For single-planar pixel formats with multiple color planes, split
> -	 * the buffer into color planes.
> -	 */
> -	if (info->color_planes != info->mem_planes) {
> -		unsigned int size = pix->plane_fmt[0].bytesperline * pix->height;
> -
> -		for (i = 1; i < info->color_planes; ++i) {
> -			unsigned int vsub = i > 1 ? info->vsub : 1;
> -
> -			dma_addrs[i] = dma_addrs[i - 1] + size / vsub;
> -		}
> -	}
> +	mxc_isi_video_fill_contiguous_chroma_dma_addrs(info, pix, dma_addrs);
>  }
>  
>  int mxc_isi_video_buffer_prepare(struct mxc_isi_dev *isi, struct vb2_buffer *vb2,
> 
> ---
> base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
> change-id: 20261215-isi_discard_buffer-61ba310a3766

-- 
Regards,

Laurent Pinchart

