Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF324606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y35UuOD9;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fVHel3sW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pon5X6uor8SSIfVPh5fnLLXJLRv/NY7lIyfJ9CMncJg=; b=Y35UuOD9kX73vxRew4VPwYykuL
	jNwhIEWawiOsY7GcDSNfc2N5gVQMTI49u1a8RkZA96oe1YB3G8XLGt15xE8fZlp6mT4FJuSUaSq2Q
	rKGAfczYBxpYWp69mqbAzkDsxPsAhXC4OTtGZuG6VCDXl0x3KjtLGWAi3302G3fV7Cbf0jxO1G/6O
	mhFfcFQBWX3L0caR8dU0dvhfvX9cVEC549o18V39A6Oz80dU0TS+t3jstlMnDe2xk2VlE/f3238ZE
	lk46cS4fFFabfeDX9Zrc/XNygdsBgCFs6NjehAXZCuqkbet6YXflrF+208NTP1i/YVsXm/CVl5dmB
	4XaZjPGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfTr-0000000FafH-1hKR;
	Thu, 10 Dec 2026 14:50:47 +0000
Received: from mgamail.intel.com ([198.175.65.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfTo-0000000FaeQ-27fT
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:50:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796914245; x=1828450245;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=pon5X6uor8SSIfVPh5fnLLXJLRv/NY7lIyfJ9CMncJg=;
  b=fVHel3sWcU4pRCQ9H4OONqH3S3b1CUiadlEjGq/morUbid05XrsKdC9M
   Ie/PGtWh0BlwD/s3cxLqn0KvZFsowIRM8Uj7ofu+O1UpXRYtLusNzPcgE
   HI9VNwtjPnDh6yXAAQB/sDmSAYT5VeT0tbGo6v1ztfgyyymEBpuLUYeJu
   WL4N1UmjbHEr7OMO1mgT3mJVFghS4LARKtI/qIEGDGlEPpd/xZpxkeZM2
   uzFLk1Pw+OHRkbIATJ9RjJhM6mHchcBf+DLALcqotQw+iG8jij5veEz4J
   lLImHA6QAH990MbyadSpebwlITanqSDYCn36VyRkip2mMmj2wJEjKcgdQ
   g==;
X-CSE-ConnectionGUID: C8vdmmnhQtWxo0TvuozTUw==
X-CSE-MsgGUID: dWUV5unUR22ypebebw56Bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5859635"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5859635"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:50:44 -0800
X-CSE-ConnectionGUID: sTTW1rzYQXSEAHbzwyTZRg==
X-CSE-MsgGUID: TBR+EIwbQP2xgX1CCQTcfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15555623"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:50:41 -0800
Date: Thu, 10 Dec 2026 16:50:38 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Michael Walle <mwalle@kernel.org>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Lee Jones <lee@kernel.org>, Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>, linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 06/14] gpio: regmap: add helpers to add a regmap-irq
 chip
Message-ID: <axq8Pr82pi6mn34v@ashevche-desk.local>
References: <20261209155314.2686390-1-mwalle@kernel.org>
 <20261209155314.2686390-7-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209155314.2686390-7-mwalle@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065044_580797_41BD8EB7 
X-CRM114-Status: GOOD (  11.65  )
X-Spam-Score: -5.0 (-----)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 04:53:04PM +0100, Michael Walle wrote:
> The most common use-case is to use regmap-irq together with gpio-regmap.
> To make life easier for that and to avoid code duplication, add helpers
> to create and attach a regmap-irq domain. These helpers are intended to
> be called by the new .create_irq_domain() callback.
> 
> gpio_regmap_add_irq_chip() locks the GPIO line while its interrupt is
> requested. This assumes that the hwirq numbers match the GPIO offsets.
> If a driver doesn't follow that, there is one without the locking called
> gpio_regmap_add_irq_chip_nolock().

Not that I'm fan of gpio_regmap_add_irq_chip_nolock() but we may address this
later (if it's possible to address).

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko



