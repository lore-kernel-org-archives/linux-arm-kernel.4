Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B92D606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iCDY6N2Y;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=eDvSvQ7M;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gwsu5/Y4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rMzO1jsVSFyBv8ZLarN4mO92eKH97Ki//eyDoqGHvZU=; b=iCDY6N2YxSKqt2zmKBxB2BCy7v
	06ktX2AWs7wXiVyrAxi1N9BlhpIB730Hof4c2zIyzjIymxHqU/mKWHXCyQQ0X+4IpQ/Sa1QjnFHR1
	cboSKQzrO9Wv8q1/yXbThZhTaWkX8R0rlVZsiaxcKoDpLMuUTnW2osqigAlMxo2SSV7WrgTaInRDc
	2YYq8QdqERZcwWebx+fVpSMnGU2LhX5/GnNdseaSNKykqTLCV7bOAswUMBDwJZ5B4qFNTsyQt4pxI
	b65gIR0i0Zdk49v8aoe7FR0RqNmDi/SmGK9CN6HeTs2ohRtam4UtvCehInPl3BzgCACCMuVG4ERrs
	AHZiwIEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeY43-00000002bWF-14Ln;
	Fri, 18 Dec 2026 13:32:03 +0000
Received: from fhigh-a1-smtp.messagingengine.com ([103.168.172.152])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeY40-00000002bVY-0mMZ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 13:32:01 +0000
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DACC9140010F
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:31:58 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Fri, 18 Dec 2026 08:31:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797600718;
	 x=1797687118; bh=rMzO1jsVSFyBv8ZLarN4mO92eKH97Ki//eyDoqGHvZU=; b=
	eDvSvQ7Mlv/BAg2y4Rw+kixycu47SQ2BTRhJJlrHjfo+laC6Yx+WTf2XCJNvda75
	UZcvGX0SPPUOsOqHW5Nj1bxgmtMUpllaZfl1+o8D6FhAJJXSc+itkUNZXiGW37Pj
	MLLRO2Go8VmpnSJPnp/Gf5PHuII1VwRAkf12b8gLJHByAM51lt7jMWskeeW6HPXu
	7i8N0LCsJaYftPg/i5Y/PWpJuYQO9Vxup8VmQZZKGxWnBg0LeqFMZ0J6GKvjTu1v
	VtIK4UjXUMT95U56y5lhrZs2bWkXgr1PQMxg8qEoo7szgAwNqfpcoDgndt+2Rbqe
	qFu00NmM9BvxNCNwVkTDog==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797600718; x=
	1797687118; bh=rMzO1jsVSFyBv8ZLarN4mO92eKH97Ki//eyDoqGHvZU=; b=g
	wsu5/Y47huYKvjFKO2oESQBOPIlXkEAtTOa+yCjkWj+mP1ZqoCGRVuCFYYuFL3sb
	Z08xwMOqJ7VI1jAfbnXmB1IQLD5IxwsSbz/qcakVtJQyo/gGjOEtMR8YxO54V/54
	NkvmbGQpRbcfh/AQ0JjMVb8WhrrIpLC/oMIYH2f5kHe1w9p2R5SdMeXKmrFn67ZC
	IEcUpRoP+AboAl/8q50T8a0YYApKchRxKuZIH1etiRYTYKg7/p9eFoMnTGNWcOWQ
	MDhXwQg56MHo9U8QcJwf5tp7LWJcYBbW7CqG3N5YdtYNzJ9A9Dk47JlZwV6G7Hn+
	urhMfVrSO8HOHFnc4lTQw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797600718; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:HJ0JY7rAz3RsEdYklFxI5B8qnOecL5WmlKEVIWaDx0GENbl
	NMyIOVm5IpEwHLSqlc8WxviQnHc0qYEtRqlv5gc4DZZH+z7jWNKm3WwYstJztJWF
	DpexBlwhuxslab6IC23nLweWRZcF4+VbIK2m4akm8a0JJmFhGq/9hb4egVMQeDYs
	RAG6buzQupRxha7H7HpLlt+DTNj9MmEJAdySgq3rL5ExqPRslwtUq9Fqdp/i19pe
	32xIlKl0qCGDb2LZsRuNvnDIaNgVHzO5zqRgyU29bVWWpRrkl2ZPPe9qx3f9ydwJ
	KBrV4BSgu0JJSH/+72M6S4kiaZOt0oPM3D4/B6g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:F3oJA6m+8Q6lfn8Bnbb9CO29YkM0uD2/a9GsE0kHcCE=:cifKUC5OSY4XnPREpMKnDKK8r52l8C99dIIX9PaaH9M=;
