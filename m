Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA51A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NJXzEfFA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFvhMtLa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YdaC1PhDowZnEOWSPnOTz7i/nHAcmJnFo5B0pyyEcS4=; b=NJXzEfFA+pkkjXlNt8j7hK3qtG
	sdaiUzKg6lkAsGeGqqpLQg3pebzcOYsSb6rjUoZs+j/WWvtf8bk+5AIqVm7HiHisHPmIlBV6NKEiO
	WLA3KE+HPh0qpKtvD2EeSqflXOg0tkdgEPwBlFaUMVPSGCCVz37Eqivvo9Gtdx4Pgd07s/UyXQ9+1
	FhrsyclSGId1TKycCMbqkYyXA7a163kDyTD7kFkbSJM/0TcomkJ+Z2D2h9JSPwWzTZzCLjpC52pNn
	IAAyQSPVqep5i/M2irIOt8CGL/XK6dLd2jP24EQ3hAIBKgKKxHXXgb4pxd6HNk8cdzOMRZQ6nz8Qw
	z7Nu3K3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEME-00000002SFJ-2O9c;
	Sat, 12 Dec 2026 04:05:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEMD-00000002SF9-3UVa
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:05:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EC6A661B30;
	Sat, 12 Dec 2026 04:05:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB3B11F01568;
	Sat, 12 Dec 2026 04:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797048312;
	bh=YdaC1PhDowZnEOWSPnOTz7i/nHAcmJnFo5B0pyyEcS4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oFvhMtLaW9MytZxYxjwM1ejhEVZAKGAhMYgQ0eyLuKBBdcmTHocyPcOa9WFcZj7Ly
	 CnJbK3L73dxQ8wBMUmL38GyeYThFfIPfXw+U5eNcZ33sKz9E1i8BfCJ8AVxgUfIqzO
	 UmeBD3LxoEDWHH4L4DvR8LE2ZA2LORDV+N8EY9kTmmjE+K+I5PAKV2E6RMr5cRQdTB
	 ndpk/ISeK7YIxlB5M7Orbx8wLXVBXw+Z4N1ytJLmoV6LMqAJmjzsXiFgv+fJbzpn5L
	 nVqMq/LkA9hx3V/6gmZ/kwJ5OgnZCJIFhvA0IX+IBlLGKIEpMvy54RELXvyngsNYOd
	 eRZaMPl1euC6A==
Date: Fri, 11 Dec 2026 20:05:10 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: tshah@linux.ibm.com, acme@kernel.org, will@kernel.org,
	bwicaksono@nvidia.com, john.garry@linux.dev, james.clark@linaro.org,
	mike.leach@arm.com, leo.yan@linux.dev, peterz@infradead.org,
	mingo@redhat.com, mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com, jolsa@kernel.org,
	irogers@google.com, adrian.hunter@intel.com, sauravsc@amazon.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf vendor events arm64: Fix Tegra410 load average
 latency
Message-ID: <axzH9rxSby8aHVRY@google.com>
References: <86ae7229-cf9f-4aa3-baca-4bf7b1f48be4@linux.ibm.com>
 <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Thu, Dec 10, 2026 at 05:39:11PM +0800, Jiangtian Feng wrote:
> On Thu, 10 Dec 2026 13:31:01 +0530, Tanushree Shah wrote:
> > The change looks correct to me. MEM_ACCESS_RD_PERCYC counts only
> > outstanding loads, while MEM_ACCESS also includes stores, so
> > MEM_ACCESS_RD is the matching denominator.
> >
> > It would be nice if you could share the load_average_latency results
> > before and after the fix, if you have them. They would be a helpful
> > addition to the commit message.
> 
> Thanks for the review. I ran a before/after comparison on real Vera A1Z
> hardware (NVIDIA MGX VERA CX, dual-socket, 352 logical CPUs), using a small
> load generator that produces pure-load and pure-store memory traffic.
> 
> Measurement conditions:
>   Kernel: 6.6.102-cbp.git.7dad66dcf.an23.aarch64
>   perf:   6.6.102-cbp.git.7dad66dcf (with the Tegra410 vendor events)
>   Events: mem_access_rd, mem_access_wr, mem_access_rd_percyc
>   Load:   64 MiB buffer, load-only or store-only loops
>   Runs:   10s and 60s; both durations agree, so this is not sampling noise
> 
> Average load latency in CPU cycles, computed with both formulas:
> 
>   Workload    old (RD_PERCYC/(RD+WR))   fixed (RD_PERCYC/RD)
>   pure load   2.7204 / 2.6743           2.7412 / 2.6923   (10s / 60s)
>   pure store  2.5791 / 2.5482           2.7600 / 2.7246
> 
> The old formula under-reports load latency by about 6.5% on store-dominated
> traffic, while the two are essentially identical on read-only traffic. This
> matches the intent of the change, so the fix is doing what it claims on Vera.
> 
> If it helps, feel free to include this comparison in the commit message.

Yep, it looks good.  I'll add it.

> 
> Tested-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

You don't need to add this to your own patch.  We assume patch owners
tested their patches before sending. :)

Thanks,
Namhyung


