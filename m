Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07960606A334
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LpyGSxL2;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S20X4Jbx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CJr1ORsfmMeE0oS6yab8qyOAjSj6h0eE/UIw5+XTspU=; b=LpyGSxL2OuMxkXN/JFASXou+m9
	ihPd8M5WoKmZXEEXqYmbxwUfiTseQKL7Ky2Lea/OCJnEMrmpOeyJhm6cBd4ABVAsqAIL9BwWRC7Jh
	TQA3SefeUq7kSAIDSgLRD3ab1dBgQsL+0vvNG7XGmaPa2aVFTdJOKNBqjOz05VNXGd9N22lfngvhs
	FuCSCtrtXWaEK3QwjfbwPrxYZX+ZOpdbdmQEosEySCm5kAMKhTbhd/CnEshOIhCUXtF65BrDtsk0F
	wKPwF+yULyDxpyXWZ58kfELh1/pkS1FC8sNjGxVRXVmdYEOsnSlDrhc4VFAUnfdltJ/zLb/yNJBUv
	n0E27rvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgTX-0000000FqEb-3tMY;
	Thu, 10 Dec 2026 15:54:31 +0000
Received: from mgamail.intel.com ([198.175.65.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgTU-0000000FqE2-2smH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:54:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796918069; x=1828454069;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=CJr1ORsfmMeE0oS6yab8qyOAjSj6h0eE/UIw5+XTspU=;
  b=S20X4JbxSllssbg91uyQ1Xz/ulMdcKxc9R9eWEcG4kCOEw/boCvfmGLx
   OkJ0vlzofhiSXOUlS/XQVSObedUap6w1jRakj6lIO3lXPz8FkKMWcSns8
   pGZNIyadwOE+4yNFkwJIAspCOw9uuBax4pyIIXdcGyZpV6WHE6rPTIoyX
   15UN6sadjxvGV/wG11ia4cCjpBUHHgBnxg/Znv1eqWJsIWIV77sAQEHhA
   oQR6e2R7EnlQbc2Ww/T4ykfswl0LNcdVyii4vWv3cmNvN73ER/7KYCqCZ
   XK20KcNtnto3U0jYOrEzBkBGBMidzRXk60B5kMRvp3V8nLu+KtSZt8tex
   Q==;
X-CSE-ConnectionGUID: 35PLi9FHQsiLZqI+p7XZkw==
X-CSE-MsgGUID: aMsRQ8csTQaMKLXti06wKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5843680"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5843680"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:54:28 -0800
X-CSE-ConnectionGUID: +4pNS61ASGafdhZjVEX/1w==
X-CSE-MsgGUID: UxrrNbIUTvKJPdF7B//krg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15721942"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:54:25 -0800
Date: Thu, 10 Dec 2026 17:54:22 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Shih-Yuan Lee <fourdollars@debian.org>
Cc: Mark Brown <broonie@kernel.org>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>, Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>,
	Lukas Wunner <lukas@wunner.de>, linux-spi@vger.kernel.org,
	linux-acpi@vger.kernel.org, platform-driver-x86@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v18 2/6] spi: pxa2xx: acquire active PM runtime reference
 in interrupt handler
Message-ID: <axrLLqlKL-j7HeS-@ashevche-desk.local>
References: <20261210001155.12001-1-fourdollars@debian.org>
 <20261210001155.12001-3-fourdollars@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210001155.12001-3-fourdollars@debian.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_075428_873933_7850D3B0 
X-CRM114-Status: GOOD (  20.33  )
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

On Thu, Dec 10, 2026 at 08:11:51AM +0800, Shih-Yuan Lee wrote:
> On a shared interrupt line, ssp_int() can be invoked while the SPI
> controller is suspended or transitioning power states. Checking
> pm_runtime_suspended() without acquiring a reference before accessing
> MMIO registers is not atomic: another thread executing runtime suspend
> can drop the last reference and gate the clock immediately after the
> check passes. Accessing unclocked registers then leads to PCIe
> Completion Timeouts and system hangs.
> 
> In addition, request_irq() is called in pxa2xx_spi_probe() before the
> clock is enabled, controller registers are initialized, and driver data
> is attached, allowing shared interrupts to fire against partially
> configured hardware.
> 
> Ensure the interrupt handler runs only when the hardware is clocked and
> active:
> 1. Call pm_runtime_get_if_active(dev) in ssp_int() to atomically check
>    that the device is active and acquire a PM runtime reference. When
>    CONFIG_PM is enabled and the device is not active (return value 0) or
>    runtime PM is disabled (return value -EINVAL, e.g. during system
>    sleep), return IRQ_NONE immediately without touching MMIO registers.
>    When CONFIG_PM is disabled, proceed with servicing the interrupt.
> 2. On exit, if an active PM reference was acquired (> 0), release it
>    via pm_runtime_put_autosuspend() when an interrupt was handled
>    (IRQ_HANDLED) to preserve the autosuspend delay, or via
>    pm_runtime_put() on IRQ_NONE to avoid refreshing the autosuspend
>    timer on foreign interrupts.
> 3. In pxa2xx_spi_probe(), attach driver data with dev_set_drvdata() and
>    move request_irq() after the clock is enabled and hardware registers
>    are initialized, right before spi_register_controller(), ensuring
>    driver data is available to runtime PM callbacks and no interrupt can
>    run against unconfigured hardware. Update error unwinding to match
>    the strict LIFO order.

It looks ugly. Just split the current IRQ handler to a body of it and wrap in
the new function (with old name) the PM handling. Actually, you can split the
helper first as we have already PM handling, but that handling is not fully
correct. That's what this patch tries to achieve — to fix it.

TL;DR: Split this to two:
- split out body of the handler to a new function
- amend PM handling

-- 
With Best Regards,
Andy Shevchenko



