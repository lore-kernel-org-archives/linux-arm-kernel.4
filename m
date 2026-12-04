Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C5E606A339
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 18:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EAj0bxH0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=RrN5UoRR;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HaN37qci
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XoJ4U/PJrh9EOQuBEtMKAabIBMl7k11YSbX1QuwAllA=; b=EAj0bxH02eTi2f6UHVCb99+L5+
	2GqeO9VvAo8IwkS5DRremBm1JMp5VwKUO27AQ69+ozRd5t5NTsSfeOptV8siMT45RwE8QI/AgXWQi
	6aPP+VCXiQGMPuwRjd2QvTTYwYBuF0yzX8/CLWpV3Tdg31jLihqxAhrG0r402otYIBLLxQHFIy6CP
	Y8CtYy5vLhrm8+XBNtrBSmzJ4cuXBHpttoyJ+NZjLGohOHwq+DiZIx3/cSzDJkgkGr8X32nFKeax6
	n4ULk7yW7O3GOuLda+nnTMfOi0DuWBwvW+isy10thb0wsL8rm1cNV2jEXBWZTg8vIpbpAYZzwhzfO
	LzotFqSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXy8-00000001A9J-1mNt;
	Fri, 04 Dec 2026 18:25:16 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXqi-000000019lR-385B
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 18:20:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=XoJ4U/PJrh9EOQuBEtMKAabIBMl7k11YSbX1QuwAllA=; b=RrN5UoRRT/qGKbOT/ar1MgbfAN
	+SDULKowIubb8SoBv3SO5+GQL5Wp69/9BRqThyTt7EvuUTm43wCq3TraVgwiqHWBcrO4Y6GL4+MIF
	Xm6bBzVHAPIt/utxhDAuaGrjm9RzmzuftuDUfSHWTH2CKdeENg1VUhAn2maFbwA5X4SPjWC2+YOz9
	zJVaVoNsoMksaYB0GWhcLGu4B1+HqC8krjTHXOtxMJrmQRUtLY8Xk4VbqnpGqFpj2sN9xaKkZrCn9
	7z1Bn6xo3WqiJhJYrL+Y5CK5mX3qFeCKP9iGbL7Kvppe5O6ajr7CDhDE/3PBawmFOfJGJEHubvtyg
	CiFH4pSg==;
Received: from mgamail.intel.com ([198.175.65.20])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXqf-0000000EgCn-3JNu
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 18:17:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796408254; x=1827944254;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=XoJ4U/PJrh9EOQuBEtMKAabIBMl7k11YSbX1QuwAllA=;
  b=HaN37qci+Gw1/CX9FLGs1nWmLWlBmC0PqPpqBUJG+jU5f2oH5eNXBO1H
   GOuE4q0zZglpdy0tnrDk6y5WCSo5S2Qw4n5e/9m9PLX6tBhCGfD2xe/DM
   UNyk7JSEXPQQB4xclj7wj7lRUvHdtUK/DlDv6EWBJ+koUv6/VlFhHCOwI
   jyzyqkwcZc5HJZxZcDAbwSPEd9OZi9jUf0Ntq58I4RQYMMavArEIpsKee
   udrqf1xlA5BSZ1Gv/Wsm62Y0yC3eigzfzO3qGZgbdxeWrjkPImrgmBg0B
   7iT4ltTJr5yRDmxEAiUkfOp9RRSDvjjA37TKPJktESsL+t2lZyq02gPDS
   g==;
X-CSE-ConnectionGUID: nOZijNg7RKOI+fjNk71B1Q==
X-CSE-MsgGUID: crE3hmAOSMG2Peg5u58J5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5444417"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5444417"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:17:28 -0800
X-CSE-ConnectionGUID: 1e2JQ2LYScq6TxqiLXa+mQ==
X-CSE-MsgGUID: Z1Nu06WPQ2GUEMXotjHPLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14159720"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:17:23 -0800
Date: Fri, 4 Dec 2026 20:17:21 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Hanjun Guo <guohanjun@huawei.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>, Leo Yan <leo.yan@arm.com>,
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev
Subject: Re: [PATCH RFC v2 5/9] clocksource/drivers/arm_arch_timer_mmio:
 Implement arch mem timer deferred probe
Message-ID: <axMDsQTXprYMTO7e@ashevche-desk.local>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-5-7e854fe7aecd@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-acpi-static-table-irq-probe-defer-v2-5-7e854fe7aecd@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_181733_984949_4BAFA735 
X-CRM114-Status: GOOD (  21.04  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:54:37AM +0100, Lorenzo Pieralisi wrote:
> Resolving the arch mem timer IRQ on ACPI systems might require
> two-steps if the IRQ is wired to an interrupt controller whose
> driver has not probed yet at the time the IRQ mapping is carried
> out through acpi_register_gsi(), which would result in an
> -EPROBE_DEFER return value that in turn should trigger a
> driver probe deferral.
> 
> Instead of trying to map an IRQ when the arch mem timer device is
> created, stash the GSIs number and flag values in the arch_timer_mem_frame
> data structure and use it at driver probe time to map the GSIs.
> 
> Add -EPROBE_DEFER handling to the arch mem timer driver so
> that it can cope with GSIs that are routed to interrupt controllers
> whose driver has not yet probed at the time acpi_register_gsi() is
> invoked.

...

> +#ifdef CONFIG_ACPI
> +static int arch_timer_mmio_map_gsi(struct platform_device *pdev, u32 gsi,
> +				   u32 flags, int *irq)
> +{
> +	int trigger, polarity, ret;
> +
> +	if (!gsi || *irq)
> +		return 0;
> +
> +	trigger = (flags & ACPI_GTDT_INTERRUPT_MODE) ? ACPI_EDGE_SENSITIVE
> +						     : ACPI_LEVEL_SENSITIVE;
> +	polarity = (flags & ACPI_GTDT_INTERRUPT_POLARITY) ? ACPI_ACTIVE_LOW
> +							  : ACPI_ACTIVE_HIGH;
> +
> +	ret = acpi_register_gsi(&pdev->dev, gsi, trigger, polarity);
> +	if (ret < 0)
> +		return ret;
> +
> +	*irq = ret;
> +
> +	return 0;
> +}

This is almost a dup of map_gt_gsi(). Can you deduplicate?

-- 
With Best Regards,
Andy Shevchenko



