Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47849606A686
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 18:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q9q9P092;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPrUStH6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gv5LPffEzLMvh4ku6BYdrljP4DffbreoLJx7bLVL3dA=; b=Q9q9P092mUbbn5
	M7yTwTIj93t5mp7vZV8wedjJdxY9Y5DRsYMVMrTasDx+M0LmjMXVkZdiOYKZwpwuAut1t/gFulM9T
	WsScROpExNzd+pQ6G72RQbSUu/xRVtBNa9yvdrhSkD7CO9N7suqgxsuW4pR4Yds3GqVjJGDWJNDKk
	I6w0IQ9PvyIsBquqO/tkFni9xgp25Xk1XRjnKpeHJdCYjj/wVsTIoY+fjdQrOmoBCRc7sKsWS4Ewe
	EAkG0TnUmI6Xb/SrwcYvYckP3W1AAuOZmIXvs/Di421nTYKZ+D26v4g3IfHkn2fpHtXVtb6SaCkR5
	bh4f208O6P95EVKVHVXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFZs-00000002jKo-3cml;
	Mon, 28 Dec 2026 18:36:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiFZr-00000002jKW-1xEu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 18:36:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E48D3602CA;
	Mon, 28 Dec 2026 18:36:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 580171F000D9;
	Mon, 28 Dec 2026 18:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482970;
	bh=gv5LPffEzLMvh4ku6BYdrljP4DffbreoLJx7bLVL3dA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SPrUStH6lDx5F+m/L6TkgVHhgi/AxEc52UHSE83NHgxUUPVR5NHq6owsnwb3lHTD4
	 XvVeFk8aF4MOw7jr1je+/glDvRP0uFwKXJ+ul2V81B8qesxXSXw6AwSMKVlcqcdye6
	 2Unv1gU7RrwHxuT4sUDJIQn13X8IeYmudUIDO3a7KSulHc8FBv0IejRfN0Gp7qDyrw
	 GN7xg1/7FXEqY0TQ3lOD4DYJMgsz6s0svAJ0uJpMVEdFt6qHVRcTvhsH1VHj06jTX7
	 BDVJQB/XH22ychE+oiirTbRIr1Yp+VAHqPXgpQaua+JNv2v5lzI6dPXd850cpkTkek
	 7uJIx/a6fJv4A==
Date: Mon, 28 Dec 2026 18:36:00 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Michal Simek
 <michal.simek@amd.com>, Conall O'Griofa <conall.ogriofa@amd.com>,
 <linux-iio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <git@amd.com>, Sai Krishna Potthuri
 <sai.krishna.potthuri@amd.com>
Subject: Re: [PATCH v7 1/4] iio: adc: xilinx-xadc: Add helper functions for
 the device setup
Message-ID: <20261228183600.46875319@jic23-hlaptop>
In-Reply-To: <20261221-togreg-v7-1-543f4ae2a589@amd.com>
References: <20261221-togreg-v7-0-543f4ae2a589@amd.com>
	<20261221-togreg-v7-1-543f4ae2a589@amd.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 11:56:51 +0530
Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com> wrote:

> Refactor the platform driver probe function by extracting device
> setup and configuration logic into reusable helper functions:
> xadc_device_setup(): handles IIO device allocation and basic setup
> xadc_device_configure(): handles device tree parsing and bipolar mask
> configuration
> 
> Move the bipolar channel mask calculation immediately after
> xadc_parse_dt(), as the channel information used to build
> the mask is populated there and remains unchanged before it is consumed.
> 
> This refactoring reduces code duplication and prepares for sharing the
> common setup logic between platform and I2C drivers.
> 
> Co-developed-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
> Signed-off-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
> Signed-off-by: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>

>  static void xadc_cancel_delayed_work(void *data)
>  {
>  	struct delayed_work *work = data;
> @@ -1293,15 +1355,19 @@ static int xadc_probe(struct platform_device *pdev)
>  
>  	ops = device_get_match_data(dev);
>  	if (!ops)
> -		return -EINVAL;
> +		return -ENODEV;
> +
> +	indio_dev = xadc_device_setup(dev, sizeof(*xadc), ops->type);
> +	if (IS_ERR(indio_dev))
> +		return PTR_ERR(indio_dev);
>  
>  	irq = platform_get_irq_optional(pdev, 0);
> -	if (irq < 0 && (irq != -ENXIO || !(ops->flags & XADC_FLAGS_IRQ_OPTIONAL)))
> +	if (irq == -EPROBE_DEFER)
>  		return irq;
I didn't notice, but sashiko did.  This path is needed as it's negative and definitely
not ENXIO so will return anyway in the next condition. 

https://sashiko.dev/#/patchset/20261221-togreg-v7-0-543f4ae2a589%40amd.com

It also points out an issue with owners in the next patch and some other stuff
that needs cleaning up around headers.  I didn't check all of them but definitely
some good feedback in there.


>  
> -	indio_dev = devm_iio_device_alloc(dev, sizeof(*xadc));
> -	if (!indio_dev)
> -		return -ENOMEM;
> +	if (irq < 0)
> +		if (irq != -ENXIO || !(ops->flags & XADC_FLAGS_IRQ_OPTIONAL))
> +			return irq;
>  
>  	xadc = iio_priv(indio_dev);
>  	xadc->ops = ops;
>