X-ME-Sender: <xms:zjUlaz98GidSbqVJlOWy184G7d-iOCzsLhPXb5g_T_kfagBI7mWLYQ>
    <xme:zjUlawL0pdF-wr0OqOam7amI6vIM-8cgAcmO-IoaxFkXTkDeLZw2TrNKyAJetPsYg
    qjhFG3-qvE2tsGEIFKpTU8HuWdPmNClCx87QTKEsm4TowvK6TQ5RM8>
X-ME-Received: <xmr:zjUlawwhnmvr4V-q23MreUhtgUklJ9pBg9MRZ8lWznmC6AaxKE0zJMHDvfuIa1nmqoBjVg7toSCNKRBQvcFaf8B4Hv5RQSM>
X-ME-Proxy-Cause: dmFkZTGkO/s8zsAC7ZnSvRWsJp1ks6WzP6clQhbHCT+L3CRZ5fAf2EglD5zoFyy+0bG8Lo
    342j3JjuLroZRhkZew7zliCWeZAW3Pt8SlxqQ4SPIbBHFfF+ihNH9cwjI5NCcGwq4mQqQz
    eboJw3H8Q29AepqPDd1rZdrgxQK1Lj2hTe0n3ce762Wye+JRM2X354VEr7j1JdgyGxC0/s
    7to5StzSKta4Yf2lVqQ5+NhUb+KYss++IekdTi1PhOVXWreO3dDrgIe16l95erO4BH4dYe
    Ocw6RnpfVORrJIGVTC9EddvX9LZ5PxMOmcNWf/w7jcrcq+kczJwyGzhDfYAp5ueAXk2RAt
    d51ZCP7j5+ztbG9iCO4FeTHPX70WWn/5ZtAagz9uVXa4cEkF4ohJnckG3ISBLnWOcC7JVA
    EhyRobz6+6vdkDrEDZx29uOLegEGo/atH6A/RFr+bEDjBXu/9pbHSrjrsxXgN/Q9ZQdQir
    pkR+pXj6yltnXnum3cnt2zufO4PmJTYaFZ0KNCIri3TwS3Mnwlcjt6WmnQJyTDpwuRvF4U
    jVUg/TKjDnc64PVYJxDPXh9ZIIpl4G8JzKQDbSQJjZRjG50gGu92JL3KQaJjB6D6xxHwxi
    7Yw/XYnvVTNYtmVbEpCJJe7/6EKNZlzSvPK9IhoXckFACzPQ0UK0mCyXCByw
X-ME-Proxy: <xmx:zjUla72pphk6lQn90aXK0Wi5-Vi8P-i2YNoE1Jp0DRUhStT1MEIWaw>
    <xmx:zjUlax8eXSOeoBtIqVczrSL6cays6h_-81fbU8RL4Ahxy1uoeslyWQ>
    <xmx:zjUla7QM_RFbuomgvK6CLrEoItbAiZfrLETP0eYDszIDO_qKuohIvg>
    <xmx:zjUla4moaeQtb8zy1XEGN2kAopTFD8Rjzqmao8C9c7bedMKKUoi5LQ>
    <xmx:zjUlawS47BYqVwikN9tGFahHwwdlFxLeL5WACNwdDh07nJsJsmwghrUt>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 08:31:58 -0500 (EST)
Date: Fri, 18 Dec 2026 14:31:56 +0100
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
Subject: Re: [PATCH v2 3/7] media: v4l2-isp: Update users to initialise and
 validate new struct
