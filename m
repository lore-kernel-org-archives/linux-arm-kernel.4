Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22081606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iBvQL5Oj;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CkkLXKIK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6bVYyrU1jqbwJ5y61VF2KjF6Aw00qnpO/L7X0TbBsOQ=; b=iBvQL5Oj2MagUG1W7QLI4v4ub9
	zD94N3ZhSSrQ+/Dstn4WJCEgqwa2wAqo+BVsKesVtfjEe+NKiicA2tXhCfpl6uK+gDXLcRJQdlOLp
	428iPMSqsQimtH5yHey13ZVdTROjlGm1d8jkAGeboTZtVhPSUW5Zd2ds4bFXgK21yGYu7RmU5YntX
	0i0ERKmmwIgxhLnTi+W6LSBF+8MW8M4zy8OyXYl7QxeXmBkf5kTdjiO8nyinyd+3EX1i0JRkUMsiB
	XBXNMnWO8w2NlfSQMBwrtOJXQXqgZqXxEPzTRPct4vDkPffi7Sy6MMuN8MmZME1Srf82ypopIt3eD
	0mP8WoWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAzx-0000000FVzH-0UiP;
	Thu, 03 Dec 2026 17:53:37 +0000
Received: from mgamail.intel.com ([192.198.163.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAzr-0000000FVwa-0XJa
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:53:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796320411; x=1827856411;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=6bVYyrU1jqbwJ5y61VF2KjF6Aw00qnpO/L7X0TbBsOQ=;
  b=CkkLXKIKAtm0ydJoNV4BMLHlINeuDiyJEjiXqcIjk4DV5xwFquf0Ra9e
   5nTAlx+a+Mnkn7IsLZE5EbvfAzFGYmSAYGTG/5AdsBUIXTfuNjHuuTNyr
   6X8v02LoxA+/J+1+cyaMRpo/ce1udc5HkDYtJKDWaxyMDB6j38PLJUHAF
   dbx9ovLW8h7see5o6SFo7dThKl7uH17dhbsKosroOITJ4m/y4+y/iuGMs
   AY79zI9O49C6mwF9w4EwqiOOdkTnR9cK+L8Y/jBzSJM68Xx8KC/eHhigG
   snq17QStAkEPjsinQTUuH/zI90aVi+88zTeFjSOAN6fXJ1ltLGuWo7cEB
   Q==;
X-CSE-ConnectionGUID: a78gb9HDSXS6DztI08AcvA==
X-CSE-MsgGUID: zlL1y7hfR9eBsLHAIznmVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5307291"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5307291"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:53:30 -0800
X-CSE-ConnectionGUID: H0BYV59tR5+ezQM69Wutdw==
X-CSE-MsgGUID: 7xg6oL1IRcS1nd4WT6+Dqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13903426"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:53:26 -0800
Date: Thu, 3 Dec 2026 19:53:23 +0200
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
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v6 1/8] iio: adc: at91_adc: skip unpopulated triggers on
 teardown
Message-ID: <axGsk_NzsAqWB9ZJ@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-1-bfa754299f54@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-at91-adc-v6-v6-1-bfa754299f54@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_095331_185570_60329B25 
X-CRM114-Status: GOOD (  14.78  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 07:30:05PM +0200, Abdelnasser Hussein wrote:
> at91_adc_trigger_init() and at91_adc_trigger_remove() iterate over all
> st->trig entries.  External trigger slots remain NULL when
> "atmel,adc-use-external-triggers" is absent, so skip them in both
> teardown loops.
> 
> Keep this as a minimal stable-backportable fix; the devm conversion later
> in the series removes this teardown code.

...

>  error_trigger:
>  	for (i--; i >= 0; i--) {
> +		/*
> +		 * iio_trigger_unregister() is intentionally not NULL-aware so
> +		 * unregistering an unallocated trigger fails loudly.
> +		 */

No, this comment should be in the kernel-doc for iio_trigger_unregister().

> +		if (!st->trig[i])
> +			continue;

Then it will automatically explains this check.

>  		iio_trigger_unregister(st->trig[i]);
>  		iio_trigger_free(st->trig[i]);
>  	}

...

>  	for (i = 0; i < st->caps->trigger_number; i++) {
> +		/*
> +		 * iio_trigger_unregister() is intentionally not NULL-aware so
> +		 * unregistering an unallocated trigger fails loudly.
> +		 */
> +		if (!st->trig[i])
> +			continue;
> +
>  		iio_trigger_unregister(st->trig[i]);
>  		iio_trigger_free(st->trig[i]);
>  	}

Same here.

-- 
With Best Regards,
Andy Shevchenko



