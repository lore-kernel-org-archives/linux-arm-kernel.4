Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE20606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 08:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3PSplfHB;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=jB+wWGW5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+EOCE1hwKzD3aYj3oW5/wqDE9IhZg2xZds1sfXmGExg=; b=3PSplfHBZsW18bmoMx3iXu8pkM
	tJ2XTGSmnU3nt1HIc7nlypOSosC69vhRqRd41/VN7M5duv/cdBk8NOFnyayieSnW93cPInh/uc6ss
	ieogXb/ridGWTbjRFDIYIfF/Bh06LcGyZTislL6Cbvt9kSXvW57/H2LdG0R5l9onaUIKWLVRyXjuX
	USsKsClbXKcFhC1SocQDUJGNxY4XfQ+e4GLzfuLYpKttHedFUlsDwg2WHGsX8OA4AMsbSzZJvKDWO
	qNXOyQtBiakpnGXM2933nQxNveXpnXLm6y44uveranNRiCXI+nFBuxM/j4SwGr09UHOIVDuuzp0Lv
	P1XRoGTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjBIs-000000072Zd-1qUG;
	Thu, 31 Dec 2026 08:14:30 +0000
Received: from [213.167.242.64] (helo=perceval.ideasonboard.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjBIq-000000072YT-0MdX;
	Thu, 31 Dec 2026 08:14:29 +0000
Received: from ideasonboard.com (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id C31C9E91;
	Thu, 31 Dec 2026 09:11:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798704675;
	bh=uFCOJbzVk68/oXIfsad8UH0Qe9dHNAa8FlU3UrhvQk4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=jB+wWGW5g+9wApmlu5VKgHMGqNEfXSRWGQ3cdZUkYgfeWFBHwCuDErZtghIMfKmLu
	 oV5B1EfLKovZG00BIYXqF/m7+VdNshSS8Kzd6bEEAbZhJZI1UkjWEtYUyDR2+HEnKF
	 Ss0VBQs2piTixs0cLPe7IDxIWqtAOHLMhh4ND07c=
Date: Thu, 31 Dec 2026 09:14:12 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: Tomasz Figa <tfiga@chromium.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Dafna Hirschfeld <dafna@fastmail.com>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Heiko Stuebner <heiko@sntech.de>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 02/16] media: v4l2-device: Add struct v4l2_device.flags
Message-ID: <azYOYIwLkPR4mpvm@zed>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
 <20261217-rkisp1-suspend-and-resume-v2-2-bcabd822c335@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-2-bcabd822c335@ideasonboard.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_001428_300808_EFDEDCB0 
X-CRM114-Status: GOOD (  23.67  )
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

On Thu, Dec 17, 2026 at 09:41:26PM +0000, Daniel Scally wrote:
> Add a flags field to struct v4l2_device, along with a single flag

Why on the v4l2_device ? A single v4l2_device might be the parent of
multiple video_devices and subdevices, doesn't it ? They're not
guaranteed to have the same "direction".

What have I missed ?

> value that is designed to tell v4l2-async in which direction data
> flows for this v4l2 device so that it knows how to set up device
> links between subdevices connected using the async APIs.
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> ---
> Changes in v2:
>
> 	- Substituted "OUTPUT" for "PRODUCER" and "INPUT" for
> 	  "CONSUMER"
> ---
>  include/media/v4l2-device.h | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/include/media/v4l2-device.h b/include/media/v4l2-device.h
> index 25f69b1b8db03d077f7570471d5c6910fcafe110..a8873ecd90ad5ddc1134fcfedee543d6b19f4698 100644
> --- a/include/media/v4l2-device.h
> +++ b/include/media/v4l2-device.h
> @@ -15,6 +15,12 @@
>
>  struct v4l2_ctrl_handler;
>
> +/*
> + * Set this flag if this V4L2 device is primarily a consumer rather than a
> + * producer of data.
> + */
> +#define V4L2_DEVICE_FL_IS_CONSUMER			BIT(0)
> +
>  /**
>   * struct v4l2_device - main struct to for V4L2 device drivers
>   *
> @@ -30,6 +36,9 @@ struct v4l2_ctrl_handler;
>   * @ref: Keep track of the references to this struct.
>   * @release: Release function that is called when the ref count
>   *	goes to 0.
> + * @flags: device flags. Can be:
> + *   %V4L2_DEVICE_FL_IS_CONSUMER - Set this flag if this V4L2 device is mainly
> + *   a consumer rather than producer of data.
>   *
>   * Each instance of a V4L2 device should create the v4l2_device struct,
>   * either stand-alone or embedded in a larger struct.
> @@ -54,6 +63,7 @@ struct v4l2_device {
>  	struct v4l2_prio_state prio;
>  	struct kref ref;
>  	void (*release)(struct v4l2_device *v4l2_dev);
> +	u32 flags;
>  };
>
>  /**
>
> --
> 2.43.0
>
>

