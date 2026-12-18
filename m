Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C38606A337
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 13:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NnRyYYBC;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=VzYP9g1b;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KqolfjY5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p7g8AStCgqEONCK7athLzIbGLe3nuKMtIE3JsU9qWn0=; b=NnRyYYBCUIQCwehxvRNqrtl2WO
	AAcvB+Q8BdTQpBlUvtHL4wm/RdiLfKFxFkwAmKPRYFlkuD2qp9yTQxuot1I4aNETpuPCe8PkGMyFb
	DaNunzcN5w7Q2bi0OUBMi1ndPS3Nh/5flG3YbpmD254TKNIlotvC1YBJKHtKUWSc/ZaTGzD7VO74l
	RFm5ysS9/KudjPxFogBY1gCU5aXoLNHldlFh2/wp3CTqzgKzxfHKnjwLjWp58teZqWrrM2dA8vxdm
	hAd9wQdwCPoPWfv4EGsuPrLA1TpZQBaAnmu+qT7mk+gEicR0YWE08vbdwPeJYKoRr6CXSZnhwDd24
	tmnK0UAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYAs-00000002cTA-4A8K;
	Fri, 18 Dec 2026 13:39:06 +0000
Received: from fhigh-a1-smtp.messagingengine.com ([103.168.172.152])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYAp-00000002cSC-3n6O
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 13:39:05 +0000
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.phl.internal (Postfix) with ESMTP id F3C9A140025B
	for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 08:39:02 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Fri, 18 Dec 2026 08:39:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797601142;
	 x=1797687542; bh=p7g8AStCgqEONCK7athLzIbGLe3nuKMtIE3JsU9qWn0=; b=
	VzYP9g1bIoFGsiBqq0+iwEEbCcOSeyJV6s5aDcJ7a+dzFTTzr3dak9NPL/lG6UJP
	xCfMH7oyOqK8M32AUlwi7ans7BARaa4y43oGhjSn3bbjlUj1x2ih8Lew/6cHbi9a
	KZx36x3Pyc9ALcwXRBkcxEt//TA8BERyCGoGF9OoeE9/y0QJsUOManv2yhsBQEUc
	TV4y4wKM/mu344NTR4rIaEQzITY1jHN7Q68OXS0wxIeLahEeTdTeTo5NGi+JsSb5
	ggg0wvIhcheqYi17RO3il3tXKhxGWzdC1YZTAyH6XACGAOD0TgX043KFJcEX5x7n
	3/7e2niZtfdnhkNw1Jizww==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797601142; x=
	1797687542; bh=p7g8AStCgqEONCK7athLzIbGLe3nuKMtIE3JsU9qWn0=; b=K
	qolfjY5qLGSPy0rho6kizkSdKW6xyV33lYBDuzobaYtTFyaYGYNffm7pinblyzk4
	GoVUNwUo1XiJsQYtU2Def3+SZemr85CS0SVBPm88IfajTmHPpf9UaJzofo8KlZ6b
	zsmBop/HMhGSxDeliDrIYENas/YywgcH0pp6P/vSPX3PyCunt1NR0uW4jKxV92bm
	gnmZA+pp2cDhFFFUDUOti2+S0p3J7xU832bCFAIRHOFwbTvw1hTGooQ7ppjG6cV7
	TwM3OP6dMYC2B1EkrGUh8+q3NYWAQDzfU58KeUrNmqy+ArDHQ83PTYYd20VCoFFZ
	2/22B28+J3OFvGVCuHtOw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797601142; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:L7JYNsdkURFn8zZ2zsoX4Uki7n04q5lUqVfdezy2w/EGyKF
	8an1DobjAwuUyn/wDB1e5aKjZ28lvZ97+8wPLDeuAaYmM3uldZ5TzzMMSPTgz9bB
	ArgwJol3ED3XPjYbplZMcqvnqXzUgfJb05VXIMgMZV/whwWCYoE+eQoeg8oOS9lr
	CTa1cSDBr0/kPeMxBjZPYfXufzyw2XCNEyxQjVRht2Qh27DK2PQkHfuiItb7MFcG
	kzZ7sZc4c6TyvufzvNy0RCyqrpNGJGW8Td6mqFGXq4vP16FxUIJzhg9pvNl1rROX
	8G1aGyydc+Y61wwrHj1pondfkqRD249tSNtNOnQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:YpIsmlfFfF4PehuGMd4qWK/Vk71cU5MrQJj7evg2jVs=:skFAGDVivYChkd+y7IUgdRXF0oe6e3/03DVca2b96aw=;
