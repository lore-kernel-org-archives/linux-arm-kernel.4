Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F09D606A686
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 10:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uZ9iQTDD;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=DIeP7/3M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fCzUX809YDd1B1xpldDLUMYDwo3qGyi9vW9VgpGRqT4=; b=uZ9iQTDDVdkqttcWv4P0hWZAVR
	JvoUcYU3JsctethUBu+XpxGhv2WL3rNopOlBRRIr4BWzWxo1xqSu0mVvUCzXvn+lGuSb9PszDVCTx
	ZK9OdaHFl6VjNLiTOQH8VkYPyam6z4tCxxKS6cSjITCCk+RdcopIfLL1UrWeUh1VU4rCqbLfnj8LM
	RTG8DjTQ1q+E2deEtqYpizdyqe9b+nf1xWWCnjLYlb143JYlixY3QHvKhZExRbhhLae5wnC5AlauO
	nC1y0EyskhhuXECWpTreJpzz75aHETMrcGJbouvQOinCTZEiE02ncsuM3wpSdhaXn0dsrKm7EUAOB
	vdjXduiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDbS-00000007H57-2DAK;
	Thu, 31 Dec 2026 10:41:50 +0000
Received: from [213.167.242.64] (helo=perceval.ideasonboard.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjDbP-00000007H46-3Gk3;
	Thu, 31 Dec 2026 10:41:48 +0000
Received: from ideasonboard.com (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 678008FD;
	Thu, 31 Dec 2026 11:38:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798713515;
	bh=8j4bvGUIhVxu4yDvboxh0NRfh49iPTED43f/5k3iies=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=DIeP7/3Mrd6YDkbEV0j4i7W6Yceao+zekBfrr5D/gQSvceJ+kQPpUOiCNknehWNU4
	 2Uvg9Ycyx3vzOhiOeV02ltDD4A/N33VV96x8mvvZUJrSsiNMOEmgm3G+YFCBXPEDOr
	 REnoMqgONeAY7Nc11x0IVeunseSRmvsqf0jmoYaM=
Date: Thu, 31 Dec 2026 11:41:32 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>, 
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>, 
	Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Keke Li <keke.li@amlogic.com>, 
	Dafna Hirschfeld <dafna@fastmail.com>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Heiko Stuebner <heiko@sntech.de>, linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 6/7] media: v4l2-isp: Introduce "reset buffer" concept
Message-ID: <azYtX022joiy5cNF@zed>
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
 <20261218-v4l2-isp-resume-v2-6-f0b5fb6c22ca@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-v4l2-isp-resume-v2-6-f0b5fb6c22ca@ideasonboard.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_024147_983609_D98FFA92 
X-CRM114-Status: GOOD (  53.05  )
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dan

On Fri, Dec 18, 2026 at 09:26:23AM +0000, Daniel Scally wrote:
> The extensible parameters format defined in the v4l2-isp framework
> is designed to allow userspace to pass a truncated buffer of params
> for an ISP, which need not include all of its available configuration
> settings. This allows heavy configuration like lens shading tables to
> be passed by userspace to the driver a single time, and subsequent
> per-frame buffers to be much lighter. This is problematic in the case
> of suspend or hibernate and resume, in which scenario the hardware
> will lose all settings, but userspace has no way of knowing that they
> need to be re-applied.
>
> Introduce the concept of a "reset buffer" to v4l2-isp. When a driver
> initialises the reset buffer through the v4l2-isp framework, each
> block will be copied to a VB2Q-independent instance of a
> v4l2_isp_params_buffer. An existing copy of the same block that was
> already written to the reset buffer will be overwritten. This leaves
> us with a copy of the last-seen version of each parameters block.
>
> The intention with using the existing v4l2_isp_params_buffer is to
> facilitate a driver easily using the normal function to apply a
> params buffer to also apply the reset buffer on device reset.
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> ---
> Changes in v2:
>
>         - Dropped the flag to signify that a block should be stored
> 	  and re-applied. Now all blocks are stored unconditionally
> 	  provided the reset buffer was initialised. The effect is
> 	  that the "last seen" version of each block is recorded.
> ---
>  Documentation/userspace-api/media/v4l/v4l2-isp.rst | 19 +++++++
>  drivers/media/v4l2-core/v4l2-isp.c                 | 65 ++++++++++++++++++++++
>  include/media/v4l2-isp.h                           | 15 +++++
>  3 files changed, 99 insertions(+)
>
> diff --git a/Documentation/userspace-api/media/v4l/v4l2-isp.rst b/Documentation/userspace-api/media/v4l/v4l2-isp.rst
> index 8a3f05b5e85fd335e68e349234e2cfe5e7e83099..6bd72c7741816676d22a3197ae72ae6796973a5f 100644
> --- a/Documentation/userspace-api/media/v4l/v4l2-isp.rst
> +++ b/Documentation/userspace-api/media/v4l/v4l2-isp.rst
> @@ -56,6 +56,25 @@ returns an error.
>  Extension to the parameters format can be implemented by adding new blocks
>  definition without invalidating the existing ones.
>
> +ISP Reset buffers
> +-----------------
> +The parameters buffer format described by :c:type:`v4l2_isp_params_buffer`
> +allows intentionally for userspace to pass a truncated buffer of parameters for
> +an ISP which does not need to include all of its available configuration
> +settings. This allows heavy configuration like lens shading tables to be passed
> +by userspace a single time, and subsequent per-frame buffers to be much lighter.
> +
> +In the case of a suspend or hibernate action followed by a system resume this
> +presents a problem. The hardware will have lost all settings, but userspace has
> +no way of knowing that they were lost and need to be re-applied.
> +
> +The V4L2 ISP framework includes the concept of a "reset buffer". As part of the
> +validation process, the framework will store the "last-seen" instance of each
> +configuration block type in an instance of v4l2_isp_params_buffer. Drivers can
> +then simply re-apply that "reset buffer" using their normal configuration
> +function when resuming from hibernation with an active stream
> +
> +
>  ISP statistics
>  ==============
>
> diff --git a/drivers/media/v4l2-core/v4l2-isp.c b/drivers/media/v4l2-core/v4l2-isp.c
> index 925632e1037db18f0948ceb0ce7c652e167516c9..303af7e6be90718212a0534a6a39ef865658d3dc 100644
> --- a/drivers/media/v4l2-core/v4l2-isp.c
> +++ b/drivers/media/v4l2-core/v4l2-isp.c
> @@ -54,6 +54,69 @@ int v4l2_isp_validate(struct v4l2_isp *isp)
>  }
>  EXPORT_SYMBOL_GPL(v4l2_isp_validate);
>
> +int v4l2_isp_params_init_reset_buf(struct v4l2_isp *isp)

