Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B844606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 22:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gWlfBesV;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FIEBVENE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ENcT7+If84DIzKkzKlPQoZa1/kGuu8h2SFGSaRrD6z4=; b=gWlfBesVbeHIcjHCGVVTH8IbWz
	LXMAO+vE4R5gFNeIxHvqHsnx8nozej/dgI9gB6py3a9UDrZqoUlBQgv4/TCr3YCHF4Mb9lsG/8/l/
	MC/V2HPoX0Udxjkb9+X/xKu3i7n/sFmjgAaXjsIO4sJFaOsnc0EszcygDGcqAJbyZYXH9KG6Kwo43
	9qYduPAeBX094LtsBtgekcC1ujSATbYdzhD/GMA7o8807P+pXtB15EUmvz2UuJfXA2ABFEtabrOBA
	bqxWlGWAGUYU2cz6tj1APARRZ8ALayUn5Jl0mOdWW2SotfnpYsEToXN2xTgq5PhNIOIx+mYPWbVTz
	U37ArFlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjOMN-00000000aXN-0pH0;
	Thu, 31 Dec 2026 22:10:59 +0000
Received: from mgamail.intel.com ([198.175.65.20])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjOMK-00000000aWv-1xrs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 22:10:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798755057; x=1830291057;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ENcT7+If84DIzKkzKlPQoZa1/kGuu8h2SFGSaRrD6z4=;
  b=FIEBVENEApaaMN2+5dN8HmvQlS+8jwBDvUWBsjBdC3CYYGQsEwV2VyGk
   MM1Mff+dtHqhNZi9oDNhgJn8NtooqwKLulNtW5iZy2IB9CRL/H7xBtLv+
   GtalMtmsoep5lbDzeMIdg9YtVblUDUKa7b06sUeC5ZRulZLj1Sb//Er98
   1EalfYgbmgP5aXVBMQoiUrkkguTLdLhwVqMOoeVtQP7pQbmlRS4OSufXF
   j/Pk49Z24CjS7HXmKK9QC9sO4uxdWba8P25TrcF09YtD1N9ONooqEmjrN
   4Xv1oTpT+dz0o6++M7GRhGTeqjGKNow1lXNP+hDVogIazyKFRLA3H6m2v
   Q==;
X-CSE-ConnectionGUID: ZDI+s5cbSe2+1vV2TeKsYw==
X-CSE-MsgGUID: EVEKfvaQRAaZH+Fn5HAeYw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7695861"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7695861"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 14:10:55 -0800
X-CSE-ConnectionGUID: wfUeUEywRhqbw5NwR+1Gzg==
X-CSE-MsgGUID: gysUDJDuRy2BDaYTGSW2Xw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="17757001"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.150])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 14:10:50 -0800
Date: Fri, 1 Jan 2027 00:10:48 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, james.morse@arm.com,
	reinette.chatre@intel.com, fenghuay@nvidia.com,
	gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
	johan@kernel.org, corbet@lwn.net, ruanjinjie@huawei.com,
	driver-core@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn, guoshanqing@sdu.edu.cn
Subject: Re: [PATCH v3 0/2] arm_mpam: Free per-CPU error IRQ dev_id on probe
 failure and disable
Message-ID: <azbS6CeE-CRewr6X@ashevche-desk.local>
References: <20261230125919.1743252-1-liguangshuo@mail.sdu.edu.cn>
 <azVjdRdFjqLpoUVm@ashevche-desk.local>
 <7226259e-058e-4db0-b7ac-b00c679f4d06@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7226259e-058e-4db0-b7ac-b00c679f4d06@arm.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_141056_547800_1A2C1476 
X-CRM114-Status: GOOD (  27.14  )
X-Spam-Score: -5.8 (-----)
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 01:29:40PM +0000, Ben Horgan wrote:
> On 30/12/2026 20:03, Andy Shevchenko wrote:
> > On Wed, Dec 30, 2026 at 08:59:17PM +0800, Guangshuo Li wrote:
> >> __setup_ppi() allocates msc->error_dev_id with alloc_percpu(), leaking
> >> the per-CPU allocation both when probe fails after
> >> mpam_msc_setup_error_irq() and when mpam_disable() tears down MPAM at
> >> runtime while the platform driver remains bound.
> >>
> >> As suggested by Ben Horgan, patch 1 restores devm_free_percpu(), and
> >> patch 2 switches __setup_ppi() to devm_alloc_percpu() while explicitly
> >> freeing msc->error_dev_id with devm_free_percpu() in mpam_msc_destroy().
> > 
> > Can somebody explain why do we need this revert? Wouldn't be better to follow
> > the used pattern and add respective cleanup calls?
> 
> You mean just keep the alloc_per_cpu() and add the required free_percpu()?
> Certainly doable but I don't know whether it is better.

Yes.

> > Using devm_*() and cleaning it explicitly should be well justified. Is the
> > driver already using other devm_*() calls?
> 
> devm_kzalloc() is used in at probe in do_mpam_msc_drv_probe() to allocate the
> struct mpam_msc. This allocation last for the whole usable lifetime of the
> driver. The complication is that the driver can become unusable until reboot
> as the result of an MPAM error (e.g. an MPAM error interrupt or a
> communication failure with the MPAM firmware). As this isn't a probe failure
> or detach the cleanup on MPAM error needs to be explicit. On MPAM error,
> mpam_disable() is scheduled the msc are added to a garbage list in
> mpam_msc_destroy() and then free'd with devm_free() in free_garbage(). The
> garbage handling avoids multiple waits for the srcu grace period. (The
> synchronize_srcu() in mpam_msc_destroy() is a mistake and I will remove it
> shortly.) This error handling strategy is more complicated then I'd like so
> if you have any suggestions on how to do it better they would be very
> welcome. Perhaps I could look into calling platform_unregister_driver() on
> MPAM error.
> 
> Anyhow, for the moment do you think it is best to stick with alloc_per_cpu()
> or it is worth reinstating devm_free_per_cpu()?

In 99.9% cases the cleaning up resources allocated with devm_*() explicitly is
a red flag and shows some design issues and/or misunderstanding the lifetime of
devm. There are, of course, exceptions, but I do not think this is the case.

Also note devm_*() is only allowed for probe stage of the drivers, due to as
I just mentioned above object lifetime issues (even though, one needs to be
careful about use of devm allocated resources).

With that being said, I do not see a good justification for use of devm in your
case. Correct me, if I'm wrong, and happy new year!

-- 
With Best Regards,
Andy Shevchenko



