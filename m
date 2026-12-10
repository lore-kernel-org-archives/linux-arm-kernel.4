Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D95D606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 20:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RnCV61jZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LkQqlKNk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jjQbhUoGyEhxbT0g1bk5zJavR/4wiyIBJqiq5uBTKQI=; b=RnCV61jZIT5Vb6Gm6rtg9jHfx3
	AfX0YyC4B4ygOIIo/E5fNzQ0LKg5cUmaBuJBZ5K1NYLrImZAM84iSMBVnqaBfg5x/9f7pqXlmJU0I
	bY93d9RE+oHlXw87qnGRuuxo3uMxdsRYR5Oiw1s32SiW0tyRFjpyzqYlvuCn2+IkM2OdHCIz4mmrV
	OJc4qVi5PxfLDJrNJuJYMym0eIsRgZl6KzutnM3H/IEDRl2DIiY3iLDCVKoHFJlkFPkAXdpQ/owpC
	7SJCNHZpMkpoVEc11g8+9wNuedMEHMi/kF3CkbcAPNnuJgSHe0PMiQn3iftBd8S9o9pPMnWC9URqu
	x6SOHbmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkrb-0000000GY0l-2KNY;
	Thu, 10 Dec 2026 20:35:39 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbkra-0000000GY0c-2YCg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 20:35:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0380D61D1E;
	Thu, 10 Dec 2026 20:35:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 093321F0092B;
	Thu, 10 Dec 2026 20:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934937;
	bh=jjQbhUoGyEhxbT0g1bk5zJavR/4wiyIBJqiq5uBTKQI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=LkQqlKNkBQRBH7g7G9imLW7PogEe3AdyCSTMydC2Upz07Rkci+QWKwCdJblHb7tub
	 YccnM9IMSqZoR4HiBPoKJsqn59cEqPAq91yehnTlgRQvxEx+NhYK2ARlyw6aCctzHS
	 Mu0nl1dibBe2Uu/Gl2YU1gZpK4P9YgL2Jt3zCiX/h/k+F5Z92CtTY+Zo/PoLL7xS5h
	 99ACInRzp3btQVFt92ayk/zR2pVkCfyWqLeVn31esgb5T8GA5WTz5vqn0OIkvWTWkj
	 3eKAtvJCWR77mDh8ZKYaKUJDFf6J6jhELj1eo0V/cO3z0TXEvUy6GyGWrr+4xjMlwG
	 XbS6aAKo6OKGg==
From: Thomas Gleixner <tglx@kernel.org>
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>, Zxyan Zhu
 <zxyan0222@gmail.com>, Richard Cochran <richardcochran@gmail.com>, John
 Stultz <jstultz@google.com>, Jonathan Corbet <corbet@lwn.net>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Stephen
 Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, Maxime
 Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Russell King <rmk+kernel@armlinux.org.uk>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, Huacai Chen
 <chenhuacai@kernel.org>
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via
 shared-memory mmap
In-Reply-To: <3db9f205-0036-4904-8607-ef42dbeab75b@linux.dev>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
 <3db9f205-0036-4904-8607-ef42dbeab75b@linux.dev>
Date: Thu, 10 Dec 2026 21:35:34 +0100
Message-ID: <87jylgho15.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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

On Thu, Dec 10 2026 at 12:59, Vadim Fedorenko wrote:

> On 10/12/2026 12:34, Zxyan Zhu wrote:
>> Reading a physical PTP hardware clock (PHC) today needs a system call:
>> the PTP_SYS_OFFSET_PRECISE ioctl.  For code that timestamps every
>> packet, that syscall dominates the cost; on an arm64 board we measure
>> ~576 ns per read, ~1.68M reads/s.
>> 
>> This series adds a generic PTP-core facility that publishes the PHC
>> time on a read-only shared page.  A process maps /dev/ptp_mmapN once
>> and reads the time with no system call, interpolating the last
>> kernel-refreshed counter/time pair via the system counter (cntvct_el0
>> on arm64, TSC on x86) under the same seqlock scheme the in-kernel
>> vmclock device already uses for virtual clocks.  Measured ~21 ns per
>> read, ~47.5M reads/s, i.e. ~27x lower latency.
> Why do we have to put this ABI into kernel? Why user-space application
> cannot run a thread reading the PTP_SYS_OFFSET_PRECISE ioctl data every
> ~10ms and full fill the same structure for other threads?
>
> system_device_crosststamp structure already has sys_monoraw field which
> is backed by TSC or cntvct_el0 counters, and can be used to extrapolate
> PHC value. We have to have strong reason to have another ABI exposed
> from kernel.

Amen to that.

Also the ioctl provides access to the advanced functions, which snapshot
the system clock (TSC...) simultaneous with the PCH clock in hardware.
So this adhoc ABI is just providing the lowest common denominator of
access.

All of this can be solved in user space.