X-ME-Sender: <xms:djclayMxaNRuRc-uc9hU1mWa35k47zgkwpt1gsfPTqPBDoQayj3e2Q>
    <xme:djclaxbRcObq-4qVeoYj52Pjg2quhDYXbHeZR6rICIivbjZM6aUVIg8FHVHjWwf51
    ivYQVCarbXx3f6vux2INuBR-_fnO3pY6aG71nQWSdWMTJSUfh1kH-XD>
X-ME-Received: <xmr:djcla5A6Dq_gQ5VYzOq4WZeq32k-3qARsqlH5DJuaEQOZR_hhRTCzYmw65ywDONKjdMgzi8OLL5mp0BAI2gBq7d72RchK9I>
X-ME-Proxy-Cause: dmFkZTFReXjNO0TcOLo1K4AZbdXbMjk2IKTmgRmHT0ap6BOfxauBSAiS8qzmPruVX/bkJx
    YEJQATvm0B4rm4zAxVxWFtoEFgx7mWj4VgHcNptRb+fKxE23hgwdVXBXeo7cyt+Sm9URSE
    p5sxIs8yuCd2lRX9Xra/qRXr1fxYEQZEfJw4L29jCnYNLgDw/a2U5Zu7oYKSjJuA6E/RpQ
    oU5ZdFDnc45CIt+gUtGFOq6ikH7hDyk30ipVCORQTJQxu+dX0Dww4oet6fFGxMZxN9dSSv
    OSzYbhFrbmpEaDDtiygmx9YyThlJAgprtTmWdpfDpPaHYm0mCf5fzzRVOSl7j0VFnYHbRT
    Zo+HoLnVWX16HrTEM61O8o9gb1CRHEXxPvqlDQOccXGvZGdGU4ekC7Ox3E7lxYSCcG9/Ty
    95ltYvLwXP8NspfxxZ9EKxhDy4cyYCIkSGM4TPypq7nd6ERM1/T0ZH/rE05nPVknbvu45z
    ltl+bZlPMPSwnqfFP4gRtt/JrA2cyN779bfk8Hsd8NCE7Jf1XT3WXnNmVzV8DVPWSRDzkR
    nZs8JUY03BhwpCCDK98aMbwc6y0C5LGBIyslTCzcsC9btVx1CWLVkgqAew2y8r2jJJKFuJ
    TORKtINImuyhUj/Ffx0mcCZ18n9BJ4w0klZqX7ZRtoOYS9+TO88ouwOG2kDQ
X-ME-Proxy: <xmx:djcla_Ee_oT2CqoCbVDmzp8NJbi_4tuGeTmjeMQZBcMNk0NPC7GEng>
    <xmx:djcla0O91o7k_7e0-mMDEzF1Dqeu6XUpbk-sHpUCFC2UCywg7vPuNA>
    <xmx:djclawgn8AbdTCCcEGvIX2b_d8mfc4BhXBt2AH-mccAheAtYhyVONQ>
    <xmx:djcla01WA7cvaO3KCsP89agr0-I09_Ie-xcdIAEn3HKufn3wLNH3zQ>
    <xmx:djclazh_h9d5cCTvtnxJAMfVFndB5VesSTuX_5KwtK2xV4mSR9wnIhj3>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 08:39:01 -0500 (EST)
Date: Fri, 18 Dec 2026 14:39:00 +0100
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
Subject: Re: [PATCH v2 5/7] media: v4l2-isp: Add
 v4l2_isp_params_for_each_block()
Message-ID: <20261218133900.GM1104229@ragnatech.se>
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
 <20261218-v4l2-isp-resume-v2-5-f0b5fb6c22ca@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218-v4l2-isp-resume-v2-5-f0b5fb6c22ca@ideasonboard.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_053904_019034_64B1F01D 
X-CRM114-Status: GOOD (  30.36  )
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

Thanks for your patch.

