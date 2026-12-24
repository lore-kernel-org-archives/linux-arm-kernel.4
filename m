Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541DB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 03:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ySliMxzL;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=nqKvfPCA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gBoKglTvkrhPKQ52VA+3kKppicRyWk6xky5+GChCEcs=; b=ySliMxzLasXDi2dksoL8pOoEci
	8serznN6lcRlX+ltaO872JjR4LTNBMp6wKM5AXaB5ZxxtXl58k6jImXgm8S0D8xJ8/YhSufkyI/qj
	gIeI5vB6grU+k9pg6VqZog1ckzYw+cWbRex2+20N8nwaLr2CyXiFbuplEpcFCNswQ/TW6Oala8mzp
	YVxpQGanlWwfTRmYAhULRnn1eonQYzyE4ydhhoDc/xL7lsUDMjec/k+m81TJr/CRMmqJ3PhRRspCv
	9B9D2xR5heCaBfl2w2/CJUJilnmO2SAXS8rw2jQ0BvurqwXjdKytIuk3bFGAwdn1U72Ej5FirUBCf
	EE9AeeRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZQT-0000000EMnW-49EO;
	Thu, 24 Dec 2026 03:23:34 +0000
Received: from out30-100.freemail.mail.aliyun.com ([115.124.30.100])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgZQP-0000000EMmm-1lck
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 03:23:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798082602; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=gBoKglTvkrhPKQ52VA+3kKppicRyWk6xky5+GChCEcs=;
	b=nqKvfPCAz1QtQjPwa9uVPsZ62YOpg1Ex1eZL/pUaVBUOS32GvnyAQtu4tdyM0fypq3m6W4LOzzlOOkssPiO796YJGACTsVMX4jQcWh2r/Gg250+7m/O1zeAYwXSkjJridwzsYYwhWVeFpqBH6pfkxJUU0R1jp7GU/gD1cN4ZQg0=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=fengwei_yin@linux.alibaba.com;NM=1;PH=DS;RN=13;SR=0;TI=SMTPD_---0XINb.aI_1798082600;
Received: from U-V2QX163P-2032.local(mailfrom:fengwei_yin@linux.alibaba.com fp:SMTPD_---0XINb.aI_1798082600 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 11:23:21 +0800
Date: Thu, 24 Dec 2026 11:23:19 +0800
From: YinFengwei <fengwei_yin@linux.alibaba.com>
To: Qi Xi <xiqi5703@163.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Ben Niu <benniu@meta.com>, Jinjiang Tu <tujinjiang@huawei.com>,
	wangkefeng.wang@huawei.com, sunnanyong@huawei.com, xiqi2@huawei.com,
	ying.huang@linux.alibaba.com, hu.chen@linux.alibaba.com
Subject: Re: [PATCH v4 0/2] arm64: speed up __arch_copy_from_user() for large
 copies
Message-ID: <ayyQJzFLfjPBkWk3@U-V2QX163P-2032.local>
References: <20261116072512.1323883-1-xiqi5703@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116072512.1323883-1-xiqi5703@163.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_192330_094134_9AACCBCA 
X-CRM114-Status: GOOD (  20.96  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-29.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 16, 2026 at 03:25:10PM +0800, Qi Xi wrote:
> From: Qi Xi <xiqi2@huawei.com>
> 
> Based on Ben Niu's "Faster Arm64 __arch_copy_from_user and
> __arch_copy_to_user" work [1], this series continues the optimization
> for __arch_copy_from_user() only, following Catalin's review of v3 [2].
> 
> For copies of 4096 bytes or more, __arch_copy_from_user() uses
> privileged LDP instead of LDTR and toggles PSTATE.PAN for the duration
> of the copy, together with an offset-addressed 64-byte loop added to
> copy_template.S.  Smaller copies keep the original code.
> 
> copy_to_user() is deliberately left alone.  Clearing PAN and using
> privileged STP there puts the PAN update in the middle of the user
> store stream, which breaks hardware write streaming; on Kunpeng 920
> the resulting regression outweighs the gain from paired stores.
> 
> Performance improvements measured on Kunpeng 920:
> 
> The ku_copy microbenchmark [3] (a kernel module that measures
> copy_from_user throughput across various sizes by copying 1GB of
> data in each test):
> copy_from_user throughput change (positive = improvement):
> 8B-2048B: ~0% (not covered by this optimization, no regression)
> 4KB: +2.0%   8KB: +19.1%  16KB: +29.8%  32KB: +36.5%
> 64KB: +38.0%  128KB: +57.9%  256KB: +71.2%
> 
> Real-world workloads:
> - iperf3 over virtio-net/tap in a two-level PVM stack
> (L1 send to KVM L2 guest):
> Throughput improved from 38.5 to 50.1 Gbps (+30%).
> copy_from_user hotspot in the QEMU main-loop thread reduced
> from 68% to 55%.
> - meshproxy:
> 256KB request latency reduced from 0.91 ms to 0.78 ms (-14%)
> at 16 connections / 16k QPS.
My collegue Hu found this patchset can benefit the firecracker
based sandbox snapshot. So we did following testing:
  - snapshot to ext4 file system: firecracker guest with 1G guest
    memory populated. The duration of write operation reduced 20%.
    This test was done on an ARM64 Neoverse-N2 system.
  - dd 2G size to ext4 file system. The duration of write operation
    reduced 38%. The duration of write + fsync operation reduced 10%.
    This test was done on an ARM64 Neoverse-V2 system.

So Tested-by: Yin Fengwei <fengwei_yin@linux.alibaba.com>

Regards
Yin, Fengwei

> 
> Changes since v3:
>  - No global PAN disabling.  PAN is toggled only around the
>    new fast path, so LDTR/STTR remain the default for every
>    other copy and keep protecting against user-controlled kernel
>    accesses, as Catalin pointed out.
>  - Fault semantics fixed: every load in the 64-byte loop has its own
>    exception table entry, and the fixup advances dst by the number of
>    16-byte blocks that were actually stored.  A fault in the middle of
>    the loop now returns the number of bytes really not copied instead.
>  - A 4096-byte threshold is added; from there on the new path is
>    used, since toggling PAN also has a cost.
>  - copy_to_user() is deliberately left alone.
> 
> [1] https://lore.kernel.org/all/20251018052237.1368504-2-benniu@meta.com/
> [2] https://lore.kernel.org/all/20260316123100.82932-1-xiqi2@huawei.com/
> [3] https://github.com/mcfi/benchmark/tree/main/ku_copy
> 
> Qi Xi (2):
>   arm64: copy_template: add an offset-addressed 64-byte loop
>   arm64: copy_from_user: use privileged LDP/STP for large copies
> 
>  arch/arm64/lib/Makefile             |   2 +-
>  arch/arm64/lib/copy_from_user.S     |   8 ++
>  arch/arm64/lib/copy_from_user_opt.S | 114 ++++++++++++++++++++++++++++
>  arch/arm64/lib/copy_template.S      |  35 +++++++++
>  4 files changed, 158 insertions(+), 1 deletion(-)
>  create mode 100644 arch/arm64/lib/copy_from_user_opt.S
> 
> -- 
> 2.53.0
> 
> 

