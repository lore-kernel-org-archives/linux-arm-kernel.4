Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B5DB606A6AD
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 09:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YFaejpfK;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Xj4Ijeu2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZabCYEWHUsQ7QKXaR6GEsbJobL2dMyrRJy5CcJn3rEw=; b=YFaejpfKp5XeCdZLPE1YoWK54Q
	Pc/8vPpM1a5G3htuIPxbwKMCOWMbKF6FuspAsQasBhSTPS/P9j93jclRPRo0Z7k4Ks9xC1usWb7Y2
	KrQeZrLLTxQS82Y/Hbd0cljHl9qDZDWrChyNf/aXSGWHO2VJZFyzwqWMtsHcuNxry6vHe+YGDyW3l
	pkxaHrweko3HKWmrtN5FRUXUIbh6mJ0aS2lyH2+RSJDQbUSGe2tQ8jkoQxYtVhoM/dNB4YxX/2Uif
	cYdQjYLn/XgBNo9nc5HwFYYAX1pSUq65ikTYg2hV0TheVGBBnvpZ7QvLH3hPPuahH/kyQK06Q+RPw
	5ZtOnfCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCCR-000000076LZ-4AaK;
	Thu, 31 Dec 2026 09:11:55 +0000
Received: from [213.167.242.64] (helo=perceval.ideasonboard.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCCP-000000076Kt-3hE8;
	Thu, 31 Dec 2026 09:11:55 +0000
Received: from ideasonboard.com (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 0262A593;
	Thu, 31 Dec 2026 10:08:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798708121;
	bh=KC88Zaslc6NRtQJtOsYUxXiISUvzQ/nzlf7D9PrFzRk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Xj4Ijeu27/PCDo37LpGkvLKvXasK1X740xtQbGHAX3BxFGTvj6OhQV3lJ56z7Umwt
	 7ZLJZrgiEDcaNZ6DelcF1aayFzmZgge2GYMj9X8W6TyaL1+P9UvndMabsnB7O9VLI5
	 tTHQgz/a6KxA4DFghVCXdeu+cgvH5PdE+F34LgFE=
Date: Thu, 31 Dec 2026 10:11:38 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: Tomasz Figa <tfiga@chromium.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Dafna Hirschfeld <dafna@fastmail.com>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Heiko Stuebner <heiko@sntech.de>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 03/16] media: v4l2-async: Add devlinks between
 notifier and async subdevices
Message-ID: <azYVYe8Lnp_2vGx7@zed>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
 <20261217-rkisp1-suspend-and-resume-v2-3-bcabd822c335@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-3-bcabd822c335@ideasonboard.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_011154_102827_ECF19BB5 
X-CRM114-Status: GOOD (  39.90  )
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

On Thu, Dec 17, 2026 at 09:41:27PM +0000, Daniel Scally wrote:
> When we suspend devices with a live stream running the ordering of
> the Power Management .suspend() and .resume() callbacks is important.
> We expect that the 'main' driver will stop the stream in its own
> .suspend() and restart it in .resume(), which means that it needs to
> be first to stop and last to start to ensure that the other devices
> in the pipeline are fully available when those callbacks run.
>

Am I correct that you envision a system suspend/resume cycle to go
through a chaining of enable/disable_streams() calls from the "main"
driver down to the leaves (the sensor in this case).

In other words, we don't expect each driver in the pipeline to
register its own system suspend/resume handler but rather only the
"main" driver to do that and a suspend/resume it triggers a call chain
of disable/enable_streams respectively ?

If that's the case then I see why it is convenient: you don't need to
convert any other driver in the pipeline as long as all of them
correctly runtime suspend/resume in their disable/enable_streams
callbacks.

if that's the case, and you only have the "main" driver that registers
a system suspend/resume handler, and the pipeline streamoff/streamon
is handled by chaining disable/enable_streams calls, what do you need
a device link for ?

> To facilitate this, add device links between the async subdevices and
> their associated notifier immediately before calling .complete(). The
> new V4L2_DEVICE_FL_IS_CONSUMER flag is checked, and in that case the
> consumer and supplier of the device link are reversed.
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> ---
> Changes in v2:
>
> 	- Corrected the parameter to the recursive function call in
> 	  v4l2_async_nf_remove_device_links()
> 	- Don't try to create links where the supplier and consumer
> 	  device are the same
> 	- Added DL_FLAG_STATELESS and DL_FLAG_PM_RUNTIME

As media devices such as csi-2 receivers and sensors that compose the
media pipeline do not need special actions for system suspend/resume we
only handle their runtime suspend/resume states.

Given that we expect runtime suspend/resume of the peripheral to
happen in disable/enable_streams, and the main driver propagate those
calls along the pipeline at system suspend/resume time, what do you
DL_FLAG_PM_RUNTIME for ?

> ---
>  drivers/media/v4l2-core/v4l2-async.c | 112 +++++++++++++++++++++++++++++++++++
>  1 file changed, 112 insertions(+)
>
> diff --git a/drivers/media/v4l2-core/v4l2-async.c b/drivers/media/v4l2-core/v4l2-async.c
> index 460bf3dbbb88264fa63e3808d323d26861c873f5..96ff9603b823aa2627a77158f5d503d36b8f9337 100644
> --- a/drivers/media/v4l2-core/v4l2-async.c
> +++ b/drivers/media/v4l2-core/v4l2-async.c
> @@ -273,6 +273,112 @@ v4l2_async_nf_can_complete(struct v4l2_async_notifier *notifier)
>  	return true;
>  }
>
> +static void v4l2_async_nf_remove_device_links(struct v4l2_async_notifier *notifier)
> +{
> +	struct v4l2_async_connection *asc;
> +
> +	list_for_each_entry(asc, &notifier->done_list, asc_entry) {
> +		struct v4l2_async_notifier *subdev_notifier =
> +			v4l2_async_find_subdev_notifier(asc->sd);
> +		struct device *consumer, *supplier;
> +		struct v4l2_device *v4l2_dev;
> +
> +		v4l2_dev = v4l2_async_nf_find_v4l2_dev(notifier);
> +
> +		if (v4l2_dev->flags & V4L2_DEVICE_FL_IS_CONSUMER) {
> +			consumer = asc->sd->dev;
> +			supplier = notifier_dev(notifier);
> +		} else {
> +			consumer = notifier_dev(notifier);
> +			supplier = asc->sd->dev;
> +		}
> +
> +		device_link_remove(consumer, supplier);
> +
> +		if (subdev_notifier)
> +			v4l2_async_nf_remove_device_links(subdev_notifier);
> +	}
> +}
> +
> +static int __v4l2_async_nf_create_device_links(struct v4l2_async_notifier *notifier)
> +{
> +	struct v4l2_async_connection *asc;
> +	struct device_link *link;
> +	int ret;
> +
> +	list_for_each_entry(asc, &notifier->done_list, asc_entry) {
> +		struct v4l2_async_notifier *subdev_notifier =
> +			v4l2_async_find_subdev_notifier(asc->sd);
> +		struct device *consumer, *supplier;
> +		struct v4l2_device *v4l2_dev;
> +
> +		if (asc->match.type != V4L2_ASYNC_MATCH_TYPE_FWNODE)
> +			continue;
> +
> +		/*
> +		 * The following two checks shouldn't be possible, but better
> +		 * safe than oopsing.
> +		 */
> +		if (!asc->sd) {
> +			dev_err(notifier_dev(notifier),
> +				"async connection with null sd\n");
> +			return -EINVAL;
> +		}
> +
> +		if (!asc->sd->dev) {
> +			dev_err(notifier_dev(notifier),
> +				"async connection with null device\n");
> +			return -EINVAL;
> +		}
> +
> +		v4l2_dev = v4l2_async_nf_find_v4l2_dev(notifier);
> +
> +		if (v4l2_dev->flags & V4L2_DEVICE_FL_IS_CONSUMER) {
> +			consumer = asc->sd->dev;
> +			supplier = notifier_dev(notifier);
> +		} else {
> +			consumer = notifier_dev(notifier);
> +			supplier = asc->sd->dev;
> +		}
> +
> +		/* An odd situation, but one observed in the wild */
> +		if (consumer == supplier)
> +			continue;
> +
> +		link = device_link_add(consumer, supplier,
> +				       DL_FLAG_STATELESS | DL_FLAG_PM_RUNTIME);
> +		if (!link)
> +			return -EINVAL;
> +
> +		if (subdev_notifier) {
> +			ret = __v4l2_async_nf_create_device_links(subdev_notifier);
> +			if (ret) {
> +				device_link_del(link);
> +				return ret;
> +			}
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static int v4l2_async_nf_create_device_links(struct v4l2_async_notifier *notifier)
> +{
> +	int ret;
> +
> +	if (!notifier->v4l2_dev) {
> +		dev_err(notifier_dev(notifier),
> +			"v4l2-async: tried to create devlinks for sub-notifier\n");
> +		return -EINVAL;
> +	}
> +
> +	ret = __v4l2_async_nf_create_device_links(notifier);
> +	if (ret)
> +		v4l2_async_nf_remove_device_links(notifier);
> +
> +	return ret;
> +}
> +
>  /*
>   * Complete the master notifier if possible. This is done when all async
>   * sub-devices have been bound; v4l2_device is also available then.
> @@ -281,6 +387,7 @@ static int
>  v4l2_async_nf_try_complete(struct v4l2_async_notifier *notifier)
>  {
>  	struct v4l2_async_notifier *__notifier = notifier;
> +	int ret;
>
>  	/* Quick check whether there are still more sub-devices here. */
>  	if (!list_empty(&notifier->waiting_list))
> @@ -305,6 +412,10 @@ v4l2_async_nf_try_complete(struct v4l2_async_notifier *notifier)
>  	if (!v4l2_async_nf_can_complete(notifier))
>  		return 0;
>
> +	ret = v4l2_async_nf_create_device_links(notifier);
> +	if (ret)
> +		return ret;
> +
>  	dev_dbg(notifier_dev(__notifier), "v4l2-async: complete\n");
>
>  	return v4l2_async_nf_call_complete(notifier);
> @@ -494,6 +605,7 @@ v4l2_async_nf_unbind_all_subdevs(struct v4l2_async_notifier *notifier)
>  		if (subdev_notifier)
>  			v4l2_async_nf_unbind_all_subdevs(subdev_notifier);
>
> +		device_link_remove(notifier_dev(notifier), asc->sd->dev);
>  		v4l2_async_unbind_subdev_one(notifier, asc);
>  	}
>
>
> --
> 2.43.0
>
>

