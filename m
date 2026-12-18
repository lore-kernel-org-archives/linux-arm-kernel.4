Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778F9606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 23:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K4fQ2KIL;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D0fK6QjL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oL9eLqrPGuOIjNbT6np37H6/OWXnDyHgx6zmhPrHVfA=; b=K4fQ2KILasnHUlUO+mA6snFxDF
	pgpSilZvkWj8BezzYPhwKKtjskyIJByxpBlMo+/vTZaajyxZpiuj1nBJYFqnsnaS19DYjAxwmUoxg
	hxuuzUc2/lJnfn6WmuQMpMVc3lQM5IxYBeb5oOuRyQrjbKGCM9hSqh73R6UKJOmPDHNE70zn/cY+l
	5ndYgqJlVFE8s+O0naXQ0BEbPkSvPVwQJyGIMje22r4o+TuRWJx/npkE1DnsuaV95tHS9N3Q81Qrf
	X+azevZ8qXJMf78yJsrqUN7co2twrIw4ANw4CAu58Bl9fII8IBqK5rmjr+X3IiMvKMU8SgijqwLJT
	zdDQWBSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegvr-00000003l7B-1O4f;
	Fri, 18 Dec 2026 23:00:11 +0000
Received: from mgamail.intel.com ([198.175.65.20])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegvm-00000003l6n-3CGo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 23:00:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797634807; x=1829170807;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=oL9eLqrPGuOIjNbT6np37H6/OWXnDyHgx6zmhPrHVfA=;
  b=D0fK6QjLqIj8M5JrB6YaecX7Iihsm/mfTHuJGJSTvrcMkMRcFzjLQPgl
   dcy6rqJDF5UEmB1Cip+pKJVvgPFo+8i5mI5YkdO/PvyFLXrGhB0nrgewl
   9HITTkZhW2JvD3rs2aPRXwUUjShxCXeKUU8mB3XCrM95CivGwZJomM1j0
   CcNzAnl4CNX2cvqx87Pcd6sqX5rfaszABYfK9nptrJEyWo349koqlk2C4
   FrrZC/fyC3aHnaeSGYJ4mBloRAVVIEuL/W53X07179glooj64oUWAR4Ze
   zmXfhRr9id6JmtezVRDG+esH7gJmpa0WBFXXrHwLJMAoJ94j/3RBOqd7q
   g==;
X-CSE-ConnectionGUID: HNihrMkISqCJ61evhNxv9w==
X-CSE-MsgGUID: LBaIY8qORRWPaIMhUsBvcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6849806"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6849806"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:00:05 -0800
X-CSE-ConnectionGUID: jeOt1b19S6uAnzA8yqbHwQ==
X-CSE-MsgGUID: ABzmPsGjSYqszEFh8B0HPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18309510"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:00:02 -0800
Date: Sat, 19 Dec 2026 00:59:59 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] spi: pxa2xx: Load idma64 before the controller drivers
Message-ID: <ayW674MzTdIzyERb@ashevche-desk.local>
References: <20261217194157.10786-1-christophm30@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217194157.10786-1-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_150006_850153_A78A52E0 
X-CRM114-Status: GOOD (  22.55  )
X-Spam-Score: -5.1 (-----)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 08:41:57PM +0100, Christoph Müllner wrote:
> On Intel LPSS, the DMA channels of the SPI controller come from idma64.
> If both drivers are modules, spi-pxa2xx-platform may probe the controller
> before idma64 is loaded. As it requests the DMA channels only when it
> probes, the controller then stays in PIO mode:
> 
>   pxa2xx-spi pxa2xx-spi.5: no DMA channels available, using PIO
> 
> This happens on every boot of a Huawei MateBook 16s (CREF-XX) with the
> Fedora kernel: spi-pxa2xx-platform is loaded from the initramfs, and
> idma64 about three seconds later from the root file system.
> 
> In PIO mode the interrupt handler can't keep the Tx FIFO filled. On this
> machine a loopback transfer takes about 4.5 us per byte at 5 MHz as well
> as at 10 MHz, so at 10 MHz the clock is stopped for most of the time. With
> DMA it takes 0.8 us per byte at 10 MHz, which is the time on the wire.
> 
> The fingerprint reader of this laptop (Goodix GDIX51C0) needs the DMA
> mode: it drops the end of a reply that is read with pauses or at less
> than about 4 MHz.
> 
> intel-lpss has a soft dependency on idma64, but this has no effect if
> intel-lpss is built-in, as e.g. in the Fedora kernel. So other machines
> with an LPSS SPI controller are probably affected, too.
> 
> Add idma64 to the soft dependencies, so that it is loaded first and gets
> added to the initramfs, too. Move them from spi-pxa2xx-platform to the
> core module, so that they also apply to the PCI driver.

> Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

Hmm... But it was your idea and a fix. I just reviewed it, not suggested from
day 1.

...

> +MODULE_SOFTDEP("pre: dw_dmac idma64");

For this we have

include/linux/dma/idma64.h:12:#define LPSS_IDMA64_DRIVER_NAME           "idma64"

So, add the include and

MODULE_SOFTDEP("pre: dw_dmac " LPSS_IDMA64_DRIVER_NAME);

Maybe we should do the same for dw_dmac, but that is unrelated to this change.
Of course, if you add the one, I will happily review it.

-- 
With Best Regards,
Andy Shevchenko



