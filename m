Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B37606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 17:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E+gGBb1r;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eLME93IM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p/s+oTGYtxYv/qP4TLxfwWWI65pBxszhcEXZmCWi9C0=; b=E+gGBb1rjrk9Cpa1GbizN8IXCN
	pT54aBbhnc6R8LCDTp7y/oEFJ2G3hYljRCp630UOM4/dAnDnjz1qjxTZfZEM8X3q0UOwmp1u1K7Kc
	PQX5mlYTlJsVu+tMu7MsJC+af6hrBY2vZrUySh06O9OIWLBm4SQmIcOk+WxHUEPG3D4YGKh1yNk5r
	/3xvpsFNo57YOZF/IUQ/s5XLGOVl4F2lq2y/0RU0XUj9LFKgIb1Ar6ulDYUVpRZvDGeJCmw37fOOl
	7rp6domy+hTPkwxk31/OAKYdxyZl6emQZThkZfj21GoSDGKYGwIumsxQ+AL2+ZiIMHpf1WefneIuN
	62wWypVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtCT-0000000EgbF-34g2;
	Wed, 16 Dec 2026 17:54:02 +0000
Received: from mgamail.intel.com ([192.198.163.8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtCQ-0000000Egai-2PM1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 17:53:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797443638; x=1828979638;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=p/s+oTGYtxYv/qP4TLxfwWWI65pBxszhcEXZmCWi9C0=;
  b=eLME93IMVticQqmOwkthfCBHMdKLHDzN31XBHkjMKQy1JmP/R72ASu9/
   fVtt5sg+v4LKUEOzP7vhlRC0NSHtXcfTM8o4hk566C7Z8bHQBFquOyCg6
   0V9Rfeo5x5EQG79jhTZQBFMoBlTHKujJszUQ7zn6NQIekqlxnO6jwaxDo
   BFc7o/RuV1CPs75wZVitUpA2AEHkHNgiXg6p4XU907cN+1HMBuyIo/8ZY
   DScZTkzJFHdchCr7ySgtIIlYzbY9i9qAbz4rH+VbndkcqjnS4Rwfuv4Mc
   EZCNj+xhOrwjX2kcK30mlDIxTq+V5SVeZ85pmS+XQj/pYyEmbzQwZsrrt
   w==;
X-CSE-ConnectionGUID: c+vOzklVTIeFnl7GxN3LPg==
X-CSE-MsgGUID: BYfxX/luT+SwlDfXr+Fe2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6420694"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6420694"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:53:58 -0800
X-CSE-ConnectionGUID: N3fFCbt2RViwrW7KiYLToA==
X-CSE-MsgGUID: j+7ZcfV8SXiwVTxRTvP33A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18097691"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:53:55 -0800
Date: Wed, 16 Dec 2026 19:53:53 +0200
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
Subject: Re: [PATCH 2/2] iio: adc: at91-sama5d2_adc: do not expose the
 temperature channel to buffers
Message-ID: <ayLQMQDCxa-7T2OO@ashevche-desk.local>
References: <20261216120806.1636329-1-varshini.rajendran@microchip.com>
 <20261216120806.1636329-3-varshini.rajendran@microchip.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216120806.1636329-3-varshini.rajendran@microchip.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_095358_654569_E617C47B 
X-CRM114-Status: GOOD (  18.61  )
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

On Wed, Dec 16, 2026 at 05:38:06PM +0530, Varshini Rajendran wrote:
> The temperature channel has scan_index 31, so it shows up in
> scan_elements (in_temp_en) although it cannot be captured in buffered
> mode: it has no scan_type, so with storagebits 0 a temp-only scan is
> rejected by the IIO core, temp + voltage is rejected as well, and temp +
> timestamp is accepted but delivers only the timestamp, since the trigger
> handlers only walk active_scan_mask up to num_channels. It also places a
> scan element after the timestamp (scan_index 24), while the timestamp
> must be the last one.
> 
> Set scan_index to -1 for the temperature channel so it is not offered for
> buffered capture.
> 
> at91_adc_fwnode_xlate() looks channels up by scan_index, and device trees
> refer to the temperature channel as <&adc 31>. Add a special case there
> and match it on its channel number instead.

...

> +	int i;

It's local to the loop.

> +	/*
> +	 * The temperature channel cannot be captured in buffered mode, so it
> +	 * has scan_index -1 and at91_adc_chan_xlate() cannot find it. Device
> +	 * trees refer to it by its channel number (e.g. <&adc 31> for
> +	 * AT91_SAMA7G5_ADC_TEMP_CHANNEL), so match it on that instead.
> +	 */
> +	for (i = 0; i < indio_dev->num_channels; i++) {
> +		if (indio_dev->channels[i].type == IIO_TEMP &&
> +		    indio_dev->channels[i].channel == iiospec->args[0])
> +			return i;
> +	}
> +
>  	return at91_adc_chan_xlate(indio_dev, iiospec->args[0]);

-- 
With Best Regards,
Andy Shevchenko



