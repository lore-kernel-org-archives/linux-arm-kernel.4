Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF317606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pKOoS/Xi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=byV7JF1k3p+ZI+wXtKBn9074Q5J92NqrBkFN3/ybNCE=; b=pKOoS/XiAztvkpBvT3L1MJmNXp
	mGpAUUOkrljGd15GlG6pEhY8aZA30mM0fC4e5GYyZCEIYF0j9jYxiNUFN/YD02srUBQlJKf624Gb+
	r2nstCyeBbTE50HCjAPOIIO0Pi6UL8yzoI2y0+H2r2qzP1KebVcTqVE7k6fgjhauoG6+9D8dZCCXG
	1at4wOmnmlHutl93Td3dmxU66MQDqTPybjIvOR0VCwqB+EG6/9wSNL0n8gfd69tKFdZLY6qLhtjCE
	We4tbynG7rS3xy1kNaR8tnQPWwIZGzOIg3oCVReXmrI4wvb+VfKcKRohwHuo2Bl284tnJiBcaV0a2
	/7OyV70A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1YW-00000000wg1-1lMX;
	Fri, 11 Dec 2026 14:25:04 +0000
Received: from elvis.franken.de ([193.175.24.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1YT-00000000wew-09cm
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:25:03 +0000
Received: by elvis.franken.de (Postfix, from userid 10)
	id A66FD100417; Fri, 11 Dec 2026 15:24:56 +0100 (CET)
Received: by alpha.franken.de (Postfix, from userid 1000)
	id 1CBC8C07CF; Fri, 11 Dec 2026 15:21:34 +0100 (CET)
Date: Fri, 11 Dec 2026 15:21:34 +0100
From: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	=?iso-8859-1?Q?Beno=EEt?= Monin <benoit.monin@bootlin.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Fu Chao-Ying <chao-ying.fu@globalfoundries.com>,
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev, linux-doc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-hardening@vger.kernel.org
Subject: Re: [PATCH v4 4/6] perf: add MIPS Coherence Manager 3 (CM3) PMU
 driver
Message-ID: <axwG7qh4Xn0X22f0@alpha.franken.de>
References: <20261123-i6500-cm3-pmu-v4-0-5a9f5351688f@mobileye.com>
 <20261123-i6500-cm3-pmu-v4-4-5a9f5351688f@mobileye.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123-i6500-cm3-pmu-v4-4-5a9f5351688f@mobileye.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_062501_235087_4CCA48A9 
X-CRM114-Status: GOOD (  24.58  )
X-Spam-Score: -2.6 (--)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 01:37:14PM +0200, Vladimir Kondratiev wrote:
> The CM3 of the MIPS I6500 multiprocessing system serializes the requests
> of all cores, IOCUs and the hardware prefetcher before they reach the
> shared L2 and the memory interface. It provides two programmable 32-bit
> event counters and a 32-bit cycle counter to observe this traffic:
> coherence manager requests, I/O and memory interface requests, AXI bus
> utilization and PDTrace statistics. Each event is refined by a 64-bit
> qualifier split into groups of bits (port, thread, command, CCA, L1/L2
> state, ...), where a request is counted when it matches a set bit in
> every group.
> 
> Expose the counters as uncore PMUs bound to the coherency-manager DT
> node, using the GCR block already mapped by mips_cm_probe(). Events are
> described by 'event' (config:0-8, 0x100 selecting the cycle counter)
> and 'qual' (config1:0-63); a qualifier of 0 picks a per-event default
> that counts every occurrence. Named events are provided for the common
> combinations and double as templates for custom qualifiers.
> 
> Every cluster has its own CM3 and its own counters, so one PMU named
> mips_cm3_pmu_<cluster> is registered per cluster found in GCR_CONFIG.
> A cluster does not need CPUs, online or at all, for its L2 and memory
> interface to be busy, so the counters of other clusters are accessed
> through the GCR redirect block from whichever CPU runs the PMU. This
> only requires the CM of that cluster to be powered, which is checked
> in the CPC (CM core STAT_CONF) when an event is opened: the counters
> of a powered down cluster are initialized lazily on first use and
> events on it fail with -ENODEV meanwhile. A cluster that Linux booted
> powers down with the last of its cores (CPC_PWRUP_CTL.CM_PWRUP is
> left clear), so when the last online CPU of a cluster goes offline
> its PMU is paused: counts are harvested, running events keep their
> state but stop counting, new events are refused; it resumes when a
> CPU of the cluster comes back. The counters are shared by the whole
> cluster: events are system-wide only, pinned to a single CPU which
> follows CPU hotplug; sampling, task events and the exclude_*
> attributes are rejected.
> 
> Overflow interrupt not used, counters are polled with 250ms interval,
> it is sufficient to guarantee no overflow with reasonable CPU
> frequencies
> 
> Document the perf interface, the event numbers and the qualifier layouts
> in Documentation/admin-guide/perf/mips_cm3_pmu.rst.
> 
> Signed-off-by: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
> ---
>  Documentation/admin-guide/perf/index.rst        |    1 +
>  Documentation/admin-guide/perf/mips_cm3_pmu.rst |  317 +++++++
>  drivers/perf/Kconfig                            |   12 +
>  drivers/perf/Makefile                           |    1 +
>  drivers/perf/mips_cm3_pmu.c                     | 1128 +++++++++++++++++++++++

the other parts of this series looks good to me, as this is touching
drivers/perf I'd like to get a Acked-by before applying it to mips-next.

Thomas.

-- 
Crap can work. Given enough thrust pigs will fly, but it's not necessarily a
good idea.                                                [ RFC1925, 2.3 ]

