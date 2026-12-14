Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F71606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 10:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ydUYJMeP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbvg3gcG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UekcWuLjIo0+sfjl2Heke6iDs8Z6Xmf2RWJjsgx/5q8=; b=ydUYJMePUBOXZXTo9pp+eAI8Z0
	eO66NVK0ZJEFqGxZUr1ND2TBbNp69kXSEAORSZkDXkFdeXJnPzgvSjl9W3Qpnh0wHZf9O45OOoLHA
	pREWTjXuxwQ/NIs5nBjf3HlGu3tCThaAYn9nXYaXm7x9qJnodLXTd/ThhqCzQGtTdNr2hA1iiGWnP
	F7Bme3kbQOhH/ECYCv4uTDs6/mGgAQ4ctzWAnuUArAmr7pP8YvrIm39lPtBo5NfQkxRml0rB9C7lk
	1VD+tws9ARCC0qbeGu+nWAzFEqbTiAJaY1jfmF9L/w41xEtH60s7iIRx6Gii0db1+rTEp5gnPCQfr
	s+YS8fbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Tb-000000078Nf-15yw;
	Mon, 14 Dec 2026 10:40:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Ta-000000078N6-0u4F
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 10:40:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 72B0F61FB0;
	Mon, 14 Dec 2026 10:40:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E451F00936;
	Mon, 14 Dec 2026 10:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244813;
	bh=UekcWuLjIo0+sfjl2Heke6iDs8Z6Xmf2RWJjsgx/5q8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kbvg3gcGXszho+Pe+SOinIgn6/tkSH+0yJPFB0OqbDnvyOLNlWRf2Vx78/rfYzOlk
	 UgypVJy/AeLkGB7AcFtJMeUNsDle4UeWGO37ub9El9EqPNx+a7GmqWiUcJkF+Rkdti
	 DXhvnTE5WWwd4gY9GJTr3j+7YQ0BkZ6G8lF3O0xnrW9jiQZakwYmDgrFQopJbeguFM
	 nIIHtgKAy/6mVud6bQpLFMCVmbF8Q27n28GQvz853ts6Ct2x1SXWe7+NrmWgNMJ5Q2
	 41nB/cp8+UBtBrnKXD+v6ao1x133W1+1LEE6IVFvPtnB1iyQM1y/vAAaK3gYKJHzt9
	 FGC8GydF/1JSg==
Date: Mon, 14 Dec 2026 10:40:08 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Wake Liu <wakel@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Yicong Yang <yangyicong@hisilicon.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Pierre Gondois <pierre.gondois@arm.com>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	Hanjun Guo <guohanjun@huawei.com>,
	linux-arm-kernel@lists.infradead.org, driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arch_topology: Always call cpu_smt_set_num_threads() at
 init
Message-ID: <20261214-invaluable-vicugna-of-perfection-83fd4e@sudeepholla>
References: <20261205133717.1004788-1-wakel@google.com>
 <20261207-opalescent-porcupine-of-pluck-3cfa1c@sudeepholla>
 <CAOcRiAFpLF9Y=OQTPJeDWJTnv6vMjccu8y_LAMvZojiNs3-cSA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOcRiAFpLF9Y=OQTPJeDWJTnv6vMjccu8y_LAMvZojiNs3-cSA@mail.gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 01:20:25AM -0600, Wake Liu wrote:
> Hi Sudeep,
>
> On Mon, Dec 07, 2026 at 09:31:45AM +0000, Sudeep Holla wrote:
> > I have a series of fixes that addressed a set of issues reported by
> > sashiko [1]. Let me know they address the issue you are trying to here.
> >
> > [1] https://lore.kernel.org/all/20261111100331.2945297-1-sudeep.holla@kernel.org
>
> Thanks for the pointer! Yes, your v4 series (specifically patch 3/4,
> "arch_topology: Reset SMT state when topology is unavailable") addresses
> the exact issue we hit on arm64 VMs without a DT cpu-map node, and your
> series also cleans up the ACPI XArray leak and raw_capacity error path.
> Please drop my patch in favor of yours.
>

Thanks for having a look at it.

> One note on urgency: I saw your follow-up asking Greg to queue this for
> v7.5. Since this is hitting a real userspace sysfs ABI regression
> (/sys/devices/system/cpu/smt/control returning "-1" instead of
> "notsupported" and failing LTP sys_cpu_smt01), would it make sense to
> queue the series for v7.4 fixes (and stable, given the Fixes tags)
> instead of waiting for v7.5?
>

IMO it's fine as most of the fixes get backported if applicable, so merging
it for v7.4 is not a hard requirement. We need to have it in -next for few
days to see if it causes any regression.

> One minor edge case I noticed while comparing: in init_cpu_topology(),
> if both acpi_disabled is true and !of_have_populated_dt(),
> parse_acpi_topology() returns 0 and parse_dt_topology() is skipped, so
> cpu_smt_set_num_threads() would still not be called. That is unlikely on
> real platforms and definitely shouldn't hold up v4, just mentioning it
> in case you think it's worth a follow-up.
>

Indeed, sashiko complained about that [1] but I don't want to add code to
handle non-existent platform condition unnecessarily.

--
Regards,
Sudeep

[1] https://sashiko.dev/#/bug/linux-753a4b43-692a-40e7-bad9-a1dab49763f2

