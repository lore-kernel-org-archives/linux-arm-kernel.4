Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E90A606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CA3LSGuE;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=niW2By73
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SEq9xskj7HerziSzlI0UWx86AWYn9VDCP3qWZaSnk+A=; b=CA3LSGuE5f9rluxLt90F/VTWqV
	a4IvnMJvUb300nHKWScDJNbGlWWiST2mTngPF6ZfaDBE3jzVVTgfL/yTmtwRD3ES2lHdBXZXGCVPL
	SAXNjeLApifE7FPhf4JxRCdR33i+xXAxi6ZS7z7hTFR3FjFYK44zuDBWtgiVWBlh4jfhmh7tH5TIz
	pW8dqI3mOxzAh1bjovrSXwnVoZYXlN/IICDX++HgVXdUdJYh/oyR+rlgCPsop7k43XMEGDETO5cop
	74BiR9qJK3qT+Yzg7AKzlP2+Od1vi61raCqTeoGxSa6yxaKx9r9cvguhnWZ/36LMQgFlcQAkpLfKP
	QAH4p0rQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPTj-0000000HL2u-3ZDU;
	Fri, 04 Dec 2026 09:21:19 +0000
Received: from mgamail.intel.com ([192.198.163.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPTh-0000000HL1r-0VoF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:21:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796376078; x=1827912078;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=SEq9xskj7HerziSzlI0UWx86AWYn9VDCP3qWZaSnk+A=;
  b=niW2By73O1EVQvbkTVpOn9PpKJxltkgd4w2TCwIqQ7W3n4tdcyZLh6wd
   cDVflisfZOBk/L9z1M7AIAFxSeMspVxPQmubwbBS+2uUkGKS+0Jl2zPYK
   w9+DA4ZchTad6nVRLa+ugA+/k+j2HLLgCv5Tq0lzKGHH+GYR4WVY+S9rf
   8sf/r/p/q9QV5SMVPQSk8VnJz7g4n7XGzMlu4Sgf8v13KNGK22QOtQpx9
   Ot2MfpLkC97gdNWyCBP2DEhnreTohhbwQYi88V1ipmv4ua6eRaYgQAOfa
   p52o2GzN65OaHPPa0KbpGg589V+pVlVJT9N+/Z2fAdxe5PL984Pv+faVf
   w==;
X-CSE-ConnectionGUID: AZI2iLg/TBm0xdSazjfzwA==
X-CSE-MsgGUID: V0dpmkCbSkywlSchzIKO5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5258936"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5258936"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:21:17 -0800
X-CSE-ConnectionGUID: h9pA5QO8RnGRwZKZaZwGLQ==
X-CSE-MsgGUID: rcfEGG5PSsiml6aa5Jvfag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13843604"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:21:13 -0800
Date: Fri, 4 Dec 2026 11:21:11 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Maxime Ripard <mripard@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 5/8] iio: adc: at91_adc: use local struct device
 pointer in probe
Message-ID: <axKGB4dS8fKE8Jnq@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-5-bfa754299f54@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-at91-adc-v6-v6-5-bfa754299f54@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_012117_174327_C136F79C 
X-CRM114-Status: GOOD (  15.17  )
X-Spam-Score: -4.6 (----)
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 07:30:09PM +0200, Abdelnasser Hussein wrote:
> Convert the remaining &pdev->dev and &idev->dev uses in at91_adc_probe()
> to the local dev pointer, and pass sizeof(*st) to
> devm_iio_device_alloc().
> 
> Diagnostics that previously used &idev->dev now use the platform device.

Is this equivalent or not? It's unclear.

...

>  	if (st->caps->has_tsmr)
> -		ret = devm_request_irq(&pdev->dev, st->irq,
> +		ret = devm_request_irq(dev, st->irq,
>  				       at91_adc_9x5_interrupt, 0,
> -				       pdev->dev.driver->name, idev);
> +				       dev->driver->name, idev);
>  	else
> -		ret = devm_request_irq(&pdev->dev, st->irq,
> +		ret = devm_request_irq(dev, st->irq,
>  				       at91_adc_rl_interrupt, 0,
> -				       pdev->dev.driver->name, idev);
> +				       dev->driver->name, idev);
>  	if (ret)
>  		return ret;

Can be reshaped

	if (st->caps->has_tsmr)
		ret = devm_request_irq(dev, st->irq, at91_adc_9x5_interrupt, 0,
				       dev->driver->name, idev);
	else
		ret = devm_request_irq(dev, st->irq, at91_adc_rl_interrupt, 0,
				       dev->driver->name, idev);
	if (ret)
		return ret;

...

> -		return dev_err_probe(&pdev->dev, -EINVAL,
> +		return dev_err_probe(dev, -EINVAL,
>  				     "No startup time available.\n");

Can be a single line now.

		return dev_err_probe(dev, -EINVAL, "No startup time available.\n");

...

>  		ret = at91_adc_trigger_init(idev);
>  		if (ret < 0) {
> -			dev_err(&pdev->dev, "Couldn't setup the triggers.\n");
> +			dev_err(dev, "Couldn't setup the triggers.\n");

It should be dev_err_probe().

>  			at91_adc_buffer_remove(idev);
>  			return ret;
>  		}

...

>  	ret = iio_device_register(idev);
>  	if (ret < 0) {
> -		dev_err(&pdev->dev, "Couldn't register the device.\n");
> +		dev_err(dev, "Couldn't register the device.\n");

It should be dev_err_probe().

>  		goto error_iio_device_register;

And here is something fishy as we usually don't have goto:s in devm_*() enabled
probe. But if the order is followed, then we are okay.

>  	}

-- 
With Best Regards,
Andy Shevchenko



