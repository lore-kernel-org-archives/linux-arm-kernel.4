Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04584606A687
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 08:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DrQ0Onlg;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Egoq3/Jj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YQ7YAAvV6xo7YxO4qz0eeyZ/T7aUV9TtuX49S7oWZdU=; b=DrQ0OnlghAvfdaODXVlRnlhb+n
	N0gbLUj1KIRalVBla438niioDQ3E+f0/kLFp0F55Hbw0L6t+U05VvQQ3YTln7XM+u7n5PP9FOSyne
	NXMAyvQiylZlE9P38smT/GlPqKP9sCW8mR7rLaV5EE97z3EdraQ/062t9sdkqgDnZEqGI9PCYf2En
	fUxXO9z6bevcxjAIo5/Yfo0zoUF/hArJByaOLu0e24jbTk4teaPqvgzLwQjUi3PG0KIFkSj3k0N0G
	L0dgonlF6S9K55Jz/O+qaScawHff9Yg/l+NEU+aIbHfyz4+A8mfdAGF+LZmrswmprDtQtezhVGcC3
	WFLzF1sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjBEb-000000072FM-2gxA;
	Thu, 31 Dec 2026 08:10:05 +0000
Received: from [213.167.242.64] (helo=perceval.ideasonboard.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjBEY-000000072E9-18db;
	Thu, 31 Dec 2026 08:10:03 +0000
Received: from ideasonboard.com (unknown [93.65.100.155])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 68F75593;
	Thu, 31 Dec 2026 09:06:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1798704407;
	bh=v1PKe4RYKfqWbFvoAmsVaEsUi8dP6JSAUP+oN4IUoS8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Egoq3/Jj0LA1kQfVv+cxmWNgSNRZaxCTfl8gbWkbD9oJwmT49MYbH4EImChwI7xaH
	 Jxm3FgMYqbkNBQuGAMBd/3oMdaw0SWQMqfNax2EZGcw7hL7kq/puAxtt57w1rEGapK
	 5rVaE2hHTnAX1Fa1zDevVxYAhw1MKbGWnZHGW8to=
Date: Thu, 31 Dec 2026 09:09:44 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: Tomasz Figa <tfiga@chromium.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Dafna Hirschfeld <dafna@fastmail.com>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Heiko Stuebner <heiko@sntech.de>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 01/16] media: videobuf2: Set start_streaming_called
 after it's called
Message-ID: <azYNTniwz6Cw-RV3@zed>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
 <20261217-rkisp1-suspend-and-resume-v2-1-bcabd822c335@ideasonboard.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-1-bcabd822c335@ideasonboard.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_001002_464377_5C721397 
X-CRM114-Status: GOOD (  24.23  )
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

On Thu, Dec 17, 2026 at 09:41:25PM +0000, Daniel Scally wrote:
> Currently videobuf2 sets start_streaming_called immediately before it
> actually calls that operation in the queue's driver. We want to be
> able to check in a runtime_resume callback whether a queue is already
> streaming or not, but most .start_streaming() operations will call
> pm_runtime_resume() themselves to guarantee that the hardware is
> active. Setting start_streaming_called before it is actually called

I'm a bit confused here.

I thought this series is about system suspend/resume handling.
But here you seem to suggest that you're handling system resume
through the runtime_resume handler.

Looking ahead in the series I see

static const struct dev_pm_ops rkisp1_pm_ops = {
	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
	RUNTIME_PM_OPS(rkisp1_runtime_suspend, rkisp1_runtime_resume, NULL)
};

If you need special actions in system_resume, wouldn't it be better to
introduce a system_resume/suspend handler instead of using the
pm_runtime_force_ helpers ?

> therefore means we can't use vb2_start_streaming_called() to make
> that check.
>
> Instead, set start_streaming_called = 1 after actually calling the
> operation, and only if it's successful.
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> ---
> Changes in v2:
>
> 	- None
> ---
>  drivers/media/common/videobuf2/videobuf2-core.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
> index b0a6084f175733ddd0d8d399538f949266c8966d..cb4b5e818553a8007d000147843778e72d3753e7 100644
> --- a/drivers/media/common/videobuf2/videobuf2-core.c
> +++ b/drivers/media/common/videobuf2/videobuf2-core.c
> @@ -1779,11 +1779,12 @@ static int vb2_start_streaming(struct vb2_queue *q)
>  		__enqueue_in_driver(vb);
>
>  	/* Tell the driver to start streaming */
> -	q->start_streaming_called = 1;
>  	ret = call_qop(q, start_streaming, q,
>  		       atomic_read(&q->owned_by_drv_count));
> -	if (!ret)
> +	if (!ret) {
> +		q->start_streaming_called = 1;
>  		return 0;
> +	}
>
>  	q->start_streaming_called = 0;
>
>
> --
> 2.43.0
>
>

