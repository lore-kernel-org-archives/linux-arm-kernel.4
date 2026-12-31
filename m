Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C51606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 10:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u94CQLMq;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Up8ra8O9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=whIZnf206Q4FhlR7IQxp64m60KbsUY3W+73adkzZtJ8=; b=u94CQLMq7v7A5oq36HkKloVt/a
	9BBiNbOqfujs9C6BREPnew5MpKmOxe4DoJjrsmlJhBu4jZ9EkFiUeE4dOVk/FMu3CdCVoa5Z8MRFg
	iRU3T2t+rvAdxePLXXyi+IaHfFWzlQz/VK9Zpc3u2ApEq0B4cwymD++rUoPnRQTVeI8WNmxSxceYx
	nUjHu6aZmR33audR97Va8mN6YRf4qzuJb6i13F5zUUVsdqRxxquV6se0JWjwUaOL7KU2vxKHGs5rK
	k0Ug9yp2W+aTEfRRbraeXSrAUqya3SdygLFbqX/L54v6L4LpJSLUVYC2hMD3E5iEKu7Kb+fX+F9DC
	f7suDDxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjD0V-00000007Ajj-3OYA;
	Thu, 31 Dec 2026 10:03:39 +0000
Received: from [213.167.242.64] (helo=perceval.ideasonboard.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjD0O-00000007Ah9-1wvL;
	Thu, 31 Dec 2026 10:03:33 +0000
Received: from ideasonboard.com (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E32ED593;
	Thu, 31 Dec 2026 11:00:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798711220;
	bh=i/eluf/659WboDZKtu+7oSwZ1jkaXnq+HPT1O1OW2Dw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Up8ra8O9Hxc5vG887jOaixZeq/NRxvNWm6giOzt4fmq/VwEHBPLZQqlS26ncg2Jxh
	 2Fjx0//Z6fWo4ii2sGD2p3bzsaJcPB0W3aeBlUbQYWCiTHqIK5qvfm1BJ9k2U5SAib
	 I3ctALxf8M9exnN+R4G58zT801Ec4fZ5QCvevURQ=
Date: Thu, 31 Dec 2026 11:03:17 +0100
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
Subject: Re: [PATCH v2 2/7] media: v4l2-isp: Hold v4l2-isp data in central
 struct
Message-ID: <azYnVy4h32Qd6l6q@zed>
References: <20261218-v4l2-isp-resume-v2-0-f0b5fb6c22ca@ideasonboard.com>
 <20261218-v4l2-isp-resume-v2-2-f0b5fb6c22ca@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261218-v4l2-isp-resume-v2-2-f0b5fb6c22ca@ideasonboard.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_020332_658626_47F623CC 
X-CRM114-Status: GOOD (  39.91  )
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

On Fri, Dec 18, 2026 at 09:26:19AM +0000, Daniel Scally wrote:
> Hold v4l2-isp related data in a new struct v4l2_isp to facilitate the
> easier use of driver-defined data in v4l2-isp itself. Provide a
> function to validate the driver's definition of data to make sure that
> we have everything that we need.
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> ---
> Changes in v2:
>
>         - None
> ---
>  drivers/media/v4l2-core/v4l2-isp.c | 41 ++++++++++++++++++++
>  include/media/v4l2-isp.h           | 79 ++++++++++++++++++++++++++++----------
>  2 files changed, 99 insertions(+), 21 deletions(-)
>
> diff --git a/drivers/media/v4l2-core/v4l2-isp.c b/drivers/media/v4l2-core/v4l2-isp.c
> index 8e6c2ef326aaa63e00332bcdac8ebdf6da059f44..a979c0690d19d9956a45657561b510546b3aa8c2 100644
> --- a/drivers/media/v4l2-core/v4l2-isp.c
> +++ b/drivers/media/v4l2-core/v4l2-isp.c
> @@ -13,6 +13,47 @@
>
>  #include <media/videobuf2-core.h>
>
> +int v4l2_isp_validate(struct v4l2_isp *isp)

This might seem like name nitpicking, but I would call this
v4l2_isp_init() and, looking at the rest of the patches, also
allocate the "reset" buffer at init time, which also gives a good
use of "dev" and max_size

> +{
> +	/* We require a device pointer for debugging purposes */
> +	if (!isp->dev)
> +		return -EINVAL;
> +
> +	/*
> +	 * We need to know how big the data member of the params buffer can get
> +	 */

All these comments seems a bit redundant

> +	if (!isp->params.max_size) {
> +		dev_err(isp->dev, "Missing parameters buffer size data\n");
> +		return -EINVAL;
> +	}
> +
> +	/* We need to know how many block types there are */
> +	if (!isp->params.num_block_types) {
> +		dev_err(isp->dev, "Missing number of block types\n");
> +		return -EINVAL;
> +	}
> +
> +	/* We need a pointer to some &struct v4l2_isp_params_block_type_info */
> +	if (!isp->params.types_info) {
> +		dev_err(isp->dev, "Missing block types info pointer\n");
> +		return -EINVAL;
> +	}
> +
> +	/*
> +	 * A block type with a size of zero is inherently invalid, so let's
> +	 * catch that early.
> +	 */
> +	for (unsigned int i = 0; i < isp->params.num_block_types; i++) {
> +		if (!isp->params.types_info[i].size) {
> +			dev_err(isp->dev, "Found block type info with 0 size\n");
> +			return -EINVAL;
> +		}
> +	}
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(v4l2_isp_validate);
> +
>  int v4l2_isp_params_validate_buffer_size(struct device *dev,
>  					 struct vb2_buffer *vb,
>  					 size_t max_size)
> diff --git a/include/media/v4l2-isp.h b/include/media/v4l2-isp.h
> index 7a54cf98c79af7a621fdc1f7098690ec7ccaa267..dc3e612ef79ea510ec1535f483fc16c6ec3d4569 100644
> --- a/include/media/v4l2-isp.h
> +++ b/include/media/v4l2-isp.h
> @@ -31,27 +31,6 @@ struct vb2_buffer;
>  #define v4l2_isp_buffer_size(max_size)			\
>  	(offsetof(struct v4l2_isp_buffer, data) + (max_size))
>
> -/**
> - * v4l2_isp_params_validate_buffer_size - Validate a V4L2 ISP buffer sizes
> - * @dev: the driver's device pointer
> - * @vb: the videobuf2 buffer
> - * @max_size: the maximum allowed buffer size
> - *
> - * This function performs validation of the size of a V4L2 ISP parameters buffer
> - * before the driver can access the actual data buffer content.
> - *
> - * After the sizes validation, drivers should copy the buffer content to a
> - * kernel-only memory area to prevent userspace from modifying it,
> - * before completing validation using v4l2_isp_params_validate_buffer().
> - *
> - * The @vb buffer as received from the vb2 .buf_prepare() operation is checked
> - * against @max_size and it's validated to be large enough to accommodate at
> - * least one ISP configuration block.
> - */
> -int v4l2_isp_params_validate_buffer_size(struct device *dev,
> -					 struct vb2_buffer *vb,
> -					 size_t max_size);
> -
>  /**
>   * struct v4l2_isp_params_block_type_info - V4L2 ISP params per-block-type info
>   * @size: the block type expected size
> @@ -73,6 +52,64 @@ struct v4l2_isp_params_block_type_info {
>  			      const struct v4l2_isp_block_header *block);
>  };
>
> +/**
> + * struct v4l2_isp - V4L2 ISP processing structure
> + * @dev: pointer to the &struct device associated with the ISP
> + * @params: sub-struct holding data related to the V4L2 ISP parameters
> + * @params.types_info: pointer to array of params block information structs
> + * @params.num_block_types: number of possible params block types
> + * @params.max_size: maximum size in bytes of the data member of
> + *		     &struct v4l2_isp_params_buffer
> + *
> + * The V4L2 ISP framework is designed to ease validation of parameter and
> + * statistic buffers queued to ISP device drivers. This struct holds references
> + * to driver-defined information designed to facilitate easy validation in a
> + * central source file. The intention is for an instance of the struct to be
> + * embedded within a driver specific struct and populated before validation and
> + * use through the v4l2-isp framework.o

If you like the init proposal, I would make the framework initialize
the fields with the passed in parameters

> + */
> +struct v4l2_isp {
> +	struct device *dev;
> +
> +	struct {
> +		const struct v4l2_isp_params_block_type_info *types_info;
> +		size_t num_block_types;
> +		size_t max_size;
> +	} params;
> +};
> +
> +/**
> + * v4l2_isp_validate - Set up a &struct v4l2_isp properly
> + * @isp: pointer to the &struct v4l2_isp to initialise
> + *
> + * This function validates that the members of @isp have been populated with
> + * information sufficient to allow it to be used with the v4l2-isp framework.

I think in kAPI documentation the most relevant part is describing
when a function is meant to be called.

> + *
> + * @return int

What int ? :)

> + */
> +int v4l2_isp_validate(struct v4l2_isp *isp);
> +
> +/**
> + * v4l2_isp_params_validate_buffer_size - Validate a V4L2 ISP buffer sizes
> + * @dev: the driver's device pointer
> + * @vb: the videobuf2 buffer
> + * @max_size: the maximum allowed buffer size
> + *
> + * This function performs validation of the size of a V4L2 ISP parameters buffer
> + * before the driver can access the actual data buffer content.
> + *
> + * After the sizes validation, drivers should copy the buffer content to a
> + * kernel-only memory area to prevent userspace from modifying it,
> + * before completing validation using v4l2_isp_params_validate_buffer().
> + *
> + * The @vb buffer as received from the vb2 .buf_prepare() operation is checked
> + * against @max_size and it's validated to be large enough to accommodate at
> + * least one ISP configuration block.
> + */
> +int v4l2_isp_params_validate_buffer_size(struct device *dev,
> +					 struct vb2_buffer *vb,
> +					 size_t max_size);
> +
>  /**
>   * v4l2_isp_params_validate_buffer - Validate a V4L2 ISP parameters buffer
>   * @dev: the driver's device pointer
>
> --
> 2.43.0
>
>

