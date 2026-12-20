Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB01606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4QaXqop0;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CIND69hQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ua6+TupOJOptEKRkqQ85Fj97O8mlfPzx2VoIHtAFhAs=; b=4QaXqop0KkSuIveJsYAoKewgOR
	SuKBrREWkUZPHtvn97uRYo6MzzbPd5T9ZvRwjjKMOXl+nqkzXvLpB1DmDRXVOMJJ9XyJkwxB4D14J
	RCSwboMnQS71wWU75qxnwVL3TZUcRbGOSgpeowOiFYv7q9w3Y+j6K4woVvflwKPz6H3n+jZTUjC+1
	BXhDo6deh+JiuohdBqohFS62aclX7LkMx/KRJFPwbHp0B275RLnoujHkcWPCRO6iZeYo2m8gfzYTv
	m1fmnIcniLe/ZlwijqF43jhoZW02eVNG807bsPaN5EPRboAYzKo2qZxqV1XZio2DgBeQlSgq4WHJ2
	+Ri8ohyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEib-000000066KD-3PsZ;
	Sun, 20 Dec 2026 11:04:45 +0000
Received: from mgamail.intel.com ([198.175.65.20])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEiY-000000066Jm-3TYA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 11:04:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797764683; x=1829300683;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Ua6+TupOJOptEKRkqQ85Fj97O8mlfPzx2VoIHtAFhAs=;
  b=CIND69hQtj9LaYVGISY+EZEQAtqptNM6GpErCritg3kU5zzJ/s5MghvP
   5pScp1exgfhXU810peJ2+fB/EQfnLApduxmd3e6p+1bGByz8V1BPXSv0h
   lNFF2Av3RxkqdMtBFcaRUaXY7QsnTR+k56ZM7dTWz3p0ve6ZMfZwVZ7Ga
   AjwbnmEZsllJYueQVCo11DBpJe33nWGHieQ3X7G01jbV97FHthTMvIAf1
   qJ69eLoi6Lrxj5OeZXbme3laNRcXYh0LdnCoPd1XVxNts2I5Re404DAUQ
   2hzWzyMjTdDgFV5PVgKYToPsYmzB0cY6O8u+b2oFpMSF+CNVZ3DTJqqRI
   g==;
X-CSE-ConnectionGUID: OqFpe5c7ReaetTInj+yrNg==
X-CSE-MsgGUID: dGoAqt7BTqayFbqKCaafCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6913289"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6913289"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:04:42 -0800
X-CSE-ConnectionGUID: TpZFBuR8Qu2BFIk9uJVA2Q==
X-CSE-MsgGUID: KsWh4KCPQTOatTZFrGeZwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18579146"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:04:40 -0800
Date: Sun, 20 Dec 2026 13:04:37 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] spi: pxa2xx: Load idma64 before the controller drivers
Message-ID: <aye2RS7TKwmUeHez@ashevche-desk.local>
References: <20261220095647.660606-1-christophm30@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261220095647.660606-1-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_030442_907431_529FA6D9 
X-CRM114-Status: GOOD (  20.12  )
X-Spam-Score: -5.6 (-----)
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 10:56:47AM +0100, Christoph Müllner wrote:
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

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko



