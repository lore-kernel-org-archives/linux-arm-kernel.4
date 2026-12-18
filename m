Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E3A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WTsyqTGO;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=2vbwkdTE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eFCkebg7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4utPgSUtSRjYiwIfQ7Zg/CYBD8IcKKSJCUVXn46Rd8k=; b=WTsyqTGOLKsSaW41wie5JWYiFR
	sYxBTm8Y5V32CHRitY0TplgVlulEOYm75utgPUdcuBOVtxkx89TmWnE7naz0tuIoN04Y45nYILxvx
	niNVj9AVNHwMc17VxPXF0DE4tQhFubnYgvk8XtkfR2XXMSVzGGC8hFokXh0PfvVnjfxmqR6qq7Rvp
	ihKw4BkX/MPGHuC6HIDVUG12O9ea657uLa2JdGfHz7X2iYbOQt2lZ3duW29AmEk1OQgUHmgffodfH
	rQms86yHYLePxYLViTEfRymHacnPiLbhP9jiUzIj3C4JB0or2xBC1BoH6+CohbrrAPQIo2nOrQpwq
	lUxJONPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeY50-00000002bhh-2j9M;
	Fri, 18 Dec 2026 13:33:02 +0000
Received: from fout-a8-smtp.messagingengine.com ([103.168.172.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeY4w-00000002bgP-2g5w
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 13:33:01 +0000
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id AB678EC0189
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:32:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 18 Dec 2026 08:32:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797600777;
	 x=1797687177; bh=4utPgSUtSRjYiwIfQ7Zg/CYBD8IcKKSJCUVXn46Rd8k=; b=
	2vbwkdTEnpCY8Y4GLp2g6nsvxeyan3kec3IK1JC/TdZIvzCEzrNEBlrNlq7Y0vjJ
	fkr7psK2bVocoJIl6sXm3q/HpsGmfXeTy3rBdkwpdC8piemsIyNA8/FAqQfucDCn
	bOYb2PGulfe/lxr+rfhHwhk0CMaMwsGPPlo4ysdCZAAE/Jh9HvS6F75FDwJfo4h5
	fUBgObiXHuhvIoMmu4QYa7sYB5WKHlFt1eIBVLAmlmeSLJpZO6Qyj5pzpYHsmrTC
	nc7juCC+aRM9uamZ9PDz+cDttkbzazCmz9K4e8HY/drH8OZe3Rk0HuZ7WflXgH57
	TNho18ABKbhJ3kzNnyawow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797600777; x=
	1797687177; bh=4utPgSUtSRjYiwIfQ7Zg/CYBD8IcKKSJCUVXn46Rd8k=; b=e
	FCkebg7Xh5Ija5ItoXtP1bBrdsf8hdGCE3NfWqyp6IcR30XJ7Fe6w0+nqWaXPkSL
	dEEd81bMba0FhopTNxuxsaUOAqW0zjWPMh86Clw2RD/cLKMsJMqQya9uMfcN/4rN
	rWzoRcaU3Dq/Y1hu6XrQvO0nYau6lLRSqam3H0gFxv6KCfnk/v99RWgm9gL/DxoD
	QzYfp9F0/9gK3ZbSqjp6jivCgaBZP1gdKsRwq8qE/wxkC9Be/sOs5cRcOzL5aXvX
	DTRbGmzJso5bFnrVaOy08ubqh7mAzAer1fmmxTJFnkJANW6znThCzWWGkwVQZIEy
	Q+qM7YO+o6h/S4B3AyNiQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797600777; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:VsQlmk16v14l8VGzZb7y15UMWmzv17Z6UTyz21XAYv+u6qk
	ztFrogfCe41C69VpbTUBiITYwpsPG+40LudQSaAvPJghxDUULFvtSWYgnrkExp6e
	QHsvXqwW2QVp9+c6gvdl02xxyh9mpo7iHQ4NmqC4dBRvuYCrkq9hPjeT3mC5eD1S
	1C3U3fZpV23AVBwIa7boA3b5t63Q/SuT2iMERfImkSXYk2d1f7Kn5hwjkZVq3nA9
	0sRKwobsGhcI0a+9RE/hA4kCOk4l5ZrA8m9bi+aouU267jQSvGfCmDoW1dYuwQOL
	dlrlFoWmjtnE1QD8y0zl4pk6KdmyOSb6coF6OGA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:07Q8ppD7h0kAk/H6cfDBSXkG8GO4/kxm8qNt4U54Ixc=:fSdjK+BYyh0IhPMo6nvs0QFRgxrDpGATDIRowM5JmX8=;
X-ME-Sender: <xms:CTYla1J_p0KZ2OZFXHxr8dK7NZtZbnEQBOX2UkY0LuLvMepSGSzA9g>
    <xme:CTYlaxlV94zh6_tTkbu9t_uJTQBLYsOWQQKoVVZOK6IOAIEv7cj1cM289Z1n6C1_1
    KtxSvFN7D1g1cqy-Y53BFkHDWE2TUjMzvjd38ELemFgthDdwuDfuJH8>
X-ME-Received: <xmr:CTYla9chs718Pe2OzeYaN2O90Z8U3NIja079wJjEsP9s3CLvwPiWtmuZR6zuDmImxc31aVJwn4JGZrhXcjQetLtVUHDNoqs>
X-ME-Proxy-Cause: dmFkZTGkO/s8zsAC7ZnSvRWsJp1ks6WzP6clQhbHCT+L3CRZ5fAf2EglD5zoFyy+0bG8Lo
    342j3JjuLroZRhkZew7zliCWeZAW3Pt8SlxqQ4SPIbBHFfF+ihNH9cwjI5NCcGwq4mQqQz
    eboJw3H8Q29AepqPDd1rZdrgxQK1Lj2hTe0n3ce762Wye+JRM2X354VEr7j1JdgyGxC0/s
    7to5StzSKta4Yf2lVqQ5+NhUb+KYss++IekdTi1PhOVXWreO3dDrgIe16l95erO4BH4dYe
    Ocw6RnpfVORrJIGVTC9EddvX9LZ5PxMOmcNWf/w7jcrcq+kczJwyGzhDfYAp5ueAXk2Rkq
    7yZqkShJmARfrY7mowERDwefQnlsIPT7D6/AWdt0e/3b0stqVEORKRQ28FTujsV2U7OirE
    yGhWBcQ3afjNYiYJzlDKNLujIHj/1QM+isae02CTBw8ZiUyS4SNz0gtQAnE7i0VXF4tAIv
    EbLEpPf+iHPk2U7wRrZLi23uoqkQDjOMejUl/0Ro5tLu+qonvkYpqzQ1BGdhNHv7rGNMLe
    u/y/PA9g/TNmmiBjH0Xw9dc1azOS15vmVAtmqxqmYObhAoN2wO3Z1GjbF/+tZ6XnGCjocA
    Ac447E5rs8ufmOfbumfPJM5+mVcRCs1LYbDpTE7Ia8RErsHoqWR2rSJLKjlQ
X-ME-Proxy: <xmx:CTYlayxicrAdaiUA548AjnzfsaQomvZdeqoYLcUNN9WQQKXxVXeIyg>
    <xmx:CTYla2JfIqjrXuYlp4axIkDpnLcriAno3gHCbZBN864ehfZbYxWSuA>
    <xmx:CTYlazsIYBYX-BbLFVVvKxB0WBfrH4igk4moShKQ0czu-GIfPjqscQ>
    <xmx:CTYlawQL_qKe6T9Q9RTnA39Uqa0sqOcZtfFjX9yUO7bs3He45Uzi3w>
    <xmx:CTYla_NhzTOKa1VVvGCrLP-27TCPRWGaq67bxh3Pbq9l0dxGd3sg1r7B>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 08:32:56 -0500 (EST)
Date: Fri, 18 Dec 2026 14:32:55 +0100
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
Subject: Re: [PATCH v2 4/7] media: v4l2-isp: Use centrally-held data in
 framework
Message-ID: <20261218133255.GL1104229@ragnatech.se>
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
 <20261218-v4l2-isp-resume-v2-4-f0b5fb6c22ca@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-v4l2-isp-resume-v2-4-f0b5fb6c22ca@ideasonboard.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_053258_829940_514544A3 
X-CRM114-Status: GOOD (  25.76  )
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

Thanks for you work.

On 2026-12-18 09:26:21 +0000, Daniel Scally wrote:
> Update the framework's APIs to use the centrally held data rather
> than require users to pass data in to each function call.
> 
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> ---
> Changes in v2:
> 
>         - None
> ---
>  drivers/media/platform/amlogic/c3/isp/c3-isp-params.c |  9 +++------
>  drivers/media/platform/arm/mali-c55/mali-c55-params.c |  8 ++------
>  drivers/media/platform/dreamchip/rppx1/rpp_params.c   |  7 ++-----

For rppx1,

Reviewed-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>

>  .../media/platform/rockchip/rkisp1/rkisp1-params.c    |  9 +++------
>  drivers/media/v4l2-core/v4l2-isp.c                    | 19 +++++++++----------
>  include/media/v4l2-isp.h                              | 18 ++++++------------
>  6 files changed, 25 insertions(+), 45 deletions(-)
> 
> diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> index 25f6a7d9bad9d61d641690f43faceaae0f938da5..f0b330520f97ad3bb701de3aed35670158508829 100644
> --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> @@ -809,8 +809,7 @@ static int c3_isp_params_vb2_buf_prepare(struct vb2_buffer *vb)
>  	struct c3_isp_params_cfg *cfg = buf->cfg;
>  	int ret;
>  
> -	ret = v4l2_isp_params_validate_buffer_size(params->isp->dev, vb,
> -						   params->vfmt.fmt.meta.buffersize);
> +	ret = v4l2_isp_params_validate_buffer_size(&params->v4l2_isp, vb);
>  	if (ret)
>  		return ret;
>  
> @@ -820,10 +819,8 @@ static int c3_isp_params_vb2_buf_prepare(struct vb2_buffer *vb)
>  	 */
>  	memcpy(cfg, usr_cfg, payload_size);
>  
> -	return v4l2_isp_params_validate_buffer(params->isp->dev, vb,
> -					(struct v4l2_isp_params_buffer *)cfg,
> -					c3_isp_params_block_types_info,
> -					ARRAY_SIZE(c3_isp_params_block_types_info));
> +	return v4l2_isp_params_validate_buffer(&params->v4l2_isp, vb,
> +					(struct v4l2_isp_params_buffer *)cfg);
>  }
>  
>  static int c3_isp_params_vb2_buf_init(struct vb2_buffer *vb)
> diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-params.c b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
> index 6fb3d8f537bc53fbe2d734aa10af0c9246066d3b..07e02ca4daec025fd014d798da2684c729ffc18a 100644
> --- a/drivers/media/platform/arm/mali-c55/mali-c55-params.c
> +++ b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
> @@ -707,14 +707,12 @@ static int mali_c55_params_buf_prepare(struct vb2_buffer *vb)
>  	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
>  	struct mali_c55_params_buf *buf = to_mali_c55_params_buf(vbuf);
>  	struct v4l2_isp_params_buffer *config = vb2_plane_vaddr(vb, 0);
> -	struct mali_c55 *mali_c55 = params->mali_c55;
>  	int ret;
>  
>  	if (!config)
>  		return -EFAULT;
>  
> -	ret = v4l2_isp_params_validate_buffer_size(mali_c55->dev, vb,
> -			v4l2_isp_buffer_size(MALI_C55_PARAMS_MAX_SIZE));
> +	ret = v4l2_isp_params_validate_buffer_size(&params->v4l2_isp, vb);
>  	if (ret)
>  		return ret;
>  
> @@ -726,9 +724,7 @@ static int mali_c55_params_buf_prepare(struct vb2_buffer *vb)
>  
>  	memcpy(buf->config, config, v4l2_isp_buffer_size(MALI_C55_PARAMS_MAX_SIZE));
>  
> -	return v4l2_isp_params_validate_buffer(mali_c55->dev, vb, buf->config,
> -					       mali_c55_params_block_types_info,
> -					       ARRAY_SIZE(mali_c55_params_block_types_info));
> +	return v4l2_isp_params_validate_buffer(&params->v4l2_isp, vb, buf->config);
>  }
>  
>  static void mali_c55_params_buf_queue(struct vb2_buffer *vb)
> diff --git a/drivers/media/platform/dreamchip/rppx1/rpp_params.c b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> index 9576705b286716736e1ce5e54bffd55c3122a0c9..1e6758462127bfd72b580dc76d2b20cd085d906f 100644
> --- a/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> +++ b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> @@ -57,16 +57,13 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
>  	size_t block_offset;
>  	int ret;
>  
> -	ret = v4l2_isp_params_validate_buffer_size(rpp->dev, vb,
> -				v4l2_isp_buffer_size(RPPX1_PARAMS_MAX_SIZE));
> +	ret = v4l2_isp_params_validate_buffer_size(&rpp->isp, vb);
>  	if (ret)
>  		return ret;
>  
>  	cfg = vb2_plane_vaddr(&vbuf->vb2_buf, 0);
>  
> -	ret = v4l2_isp_params_validate_buffer(rpp->dev, vb, cfg,
> -					      rppx1_ext_params_blocks_info,
> -					      ARRAY_SIZE(rppx1_ext_params_blocks_info));
> +	ret = v4l2_isp_params_validate_buffer(&rpp->isp, vb, cfg);
>  	if (ret)
>  		return ret;
>  
> diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
> index 756332d8bd154c3175ad5d563f6e5cf615f42499..8974c520d1879f3f0f642819a41984f6ac3ee01d 100644
> --- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
> +++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
> @@ -2735,8 +2735,7 @@ static int rkisp1_params_prepare_ext_params(struct rkisp1_params *params,
>  		vb2_plane_vaddr(&vbuf->vb2_buf, 0);
>  	int ret;
>  
> -	ret = v4l2_isp_params_validate_buffer_size(params->rkisp1->dev, vb,
> -						   params->metafmt->buffersize);
> +	ret = v4l2_isp_params_validate_buffer_size(&params->v4l2_isp, vb);
>  	if (ret)
>  		return ret;
>  
> @@ -2746,10 +2745,8 @@ static int rkisp1_params_prepare_ext_params(struct rkisp1_params *params,
>  	 */
>  	memcpy(cfg, usr_cfg, payload_size);
>  
> -	return v4l2_isp_params_validate_buffer(params->rkisp1->dev, vb,
> -				(struct v4l2_isp_params_buffer *)cfg,
> -				rkisp1_ext_params_block_types_info,
> -				ARRAY_SIZE(rkisp1_ext_params_block_types_info));
> +	return v4l2_isp_params_validate_buffer(&params->v4l2_isp, vb,
> +				(struct v4l2_isp_params_buffer *)cfg);
>  }
>  
>  static int rkisp1_params_vb2_buf_prepare(struct vb2_buffer *vb)
> diff --git a/drivers/media/v4l2-core/v4l2-isp.c b/drivers/media/v4l2-core/v4l2-isp.c
> index a979c0690d19d9956a45657561b510546b3aa8c2..925632e1037db18f0948ceb0ce7c652e167516c9 100644
> --- a/drivers/media/v4l2-core/v4l2-isp.c
> +++ b/drivers/media/v4l2-core/v4l2-isp.c
> @@ -54,15 +54,15 @@ int v4l2_isp_validate(struct v4l2_isp *isp)
>  }
>  EXPORT_SYMBOL_GPL(v4l2_isp_validate);
>  
> -int v4l2_isp_params_validate_buffer_size(struct device *dev,
> -					 struct vb2_buffer *vb,
> -					 size_t max_size)
> +int v4l2_isp_params_validate_buffer_size(struct v4l2_isp *isp,
> +					 struct vb2_buffer *vb)
>  {
>  	size_t header_size = offsetof(struct v4l2_isp_params_buffer, data);
>  	size_t payload_size = vb2_get_plane_payload(vb, 0);
> +	struct device *dev = isp->dev;
>  
>  	/* Payload size can't be greater than the destination buffer size */
> -	if (payload_size > max_size) {
> +	if (payload_size > isp->params.max_size) {
>  		dev_dbg(dev, "Payload size is too large: %zu\n", payload_size);
>  		return -EINVAL;
>  	}
> @@ -77,13 +77,12 @@ int v4l2_isp_params_validate_buffer_size(struct device *dev,
>  }
>  EXPORT_SYMBOL_GPL(v4l2_isp_params_validate_buffer_size);
>  
> -int v4l2_isp_params_validate_buffer(struct device *dev, struct vb2_buffer *vb,
> -				    const struct v4l2_isp_params_buffer *buffer,
> -				    const struct v4l2_isp_params_block_type_info *type_info,
> -				    size_t num_block_types)
> +int v4l2_isp_params_validate_buffer(struct v4l2_isp *isp, struct vb2_buffer *vb,
> +				    const struct v4l2_isp_params_buffer *buffer)
>  {
>  	size_t header_size = offsetof(struct v4l2_isp_params_buffer, data);
>  	size_t payload_size = vb2_get_plane_payload(vb, 0);
> +	struct device *dev = isp->dev;
>  	size_t block_offset = 0;
>  	size_t buffer_size;
>  
> @@ -118,7 +117,7 @@ int v4l2_isp_params_validate_buffer(struct device *dev, struct vb2_buffer *vb,
>  		block = (const struct v4l2_isp_params_block_header *)
>  			(buffer->data + block_offset);
>  
> -		if (block->type >= num_block_types) {
> +		if (block->type >= isp->params.num_block_types) {
>  			dev_dbg(dev,
>  				"Invalid block type %u at offset %zu\n",
>  				block->type, block_offset);
> @@ -147,7 +146,7 @@ int v4l2_isp_params_validate_buffer(struct device *dev, struct vb2_buffer *vb,
>  		 * with data that a later kernel, once it implements the type,
>  		 * would validate and possibly reject.
>  		 */
> -		info = &type_info[block->type];
> +		info = &isp->params.types_info[block->type];
>  		if (!info->size) {
>  			dev_dbg(dev, "Unsupported block type %u at offset %zu\n",
>  				block->type, block_offset);
> diff --git a/include/media/v4l2-isp.h b/include/media/v4l2-isp.h
> index dc3e612ef79ea510ec1535f483fc16c6ec3d4569..b758d9b0e7f5c29cd8c4197f4a4a86cf3e5334fc 100644
> --- a/include/media/v4l2-isp.h
> +++ b/include/media/v4l2-isp.h
> @@ -91,9 +91,8 @@ int v4l2_isp_validate(struct v4l2_isp *isp);
>  
>  /**
>   * v4l2_isp_params_validate_buffer_size - Validate a V4L2 ISP buffer sizes
> - * @dev: the driver's device pointer
> + * @isp: the driver's &struct v4l2_isp pointer
>   * @vb: the videobuf2 buffer
> - * @max_size: the maximum allowed buffer size
>   *
>   * This function performs validation of the size of a V4L2 ISP parameters buffer
>   * before the driver can access the actual data buffer content.
> @@ -106,17 +105,14 @@ int v4l2_isp_validate(struct v4l2_isp *isp);
>   * against @max_size and it's validated to be large enough to accommodate at
>   * least one ISP configuration block.
>   */
> -int v4l2_isp_params_validate_buffer_size(struct device *dev,
> -					 struct vb2_buffer *vb,
> -					 size_t max_size);
> +int v4l2_isp_params_validate_buffer_size(struct v4l2_isp *isp,
> +					 struct vb2_buffer *vb);
>  
>  /**
>   * v4l2_isp_params_validate_buffer - Validate a V4L2 ISP parameters buffer
> - * @dev: the driver's device pointer
> + * @isp: the driver's &struct v4l2_isp pointer
>   * @vb: the videobuf2 buffer
>   * @buffer: the V4L2 ISP parameters buffer
> - * @type_info: the array of per-block-type validation info
> - * @num_block_types: the number of block types in the type_info array
>   *
>   * This function completes the validation of a V4L2 ISP parameters buffer,
>   * verifying each configuration block correctness before the driver can use
> @@ -129,10 +125,8 @@ int v4l2_isp_params_validate_buffer_size(struct device *dev,
>   * to prevent userspace from modifying its content after it has been submitted
>   * to the driver, and then call this function to complete validation.
>   */
> -int v4l2_isp_params_validate_buffer(struct device *dev, struct vb2_buffer *vb,
> -				    const struct v4l2_isp_params_buffer *buffer,
> -				    const struct v4l2_isp_params_block_type_info *type_info,
> -				    size_t num_block_types);
> +int v4l2_isp_params_validate_buffer(struct v4l2_isp *isp, struct vb2_buffer *vb,
> +				    const struct v4l2_isp_params_buffer *buffer);
>  
>  /**
>   * struct v4l2_isp_stats_block_type_info - V4L2 ISP stats per-block-type info
> 
> -- 
> 2.43.0
> 

-- 
Kind Regards,
Niklas Söderlund