Message-ID: <20261218133156.GK1104229@ragnatech.se>
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
 <20261218-v4l2-isp-resume-v2-3-f0b5fb6c22ca@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-v4l2-isp-resume-v2-3-f0b5fb6c22ca@ideasonboard.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_053200_384941_8EDE5BB7 
X-CRM114-Status: GOOD (  28.26  )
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

On 2026-12-18 09:26:20 +0000, Daniel Scally wrote:
> Update users of the v4l2-isp framework to initialise and validate the
> new struct v4l2_isp. This has no practical effect for now, but will
> reduce the churn in follow-on patches.
> 
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> ---
> Changes in v2:
> 
>         - None
> ---
>  drivers/media/platform/amlogic/c3/isp/c3-isp-common.h  |  2 ++
>  drivers/media/platform/amlogic/c3/isp/c3-isp-params.c  | 10 ++++++++++
>  drivers/media/platform/arm/mali-c55/mali-c55-common.h  |  1 +
>  drivers/media/platform/arm/mali-c55/mali-c55-params.c  |  9 +++++++++
>  drivers/media/platform/dreamchip/rppx1/rpp_params.c    | 10 ++++++++++
>  drivers/media/platform/dreamchip/rppx1/rppx1.c         |  8 ++++++++
>  drivers/media/platform/dreamchip/rppx1/rppx1.h         |  5 +++++
>  drivers/media/platform/rockchip/rkisp1/rkisp1-common.h |  3 +++
>  drivers/media/platform/rockchip/rkisp1/rkisp1-params.c |  9 +++++++++
>  9 files changed, 57 insertions(+)
> 
> diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-common.h b/drivers/media/platform/amlogic/c3/isp/c3-isp-common.h
> index cb470802e61e85426c5a41150372753a405a2d32..222c2e91ce429904a50a702a9d38f286dfd7c5a6 100644
> --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-common.h
> +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-common.h
> @@ -11,6 +11,7 @@
>  #include <media/media-device.h>
>  #include <media/videobuf2-core.h>
>  #include <media/v4l2-device.h>
> +#include <media/v4l2-isp.h>
>  #include <media/v4l2-subdev.h>
>  #include <media/videobuf2-v4l2.h>
>  
> @@ -222,6 +223,7 @@ struct c3_isp_params {
>  	struct video_device vdev;
>  	struct v4l2_format vfmt;
>  	struct media_pad pad;
> +	struct v4l2_isp v4l2_isp;
>  
>  	struct mutex lock; /* Protects vb2_q, vdev */
>  	struct c3_isp_device *isp;
> diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> index ae0777a20bdaff822657c310e20b2011fc1e8ff2..25f6a7d9bad9d61d641690f43faceaae0f938da5 100644
> --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> @@ -883,6 +883,16 @@ int c3_isp_params_register(struct c3_isp_device *isp)
>  	params->vfmt.fmt.meta.dataformat = V4L2_META_FMT_C3ISP_PARAMS;
>  	params->vfmt.fmt.meta.buffersize = sizeof(struct c3_isp_params_cfg);
>  	params->isp = isp;
> +
> +	params->v4l2_isp.dev = isp->dev;
> +	params->v4l2_isp.params.max_size = sizeof(struct c3_isp_params_cfg);
> +	params->v4l2_isp.params.num_block_types = ARRAY_SIZE(c3_isp_params_block_types_info);
> +	params->v4l2_isp.params.types_info = c3_isp_params_block_types_info;
> +
> +	ret = v4l2_isp_validate(&params->v4l2_isp);
> +	if (ret)
> +		return ret;
> +
>  	INIT_LIST_HEAD(&params->pending);
>  	spin_lock_init(&params->buff_lock);
>  	mutex_init(&params->lock);
> diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-common.h b/drivers/media/platform/arm/mali-c55/mali-c55-common.h
> index 50f2b7a85f62cc911b45c2c7c1a6b43f0118f070..2321bca75772880039d826217e72df704d0a44f1 100644
> --- a/drivers/media/platform/arm/mali-c55/mali-c55-common.h
> +++ b/drivers/media/platform/arm/mali-c55/mali-c55-common.h
> @@ -200,6 +200,7 @@ struct mali_c55_stats {
>  
>  struct mali_c55_params {
>  	struct mali_c55 *mali_c55;
> +	struct v4l2_isp v4l2_isp;
>  	struct video_device vdev;
>  	struct vb2_queue queue;
>  	struct media_pad pad;
> diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-params.c b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
> index 4c358cd9460a5d0f3bd619a5bdff38b02ceee1bf..6fb3d8f537bc53fbe2d734aa10af0c9246066d3b 100644
> --- a/drivers/media/platform/arm/mali-c55/mali-c55-params.c
> +++ b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
> @@ -1014,6 +1014,15 @@ int mali_c55_register_params(struct mali_c55 *mali_c55)
>  	struct vb2_queue *vb2q = &params->queue;
>  	int ret;
>  
> +	params->v4l2_isp.dev = mali_c55->dev;
> +	params->v4l2_isp.params.max_size = v4l2_isp_buffer_size(MALI_C55_PARAMS_MAX_SIZE);
> +	params->v4l2_isp.params.num_block_types = ARRAY_SIZE(mali_c55_params_block_types_info);
> +	params->v4l2_isp.params.types_info = mali_c55_params_block_types_info;
> +
> +	ret = v4l2_isp_validate(&params->v4l2_isp);
> +	if (ret)
> +		return ret;
> +
>  	mutex_init(&params->lock);
>  	INIT_LIST_HEAD(&params->buffers.queue);
>  	spin_lock_init(&params->buffers.lock);
> diff --git a/drivers/media/platform/dreamchip/rppx1/rpp_params.c b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> index e8d27cef8832af247579b39aec15cbf2b67f09a4..9576705b286716736e1ce5e54bffd55c3122a0c9 100644
> --- a/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> +++ b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> @@ -39,6 +39,16 @@ rppx1_ext_params_blocks_info[] = {
>  	RPPX1_PARAMS_BLOCK_INFO(GA_MV, ga),
>  };
>  
> +int rppx1_params_init(struct rppx1 *rpp)
> +{
> +	rpp->isp.dev = rpp->dev;
> +	rpp->isp.params.max_size = v4l2_isp_buffer_size(RPPX1_PARAMS_MAX_SIZE);
> +	rpp->isp.params.num_block_types = ARRAY_SIZE(rppx1_ext_params_blocks_info);
> +	rpp->isp.params.types_info = rppx1_ext_params_blocks_info;
> +
> +	return v4l2_isp_validate(&rpp->isp);
> +}
> +
>  int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
>  		 rppx1_reg_write write, void *priv)
>  {
> diff --git a/drivers/media/platform/dreamchip/rppx1/rppx1.c b/drivers/media/platform/dreamchip/rppx1/rppx1.c
> index a3c923a57d922f85d8a04adb5b68322849683fc8..ddb2c74edde7498e0cf997dd446291281781e8c5 100644
> --- a/drivers/media/platform/dreamchip/rppx1/rppx1.c
> +++ b/drivers/media/platform/dreamchip/rppx1/rppx1.c
> @@ -61,6 +61,7 @@ EXPORT_SYMBOL_GPL(rppx1_destroy);
>  struct rppx1 *rppx1_create(void __iomem *base, struct device *dev)
>  {
>  	struct rppx1 *rpp;
> +	int ret;

I don't think you need declare ret here..

>  	u32 reg;
>  
>  	/* Allocate library structure */
> @@ -71,6 +72,13 @@ struct rppx1 *rppx1_create(void __iomem *base, struct device *dev)
>  	rpp->base = base;
>  	rpp->dev = dev;
>  
> +	ret = rppx1_params_init(rpp);

... set it here ..

> +	if (ret) {

.. and the only consumer is this check. Why no just do,

    if (rppx1_params_init(rpp)) ?

> +		dev_err(dev, "failed to initialise V4L2 ISP\n");
> +		rppx1_destroy(rpp);
> +		return NULL;
> +	}
> +
>  	/* Check communication with RPP and verify it truly is a X1. */
>  	reg = rppx1_read(rpp, RPPX1_RPP_HDRREGS_VERSION_REG);
>  	if (reg != 3) {
> diff --git a/drivers/media/platform/dreamchip/rppx1/rppx1.h b/drivers/media/platform/dreamchip/rppx1/rppx1.h
> index 825499f8f709ce0d94ce9161bcd7d8cf02ce7095..24b78afdd6be07643b00581c31829c065d0b9fbe 100644
> --- a/drivers/media/platform/dreamchip/rppx1/rppx1.h
> +++ b/drivers/media/platform/dreamchip/rppx1/rppx1.h
> @@ -11,6 +11,8 @@
>  #include <linux/device.h>
>  #include <linux/types.h>
>  
> +#include <media/v4l2-isp.h>
> +
>  #include "rpp_module.h"
>  
>  /* RPP_HDR Base Addresses */
> @@ -189,9 +191,12 @@ struct rppx1 {
>  
>  	struct rpp_module rmap;
>  	struct rpp_module rmapmeas;
> +
> +	struct v4l2_isp isp;

nit: I would add this before ll the blocks, just after dev and base.

>  };
>  
>  void rppx1_write(struct rppx1 *rpp, u32 offset, u32 value);
>  u32 rppx1_read(struct rppx1 *rpp, u32 offset);
> +int rppx1_params_init(struct rppx1 *rpp);
>  
>  #endif /* __MEDIA_RPPX1_H__ */
> diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
> index 94f03310e92f110062313bf2a34afb0692d9122c..2e75372727a86dbffcfaa0666e02e201ef260395 100644
> --- a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
> +++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
> @@ -19,6 +19,7 @@
>  #include <media/media-entity.h>
>  #include <media/v4l2-ctrls.h>
>  #include <media/v4l2-device.h>
> +#include <media/v4l2-isp.h>
>  #include <media/videobuf2-v4l2.h>
>  
>  #include "rkisp1-regs.h"
> @@ -410,6 +411,7 @@ struct rkisp1_params_ops {
>   * @buf.curr:		pointer to the current rkisp1_params_buffer
>   * @config_lock:	locks the buffer list 'params'
>   * @params:		queue of rkisp1_buffer
> + * @v4l2_isp:		pointer to the v4l2-isp central struct
>   * @metafmt		the currently enabled metadata format
>   * @quantization:	the quantization configured on the isp's src pad
>   * @ycbcr_encoding	the YCbCr encoding
> @@ -428,6 +430,7 @@ struct rkisp1_params {
>  	} buf;
>  
>  	struct v4l2_ctrl_handler ctrls;
> +	struct v4l2_isp v4l2_isp;
>  
>  	const struct v4l2_meta_format *metafmt;
>  
> diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
> index f440e15afc74c029510e0777a9ec2f6ea4d5be88..756332d8bd154c3175ad5d563f6e5cf615f42499 100644
> --- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
> +++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
> @@ -2887,6 +2887,15 @@ int rkisp1_params_register(struct rkisp1_device *rkisp1)
>  	int ret;
>  
>  	params->rkisp1 = rkisp1;
> +	params->v4l2_isp.dev = rkisp1->dev;
> +	params->v4l2_isp.params.max_size = sizeof(struct rkisp1_ext_params_cfg);
> +	params->v4l2_isp.params.num_block_types = ARRAY_SIZE(rkisp1_ext_params_block_types_info);
> +	params->v4l2_isp.params.types_info = rkisp1_ext_params_block_types_info;
> +
> +	ret = v4l2_isp_validate(&params->v4l2_isp);
> +	if (ret)
> +		return ret;
> +
>  	mutex_init(&node->vlock);
>  	INIT_LIST_HEAD(&params->buf.queue);
>  	spin_lock_init(&params->buf.lock);
> 
> -- 
> 2.43.0
> 

-- 
Kind Regards,
Niklas Söderlund

