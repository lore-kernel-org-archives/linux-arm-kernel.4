Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC2B606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 12:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OUpHdkoP;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SbuCuLFz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LMKkb39Jb9Vr3E5i/VAaZc2yO3gcI/rXXsWoRU12EA4=; b=OUpHdkoPEc9wnrhyWClZt8eSv1
	sZVEAiFzBTm8328/0NsZfUacehUgGfIi7+T+AGuS++MwuuXFzYIvRWOLGYKrcyZHnoUMmNFTT9mPv
	4izg9OhSBtJLQT8NASBMfFFv7LAFyfd6+nbBHQJBe0MDTvsc+cA2/EJwaLMntQyZrFtRwf3dYr4M8
	Vv342mQ7HdcPD1/Ui35YYvMqsUa5VQa1SMQF4np1HfH/McSjtVE8FWdUdNhPkbWn3WxrY9dP4OuRt
	P8RWeRkC1K2mRouJMgam5QXG6AD4nN1dpflz6rgMg/yWJfQDf7dzSXsJIz3ItYBmyUDrINc/Ct8PW
	TyGXXpIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0Cq-00000004T8y-2lfr;
	Mon, 30 Nov 2026 12:10:04 +0000
Received: from mgamail.intel.com ([192.198.163.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0Cn-00000004T7n-0XOy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 12:10:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796040601; x=1827576601;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LMKkb39Jb9Vr3E5i/VAaZc2yO3gcI/rXXsWoRU12EA4=;
  b=SbuCuLFz8ih1EfndovJyUZx0zsLDONAodvmpJaaTdVXT5wi9AvpV+NNG
   AQKFnKl9ubK/t56ZwPKNwiTkYBSZmbeVIaRPRFavHugWMS7yuxbDlKXqO
   c2eTR4aTylXNBAFxdoYJWCkGpjZwuYULRYXYACV8Eho1Z5i3hlspbwbG4
   4kycqnVHvVb/gJ269riL3XINJ4z9BrLxbQYTtl8Kz+ALGce5KDelKcKkz
   b+hn+MGkmyAQCDwfsH+al+RZ5EWXOqi1kyPR9Uamb9HCzl7RRkOaERYae
   qzQXv/fdv4WsnZUx1L21+aOzhlVJjuTBLWJSjN4LgNQc75tiU5Yt3gtXR
   Q==;
X-CSE-ConnectionGUID: kTHO0BygSMSGwJhBV+yEcg==
X-CSE-MsgGUID: jfLmolfuR7GcbHtbI4euuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4717300"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4717300"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:09:58 -0800
X-CSE-ConnectionGUID: Np57e2jgT+yN6W4MKZGYmg==
X-CSE-MsgGUID: 5Yb2aGFBSj2w5a3ubHcTmw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12916365"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:09:50 -0800
Date: Mon, 30 Nov 2026 14:09:48 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Tony Lindgren <tony@atomide.com>, Vignesh R <vigneshr@ti.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Linus Walleij <linusw@kernel.org>, linux-i2c@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	linux-omap@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, Peng Fan <peng.fan@nxp.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v2] i2c: Convert to subsys_platform_driver()
Message-ID: <aw1njOD_dy9RH0XC@ashevche-desk.local>
References: <20261130-i2c-subsys-v2-1-54bc7dcd0bee@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-i2c-subsys-v2-1-54bc7dcd0bee@nxp.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_041001_209429_0ACE8F67 
X-CRM114-Status: GOOD (  11.82  )
X-Spam-Score: -4.2 (----)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 04:08:08PM +0800, Peng Fan wrote:
> 
> Replace the open-coded subsys_initcall()/module_exit() platform driver
> registration with subsys_platform_driver().
> 
> No functional change.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

...

>  };
> -

Not sure above removal of this blank line (since we have a comment),
but it's not a big deal either.

>  /* I2C may be needed to bring up other drivers */
> +subsys_platform_driver(davinci_i2c_driver);

...


> +++ b/drivers/i2c/busses/i2c-omap.c

> +++ b/drivers/i2c/busses/i2c-pnx.c

Ditto.

-- 
With Best Regards,
Andy Shevchenko



