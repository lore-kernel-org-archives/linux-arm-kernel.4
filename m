Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D967A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YLlPNOmI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQ1odEk3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PRIOzAgWYpkszKub/MkXx0NNSKdS08C4TzBd1lFlou0=; b=YLlPNOmIsdIyROj1fZnDrEZrKn
	X7gofmnzVnLzu9eiMw7VXUCn7KVmKlDZYMd7J7KWSe5wCCFrnZ2CoFVGHHOy3PkrBBWcv8xfgkj+R
	e912lnCGkv7BDtZN/twXxV+aYF0rxoY9qqfVD4gVJrRsn0lip8u+XwaIyOlO6pdBZRsyxeT+aR6+W
	4jYspnoIybRPJpb2pQSn5FqNxwWeQPnQNN7INsYcGqxy2ki55E4BLMJr+rOsb1/Vt4lfGx/BzZf6l
	gzDRaeBd7s61OtpE/qppQ4mISxnXYwb3CoO0p0VOuZgUxgTlxudWgJlFPm7RvWSkqCg2hRCDeetul
	9sGAMxug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK47-0000000CYCZ-2OyL;
	Wed, 09 Dec 2026 15:58:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK46-0000000CYCQ-3UNE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:58:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 767724008C;
	Wed,  9 Dec 2026 15:58:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 785801F00936;
	Wed,  9 Dec 2026 15:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831926;
	bh=PRIOzAgWYpkszKub/MkXx0NNSKdS08C4TzBd1lFlou0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CQ1odEk3MdHfBApFt/I9xncCZMWTIdrqi4TU2NjrACj9HwZY3Rtnb5WiLRfJTxXXO
	 OhRHDsb9wFJDrpk94v1rAL4YuMiJumgw0ogtg1oQBXR1hPIQdbaCUhGdcKanQ8uBZB
	 hBT4iDLM0mIpi12PakpXHC+dMiO4MO0R1EXAo9kgEI8aXqxFaMV5TKRbDBhZi4Be6A
	 Z4SdRo8PpPpTjRrxTz39J1tT2SI56nywgHSxj7cnu//5hoU5/QxoWKp2hziMfq/IpW
	 Ja2h9Nq2jAVaT0YGW/gifGkBu4QuABqnuVewqo1w+U1eGINnjhGmWtpD2gjaBNivP4
	 kJbWSZpsWaWcw==
Date: Wed, 9 Dec 2026 16:58:41 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
	Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>,
	Timothy Hayes <timothy.hayes@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Sashiko AI <sashiko-bot@kernel.org>
Subject: Re: [PATCH v4 00/13] irqchip/gic-v5: Fix misc IRS and ITS host
 driver issues
Message-ID: <axl6sflO_1AuzuOM@red-moon>
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com>
 <877bhkjkh6.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <877bhkjkh6.ffs@fw13>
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

On Tue, Dec 08, 2026 at 08:32:37AM +0100, Thomas Gleixner wrote:
> On Wed, Nov 25 2026 at 14:40, Sascha Bischoff wrote:
> > This series fixes issues in the GICv5 host IRS and ITS drivers.
> >
> > The ITS invalidation serialisation fix addresses Sashiko's report of a
> > race between event and device invalidation commands [1]. The other
> > patches fix IRS allocation and routing, ITS table selection and cache
> > maintenance, ACPI coherency handling, and resource cleanup. The IRS
> > synchronisation change prepares for upcoming KVM callers.
> >
> > Since v2, Fuad reported missing cache maintenance and L1 invalidation
> > when allocating an L2 device table, as well as unsafe table cleanup
> > after a hardware timeout [2]. This revision includes his L2
> > device-table cache-clean patch and fixes for L1 invalidation and the
> > host ITS timeout paths. The L2 IST timeout patch is deferred at
> > Lorenzo's request while he reworks the approach.
> 
> I wanted to pick this pile up, but stumbled over the following:
> 
>     1) All but patch 3 have a Fixes tag
> 
>     2) Patches 4,5,6,8,9,12,13 have a cc:stable. The others not..
> 
> That's confusing at best and I have no idea what's the plan here.

Sorry Thomas. I think that all fixes should go to stable and the non-fix
either moved to the end of the series or be resent as a standalone patch
so that it can be queued separately - whatever is best for you.

The series needs to be resent anyway since a tiny change spotted by Fuad
is required on patch 9.

Thanks,
Lorenzo

