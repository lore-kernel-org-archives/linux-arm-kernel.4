Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE973606A338
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 15:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vm6M2Dgm;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K+jOEXlr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L/sql7FJHFXL6IdZJtqiMOmRrJ3g1gBHsPXwwXb2Ro4=; b=Vm6M2DgmK/nxjmY+8ee8VTMrfU
	g7/69yZ5w9ZeQ4wwhBMlg1VSbYgvyJ6hcgCGMMPdom8I5YaxeONgA/dWdEwVyb57AN0WV+ZV86hYn
	KJUPP5vbE+7XjHUfQtkXW98j/s1oTWTybTJFgBuYlzczvXwivsmOQiTNtG7mE/UPUjSscOpM5xA3/
	YM4+S1xoJxmCyv/kAbzcBHGC+69tfsfMft1xLcY2Zovj4DfZeTig9ZZCjEnoVJfzK9gCANYcTNoAc
	wc4KR9cdzrgNQFbg3O72u9bxYqvq7fYU1zpTpxjBQfIvrqqaayWZpwynTCYSTt4cpb2As0uuu6L5H
	+mTgp+CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2kH-00000001CfM-2KEN;
	Fri, 11 Dec 2026 15:41:17 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2kE-00000001Cer-2JCq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 15:41:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797003675; x=1828539675;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=L/sql7FJHFXL6IdZJtqiMOmRrJ3g1gBHsPXwwXb2Ro4=;
  b=K+jOEXlrCYsHSLmXGvzYlc0g4IJtTSdFUy6Hl1sSh2u/w7ziInEOzWTV
   v6X/0vmQE/FjD1Ig3ThmWj2LCvjtQ15lh+/KGy5X8HBxJmii4fVweORzu
   FlnYa9Wgn5QzswCaPQSn8YweuXUk/Y7AfLGFzP5kwMeC5ItQqKGmN8KVL
   KZCAdx6i2bM4p70AvvArVEm3L9oPJvN6vSd3D3zdPleavitPWDsjjfHbO
   No78cIsm/8/WRDCpvUjk+ibOdYcepE6wVjDAggTwHDrWAHUE9MbIXuevI
   253RRzuMTstEEZnW1Fuj2TTOiDKvFqbkRYLKO9eoun21CAR+xKSVmXnU6
   g==;
X-CSE-ConnectionGUID: rpqKYq4nQeakMNBWRsWSUw==
X-CSE-MsgGUID: tQal1+H5SZSxHhvEUgLxPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5933090"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5933090"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:41:14 -0800
X-CSE-ConnectionGUID: X7kzD50lRM6EXmUPOwgXsw==
X-CSE-MsgGUID: A0Z64nwdTNe9dvWdX/jv+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15795022"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 07:41:10 -0800
Date: Fri, 11 Dec 2026 17:41:08 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Palmer <daniel@thingy.jp>, Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] serial: 8250_dw: Add MStar MSC313 quirk
Message-ID: <axwZlCfK5b-sNO5G@ashevche-desk.local>
References: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
 <20261211151247.1591079-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211151247.1591079-2-angelo.compagnucci@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_074114_680829_8DC160D6 
X-CRM114-Status: GOOD (  18.00  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 04:12:47PM +0100, Angelo Compagnucci wrote:
> 
> The MStar MSC313 and the later MStar and SigmaStar SoCs use a version
> of the DesignWare APB UART with these differences:
> 
> - The USR register is at index 7, not 0x1f.

IIRC the 0x07 is used as a scratch register. There should be no other
(extended) register at offsets 0-7.

> - The CPR, UCV and DLF registers do not exist, but the CPR offset does
>   not read 0. Skip the port setup that probes them, and set the port
>   type and the 32 byte FIFO directly.
> - Gating the baud clock while the port is in use hangs the bus. Do not
>   change the clock rate in set_termios(), like for the StarFive JH7100,
>   because it gates the clock to do that.

It all sounds like a really broken HW (integration).
Where is the pointer to datasheet?

> Add a platform data entry for the "mstar,msc313-uart" compatible.

...

> +	if (quirks & DW_UART_QUIRK_MSTAR_MSC313) {
> +		/* No CPR, UCV and DLF registers to probe */
> +		p->type = PORT_16550A;
> +		p->flags |= UPF_FIXED_TYPE;
> +		p->fifosize = 32;
> +		data->skip_autocfg = true;
> +	}

Can't we provide a hardcoded value of CPR instead of all this?

-- 
With Best Regards,
Andy Shevchenko



