Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99ED0606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 11:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v4Ehub9R;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GPyjiMyd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rKbtopcZJcfWibw3RCuaCkroKrVVN0N2ymOKMgQk4Ns=; b=v4Ehub9RFpZYuw8fgPk9yNWgOI
	zuoKdvMDo//kuXycEBE6Kq66oBgEndVyzCMfbjL0rrEixrAM5jESpX95SDDXcEAsu5N5xQ/76dTWi
	rh4wfRDK9GJr5XlzRAnGOe8NKWoD7LhnqbS6JPYFw8xB/kY0uqtr4EHFkKJkH4rP49lWU5CPgSHmd
	Hw1ZKBSQYb52KvzUonQhgNGmHDtAExq2W5QNdrorIRpOIa8Pg+tJBqukrxDXma4fJ9l7UtM/cNZIp
	ERLvhnlQeRAomWYxm4XIO9mWwb94+JMWqR2hXtsKPs6ichcL0nCZhmcjgxAtYUIIESto9aXfw9Llq
	TIH0an2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzsj-00000004NXM-1Jl5;
	Mon, 30 Nov 2026 11:49:17 +0000
Received: from mgamail.intel.com ([192.198.163.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzsf-00000004NWi-2i6e
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 11:49:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796039354; x=1827575354;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=rKbtopcZJcfWibw3RCuaCkroKrVVN0N2ymOKMgQk4Ns=;
  b=GPyjiMydXqm7QFHeVXLF2qCVkJ2i7Nm6O5aZoiMHHBeWj+04XTphEpM6
   fDyE1gt5orceUta4Oln+gwYHkZUULk3wi2mVFr4DmMiQDe1xYGtjcZGNR
   P/iqWxq+A1zjDQngz04KPW0t7jFE9Nz0H9DKwS+kBQ1fSaYWk2M0WCN6R
   lldJo1pFUmk/FUZHxDKv/ZItEN2r0rDSK2RAXqDbwL+efr9sJfHxqNzHG
   7R1jP6bJp/+SMgosT2SwspVJEaWT03SV8QzdkK/WkptQIR7oTzL3Tb78j
   JY0UNbmjaJyUEeL2+sKTuVrvBDl/MTl8ZJJTOhBZNB7zjEhxtXHO1olW0
   w==;
X-CSE-ConnectionGUID: k0EyMVKUSla4rkSoUDkb7g==
X-CSE-MsgGUID: 2nk6ZjxgSsWflypA3bNunQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4756578"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4756578"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 03:49:12 -0800
X-CSE-ConnectionGUID: jlx96aE1TASh/fX57yrgoA==
X-CSE-MsgGUID: 86t5mIpKRWOGOQPAsV/XUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12788305"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa004.jf.intel.com with ESMTP; 30 Nov 2026 03:49:05 -0800
Received: by black.igk.intel.com (Postfix, from userid 1001)
	id 5D77E98; Mon, 30 Nov 2026 12:49:04 +0100 (CET)
Date: Mon, 30 Nov 2026 12:49:04 +0100
From: Mika Westerberg <mika.westerberg@linux.intel.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Codrin Ciubotariu <codrin.ciubotariu@microchip.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mika Westerberg <westeri@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Janusz Krzysztofik <jmkrzyszt@gmail.com>,
	Tony Lindgren <tony@atomide.com>, Vignesh R <vigneshr@ti.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Linus Walleij <linusw@kernel.org>, linux-i2c@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	linux-omap@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, Peng Fan <peng.fan@nxp.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v2] i2c: Convert to subsys_platform_driver()
Message-ID: <20261130114904.GJ953667@black.igk.intel.com>
References: <20261130-i2c-subsys-v2-1-54bc7dcd0bee@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130-i2c-subsys-v2-1-54bc7dcd0bee@nxp.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_034913_721746_BD8D6639 
X-CRM114-Status: GOOD (  11.26  )
X-Spam-Score: -4.2 (----)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Mon, Nov 30, 2026 at 04:08:08PM +0800, Peng Fan wrote:
> From: Peng Fan <peng.fan@nxp.com>
> 
> Replace the open-coded subsys_initcall()/module_exit() platform driver
> registration with subsys_platform_driver().
> 
> No functional change.
> 
> Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vz@mleia.com> # I2C PNX
> Signed-off-by: Peng Fan <peng.fan@nxp.com>
> ---
> Changes in v2:
> - Collects R-b
> - Drop empty line, add back some comments, move subsys_platform_driver
>   above "MODULE_X" macros for some drivers. (Wolfram Sang)
> - Link to v1: https://lore.kernel.org/all/20261104113316.1634141-1-peng.fan@oss.nxp.com/
> ---
>  drivers/i2c/busses/i2c-at91-core.c          | 14 +-------------
>  drivers/i2c/busses/i2c-davinci.c            | 13 +------------
>  drivers/i2c/busses/i2c-designware-platdrv.c | 13 +------------

For i2c-dw,

Acked-by: Mika Westerberg (Intel) <westeri@kernel.org>

