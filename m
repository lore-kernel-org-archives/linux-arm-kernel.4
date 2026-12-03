Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83A2606A6B6
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tIsi1zi1;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FOh2yp4O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E13Ey47OVadRgbuJSRl6SeAGdv7tZPrizcrAFBBgk5U=; b=tIsi1zi1Dak0Sv+msQ8csJbFi4
	GHiFXJh8A6p5AIwGy9sUztc4T0wlVGPvgyYivCMlKIN13kSz8HumOnITOOvaXwjM8KxGDFFLVaPss
	AlV3s0hAdsAp/CwgOK5+Nro73yW0uEOnFjuyMxPVHmzYH+1pRMnKHFCSO7crGWkGf9RggxA76eWts
	l+4R27SSDdSVOofwN5N6hqg820QuE+JdpFJiMjaHaDA4BsJ2RlbWJ8k1SDp+ZOPPfxLmM4cgPxNSJ
	MMlyPzrz6jil80abxTqBvKvn8K2+lgtfAhhaXFs68YhU0uD+32KNKgGZ2Ld6bxJrji0d5Qd98NaHS
	lQVGBSjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZB1S-0000000FWJt-2jmp;
	Thu, 03 Dec 2026 17:55:10 +0000
Received: from mgamail.intel.com ([198.175.65.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZB1P-0000000FWJ0-3c6i
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:55:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796320508; x=1827856508;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=E13Ey47OVadRgbuJSRl6SeAGdv7tZPrizcrAFBBgk5U=;
  b=FOh2yp4O1mcjMd+bmS1BYxNSLODB/o+LT0ojhT3DaS4oydACAoDFsp00
   alb+rxMWZBgZ5q3mWOKF1DKqoIl8DzMxiF+aNprpsxh51Xk/XPh9Ov33+
   TVg/mlS5cwmYNDZZ2gJN511tLTb2nppa2V3tf4jaNFh9GOzOABcSzrWLI
   iFUV/VYWzKpPT6G9jDeAxq5o7VjLh+EWbiBNTLDk/aBHZnUJYf7mMCChp
   vnrnpj24F0PUDUGdYEI9ja7j/1XTemFD41iPvT4wv5ct1bntQ6kyzAelR
   v/NFRJXiuvje/lXNhqZLS3UHwWmilPPjeRFewwb4EpgQAZBUdnqnovmEf
   w==;
X-CSE-ConnectionGUID: BjHK4XaHRZaXFskKj87RFw==
X-CSE-MsgGUID: 8bAew7BKQ7qnLDemQYi6iw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5308920"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5308920"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:55:07 -0800
X-CSE-ConnectionGUID: Z7iP0EwJTf+SYoqnlnCxeg==
X-CSE-MsgGUID: WoCkK+4GTdeBzCBz+Mfnzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14063881"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:55:04 -0800
Date: Thu, 3 Dec 2026 19:55:01 +0200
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
Subject: Re: [PATCH v6 3/8] iio: adc: at91_adc: switch to
 device_get_match_data()
Message-ID: <axGs9QJBhYsRKfno@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-3-bfa754299f54@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-at91-adc-v6-v6-3-bfa754299f54@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_095507_974927_030AC061 
X-CRM114-Status: UNSURE (   9.96  )
X-CRM114-Notice: Please train this message.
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

On Thu, Dec 03, 2026 at 07:30:07PM +0200, Abdelnasser Hussein wrote:
> Replace of_device_get_match_data() with device_get_match_data() and
> reject a missing match with -ENODATA instead of deferring the failure to
> the first st->caps dereference.

Why?

It looks like a driver is going to use unified device property APIs. Perhaps
that's the reason why this change?

-- 
With Best Regards,
Andy Shevchenko



