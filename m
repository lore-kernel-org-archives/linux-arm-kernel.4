Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6906606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 10:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cY20JknS;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ADcte0W6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zNUaCAWSDXIsjXthTUCkUv8W1T+OMDeJuxIz7zLcWlg=; b=cY20JknSUy43pyxvjxroX5TTDp
	Ch0J7f5aYKb0peM6ubi5bJw86ORSSnowwDnTT+eXjI01UshIHKUS7WUczHLbrKw0SFuhwWXsiDVez
	j8UepXWQwxs7i2M2MPIIP1sQRlGJMHYJk8nEAnT0mOFLBt4lJBNVOhaEZsZ8U8kjEgZoIl2CdMmqL
	FOcKdmu1zvXIO6E+E4LT09C5nDy+kC59zV7L31qmvF1h/pIyVSa8q91r3ogU1tt3EAgG9ZRfX88DE
	eslIXERKUa1f7LvkAeX9qjyEOy5BW1fG82R5njJqmHpxBwOfl0J5UtWnoKKlHYtOo2eqaWt+VdX5t
	iLWXiCXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiUQO-00000003mvU-1diL;
	Tue, 29 Dec 2026 10:27:24 +0000
Received: from mgamail.intel.com ([198.175.65.21])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiUQL-00000003muy-158L
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 10:27:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798540042; x=1830076042;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zNUaCAWSDXIsjXthTUCkUv8W1T+OMDeJuxIz7zLcWlg=;
  b=ADcte0W6VLR3uXusSiMMGCJkcCvN+wZNShbJq7K1zZuxmBUoFskGveF/
   oVxyPD1iqYf33OjrTCzzh/oGgxlUVwmB241kSUX/Jh+OLDRXqNUt0UoPg
   mlWJboxDRpXWXiGL23y6cdOPPm4LHAnNjbBzcsQLctdJF6LWkYVzBYMuM
   0NmoUWmupAXx/j3Z8HqxbG3oBHHX48hHAU7lqi1iUL9Sm7coP6rs3AwRl
   bf8RxTVtx6w4uUAGloa3+BxfBYYHRM3HfAogxYEZh/ZuDNtxaYs+SHGDj
   N6V8RWq3tUT3fumHZLBc0jmRuplRlXQ1pbX5BE9PvpsN45XaA2NtGzWRd
   w==;
X-CSE-ConnectionGUID: gM4cUsT7SLW+261cbva36Q==
X-CSE-MsgGUID: 29J7Kn8ZTreC1wrtUm9erw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7609488"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7609488"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:27:20 -0800
X-CSE-ConnectionGUID: /ULk5QMiTp6zEVxFyFszkQ==
X-CSE-MsgGUID: o6SSD2JHTsWXFrb6Z4kcdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20195331"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:27:18 -0800
Date: Tue, 29 Dec 2026 12:27:15 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>
Subject: Re: [PATCH] spi: pxa2xx-pci: fix clock leak on unregister
Message-ID: <azOLA5iiiO2HYnze@ashevche-desk.local>
References: <20261219041447.272337-1-26031212453@stu.xidian.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219041447.272337-1-26031212453@stu.xidian.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_022721_346549_97FD2931 
X-CRM114-Status: GOOD (  11.85  )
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 12:14:47PM +0800, Xincheng Wang wrote:
> pxa2xx_spi_pci_clk_register() registers a fixed-rate clock using
> clk_register_fixed_rate(), which allocates a struct clk_fixed_rate.
> However, pxa2xx_spi_pci_clk_unregister() calls clk_unregister(), which
> unregisters the clock without freeing the allocated struct clk_fixed_rate.
> 
> This leaks a 64-byte struct clk_fixed_rate whenever the device is removed
> or probe fails after clock registration, as reported by kmemleak during
> driver unbind testing in QEMU.
> 
> Use clk_unregister_fixed_rate() in pxa2xx_spi_pci_clk_unregister() to
> properly free the fixed-rate clock structure.

> Compile-tested on x86-64 with W=1 (no physical hardware).

This paragraph may go after the '---' line below.

> Fixes: afa93c9017fd ("spi/pxa2xx-pci: Add common clock framework support in PCI glue layer")
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
> ---

Otherwise LGTM,
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko



