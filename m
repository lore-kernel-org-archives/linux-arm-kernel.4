Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC3B606A336
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HgG97B7+;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KfYet7mr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Id/aVoj5luts2jYOmByfLcxP+UU354PfhNzwaRigAWQ=; b=HgG97B7+1LgdOlSDHMXBORJZ+2
	z3lWHeiDEw3Ym8N9H/T9NmhcEpicUNTdYbYMYyduJE5rlcoip0+vVh+KwZwm8Q1QDDseAgF8rGj8P
	DzoDFSqDr3igEP2gySGEenTP4iyOQuskw2X8TsXaG34IcgkZbNAJec/UaoFpTVsuwpuxcEAoGStCW
	mUvkmxNrbkPUeIr15tFaYc6rMTURQiUTHM+q8OTBFST0m4pnEaDx0sE9DadCYLCtev0J4C7o9VPcf
	aE9tQJVhjyRJm/51t+n+wDPc7foP3MLmnyaDHQJo4bZk+sALqhJvFbfH01jzvyblNHOp+uN8U+xOt
	dTIfkL4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPmi-0000000HOYZ-0kAV;
	Fri, 04 Dec 2026 09:40:56 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPmd-0000000HOXL-17Bl
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:40:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796377252; x=1827913252;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Id/aVoj5luts2jYOmByfLcxP+UU354PfhNzwaRigAWQ=;
  b=KfYet7mr+hGIHyfJq3z9Yobpqe1AX5LiYiN3KHUGHdw8NVQWIZWtPcrr
   477Vus9ykz3vmKAj1XAhbat7hWaGV2rYEJ00Twd6eGu2IKXPuaiAytcmz
   sEaBiz5RNk9J4IckzVXiVID4qmc6Rc8r5RhcwSmx+UDlkUFEn5NzGxYyh
   g4SmYy6LKdujPcnimTPDm25aWMjAKJccHP8MOvxCREeNGd7lbnk1gevub
   Sc0yjDJxIhZxXQiWNp0V1djZ3rPuepR2aEcaoYwwoclr0iw3H4d5sJ0VH
   PlxRViTber3IyPSM7LDFhIxgEcPp292eP+2mRMxSvx+HbcB9f9vew4pwn
   Q==;
X-CSE-ConnectionGUID: yFV7FhqAQN6rGPSbN+X8fg==
X-CSE-MsgGUID: NqZiZAJSSsSeYgJtqa5jww==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5255202"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5255202"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:40:51 -0800
X-CSE-ConnectionGUID: 13S+56EySC2Dn7889+muMQ==
X-CSE-MsgGUID: xscg+6DhST2Ob9dSI4ZLdA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13868942"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:40:47 -0800
Date: Fri, 4 Dec 2026 11:40:44 +0200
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
Subject: Re: [PATCH v6 6/8] iio: adc: at91_adc: pass struct device to
 at91_ts_register()
Message-ID: <axKKnJa5F5ngvBSB@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-6-bfa754299f54@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-at91-adc-v6-v6-6-bfa754299f54@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_014052_539556_F15E71C0 
X-CRM114-Status: UNSURE (   8.47  )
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

On Thu, Dec 03, 2026 at 07:30:10PM +0200, Abdelnasser Hussein wrote:
> at91_ts_register() only needs the parent struct device.  Pass it
> directly from at91_adc_probe() and drop the platform_device round-trip.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko



