Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF211606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zGJEzh/c;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=FPKbgf5C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yg3vLI1tUIoOyh9fSrM3joigTjoDiiZO8tGYEB5NsI4=; b=zGJEzh/c3Z+y2uOdgfupN4+im0
	7FCtzTLAveyWoonTaZDHiZjFvEBSgD3Kr6VWa7KoyEgl/Tltr63zOMbr6oKfGM6s5W17LNx4EEQl7
	cX1G8aeJCkksuG9cdqN7JamXdns3MxhOBGouKhzlgr/D8bC/8aaKGUErwXXbuywn/XomHrk8xtwhs
	z6vt6IPyRFyM9Jd6DujsYSgR4gu7HvwIEOSobaZW0IvhkfmbUcbngEiC0X1UuUQZ8fIGXq3xx9uKD
	JjjMv/te16Yl51RkxpuSFz70ds1wyikIUntF1q0Jar9fRJah08WalwPAWMauIq2dkMAcX4aT0+38J
	8owQWzIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbVl-0000000EaI3-0BEd;
	Thu, 10 Dec 2026 10:36:29 +0000
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.34.181.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbVi-0000000EaHE-25Dp
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 10:36:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1796898986; x=1828434986;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yg3vLI1tUIoOyh9fSrM3joigTjoDiiZO8tGYEB5NsI4=;
  b=FPKbgf5COt0P/7R762Au+04Ar/cuGmK+3OgCsgI7ielx2DNmH5JcYA6Y
   UGT+6oAOS5ikSjQJ6dJycxQpUEgXqVNLjWKdnBif+qKas2gkQCP9eJ3++
   q5nRAzsNhHsHVghpEBT/2uo+avmvNhHVZauv1/DKL+sx0pwajvX0uYv0p
   DFzSXc38VV2hWEXRblETXINlx5TRDiDgtcPiKQDAuJ2bhm1CzJPQRXEwm
   Kxc3Ngwt7KcraR7P6NAicvLOku0HqgAXUg1PufY4CbBryvY2ER1GQSqxV
   5JFSrc7RXFdgSRw4AEd7Ymi9YJV015PqV2ztP5GN73CDxpHgEYVWSvCG+
   g==;
X-CSE-ConnectionGUID: +zRF5zA9QjS6/P6QX6at5w==
X-CSE-MsgGUID: Ci+uzqbpQe6ECYZl6CVPAg==
X-IronPort-AV: E=Sophos;i="6.29,89,1794873600"; 
   d="scan'208";a="36522995"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 10:36:21 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:2656]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id a9bab4d0-e4c6-4fb0-bfbe-5b9f08f25fa4; Thu, 10 Dec 2026 10:36:21 +0000 (UTC)
X-Farcaster-Flow-ID: a9bab4d0-e4c6-4fb0-bfbe-5b9f08f25fa4
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 10:36:20 +0000
Received: from dev-dsk-epetron-1c-1d4d9719.eu-west-1.amazon.com
 (10.253.109.105) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 10:36:18 +0000
From: Evangelos Petrongonas <epetron@amazon.de>
To: David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
	Pasha Tatashin <tatashin@kernel.org>
CC: <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Luka Absandze
	<absandze@amazon.de>, Thomas Gleixner <tglx@kernel.org>, Catalin Marinas
	<catalin.marinas@arm.com>, Borislav Petkov <bp@alien8.de>, Lorenzo Pieralisi
	<lpieralisi@kernel.org>, Jinjie Ruan <ruanjinjie@huawei.com>, Mark Rutland
	<mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, Marc Zyngier
	<maz@kernel.org>, Damian Dinoiu <ddinoiu@amazon.de>, Saurabh Sengar
	<ssengar@linux.microsoft.com>, Joshua Machauer <machaujo@amazon.de>,
	Evangelos Petrongonas <epetron@amazon.de>
Subject: Re: [PATCH 00/19] arm64: Implement parallel CPU onlining with PSCI v0.2+
Date: Thu, 10 Dec 2026 10:35:23 +0000
Message-ID: <20261210103526.27255-1-epetron@amazon.de>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b5c72d9c3812d3b4988353e842d736694fc9258d.camel@infradead.org>
References: <20260907164024.17164-1-will@kernel.org> <f1ab0c03257d5055ada02877ac92a06f370c72b9.camel@infradead.org> <asjLE0VkeVJKA554@willie-the-truck> <b5c72d9c3812d3b4988353e842d736694fc9258d.camel@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_023626_609277_50333C4A 
X-CRM114-Status: GOOD (  18.66  )
X-Spam-Score: -4.4 (----)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David, Will,

On Fri, 2026-10-09 at 15:45 +0100, David Woodhouse wrote:
> > That gets _really_ hard because you need RCU up and running pretty
> > early.
>
> RCU should be OK, as long as a CPU which is registered doesn't *then*
> block in a spin-wait, like the traditional CPU hotplug machinery does.

I have numbers for the later stages. On a 193-CPU Neoverse V3 host,
onlining 192 CPUs after a kexec live update (LUO) is on the critical
path. This is with Will's v2 series.

Onlining takes 81.9 ms. The first pass is about 10 ms and the second
about 47 ms. Most of the remaining 24 ms or so is the cores powering
off beforehand, which David's spinwait work avoids [1].

In the second pass the control CPU releases a CPU, waits until it has
run CPU_STARTING and all its ONLINE states, then releases the next. A
CPU spends about 275 us there, 170 us of it in the ONLINE states:
workqueue 39 us, cacheinfo 36, SDEI 26, irq affinity 17, ACPI 14,
kthreads 11.

The pass is not lock-bound today. The lock contention tracepoints
record 6 to 18 us per pass on the hotplug threads, though they miss
single-waiter spinlocks and completions. Once the states overlap, I
expect sparse_irq_lock to bind first. cpuhp_bringup_ap() holds it until
a CPU reaches CPUHP_AP_ONLINE_IDLE, about 90 us per CPU here, and
irq_affinity_online_cpu() takes it too.

On RCU I am much less sure, so please correct me. All I have checked
is the ordering. A CPU registers with RCU before its first STARTING
callback, on arm64 from secondary_start_kernel(). If STARTING stays
serial, I think no registered CPU would sit in a spin-wait, which is
how I read David's condition. I have not yet checked what the ONLINE
callbacks themselves expect from RCU. rcutree_prepare_cpu() and
rcutree_dead_cpu() still assume one hotplug operation at a time, and
rcutorture has no test for concurrent onlining, so there may well be
assumptions I have missed. Will, if your point is about the window
before STARTING, I have no data on that.

Until the states can overlap, we cut what each one costs, since every
callback runs 192 times in a row. We and others have posted five
patches. Per CPU in this pass:

  workqueue_online_cpu      39 -> 21 us    Saurabh Sengar [2]
  workqueue_online_cpu      21 -> 18       pwq updates [6]
  irq_affinity_online_cpu   16.5 -> 9.0    in tip irq/core [3]
  cacheinfo_cpu_online      36 -> 31       under review [4]
  gic_populate_rdist        23 -> 4.3      irqchip v2 [5]

The first row was measured with an equivalent patch. Saurabh's is
commit 48097d461700 in linux-next. The [6] row is an estimate from the
calls it saves. Extrapolated over the 192 CPUs, I estimate the five
save 8 to 10 ms of the 47 ms second pass.

What remains is overlapping the ONLINE states of several CPUs. My rough
estimate from the per-state numbers is that the second pass would then
take 10 to 20 ms instead of 47 ms. I have not written it. I found
nothing posted on it, except that Pasha's Caretaker RFC v2 lists it as
T3.4, "Concurrent AP hotplug kthreads", yet to be sent [7]. In 2023
Thomas wanted every AP callback audited before any of them runs in
parallel [8]. I started such an audit a few days ago with the help of
an LLM, and I still have to go through it myself.

Pasha, have you started on T3.4?

Best regards,
Evangelos

[1] https://lore.kernel.org/all/319c8b1fff1697f4caf58214317e40655ec6fbe5.camel@infradead.org/
[2] https://lore.kernel.org/all/20261208053648.701672-1-ssengar@linux.microsoft.com/
[3] https://lore.kernel.org/all/20261208145105.69017-1-epetron@amazon.de/
[4] https://lore.kernel.org/all/20261209140603.75745-1-epetron@amazon.de/
[5] https://lore.kernel.org/all/20261119184229.57556-1-machaujo@amazon.de/
[6] https://lore.kernel.org/all/20261210095755.18596-1-epetron@amazon.de/
[7] https://lore.kernel.org/all/20261207040844.3940737-1-tatashin@kernel.org/
[8] https://lore.kernel.org/all/87y1nn6nc9.ffs@tglx/

