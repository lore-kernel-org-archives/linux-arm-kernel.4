Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCEF606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W5WLB81u;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AZPUPncP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nV9SZl+UXvnft6dexbFI8v47egfGyqiFIHArXv39HrE=; b=W5WLB81uVA7EO0/7jTRgrjJWYm
	987o82W960xymtxWZ1/TU36mmeYwpbyD5ZCtFV5DJ6gJxHxrtjEoBndH9897J0LYing/qPDqiiCR5
	skY2Z5sWlHy9M781VEPJmQMtK1X9z4w+PYMyQEWoTLiR8fgbE4DDporWTCE8Fu56aEzdFM0CzbgDE
	FdOX2mLwSPJ0rcGOcCK0GYawCTIGS9oXz7x42i9LmOscd7aE0xcvlSdatW68OIBfc2uVPMXVyIZxZ
	8NsWNuHeP7sllZlGaLCkxwwiMWYWpFvOqzInOLk8mBEosml3IxWHetl/d7QFoI9a+kVwEXnHxV9fY
	ickoi5og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPqo-0000000HPLW-2Izc;
	Fri, 04 Dec 2026 09:45:10 +0000
Received: from mgamail.intel.com ([198.175.65.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPqk-0000000HPKU-3duU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:45:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796377507; x=1827913507;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=nV9SZl+UXvnft6dexbFI8v47egfGyqiFIHArXv39HrE=;
  b=AZPUPncPxyJJ9LrckhSjwyuT5LichWNAq/pOTZRtrH+dJ4cECTSMOIOZ
   O2+r9wrW4UNqIL0pt5qmv0YOcn3q1WnuCLarPlgJh2DDL8FFmByFu7yfI
   ApnaSsGO9UnsCOtgWvwlyUb18DsjDQxe3FSrbQn7d8H8xubGUmkCnJb6f
   VZ8FEAfZpGTBIrYgyVkWnkrO5hU+uJC51VuZNC/Vqcpu9pt+TXhl8ZtNS
   PhEkDNUXRkJJOaN458AlPwrve0bKeFCx00rE/I7ZrcX7tAT+Y6lZTahdX
   TeTe4C8HFLT6h6HnEZ5kriprR2Kc4TB8qzs6Stls6W5zYPgVeOuSwOjfn
   Q==;
X-CSE-ConnectionGUID: c6o4U2/nRZuuBuh9yJDbgw==
X-CSE-MsgGUID: /3ofwRVEQK2mWGOCo6Y+Ww==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5267918"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5267918"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:44:55 -0800
X-CSE-ConnectionGUID: 2QU5RN3eSW+eHToT2E7i8g==
X-CSE-MsgGUID: Od2cwOMTSx+FIHZ5RXVWbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14613811"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:44:52 -0800
Date: Fri, 4 Dec 2026 11:44:50 +0200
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
Message-ID: <axKLkrx2_aUtPKkh@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-5-bfa754299f54@gmail.com>
 <axKGB4dS8fKE8Jnq@ashevche-desk.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axKGB4dS8fKE8Jnq@ashevche-desk.local>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_014507_607109_62FE3D88 
X-CRM114-Status: GOOD (  14.00  )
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

On Fri, Dec 04, 2026 at 11:21:11AM +0200, Andy Shevchenko wrote:
> On Thu, Dec 03, 2026 at 07:30:09PM +0200, Abdelnasser Hussein wrote:

...

> > -			dev_err(&pdev->dev, "Couldn't setup the triggers.\n");
> > +			dev_err(dev, "Couldn't setup the triggers.\n");
> 
> It should be dev_err_probe().

...

> > -		dev_err(&pdev->dev, "Couldn't register the device.\n");
> > +		dev_err(dev, "Couldn't register the device.\n");
> 
> It should be dev_err_probe().
> 
> >  		goto error_iio_device_register;
> 
> And here is something fishy as we usually don't have goto:s in devm_*() enabled
> probe. But if the order is followed, then we are okay.

Okay, these are being addressed in the last patch of the series.

-- 
With Best Regards,
Andy Shevchenko



