Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23527606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 17:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AMVYWwBP;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WJiuMcGz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FnDUXzWGXaEYqgjSB8YjJVKa9MzhnYRh8vgsnbjwkFg=; b=AMVYWwBPM+U77DMwC5foC5lQ69
	Gezi3dKB0/Cfa1m6Y+spfODcpGe+MtQ2vRQNkCoLxolE2TzB5G5gPcMPK6Jzq+90dII5zomVp0uzA
	gVUL6Dr8Zlt/B72URp+M0VLisx6WCHem9OPpptf7GxWi776ApunekTcTuD6STYbaOmz7rXi5isz9b
	zGLkAMApWpKI5DCZ40+iAilVrNc685RedMaIGvkWNABuVv3IvdpyhlsHvZB34Tuz33mbDxkyRJPhW
	2ZVxKanRUDLXJRxcjbjzbjVOwvXGljplLV/AqLRQ1nSKe5YUOb7QkEaSUZurlNGc0UGiDpKKfJsyA
	w+wUNVNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZB3Z-0000000FWcZ-0gdQ;
	Thu, 03 Dec 2026 17:57:22 +0000
Received: from mgamail.intel.com ([192.198.163.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZB3O-0000000FWYM-3nQ1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 17:57:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796320630; x=1827856630;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FnDUXzWGXaEYqgjSB8YjJVKa9MzhnYRh8vgsnbjwkFg=;
  b=WJiuMcGzWz559VaaRch6Z/sdYxGGi/7EystZbwVMZiqY+Z48mE2TQHAK
   +k2pMtaVN/7SMMXB5E4aGkmyuCxPSwCKvXIArD8u8Av35c0C4AB4wzKkt
   cZxvkcpLqnK/ydDn2wfCassI7cDcwlmt6JPhD0BsBFCs61c5Wwf9Ss0zn
   0BdZAedZ3aiE+eWdUBbt08nbzWUcLLHf2xttyhrl6pHvBl6oyiivBTEay
   DFGLP4vOBg6y3CdQZyYqPq1QkqWNYayMmAWyKym95HSkqAsgnphaDvIOz
   zNjMOaE2o8/JXBTlxT9yqGV9zOqBQOWLzVCt4MbmOZI9/ivhFF8hlojde
   A==;
X-CSE-ConnectionGUID: 7hHii4i6RkaHjiT20KguVg==
X-CSE-MsgGUID: MdY071xiTSSCRV9wLjP0ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5302271"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5302271"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:57:10 -0800
X-CSE-ConnectionGUID: w6Hh6ojtSPyivNrPVCBLwQ==
X-CSE-MsgGUID: 59sE93wORu2H3dS+Fd3rag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13790762"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:57:07 -0800
Date: Thu, 3 Dec 2026 19:57:04 +0200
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
Subject: Re: [PATCH v6 4/8] iio: adc: at91_adc: convert to
 device_property_*() APIs
Message-ID: <axGtcNjzqmcnB4Bh@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-4-bfa754299f54@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-at91-adc-v6-v6-4-bfa754299f54@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_095712_626685_BF807FB9 
X-CRM114-Status: GOOD (  12.69  )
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

On Thu, Dec 03, 2026 at 07:30:08PM +0200, Abdelnasser Hussein wrote:
> Read the atmel,adc-* properties through device_property_*() in
> at91_adc_probe() and at91_adc_probe_ts(), dropping the local
> device_node.
> 
> Use a local struct device pointer and a propname variable, return the
> actual property-read error with the property name in the message, and
> replace the atmel,adc-use-res string comparison with
> device_property_match_string().

> With the of_* helpers gone, drop <linux/of.h> (<linux/platform_device.h>
> already provides struct of_device_id).

Again the commit message lacks of answer to "why?".

...

>  	st->res = st->caps->high_res_bits;
>  	if (st->caps->low_res_bits &&
> -	    !of_property_read_string(node, "atmel,adc-use-res", &s)
> -	    && !strcmp(s, "lowres"))
> +	    device_property_match_string(dev, "atmel,adc-use-res", "lowres") >= 0)
>  		st->res = st->caps->low_res_bits;


As previous patch this change can be split.

-- 
With Best Regards,
Andy Shevchenko



