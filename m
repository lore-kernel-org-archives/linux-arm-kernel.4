Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E0C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:52:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cr1DvZZU;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RpjEN0QU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cyDkzbf8W4aFVM7/uh4acTOgI4vzxFn8p4hfgL5GUfw=; b=cr1DvZZUvri3ztZWeh04Fps1sh
	kUO8WG18L2kfiCRO11Iyg+ne+EcEmtfJeuesjQYwN+jIZG6xtPDt9OCB7iOJAc08OWiipy80JWulD
	z1HwboURqxxx3DCxxSKhN5uxWfyNaA0cZeDearNEst4EsQq79Y5wnmQ24SfA/liptzSJDOtsArBo2
	7o2yAj6rJGzNNub6W4W53863zJ6nC926EcuHeCcTbWyZ0326JLaMWe6fOgPfcBMkDdyOYsXlOsG2Z
	j75Pxoy6KYWTjmqNbX2jjDo9vFk7r77dAOFg1bKHbBLZjWDPyy1Ej+3puTs3/zgItiS47Fr249Oma
	Hi3q0W8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUdq-00000000g2k-3tEE;
	Fri, 04 Dec 2026 14:52:06 +0000
Received: from mgamail.intel.com ([192.198.163.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZUdj-00000000g1M-3XEb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 14:52:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796395920; x=1827931920;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=cyDkzbf8W4aFVM7/uh4acTOgI4vzxFn8p4hfgL5GUfw=;
  b=RpjEN0QUVLPGcGXsoyNw+0TxqMA8GB1+7VZVZ2H0k0Ie5EZBpowbKwBQ
   N/ZGhp7XaC1MdV1VAl1wXBmoYleBsFrvY3WmLZdb4DKV2JRGF/ckwYmAz
   Caajk5avuYnkNB7b2RP3/gqicDc2WTt/MYzznpxFV2PUU1+QtVu9hmq5Y
   TPphGVaHILnyBrk2H6BC69LarKmi9RZxl/oVkbGQu1uEA8qBDVElJY73U
   GySkvYfdb7LgRzTNYa6aJcYPziMEbCbb6UT/EZYkfapUEFeqlSnYjsGP8
   HkQLLALDS+tuXfVGUBSv1VKM4Aq1SFOU5R9NkstBvDkNLkF8f9VMawwwD
   g==;
X-CSE-ConnectionGUID: wQet4tYBStKjxdyl6QI3gg==
X-CSE-MsgGUID: BoYFEUjsRKy9FkglD0zLMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5264848"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5264848"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:51:59 -0800
X-CSE-ConnectionGUID: gg3b/1vsQlm1spPpzuDiEg==
X-CSE-MsgGUID: /rGGXCdDRZ+b6xTIADp1MQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14350053"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 06:51:56 -0800
Date: Fri, 4 Dec 2026 16:51:53 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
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
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of raw
 1000
Message-ID: <axLTiX7d6VUKpopD@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
 <20261204143302.3aa7b7ed@pumpkin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204143302.3aa7b7ed@pumpkin>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_065201_935297_2872FF48 
X-CRM114-Status: GOOD (  12.23  )
X-Spam-Score: -4.5 (----)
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

On Fri, Dec 04, 2026 at 02:33:02PM +0000, David Laight wrote:
> On Thu, 03 Dec 2026 19:30:11 +0200
> Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:

...

> > -	adc_clk_khz = adc_clk / 1000;
> > +	adc_clk_khz = adc_clk / HZ_PER_KHZ;
> 
> That doesn't seem to be the correct name for the division.
> HZ_PER_KHZ is (named) for converting between Hz and kHz,
> but you are converting between MHz and kHz so it is worse than
> the literal 1000.

Can you elaborate? adc_clk is in Hz, and dividing by 1000 (HZ_PER_KHZ)
we convert the Hz to kHz.

-- 
With Best Regards,
Andy Shevchenko



