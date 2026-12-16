Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13789606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 00:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t0g1jHvB;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WsRfeHFD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=61AgZWlOD3utBwPKDS9ppAuxag+KU5wS/YDlZp+e3KE=; b=t0g1jHvB1IB2l4Un0IFaeUtpI4
	4xW3xCP14+BMaeJKaeicBihb9zHruLKJQf96t8kZh9+FqINkk9/kwdraAYVorVaqYrSaqKYVuC2it
	1/B4Ghphh2LTptSgKMrEDZMtikX0/UeHXCmyKPagnM7NLYZ587FWKIWX8/FUhngDymmQ78IN3rqAY
	aDFNCMF75Z6dqbJ94nyJBvdNzU6iujlBv+Oxo9v6ejE+da1/pUi/5t3jD4InFSJhzeC8xOHJdWO1f
	n9H2xdnxTK/P8ZZ+CFpPSSrLDfL6drA5Al9YdoPQwBViPWeAqtRxdqplneeVJFMnlT4aPSpDzxEoK
	7YHpBf3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcnb-0000000Bvxr-3vyp;
	Wed, 16 Dec 2026 00:23:15 +0000
Received: from mgamail.intel.com ([192.198.163.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcnZ-0000000BvxO-1fFv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 00:23:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797380593; x=1828916593;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=61AgZWlOD3utBwPKDS9ppAuxag+KU5wS/YDlZp+e3KE=;
  b=WsRfeHFDxb2KWNcrRrZKreQIKUwcBGW7o4i0Wqdq/gY6b+YJ4Uy2RKmp
   07iE7DqxVOtBNqLbuSSxXIVUV9ZDk8ZFZphERNnhB+3CjWU3yX/c2FdTI
   UhU7s+Ue2vGpbeNqH/t34MNovaku4u98p9BtHrok74A3dThkdWUATKixc
   giISwcgeu00w1evEGh6/2/arWcihHPxXYfVleO6zvT+1T9KZyBF2PQk90
   nAVnSYTW2YnJjrQGs1/fmSkhX9JNYWE6vIOI1DnSKJ0HvVfqv1ItHoNl1
   FdXckrsrO2HPlAQfpROqHU4Qu4+MPjswRRmfMGLfsEsVwL/JjzG4gR1Ho
   A==;
X-CSE-ConnectionGUID: hblASFMXQ5CBJWdEoSRTpg==
X-CSE-MsgGUID: CZayb3T4Q2+HefkeqWAfow==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6475432"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6475432"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:23:12 -0800
X-CSE-ConnectionGUID: MKFajhllQ8efADje/VFSlQ==
X-CSE-MsgGUID: YzZ5aKH3QM6hoApZfFdaHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17123096"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:23:09 -0800
Date: Wed, 16 Dec 2026 02:23:07 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] spi: pxa2xx: Load idma64 before the platform driver
Message-ID: <ayHZ6xRKswCgFldZ@ashevche-desk.local>
References: <20261215232227.2415847-1-christophm30@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215232227.2415847-1-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162313_443590_E0EF06E9 
X-CRM114-Status: GOOD (  20.80  )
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:22:27AM +0100, Christoph Müllner wrote:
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

> intel-lpss has a soft dependency on idma64, but this has no effect if
> intel-lpss is built-in, as e.g. in the Fedora kernel. So other machines
> with an LPSS SPI controller are probably affected, too.
> 
> Add idma64 to the soft dependencies of spi-pxa2xx-platform, so that it is
> loaded first and gets added to the initramfs, too.

Yeah, I saw something like this but on the platform with PCI enumerated SPI.
So, what about moving these soft dependencies to the core module
drivers/spi/spi-pxa2xx.c?


-- 
With Best Regards,
Andy Shevchenko



