Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D3A606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cF7Ooxhu;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DWItAHjA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vT0LopN7uoR3IlpTNetFqRSXqRTtVhpAegvPC3LHMnI=; b=cF7OoxhuFZ5TuVcK9blHlhjRSt
	27nFN7ayWjmGIWq2OoedpgtYecHLgUaYZVATMCkAlQEx0a59jITRDS2P6bCeRn0RplEkPVZgkRwLG
	Db6/DhoFOVhcC6Sj+TpQfHP+T25xSP3/7LgAW2a3ej52kB1B+645tdkW2dovsj0lwaMG33F4AUj9S
	okSZu2hpLTY2w9bVwvHlqN1hNzg+e44UB2AJv/yRYz6q1FilRGJnDOXzhSKWW+gHn+kDDKtK72r/b
	ilBM5oR0tMCxhOuK3aBJ7x4lbbl0m2+/jBMnrzQWjd78NhFwEOPE8xNX/GVNKTa/9ljy9/rwWxfQw
	I9G/cz3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPqC-0000000HPCJ-3oO0;
	Fri, 04 Dec 2026 09:44:32 +0000
Received: from mgamail.intel.com ([192.198.163.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPq5-0000000HPA4-4Bv4
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:44:30 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796377466; x=1827913466;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=vT0LopN7uoR3IlpTNetFqRSXqRTtVhpAegvPC3LHMnI=;
  b=DWItAHjAcUeCEupUYGVUISKCAScfVWzx3ASfh9ovQi7Gh8pSrW3g072q
   X5U+fVaeVvQ/e/RPqKLYDDtsPZqs9TDbGhBR7qDDpac7n2R1lBs2Sv7Y0
   j2g99ppE4AcC4ehRA/UT0mhRE/FOBrSfpWkOJt587Fv9IMSjlF09HpsF2
   uAxzKva8sT6MAEF9EBxI2L44O3iAhxo9MaR+uVejm/fo04LrOWReY88Gm
   JVzxS85dfG8Mf1kJjVu5bLmr6CKPYY0hFLfZwWysIfAqgzkRKioKJtSNA
   4LIUQSi6mczgHXWPUEDHwzWf1NCY+dNfFg/NdzG2TN0VGmIms6X0EOgpy
   A==;
X-CSE-ConnectionGUID: AeoL32c/QZSXVm2o/u6I1g==
X-CSE-MsgGUID: xB+vbMYEQNS9cFP8Gbju+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5362507"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5362507"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:41:29 -0800
X-CSE-ConnectionGUID: M/XLQshZTgKYB1v7gsa0Kg==
X-CSE-MsgGUID: oao/gSGtRTOmYfG90ahnKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="15686826"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:41:26 -0800
Date: Fri, 4 Dec 2026 11:41:23 +0200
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
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v6 7/8] iio: adc: at91_adc: use HZ_PER_KHZ instead of raw
 1000
Message-ID: <axKKw5T1lu0HBH6y@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-at91-adc-v6-v6-7-bfa754299f54@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_014426_082456_9421F730 
X-CRM114-Status: UNSURE (   8.11  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 07:30:11PM +0200, Abdelnasser Hussein wrote:
> Convert adc_clk to kHz with HZ_PER_KHZ instead of the open-coded
> divisor in at91_adc_probe().

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko



