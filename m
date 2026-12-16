Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE33606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 17:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nJED+AD9;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LoK9l4/9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1Ey0FZZ1UctZ4ELRS7VirgvYK9F7PIe4dMKXyPf3T5k=; b=nJED+AD9MVubf9FSuJtT+BDRVj
	mtX85Hu2FNwoLlg2ftSDQ7pIhlZ5B9rHhY+Uaorw+4dIWGQQbDYO9qicPQgN2WKLKNEX8bI5xeKBR
	scPfyw1FBigNfh9uDNAq/O6fafdEx7i9pDvf7A9QSA9g9JVWFXSkuEBIaEgf0xCMAI/aqa3m14pzi
	c/amCTEEwUrifEJNUlTEhAU3RApaJn6VFQj4hNOoP2kIWx1aTSv4VR16HJtWYK76V0YDaK7wbwfQu
	U362DpQHqXywx53q3L1fG10coz6/OuKCXMg3KS/NhpmG4+UrwFa1vfxWc++DCsi+/4QgaCWcK0fPK
	kDKdyVqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdt9t-0000000EgBt-1YsU;
	Wed, 16 Dec 2026 17:51:21 +0000
Received: from mgamail.intel.com ([198.175.65.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdt9p-0000000EgBP-42B0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 17:51:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797443478; x=1828979478;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1Ey0FZZ1UctZ4ELRS7VirgvYK9F7PIe4dMKXyPf3T5k=;
  b=LoK9l4/9VPt8yXxuaaHMZt+hGllXr2PbYxE+nJdKUbb3pt7zkx6yRqtf
   yO7b2STWVXXC80YeRCBjtZoEYbQWb/4JaZO/mN9CZ1ISOvQYBvjOV4s90
   e37WTn91IBvEEqHGMK6f6nt6dzzrAXAMmHL+Lfp9E1K5a6Zxf9TvdKT6G
   ZjDhxSYzIcYDxWWzDbNKTQpODU5KshOs0FAVIMMvQu57/UsQoAi7ObYUU
   hjXZsO1qe2WJ0FMZu3Loq44XYWoLORMTYE+a/5vzuAcKCHh866GU/Vyci
   S8LR6u1P9vTUmmGK4mErRngjWpCnnLpAiFh69f/PyXTW887dsai7nQE4V
   w==;
X-CSE-ConnectionGUID: mGHVIQFuSd2kXLjpACJiYQ==
X-CSE-MsgGUID: f+1Pa7ozR/aefORQMhlzgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6459436"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6459436"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:51:17 -0800
X-CSE-ConnectionGUID: iuRKeFo6R5mNsEvkOHJx7w==
X-CSE-MsgGUID: ZanrZUbYRP6uPfYEBbTUrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17576729"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:51:14 -0800
Date: Wed, 16 Dec 2026 19:51:12 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Varshini Rajendran <varshini.rajendran@microchip.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	Eugen Hristev <ehristev@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] iio: adc: at91-sama5d2_adc: skip the touch mask for
 unsupported devices
Message-ID: <ayLPkMtny344Rsj3@ashevche-desk.local>
References: <20261216120806.1636329-1-varshini.rajendran@microchip.com>
 <20261216120806.1636329-2-varshini.rajendran@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216120806.1636329-2-varshini.rajendran@microchip.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_095118_077090_5F2B8889 
X-CRM114-Status: GOOD (  15.04  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 05:38:05PM +0530, Varshini Rajendran wrote:
> The SAMA7G5 and SAMA7D65 ADCs have no resistive touchscreen interface
> (no TSMR, XPOSR, YPOSR or PRESSR registers), so their platform data
> leaves touch_chan_x/y/p at 0. Probe still sets those indices in
> touch_st.channels_bitmask, which puts bit 0 there, and the driver then
> treats buffered capture of channel 0 as touchscreen use:
> 
> - channel 0 alone: at91_adc_current_chan_is_touch() returns true, the
>   buffer takes the touchscreen path and at91_adc_configure_touch() writes
>   the touchscreen settings to layout->TSMR, which is not defined for these
>   SoCs and so is offset 0x00, the control register CR. No data is
>   delivered.
> - channel 0 with any other channel: at91_adc_update_scan_mode() rejects
>   the mix of "touch" and regular channels with -EINVAL.
> 
> The same happens whenever the lower max_index + 1 bits of the scan mask
> are empty, e.g. for the temperature channel (scan index 31) with the
> timestamp.
> 
> Add a touch_supported flag, set it for SAMA5D2, and disable for
> unsupported devices - SAMA7G5 and SAMA7D65.

...

> struct at91_adc_platform {

>  	unsigned int				touch_chan_x;
>  	unsigned int				touch_chan_y;
>  	unsigned int				touch_chan_p;
> +	bool					touch_supported;
>  	unsigned int				max_channels;
>  	unsigned int				max_index;
>  	unsigned int				hw_trig_cnt;

Is this the best layout? Can you confirm this with `pahole` tool?

-- 
With Best Regards,
Andy Shevchenko



