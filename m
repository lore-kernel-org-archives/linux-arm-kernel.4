Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF69E606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vsac0dTk;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=UEphRBK+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=w9mNu3sU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2O+u2Nne+t93rmdZoSUq4dAmVOX63YJ1oEbmSj2qAEM=; b=Vsac0dTkuA114E70AWLUz2qMek
	z9sn5Oym85fZWNw5X9sn0J1uuuL3xD4bIJq9X2L+ZqEkTAFYnNXM5ru8RDJ+agMqhfvDip7mYvVjz
	ysxKKvhmH7L6BgI+4bhmXlngMCYSHttApYsc/Q9LoWp1bxQJNsSOwZCO/ScAH2R4w1at2ggIlovW5
	hKYJ0IdCDJ5aj+oJmop+eP6h1jVzv6AQWlubgXOz9aX4fFoU4TSV5frbOOcZlpxBuhn0k4bA53kKb
	ssfJzdl3Ju78Vrcx+deNrxwJs2e1CD34H74TzWgjv1kRc47E3qBGnb9DhuyrujxhLutLUrOvmOIW6
	Uh6kNjnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeY1I-00000002b01-3mUm;
	Fri, 18 Dec 2026 13:29:12 +0000
Received: from fout-a8-smtp.messagingengine.com ([103.168.172.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeY1G-00000002ayx-1RYT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 13:29:12 +0000
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 6631CEC0282
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:29:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 08:29:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797600544;
	 x=1797686944; bh=2O+u2Nne+t93rmdZoSUq4dAmVOX63YJ1oEbmSj2qAEM=; b=
	UEphRBK+dbSeVPgZw80ACl197ZqkUkOcZ/NwdXDQ/2mXRpxnKwogFz0vQ7jJYMEh
	G/o9ohjR984RTv53U0P6d2xyjp1jaVkmTJgUYBGfB1gRrskO1+lzDrGCFDvXLYw+
	q2egKQQ3QdyqFCibmMsiRrljeu5fYtxT1fKyad/Mqk8f2XqAWQCgnSXyHf/1sh0m
	LmeukziZVM4pXptLmCeMloSPFXohSql4nvo9rZw8O2sPsxucFxWh6ISh8/G+oiRE
	lGlg6Ui+KcXQ6cM5Y0nvb62xyowCF1EqH/wAeT9zlaSJh9KPPeR9qAsxMPdGYuce
	ZKKflMK/DT9wNCAns1MzQA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797600544; x=
	1797686944; bh=2O+u2Nne+t93rmdZoSUq4dAmVOX63YJ1oEbmSj2qAEM=; b=w
	9mNu3sUU5urbyXhWf2Ul/PFIQJc94pz3pFHytn5Dl4wG6lc/77fv+4RcXfoj+qRu
	WKxovaRcv4iUxh01rvPDuTdF26s0vdJMqURwf0OxQcCEx84mNspkw8bZVEQofAvF
	rQKhJTknmGDqJMOpCskO3EE3WPyaNt7ijUetH+0BefAuPQuqgOtoD4OS4fhK9o19
	BJgnsV4aEYp82havuvRXZIsX8M9uq+cwUAnwyjT0Gj5+ezZthdBTQ5JMfdNcqjm8
	AOX/Ik6wRiY5xeO/meiNf2Tr/dF2LduXKa3bldvgy8tDzlIiu7+7cju+SmybDgHv
	KZYWRjbzyL6e8p/Mc8UFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797600544; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:j3DTL81WrZXmOt7AIw6p0vgxXu6rer+iirdCu07SqaC6cdz
	ovLYQjVJsLId+K5mNJ9PTS4f3HAeHvqPHhr/P7IFFm+bWCfUA+hmVRj4fywqZPH0
	2H6tNUG6gjpd4BBe16TJIVXZ+2DtiBPwb6xE99HngqjBW7+Oq6iRDc/wBZQ8Dywn
	h7IZxWbJoOj6XxZF1ABQRBzIt4CFoTrRFg+ECiAny7KDKvMypEE18Vlcd+ytj2sQ
	N6weXPT+H9Y51DSFs08v9/ZSB5h3cygnWEHXwLd4wKs6pCHPmRfgaKayFhaL30pH
	7bMS2LUOiEf/XqpaQErujpw9ZeRmpk3ADL0reFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kinc9vk9G9o+NX6n+QsGi1WI1uhntffPtgrD4V2LxGM=:bWsZ3Y5fBeY/1HhHZOmPlKATZs5oEBtb6jSZLlLn7tg=;
X-ME-Sender: <xms:HzUlazrR0x3vm_iQHtJHjtu2nZNMlyNbrPyO8X6UEpL8krb3h0z75Q>
    <xme:HzUla-GkTGJuxUqehCrQR_UILBBOaxO7xBhP_WgqDnULYIh2WQXDbLIldfDTSIHxO
    f-QJGR-BQqIBgYchDI8Gb1oOQjCQewY0DE7cG4_zGrsx_VuMqwanwd0>
X-ME-Received: <xmr:HzUla__JEzXXSVOc-FDUl8roruXXVdyLtslXzya_FLx7_Zjbx0UturdNwgFdG9bWgA0T9YIvtZklsMi_IisLonU1M_fRSDA>
X-ME-Proxy-Cause: dmFkZTFXTT5tsP3lF+s3YpWYtgHIoHMU+ZH2rUjZIZzwbFL5lQw4dkndLFKWIvP+XKnRce
    Fd1OXuGFGO3f8BdG5WAcryDRPSneUMuuI1xaC2x8YKVt6xTcr41Q2NlJbyPlcdiqfmQ6h5
    WYobtne42/T1Qn2kySeEvFcdCByYDKghZn0nNwlEM9iB8ve5wO7o7clR5aAPkMGAtwGBb+
    c41zmwl2qon1tpmGMCXILp9MamWSMmx+DkgxgG+vrL2UmLnpgq2lFKykvXKuwyhX5hJlhn
    +gz/4RnnCfuqZs4rWQ+gN9ujRDAI/vU4uoI/QejBf62E7BXta4LgvMzXXpvRZp8x37eka9
    AmOnW7cxQwDyMl5eQ3V+fGTHYc/Xk7PuAZPG6Zgj1z+0pOJl2bBn0RuK7zTgu44HhE9boT
    kkwE5d/kaagcyPVXzVZDt2/oEPL6bD8ct9NKXc6oACD2yuADIApqAJ+yRpUBDrIqYJQzvx
    Y5k1Ryc24tvmB20htsgnOSRD0AJ8J4Ad/YYQUi0K1zGF3uCt6W13J14eSVFVf8ke17LEUT
    l+f4If7gHFUW4ibeBe63oV5LNy4s+zWmnxIdRKydiVyPEUBhMdYF0SbZT1XOhB5lAv+asz
    krQeH83+QlPkb/Yz5UONc3Wq8g0YXJEVvOaXuxxVkcbbIqV9mzl75o/6OyRg
X-ME-Proxy: <xmx:HzUlazTrjRAA7VYuJ06oMwVu5jlTMapGa178d5-_AI3bXooOOtusIQ>
    <xmx:HzUla8rnWJS4OW_LNyMEvX_ZY8Ct_2FzoZHM60qbENUDCUZODv0Iyw>
    <xmx:HzUla4OMBZh34EjBncfS_ak3HEA9zKqspqLNzoWXIo46UUVkIOhi8A>
    <xmx:HzUla6wNsO32Lw3-hoJtFvzjSYi4qtwtrria2vImUv8vhDbkL-ligA>
    <xmx:IDUla_ueIgTdNoKfnyVoMrEjPAdfgT7zP4TWFYtwbZGoXc-BIF9nAo8z>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 08:29:03 -0500 (EST)
Date: Fri, 18 Dec 2026 14:29:00 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Keke Li <keke.li@amlogic.com>,
	Dafna Hirschfeld <dafna@fastmail.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Heiko Stuebner <heiko@sntech.de>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 1/7] media: rppx1: Drop max_size param from
 rppx1_params()
Message-ID: <20261218132900.GJ1104229@ragnatech.se>
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
 <20261218-v4l2-isp-resume-v2-1-f0b5fb6c22ca@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-v4l2-isp-resume-v2-1-f0b5fb6c22ca@ideasonboard.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052910_597360_6E9B6B01 
X-CRM114-Status: GOOD (  26.97  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

Thanks for your work.

On 2026-12-18 09:26:18 +0000, Daniel Scally wrote:
> The maximum size of the buffer is currently passed in from the caller
> but is available in rppx1-config.h. Include the header and drop the
> parameter from the function.
> 
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> ---
> 
> I hope this change is ok; I'm not familiar with future plans for the
> library driver, but it looks like the parameters max size should be
> the same for any user of the library and that not parametising it is
> ok.

I think so too,

Reviewed-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>

> 
> ---
> 
> Changes in v2:
> 
> 	- None
> ---
>  drivers/media/platform/dreamchip/rppx1/rpp_params.c | 7 +++++--
>  drivers/media/platform/renesas/rcar-isp/core-io.c   | 3 +--
>  include/media/rppx1.h                               | 2 +-
>  3 files changed, 7 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/platform/dreamchip/rppx1/rpp_params.c b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> index 44b0c2e673b772771a7941ee594e4593251bf454..e8d27cef8832af247579b39aec15cbf2b67f09a4 100644
> --- a/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> +++ b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> @@ -5,6 +5,8 @@
>   * Copyright (C) 2026 Ragnatech AB
>   */
>  
> +#include <linux/media/dreamchip/rppx1-config.h>
> +
>  #include <media/v4l2-isp.h>
>  #include <media/videobuf2-v4l2.h>
>  
> @@ -37,7 +39,7 @@ rppx1_ext_params_blocks_info[] = {
>  	RPPX1_PARAMS_BLOCK_INFO(GA_MV, ga),
>  };
>  
> -int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
> +int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
>  		 rppx1_reg_write write, void *priv)
>  {
>  	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
> @@ -45,7 +47,8 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
>  	size_t block_offset;
>  	int ret;
>  
> -	ret = v4l2_isp_params_validate_buffer_size(rpp->dev, vb, max_size);
> +	ret = v4l2_isp_params_validate_buffer_size(rpp->dev, vb,
> +				v4l2_isp_buffer_size(RPPX1_PARAMS_MAX_SIZE));
>  	if (ret)
>  		return ret;
>  
> diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
> index b60b91f43d42deed16c8feb3526bbb77a43b5b96..5eea8c721a25a01cc6c01ab49fef001ae2065a6b 100644
> --- a/drivers/media/platform/renesas/rcar-isp/core-io.c
> +++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
> @@ -536,8 +536,7 @@ static int risp_io_params_buffer_prepare(struct vb2_buffer *vb)
>  	desc.count = 0;
>  
>  	/* Fill params body. */
> -	ret = rppx1_params(io->core->rpp, vb, io->format.fmt.meta.buffersize,
> -			   risp_conf_dma_prepare, &desc);
> +	ret = rppx1_params(io->core->rpp, vb, risp_conf_dma_prepare, &desc);
>  	if (ret)
>  		return ret;
>  
> diff --git a/include/media/rppx1.h b/include/media/rppx1.h
> index 2e761046db384a8dd17b1c66bb62c5ac14dec9a9..bb5f91f3174df5e29988a4ec3fb1d29f9db01ca6 100644
> --- a/include/media/rppx1.h
> +++ b/include/media/rppx1.h
> @@ -28,7 +28,7 @@ int rppx1_stop(struct rppx1 *rpp);
>  bool rppx1_interrupt(struct rppx1 *rpp, u32 *isc);
>  
>  typedef int (*rppx1_reg_write)(void *priv, u32 offset, u32 value);
> -int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb, size_t max_size,
> +int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
>  		 rppx1_reg_write write, void *priv);
>  
>  void rppx1_stats_fill_isr(struct rppx1 *rpp, u32 isc, void *buf);
> 
> -- 
> 2.43.0
> 

-- 
Kind Regards,
Niklas Söderlund