On 2026-12-18 09:26:22 +0000, Daniel Scally wrote:
> ISP drivers using the V4L2 extensible parameters need to iterate
> through parameter blocks in a buffer. Currently they all open code
> this operation. Add a macro that can be used instead.
> 
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> ---
> Changes in v2:
> 
>         - None
> ---
>  drivers/media/platform/amlogic/c3/isp/c3-isp-params.c  |  9 +++------
>  drivers/media/platform/arm/mali-c55/mali-c55-params.c  | 11 +++--------
>  drivers/media/platform/dreamchip/rppx1/rpp_params.c    | 10 ++++------
>  drivers/media/platform/rockchip/rkisp1/rkisp1-params.c |  8 +++-----
>  include/media/v4l2-isp.h                               | 15 +++++++++++++++
>  5 files changed, 28 insertions(+), 25 deletions(-)
> 
> diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> index f0b330520f97ad3bb701de3aed35670158508829..8ef8df7c033219eb11e7e9d8838c37a817153eb6 100644
> --- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> +++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
> @@ -594,23 +594,20 @@ static_assert(ARRAY_SIZE(c3_isp_params_handlers) ==
>  static void c3_isp_params_cfg_blocks(struct c3_isp_params *params)
>  {
>  	struct c3_isp_params_cfg *config = params->buff->cfg;
> -	size_t block_offset = 0;
> +	struct v4l2_isp_params_block_header *header;
>  
>  	if (WARN_ON(!config))
>  		return;
>  
>  	/* Walk the list of parameter blocks and process them */
> -	while (block_offset < config->data_size) {
> +	v4l2_isp_params_for_each_block(config, header) {
>  		const union c3_isp_params_block *block;
>  		c3_isp_block_handler block_handler;
>  
> -		block = (const union c3_isp_params_block *)
> -			 &config->data[block_offset];
> +		block = (const union c3_isp_params_block *)header;
>  
>  		block_handler = c3_isp_params_handlers[block->header.type];
>  		block_handler(params->isp, block);
> -
> -		block_offset += block->header.size;
>  	}
>  }
>  
> diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-params.c b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
> index 07e02ca4daec025fd014d798da2684c729ffc18a..ec366962600749f08f7b89a56c1e9b17c19b443f 100644
> --- a/drivers/media/platform/arm/mali-c55/mali-c55-params.c
> +++ b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
> @@ -821,10 +821,9 @@ static const struct vb2_ops mali_c55_params_vb2_ops = {
>  void mali_c55_params_write_config(struct mali_c55 *mali_c55)
>  {
>  	struct mali_c55_params *params = &mali_c55->params;
> +	struct v4l2_isp_params_block_header *header;
>  	struct v4l2_isp_params_buffer *config;
>  	struct mali_c55_params_buf *buf;
> -	size_t block_offset = 0;
> -	size_t max_offset;
>  
>  	spin_lock(&params->buffers.lock);
>  
> @@ -840,24 +839,20 @@ void mali_c55_params_write_config(struct mali_c55 *mali_c55)
>  	buf->vb.sequence = mali_c55->isp.frame_sequence;
>  	config = buf->config;
>  
> -	max_offset = config->data_size;
> -
>  	/*
>  	 * Walk the list of parameter blocks and process them. No validation is
>  	 * done here, as the contents of the config buffer are already checked
>  	 * when the buffer is queued.
>  	 */
> -	while (max_offset && block_offset < max_offset) {
> +	v4l2_isp_params_for_each_block(config, header) {
>  		union mali_c55_params_block block;
>  		mali_c55_params_handler handler;
>  
> -		block.data = &config->data[block_offset];
> +		block.header = header;
>  
>  		/* We checked the array index already in .buf_queue() */
>  		handler = mali_c55_params_handlers[block.header->type];
>  		handler(mali_c55, block);
> -
> -		block_offset += block.header->size;
>  	}
>  
>  	vb2_buffer_done(&buf->vb.vb2_buf, VB2_BUF_STATE_DONE);
> diff --git a/drivers/media/platform/dreamchip/rppx1/rpp_params.c b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> index 1e6758462127bfd72b580dc76d2b20cd085d906f..8b4eacf7fcfd3951f6b37b02644db09a1c21fd7d 100644
> --- a/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> +++ b/drivers/media/platform/dreamchip/rppx1/rpp_params.c
> @@ -53,8 +53,8 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
>  		 rppx1_reg_write write, void *priv)
>  {
>  	struct vb2_v4l2_buffer *vbuf = to_vb2_v4l2_buffer(vb);
> +	struct v4l2_isp_params_block_header *header;
>  	struct v4l2_isp_buffer *cfg;
> -	size_t block_offset;
>  	int ret;
>  
>  	ret = v4l2_isp_params_validate_buffer_size(&rpp->isp, vb);
> @@ -68,14 +68,12 @@ int rppx1_params(struct rppx1 *rpp, struct vb2_buffer *vb,
>  		return ret;
>  
>  	/* Walk the list of parameter blocks and process them. */
> -	block_offset = 0;
> -	while (block_offset < cfg->data_size) {
> -		const union rppx1_params_block *block =
> -			(const union rppx1_params_block *)&cfg->data[block_offset];
> +	v4l2_isp_params_for_each_block(cfg, header) {
> +		const union rppx1_params_block *block;

nit: Can't we move the assignment here together with the declaration?

    const union rppx1_params_block *block = (const union rppx1_params_block *)header;

>  		struct rpp_module *module;
>  		int ret;
>  
> -		block_offset += block->header.size;
> +		block = (const union rppx1_params_block *)header;
>  
>  		switch (block->header.type) {
>  		case RPPX1_PARAMS_BLOCK_TYPE_BLS_PRE1:
> diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
> index 8974c520d1879f3f0f642819a41984f6ac3ee01d..178da1f648869b7b963f634f29f5653cfb16dd77 100644
> --- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
> +++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
> @@ -2291,19 +2291,17 @@ static void rkisp1_ext_params_config(struct rkisp1_params *params,
>  				     struct rkisp1_ext_params_cfg *cfg,
>  				     u32 block_group_mask)
>  {
> -	size_t block_offset = 0;
> +	struct v4l2_isp_params_block_header *header;
>  
>  	if (WARN_ON(!cfg))
>  		return;
>  
>  	/* Walk the list of parameter blocks and process them. */
> -	while (block_offset < cfg->data_size) {
> +	v4l2_isp_params_for_each_block(cfg, header) {
>  		const struct rkisp1_ext_params_handler *block_handler;
>  		const union rkisp1_ext_params_config *block;
>  
> -		block = (const union rkisp1_ext_params_config *)
> -			&cfg->data[block_offset];
> -		block_offset += block->header.size;
> +		block = (const union rkisp1_ext_params_config *)header;
>  
>  		/*
>  		 * Make sure the block is supported by the platform and in the
> diff --git a/include/media/v4l2-isp.h b/include/media/v4l2-isp.h
> index b758d9b0e7f5c29cd8c4197f4a4a86cf3e5334fc..5f13651b53d3c06fc676b32826daa68ad77b5cf6 100644
> --- a/include/media/v4l2-isp.h
> +++ b/include/media/v4l2-isp.h
> @@ -31,6 +31,21 @@ struct vb2_buffer;
>  #define v4l2_isp_buffer_size(max_size)			\
>  	(offsetof(struct v4l2_isp_buffer, data) + (max_size))
>  
> +/**
> + * v4l2_isp_params_for_each_block - Iterate through parameter blocks in a buffer
> + * @buffer: Pointer to the &struct v4l2_isp_buffer to iterate over
> + * @header: Pointer to the &struct v4l2_isp_block_header to store each block in
> + *
> + * Users of the V4L2 extensible parameters will need to iterate over the blocks
> + * within a buffer. Rather than allow each driver to do that in a bespoke manner
> + * this helper should be used to ensure commonality.
> + */
> +#define v4l2_isp_params_for_each_block(buffer, header)			\
> +	for (size_t offset = 0;						\
> +	     offset < (buffer)->data_size &&				\
> +	     (header = (void *)&(buffer)->data[offset], true);		\
> +	     offset += header->size)					\
> +
>  /**
>   * struct v4l2_isp_params_block_type_info - V4L2 ISP params per-block-type info
>   * @size: the block type expected size
> 
> -- 
> 2.43.0
> 

-- 
Kind Regards,
Niklas Söderlund

