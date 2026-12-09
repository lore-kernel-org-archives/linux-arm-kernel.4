Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C23F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wrYXMzib;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qsk+HdlC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9NGPKXxUvhfKlPVBZi7wyRvoPR9nhTSKJi1xu9i7M1w=; b=wrYXMzib0xAkBwHRf3ilvIDUEN
	KHxx0tma+tGgIDBMOqe8Maxhp+zW/tmy3OghXrJa2z0tJhPUhvMpOivwcdcsEbm7cv6EZJQj7uRHe
	ofYZD16UHnyfWBBfaFxJRxAnVW+8PNRo7iuqxh0zh9gJYllEGJ92QwE8bIsyAaJsLDjABxo0hW94e
	aRsMz+OXZ43Ok3sQw1TucDbObUCtCDAQYaJN3yjme1ThpSkNl/6htXrbavBbm6Y4kOksngen0txoT
	gJNBGmhidIYyvPrxlLH6Q5yljJcEo6xPu7q8T/r4epl0kKzuiE8yphCwf3tqYZW4/fVZwiy4jIdoz
	Hmf7bNfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFco-0000000Bk4V-0S7H;
	Wed, 09 Dec 2026 11:14:18 +0000
Received: from mgamail.intel.com ([192.198.163.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFck-0000000Bk3C-3UHN
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:14:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796814854; x=1828350854;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=9NGPKXxUvhfKlPVBZi7wyRvoPR9nhTSKJi1xu9i7M1w=;
  b=Qsk+HdlC8fsL0X3T/jVg3KEl5A/GxFAE7TV6syjD6WzbmzZNIPKoYYrZ
   Z/5ur+vaXokfBXjhn9ByXqP8WK0tYl2+QAmAa1zDkc2hjO2/kSoAANpOu
   ttqTSsOJ8RRejQzgAJUgIgktgwgHW3K8NYRf2g9hEpqjb7COpRsPs8/Yr
   Xj3FOvyw4vIxIj87KBy1hURbEixnEl6xk4z0WSGqhF1ZqfCF01I/MubYO
   Gt5YqHmfwJcGU6fo4E4OhQLxszK9RWI8JGtiRp3niIKuIxQzcJ1zSGbv/
   vdweATbVdvXWr3SQu/pVuuSHdJVZq6Ip3ObVfr/XKXoAOzhRC9Q1p//s7
   A==;
X-CSE-ConnectionGUID: +Y7ICMK/RN2lUUj5B1H0Qw==
X-CSE-MsgGUID: gZyAh/s9RrG41CK4PkSQGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5764195"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5764195"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:14:14 -0800
X-CSE-ConnectionGUID: ZkcTvK4wRI2HP0754PpM8w==
X-CSE-MsgGUID: B40GhPLJRNeES6DKDlBy9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15843647"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.67])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:14:10 -0800
Date: Wed, 9 Dec 2026 13:14:07 +0200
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
Message-ID: <axk3_9xffzGkqBn_@ashevche-desk.local>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-5-7e854fe7aecd@kernel.org>
 <axMDsQTXprYMTO7e@ashevche-desk.local>
 <axkeKlWUmWW3LOeC@red-moon>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axkeKlWUmWW3LOeC@red-moon>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_031415_540396_866A0E7B 
X-CRM114-Status: GOOD (  19.29  )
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

On Wed, Dec 09, 2026 at 10:23:54AM +0100, Lorenzo Pieralisi wrote:
> On Fri, Dec 04, 2026 at 08:17:21PM +0200, Andy Shevchenko wrote:
> > On Mon, Nov 30, 2026 at 09:54:37AM +0100, Lorenzo Pieralisi wrote:

...

> > > +#ifdef CONFIG_ACPI
> > > +static int arch_timer_mmio_map_gsi(struct platform_device *pdev, u32 gsi,
> > > +				   u32 flags, int *irq)
> > > +{
> > > +	int trigger, polarity, ret;
> > > +
> > > +	if (!gsi || *irq)
> > > +		return 0;
> > > +
> > > +	trigger = (flags & ACPI_GTDT_INTERRUPT_MODE) ? ACPI_EDGE_SENSITIVE
> > > +						     : ACPI_LEVEL_SENSITIVE;
> > > +	polarity = (flags & ACPI_GTDT_INTERRUPT_POLARITY) ? ACPI_ACTIVE_LOW
> > > +							  : ACPI_ACTIVE_HIGH;
> > > +
> > > +	ret = acpi_register_gsi(&pdev->dev, gsi, trigger, polarity);
> > > +	if (ret < 0)
> > > +		return ret;
> > > +
> > > +	*irq = ret;
> > > +
> > > +	return 0;
> > > +}
> > 
> > This is almost a dup of map_gt_gsi(). Can you deduplicate?
> 
> Do you mean make it global ? I can do that though it will require a
> !CONFIG_ACPI stub as well - not sure it will clean things up much.

Yes, make it available for your code and the existing users.

> First I'd like to know whether I should move the MMIO timer to the
> fwnode approach, which would remove the need for this GSI mapping
> completely in this compilation unit.

Okay, but if you still need it, make sure it's only a single implementation.

-- 
With Best Regards,
Andy Shevchenko



