Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F315E606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 13:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MSD+LGwu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmB03H9z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fwqDBSItOw2Hpmaa0AwAb7JdtjGq43QYjqwySVdpOyI=; b=MSD+LGwuxRJ5S2
	yHd2KlOZEOtT55alr2WW/AsUSDxT2I7n08vIfhiexNf/OU7rOZVX3hyvt9NQPWtBYpyMVPRwyfAZ4
	jBbZTDkYtzKgjfoW9MarsBaqEnJO8vWmqwJSakxacaf9Z2aXTMhUU/z0qtDczbqZLj9638lnrK4cj
	SEWnTt785kfeaBeT9EYPV5IfyxIVV7l9uH+xPBNzJRAf/YaNudSptK+LNCHedpuAflbVwcpSI9Fgr
	M8YeeS83DvsD81CfAv1pGINlpwRTS0bf6zD5+xvwDaA7lD8DW9X9ymRtcEYKcFreM770DcFP1oh1X
	IsrEyqCiYAQ991OaSpGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzKG-00000002ZJM-1JYs;
	Sat, 02 Jan 2027 13:39:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjzKF-00000002ZJG-0YSA
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 13:39:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D537443A02;
	Sat,  2 Jan 2027 13:39:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7411F000C4;
	Sat,  2 Jan 2027 13:39:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798897154;
	bh=fwqDBSItOw2Hpmaa0AwAb7JdtjGq43QYjqwySVdpOyI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PmB03H9zOHyi8cUTa592hkKA70WCpEJk13iAk4U6/nkbVs6yhm8x2pMKEdQpvO7Uj
	 9M45SfjIcrPA53lqdnaDd0+Y0g0A7W39SuYTvCjYuo/cm/r24MhHWeEcZ3m2bTU3h2
	 GLorL7MIMc+W+4+/hupBrucKhKMBzNSnXtTQXRJnb36wrG4Gu0FGLKb8JAK9gkW4ak
	 Ll/UiuxZmLCw9f08+ZUrWp9iHP3Ld8r873V7vrvsCDNBOrzc9P7cwAmcv3juxnSPz+
	 IHrpuLg2aWAp35YljrtKL5SmGHPIhHFqzkXZFNnpYqNfyplZ4F4EBJ3ceDMO2+L1mM
	 sjHPE2mSzDffA==
Date: Sat, 2 Jan 2027 13:39:04 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Haibo Chen <haibo.chen@nxp.com>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
 <s.hauer@pengutronix.de>, linux-iio@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] iio: adc: imx93: handle runtime resume errors
Message-ID: <20270102133904.0529b187@jic23-hlaptop>
In-Reply-To: <20270101074555.110-2-liu1298662399@gmail.com>
References: <20270101074555.110-1-liu1298662399@gmail.com>
	<20270101074555.110-2-liu1298662399@gmail.com>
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri,  1 Jan 2027 11:45:54 +0400
Jiawen Liu <liu1298662399@gmail.com> wrote:

> An SCMI IPG clock error can make the i.MX95 ADC runtime resume
> fail. A raw read still starts a conversion, and remove still accesses
> registers and releases resources that the failed resume may have
> released already.
> 
> Enable runtime PM before IIO registration. Stop raw reads on resume
> failure, and avoid a second powered-resource teardown in remove. On
> registration failure, clear the PM active-child state after shutdown.
> 
> AI helped review and draft the changes. QEMU injected resume failure
> into read and remove; no ADC was tested.

This belongs below the ---

Various comments below. Similar applies to the next patch so I'll leave
reviewing that for v2.

