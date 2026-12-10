Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AA0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dHBDemIV;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jgz9AT8F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N2WU+Eu4TkiFT8QPOEE/GBOa+1BD9OxcSKUuJvpvF5s=; b=dHBDemIVDtoASJlak3+cGWwqVG
	ntIDk9ViPhO3RVu1i1qKxGycs9hQX9Jmxfe4da2IAzoTZYno1Pfw56SWx3BiuRGW2oImV7Gqrv90x
	BwYqMg7aCrh8RiyEqvFMsRpyx2LkSnXdlonTQ5umVPwYq2eUU0ouumww3w1OsCe2zkjjafILyMrVs
	Y9vt1aJ96+I/GPShGqXauGdBoE+G8eNWzgySpdPRjH9LMjnfaZjzY8uD4HuUirPOYNUPw8QHUB3Ld
	5H76h24l/2OECBApMUSrY6v3tpXyyi1p5LZIRLCb4exPdNxfoOZhlQwv0SqlognslLkNeI8oyKUGh
	UNzRfdPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgOC-0000000FpE3-3KGJ;
	Thu, 10 Dec 2026 15:49:00 +0000
Received: from mgamail.intel.com ([192.198.163.18])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgO9-0000000FpD6-38Ak
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:48:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796917738; x=1828453738;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=N2WU+Eu4TkiFT8QPOEE/GBOa+1BD9OxcSKUuJvpvF5s=;
  b=jgz9AT8FjG32SNXGMz1neoW43bJysWnmK/btJUhSpfCRU5fwSnlZyN+W
   Cib851Z5LR8Fs6S9wvi4Wc2UWHh+PsidPIEvrb3Z1hetkIguyNgDkrfEb
   mhIaJ5TkU1+ES+fOf0u1d+7AjSVsohCW9WLHAjVE6rebnQ5swnmA4ryfA
   BSaPjdWF64k48SFJwQPG3rZ3jVM63hm/rR9R2ybter+v6w/zNHuLsowNI
   4zMv+d88nH/jskZCMTxovdhIt3rPewr/u7mjRj81kCduEWBGZyy/Q+gzw
   e93X7iENAIURaNUfkPYQClZINg1KzaCeIGRvIhnRjgX1tiwqXGJeT0H6j
   A==;
X-CSE-ConnectionGUID: 4LBmccaNSpuaEk/uM8A/eA==
X-CSE-MsgGUID: XGhxjrOzRvKjPDGv823CbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5917993"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5917993"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:48:58 -0800
X-CSE-ConnectionGUID: mIeoa5Z/Rne5cCLDJG4hhQ==
X-CSE-MsgGUID: GTb8a34ZTFuCILJH7uAMZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="17263861"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:48:55 -0800
Date: Thu, 10 Dec 2026 17:48:53 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Shih-Yuan Lee <fourdollars@debian.org>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>,
	Haojian Zhuang <haojian.zhuang@gmail.com>,
	Robert Jarzmik <robert.jarzmik@free.fr>, linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] spi: pxa2xx: rename local status variable to ret
Message-ID: <axrJ5V4zJWyArDjZ@ashevche-desk.local>
References: <20261210153108.27122-1-fourdollars@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210153108.27122-1-fourdollars@debian.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_074857_794588_49FEF70D 
X-CRM114-Status: GOOD (  13.36  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:31:08PM +0800, Shih-Yuan Lee wrote:
> Rename the return value variable from 'status' to 'ret' in
> pxa2xx_spi_probe(), pxa2xx_spi_suspend(), and pxa2xx_spi_resume() to
> conform to standard Linux kernel coding conventions. While touching
> those lines, join the wrapped request_irq() call onto a single line and
> simplify the gpiod_ready error check with PTR_ERR_OR_ZERO().
> 
> Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>
> ---
> Split out from [PATCH v18 1/6] ("spi: pxa2xx: PM fixes, teardown
> overhaul, and LPSS restore for MacBook8,1") and rebased onto
> spi/for-next so this standalone cleanup can be applied independently.

This confuses me. Mark can apply the first patch in that series
separately. Do you have any changelog from that and this one?

Note, it's assumed that your series (or individual patch) are made against
spi/for-next to begin with.

-- 
With Best Regards,
Andy Shevchenko



