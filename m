Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F243B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ipsR4RCY;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BBvFvUpE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BvcV0LOBk0FXChT4EY77SBHpDUO7iG2xS5/Xu0yE6/o=; b=ipsR4RCYf4PBpsjsWqYh/e7P9G
	v/0jCUDllgSLU8xsEAQjw95SGmguQvB4nuLYmwyf3zUvHyFp5Q8Y+6ufyyVj0nQk/PWZFYO2kFhOs
	08rhJWzElcwNKWcyS/fTK8jQ2XeFFzyTmQWqWdnCp6gimRbscbYk57qd5O8DMKVuKy33jpenbSs64
	NJzFaKey++4IN8apF4ILRJL+i0zd2wUslw7gOqxZTXfc0GbEA8kcmBdByuACvcZ2O3WScVMPi3Hfo
	sV7SjX4ddE5kLvxoZ2Mg8OxZn8md1iDvQyTsZNSJX2FXT4UU5+v0N5DiRKkyi8Lg1n6a65mYktWg3
	OH1Om5aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgWl-0000000Fqyf-2j2Y;
	Thu, 10 Dec 2026 15:57:51 +0000
Received: from mgamail.intel.com ([198.175.65.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgWf-0000000FqxQ-0SuA
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:57:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796918266; x=1828454266;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=BvcV0LOBk0FXChT4EY77SBHpDUO7iG2xS5/Xu0yE6/o=;
  b=BBvFvUpE8R8+IMsZHozFIvYNFit7IMjH3CzheH7Jl/108tqi8xsrVsbP
   voToI8kxZHN2Owly705jRCvOFFuDRyUTcsbmqvhfLUGrgUryms7SReLtc
   FLtEGVYOWrFc8r0xVJiH1Av3AZFfniPa3vUayNGjHau95xK4PY1yFo/9Q
   qPDIzeoO2tToVCbzuLRwwLnomfLxcQ99Rr2i5WvDRetam7JL2UuAGj3C6
   ZcP5eFHz17l7Ch9MxraLHgYXgDT4RJa1enX1EUzwK4GnxpGs023IxeSZF
   menr43jKOOGoDoZaYr2i0li/rfUEw6RR9q+AJEJqntbbVTZCZcs5LMK7U
   g==;
X-CSE-ConnectionGUID: 2aAW2hq3T2ai+VZ9sO+D5Q==
X-CSE-MsgGUID: f+NLDARnTRSMmoWut4M5+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5844169"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5844169"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:57:45 -0800
X-CSE-ConnectionGUID: P6VGI+VSRG2UpB39s8ctiw==
X-CSE-MsgGUID: qyDDrEFmTpykDdk1M7/m0A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="17340147"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:57:41 -0800
Date: Thu, 10 Dec 2026 17:57:38 +0200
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
Subject: Re: [PATCH v18 4/6] ACPI: LPSS: extract shared LPSS private register
 context helpers
Message-ID: <axrL8hzGvc-15t3v@ashevche-desk.local>
References: <20261210001155.12001-1-fourdollars@debian.org>
 <20261210001155.12001-5-fourdollars@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210001155.12001-5-fourdollars@debian.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_075745_195736_65CBA8D8 
X-CRM114-Status: UNSURE (   9.49  )
X-CRM114-Notice: Please train this message.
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

On Thu, Dec 10, 2026 at 08:11:53AM +0800, Shih-Yuan Lee wrote:
> Move the Intel Lynxpoint / Wildcat Point / Baytrail / Braswell LPSS
> private register reset definitions, register count, and save/restore
> helpers out of drivers/acpi/x86/lpss.c into a shared header
> include/linux/platform_data/x86/lpss.h.
> 
> This allows PCI-mode LPSS drivers such as spi-pxa2xx-pci to reuse the
> same reset deassertion and private register context save/restore logic
> across system sleep without duplicating the definitions or loops.

Why are the new helpers in the header? Use namespaced exports and keep those
functions hidden. What you will need is stubs for then the LPSS is not
compiled (in).

-- 
With Best Regards,
Andy Shevchenko