This runtime pm stuff is tricky and I keep meaning to try and write
up some general notes on preferred patterns for typical IIO flows, but
to much review to do so I never get time :(


> 
> Fixes: 7d02296ac8b8 ("iio: adc: add imx93 adc support")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
> ---
> 
> diff --git a/drivers/iio/adc/imx93_adc.c b/drivers/iio/adc/imx93_adc.c
> index 1ced0c59609c..e231da42129e 100644
> --- a/drivers/iio/adc/imx93_adc.c
> +++ b/drivers/iio/adc/imx93_adc.c
> @@ -255,7 +255,10 @@ static int imx93_adc_read_raw(struct iio_dev *indio_dev,
>  
>  	switch (mask) {
>  	case IIO_CHAN_INFO_RAW:
> -		pm_runtime_get_sync(dev);
> +		ret = pm_runtime_resume_and_get(dev);
> +		if (ret < 0)
> +			return ret;
> +
>  		mutex_lock(&adc->lock);
>  		ret = imx93_adc_read_channel_conversion(adc, chan->channel, val);
>  		mutex_unlock(&adc->lock);
> @@ -314,6 +317,7 @@ static int imx93_adc_probe(struct platform_device *pdev)
>  	struct imx93_adc *adc;
>  	struct iio_dev *indio_dev;
>  	struct device *dev = &pdev->dev;
> +	bool pm_active = false;
>  	int ret;
>  
>  	indio_dev = devm_iio_device_alloc(dev, sizeof(*adc));
> @@ -379,20 +383,25 @@ static int imx93_adc_probe(struct platform_device *pdev)
>  
>  	imx93_adc_config_ad_clk(adc);
>  
> +	ret = pm_runtime_set_active(dev);
> +	if (ret)
> +		goto error_adc_power_down;
> +	pm_active = true;
> +	pm_runtime_set_autosuspend_delay(dev, 50);
> +	pm_runtime_use_autosuspend(dev);
> +	pm_runtime_enable(dev);
This stuff is fiddly. Sashiko had some views
https://sashiko.dev/#/patchset/20270101074555.110-1-liu1298662399%40gmail.com

The first one about a plausible runtime suspend mid way through iio_device_register()
seems unlikely but it is possible and the suggested status check would prevent
it (better than holding a reference which was the other suggestion).


> +
>  	ret = iio_device_register(indio_dev);
>  	if (ret) {
>  		dev_err_probe(dev, ret,
>  			      "Failed to register this iio device.\n");
> -		goto error_adc_power_down;
> +		goto error_pm_disable;
>  	}
>  
> -	pm_runtime_set_active(dev);
> -	pm_runtime_set_autosuspend_delay(dev, 50);
> -	pm_runtime_use_autosuspend(dev);
> -	pm_runtime_enable(dev);
> -
>  	return 0;
>  
> +error_pm_disable:
> +	pm_runtime_disable(dev);
>  error_adc_power_down:
>  	imx93_adc_power_down(adc);
>  error_free_adc_irq:
> @@ -401,6 +410,8 @@ static int imx93_adc_probe(struct platform_device *pdev)
>  	clk_disable_unprepare(adc->ipg_clk);
>  error_regulator_disable:
>  	regulator_disable(adc->vref);
> +	if (pm_active)
> +		pm_runtime_set_suspended(dev);

This ordering strongly + flag implies that the set active should be earlier in the probe()
routine such that there is no need for the pm_active flag.

>  
>  	return ret;
>  }
> @@ -410,18 +421,25 @@ static void imx93_adc_remove(struct platform_device *pdev)
>  	struct iio_dev *indio_dev = platform_get_drvdata(pdev);
>  	struct imx93_adc *adc = iio_priv(indio_dev);
>  	struct device *dev = adc->dev;
> +	int ret;
>  
>  	/* adc power down need clock on */
> -	pm_runtime_get_sync(dev);
> +	ret = pm_runtime_resume_and_get(dev);
> +	if (ret < 0)
> +		dev_warn(dev, "Failed to resume ADC for removal: %d\n", ret);

It's an error so dev_err() even though trying to muddle on.

>  
>  	pm_runtime_disable(dev);
> -	pm_runtime_put_noidle(dev);
> +	if (ret >= 0)

I think we can drop these conditionals. The worst that should happen is
an error print and things are already wrong...

I don't really mind prints from this, or clk or regulator under those
circumstances.  An alternative is to just check the status to see if it
is runtime suspended or not.  It can get a bit fiddly but there have
been recent IIO examples doing this and it ends up neater than this.
Sashiko called out that this was probably the way to go as well.


The clock one is the biggest pain here as in theory might disable a clock
someone else is using.  If you want to keep this basic scheme then at least
use a bool for is_resumed rather than using ret through so many lines of code.

Jonathan


> +		pm_runtime_put_noidle(dev);
>  
>  	iio_device_unregister(indio_dev);
> -	imx93_adc_power_down(adc);
> +	if (ret >= 0)
> +		imx93_adc_power_down(adc);
>  	free_irq(adc->irq, adc);
> -	clk_disable_unprepare(adc->ipg_clk);
> -	regulator_disable(adc->vref);
> +	if (ret >= 0) {
> +		clk_disable_unprepare(adc->ipg_clk);
> +		regulator_disable(adc->vref);
> +	}
>  }
>  
>  static int imx93_adc_runtime_suspend(struct device *dev)
> 