I suggested to do this at init time, but I understand it's an optional
feature for which users should opt-in, as we would otherwise allocate
memory for no reason.

I would still strive to do this at init() time instead of asking users
to call a function for that.

> +{
> +	isp->params.reset_buf = devm_kzalloc(isp->dev, isp->params.max_size,
> +					     GFP_KERNEL);
> +	if (!isp->params.reset_buf)
> +		return -ENOMEM;
> +
> +	isp->params.reset_buf->version = V4L2_ISP_PARAMS_VERSION_V0;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(v4l2_isp_params_init_reset_buf);
> +
> +static void v4l2_isp_params_update_reset_buf(struct v4l2_isp *isp,

'_params_' here it's fine maybe as this only applies to paramters

nit: I would use the term 'snapshot' for whatever refers to this
'most recent version of the isp parameters' buffer. The fact you use
it for reset handling is a bit orthogonal imho.

> +					     const struct v4l2_isp_params_block_header *block,
> +					     const struct v4l2_isp_params_block_type_info *info)
> +{
> +	struct v4l2_isp_params_buffer *buffer = isp->params.reset_buf;
> +	struct v4l2_isp_params_block_header *new_block;
> +	struct v4l2_isp_params_block_header *old_block;
> +
> +	/*
> +	 * If the reset buffer was never initialised then the driver didn't ask
> +	 * us to handle this and we can just do nothing.
> +	 */
> +	if (!buffer) {
> +		dev_dbg(isp->dev, "Reset buffer is not initialised\n");

If this is an expected condition, there is no reason to debug it

> +		return;
> +	}
> +
> +	v4l2_isp_params_for_each_block(buffer, old_block) {
> +		if (old_block->type != block->type)
> +			continue;
> +
> +		memcpy(old_block, block, block->size);
> +		return;
> +	}
> +
> +	/*
> +	 * If we didn't find an existing stored copy for the given block type
> +	 * then we simply add it to the end of the array.
> +	 */
> +	new_block = (struct v4l2_isp_params_block_header *)
> +		&buffer->data[buffer->data_size];
> +
> +	/*
> +	 * This looks awkward! We're memcpy()ing with block->size but setting
> +	 * new_block->size with info->size. The reason is that the source buffer
> +	 * might have only contained the block header rather than a full block.

Empty line

> +	 * In that case, we need to only memcpy() the amount of space that it
> +	 * actually used in the source buffer.

	 * In that case, we need to only memcpy() the amount of space that it
	 * actually used in the source buffer but advance the header
         * pointer of the full block size.

> +	 *
> +	 * In future though userspace might queue a buffer with a full block for
> +	 * the same block type. If we only reserved here enough space for the
> +	 * header then things would need to be rearranged in the reset buffer.
> +	 * Much easier to just reserve enough space for the full block right
> +	 * away.

And maybe you can drop this additional paragraph with the above
suggestions.


> +	 */
> +	memcpy(new_block, block, block->size);
> +	new_block->size = info->size;
> +	buffer->data_size += new_block->size;
> +}
> +
>  int v4l2_isp_params_validate_buffer_size(struct v4l2_isp *isp,
>  					 struct vb2_buffer *vb)
>  {
> @@ -170,6 +233,8 @@ int v4l2_isp_params_validate_buffer(struct v4l2_isp *isp, struct vb2_buffer *vb,
>  		if (info->block_validate && info->block_validate(dev, block))
>  			return -EINVAL;
>
> +		v4l2_isp_params_update_reset_buf(isp, block, info);
> +
>  		block_offset += block->size;
>  		buffer_size -= block->size;
>  	}
> diff --git a/include/media/v4l2-isp.h b/include/media/v4l2-isp.h
> index 5f13651b53d3c06fc676b32826daa68ad77b5cf6..4cd1f088f030e524553f4962c44a398ee27eb4eb 100644
> --- a/include/media/v4l2-isp.h
> +++ b/include/media/v4l2-isp.h
> @@ -72,6 +72,8 @@ struct v4l2_isp_params_block_type_info {
>   * @dev: pointer to the &struct device associated with the ISP
>   * @params: sub-struct holding data related to the V4L2 ISP parameters
>   * @params.types_info: pointer to array of params block information structs
> + * @params.reset_buf: pointer to a buffer containing a copy of any block
> + *		      flagged as needing re-application on device reset

The flag is gone as far as I can tell

>   * @params.num_block_types: number of possible params block types
>   * @params.max_size: maximum size in bytes of the data member of
>   *		     &struct v4l2_isp_params_buffer
> @@ -88,6 +90,7 @@ struct v4l2_isp {
>
>  	struct {
>  		const struct v4l2_isp_params_block_type_info *types_info;
> +		struct v4l2_isp_params_buffer *reset_buf;
>  		size_t num_block_types;
>  		size_t max_size;
>  	} params;
> @@ -104,6 +107,18 @@ struct v4l2_isp {
>   */
>  int v4l2_isp_validate(struct v4l2_isp *isp);
>
> +/**
> + * v4l2_isp_params_init_reset_buf - Init a buffer to store device reset data
> + * @isp: pointer to the &struct v4l2_isp to allocate the buffer for
> + *
> + * This function allocates memory for &struct v4l2_isp.params.reset_buf, which
> + * is intended to be populated with the "last seen" copy of each parameter block
> + * queued by userspace.
> + *
> + * @return 0 on success, -ENOMEM on failure
> + */
> +int v4l2_isp_params_init_reset_buf(struct v4l2_isp *isp);
> +
>  /**
>   * v4l2_isp_params_validate_buffer_size - Validate a V4L2 ISP buffer sizes
>   * @isp: the driver's &struct v4l2_isp pointer
>
> --
> 2.43.0
>
>

