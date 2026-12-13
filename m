Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9597606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 14:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QeIARKjn;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FOxTQub5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9fL5Qn8ZY/xjBabeiFKx8dCAXj1YC4Wc0v1bi72hiNU=; b=QeIARKjnuMmGrc9Gs00gJ1surA
	p4zWqT9kX+kATole2denG8NFb+zQasxATDVdFsrxs3bXiIkcHfEgE24oaizQqOGvIJyEnCk//QSRO
	Vb7pC0bOdXGj21SVtmQkWwRuKDmurzua4neoMI2B66OIxbaHmm+6Khd5gBI9NpuxPVStaSfcFAegV
	5X3VBfqRRw9UZuPUx92dje+0hWPkxx/IadR7vyHKTewvDA7eh06ksCxFlXvEt9pH4MxsEmDUEM+IL
	fNbdwT0yjk9/FzP3h2s9iHsxyIU79ocFu8ekZ0pjnArgw0INbn0h1xzPeiG/NybDVRvC4rhOAuB0X
	JeLS5NNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckSg-000000055uN-3FqZ;
	Sun, 13 Dec 2026 14:22:02 +0000
Received: from mgamail.intel.com ([192.198.163.6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckSe-000000055to-1kBK;
	Sun, 13 Dec 2026 14:22:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797171720; x=1828707720;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tIJsm/8Yro7Zdhya2w/I8Liv8MJJXCEWj2Lz172Gh6k=;
  b=FOxTQub5WLQwmtDn3Wwc8kSbR8KHcPzBt9X6MonJV9EKyMBfTY+cxw95
   b69XwcTRTbwA48SIpGcS5aQGYUXVORBHB42esDRZ2ScQ0lziRWwXrjcv1
   31f7eGxTyWHsXGdrLNH1KRVeEK1y+3eK6HMkM+IptRIuNRwe6hT3po79J
   5tB5+hqxD1CT2xLTFYPC4Suoe60lhFK82iGQxNjHCEYxg8RvrDONPgQ2Q
   WqMLwHO8GqGgLJ8Y+MFryNYJ9Ij8DkoYjjiMDZDjQo2M9bv7HoO0ZGXE8
   dsIlSAGdd9tXhkFxR0+PkEwUWKD7NItN2xdqNEMKy1+yyaKELy6/3DW1A
   g==;
X-CSE-ConnectionGUID: AjZjhaVsR4Knt6v7UZBBDQ==
X-CSE-MsgGUID: nXKRQ2AiTgaRa7JjhzVbEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="119167"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="119167"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:22:00 -0800
X-CSE-ConnectionGUID: QXGsINiAQeSk5S5X6eu3Eg==
X-CSE-MsgGUID: aqLIzN3DQwqqdHGIauv77Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16970514"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:21:55 -0800
Date: Sun, 13 Dec 2026 16:21:52 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org,
	mfd@lists.linux.dev, linux-iio@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 06/11] iio: adc: Add MediaTek MT6375 ADC
Message-ID: <ax6qALX3TuNvfTcT@ashevche-desk.local>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-6-ec9d2d66f980@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v1-6-ec9d2d66f980@yahoo.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_062200_463618_20F9AFE3 
X-CRM114-Status: UNSURE (   8.32  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 02:04:29PM +0530, Venkat Yadlapati via B4 Relay wrote:

...


> +	ret = regmap_read_poll_timeout(adc->regmap, MT6375_REG_ADC_CFG3, regval,
> +				       !(regval & MT6375_ONESHOT_MASK),
> +				       MT6375_ADC_POLL_US, MT6375_ADC_TIMEOUT_US);

> +	if (ret && ret != -ETIMEDOUT)
> +		return ret;

One more thing, what is this?

-- 
With Best Regards,
Andy Shevchenko



