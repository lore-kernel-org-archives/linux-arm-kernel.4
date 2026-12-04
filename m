Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC6D606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MML3/DxN;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eYQl4p3e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WkfrRfKEKN+Ape6SEDTQRjGQ22b9YjSuUERpNW8R7i4=; b=MML3/DxN56L+Ghm3NbYZzecfSv
	kaMFXczbJj+1t90TgG04YReWMkdk67UId1h0oIXVZyKC7KGnj/f0zmIPUE0ATJ5gDUE6iiBxcHM0y
	TLg1jBZsyVryGLGn8Lre141aQJtopr8e9f9wCqaE+AzIwfOYGb0rVPyu6T68on2dXczg2r+dtDa9Q
	JUdFZYk+mKHvdoIbZTin8J7hFi7y0iWy/sGyxT8QhM5x/lGZ3wt9YhXeeZlJ/MPJ9SWyZevvJxMxz
	xB0c5V1pXPU77Wjhl2GBZc70ZyCLB3UQUPaWxUhCr1Y2Fi4UwQpBTwIMV3WZ6ylcsxRaB+5p8VrXH
	JjAu89qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWbG-00000000zYY-0rQH;
	Fri, 04 Dec 2026 16:57:34 +0000
Received: from mgamail.intel.com ([192.198.163.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWap-00000000zVU-3i2j
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:57:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796403428; x=1827939428;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=WkfrRfKEKN+Ape6SEDTQRjGQ22b9YjSuUERpNW8R7i4=;
  b=eYQl4p3eI6iiH2TJkpHZ1i4AXaCD3bBerQ/3TzjvcndPkIkdY5NTZSik
   SI9vEJeOOzc30/RJBvus9DOEGgkmo+BFQImbRiSPWla+bnfEm7dVdu3Dv
   C5OPwRl4+2IZ6WkDUP5ojXpI7ZSrxhUdruV/PAbTq+NjfGHvjaxdngKwb
   jTZ5BNx5SjKFisMG4Ocuu/yhKOvzqkCCFe2Q+idcEShKc8szfYRpSNKSx
   PYMhDV/QMIahxvUH2MLaFzn6obHvXe7sTQJY6isq92tSUR8mC2A3JYPNz
   IBWR9WDMhGcwDKenITWMzzAFGrHepKy36A0vlFRK94PJfeOhlM71nTJuj
   Q==;
X-CSE-ConnectionGUID: fgG5yiJrRy27Sk31uAZsqQ==
X-CSE-MsgGUID: p81mMGMiSJWFMD6r29WMvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5276244"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5276244"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:57:07 -0800
X-CSE-ConnectionGUID: AIU/8pHOQA+dw/BB3C7XdQ==
X-CSE-MsgGUID: MJ6RYjRCRt2jjXPHDKmmqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14327008"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:57:04 -0800
Date: Fri, 4 Dec 2026 18:57:02 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] iio: adc: ab8500-gpadc: depend on IIO=y
Message-ID: <axLw3u_KwnNDAtE-@ashevche-desk.local>
References: <179634959304.74470.2476674549192687766@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179634959304.74470.2476674549192687766@163.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_085726_233908_D0F0168F 
X-CRM114-Status: GOOD (  11.05  )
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

On Fri, Dec 04, 2026 at 09:59:53AM +0800, Pengpeng Hou wrote:
> AB8500_GPADC selects a built-in platform driver, but can be enabled when
> IIO=m. In that configuration the parent directory is entered for modules
> and the selected ADC object is not built in.
> 
> Require a built-in IIO core, keeping the AB8500 and regulator
> dependencies intact.
> 
> The issue was found by our static-analysis tool and manually reviewed.

...

>  config AB8500_GPADC
>  	bool "ST-Ericsson AB8500 GPADC driver"
> -	depends on AB8500_CORE && REGULATOR_AB8500
> +	depends on IIO=y && AB8500_CORE && REGULATOR_AB8500
>  	default y

Why not

	default y if IIO=y

?

-- 
With Best Regards,
Andy Shevchenko



