Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 363B5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QjJPlVJ7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emK3aFlH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0Pb8Z6Uzz3dg/qcivtMFOT2EofESOCPqjBRRQSWBSDI=; b=QjJPlVJ73FJ0ylahaQUlrTWqlN
	8r8+UAZxWRtV5WeKgz7dsIvg498XTsvMzIdd7e2mPq5Wmn7Zq+dbqKxr/ocvy6j46NyEKleSH0E6D
	7wEfZP17RN6hURxjDSMbo7U4yDaFrlsvPX5t26E8ZkpAJoBELRkAPzdeNLa5cUxSWUwG3x/NisJvg
	oteJaemnlrTWx5cr5hyg1pMMmdwxp4F4e4bJY95626oF52aa6PRMwc1cn2/igreTWgZ0PVILbpp8C
	2/OrOQkpWlwhEH6OOI0zrC+GgzOQyjZnHSm3N5EH/mc2DaFNY9vu/ofM23gNVmVNmP4qkftN+xLkN
	m4+tpy7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDuJ-0000000BMZT-04Ho;
	Wed, 09 Dec 2026 09:24:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDu6-0000000BMVg-2GBp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:24:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 991C562058;
	Wed,  9 Dec 2026 09:24:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95A01F0092B;
	Wed,  9 Dec 2026 09:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808241;
	bh=0Pb8Z6Uzz3dg/qcivtMFOT2EofESOCPqjBRRQSWBSDI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=emK3aFlHVpXJ0XmMIFf2Fo3kDA/c3i7H+1kBYExuRWctApsiYG/MtFxZ7lZmdDQPf
	 apBJoqnjw4n41P8DHcJxIkTvAtT/SzPBfnirOvJiJAzJDC7RW2RRNld1uRum+dpcWb
	 oTn7zJFMnflyj5/enmMBu/5oxCuEOpSabAqxsdN2uZ0trzRtw6rRQLf/4Pt2BgHKY6
	 a1xlrlbBaX7v84izrFP5v2zH2Lee3KZ439tjHrCRCsWmirY502GUt7APn6SwBSYXYa
	 r+LbJTvdxdxrGemmVgXvGbdZhNayru7ug0ZqqfR9bqYZcOc8tqPhkDzkpgtbLCmTFD
	 d4zr07rhhYk7w==
Date: Wed, 9 Dec 2026 10:23:54 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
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
Message-ID: <axkeKlWUmWW3LOeC@red-moon>
References: <20261130-acpi-static-table-irq-probe-defer-v2-0-7e854fe7aecd@kernel.org>
 <20261130-acpi-static-table-irq-probe-defer-v2-5-7e854fe7aecd@kernel.org>
 <axMDsQTXprYMTO7e@ashevche-desk.local>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axMDsQTXprYMTO7e@ashevche-desk.local>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 08:17:21PM +0200, Andy Shevchenko wrote:
> On Mon, Nov 30, 2026 at 09:54:37AM +0100, Lorenzo Pieralisi wrote:
> > Resolving the arch mem timer IRQ on ACPI systems might require
> > two-steps if the IRQ is wired to an interrupt controller whose
> > driver has not probed yet at the time the IRQ mapping is carried
> > out through acpi_register_gsi(), which would result in an
> > -EPROBE_DEFER return value that in turn should trigger a
> > driver probe deferral.
> > 
> > Instead of trying to map an IRQ when the arch mem timer device is
> > created, stash the GSIs number and flag values in the arch_timer_mem_frame
> > data structure and use it at driver probe time to map the GSIs.
> > 
> > Add -EPROBE_DEFER handling to the arch mem timer driver so
> > that it can cope with GSIs that are routed to interrupt controllers
> > whose driver has not yet probed at the time acpi_register_gsi() is
> > invoked.
> 
> ...
> 
> > +#ifdef CONFIG_ACPI
> > +static int arch_timer_mmio_map_gsi(struct platform_device *pdev, u32 gsi,
> > +				   u32 flags, int *irq)
> > +{
> > +	int trigger, polarity, ret;
> > +
> > +	if (!gsi || *irq)
> > +		return 0;
> > +
> > +	trigger = (flags & ACPI_GTDT_INTERRUPT_MODE) ? ACPI_EDGE_SENSITIVE
> > +						     : ACPI_LEVEL_SENSITIVE;
> > +	polarity = (flags & ACPI_GTDT_INTERRUPT_POLARITY) ? ACPI_ACTIVE_LOW
> > +							  : ACPI_ACTIVE_HIGH;
> > +
> > +	ret = acpi_register_gsi(&pdev->dev, gsi, trigger, polarity);
> > +	if (ret < 0)
> > +		return ret;
> > +
> > +	*irq = ret;
> > +
> > +	return 0;
> > +}
> 
> This is almost a dup of map_gt_gsi(). Can you deduplicate?

Do you mean make it global ? I can do that though it will require a
!CONFIG_ACPI stub as well - not sure it will clean things up much.

First I'd like to know whether I should move the MMIO timer to the
fwnode approach, which would remove the need for this GSI mapping
completely in this compilation unit.

Thanks,
Lorenzo

