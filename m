Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC5C606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dPb8ohWi;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=FjlY85AH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Unsubscribe-Post:
	List-Owner; bh=v0K38ZznNYSLQdigKMa4s/cgQI2s5r5+NZlF/aTX2Ro=; b=dPb8ohWiN5SQuL
	Mu4QK7Q7s1O1JYytKTMb0rrTs5YktTWjew7k0GzQC0uvNSp6ATNa9L/lwty9PMS3ev4PBbf0kLZ/O
	Y8dPNcKamH+Zo5dC6R/uXwNxG7pjusJ85TYKaUBZz0glmh898xnT86DGtQ6CQUSbbvmOyqthfkXd0
	LQnhYKVOfDlpudXUie/oCjPmVJXkV8qPcG4I6nn3rEQAL9xsuzfYYqUeh1OaQK9AmWZs0zth8ZWv7
	cNMbLO54HZmnpvHDYXL/jLuC+ZQV009W8w1mNrHbbRTx2bk6UzREwXSARg3HAKFBF3jOd4XE3P95M
	X/VgnwwUOCDGEoEMb7Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaL-0000000CGC6-0chm;
	Wed, 09 Dec 2026 14:23:57 +0000
Received: from mailout1.w1.samsung.com ([210.118.77.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaG-0000000CG93-2CSx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:23:55 +0000
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142348euoutp019961ef705c5d1edcae41d83b74ddf51f~vm_836H_R3252332523euoutp011
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261209142348euoutp019961ef705c5d1edcae41d83b74ddf51f~vm_836H_R3252332523euoutp011
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826228;
	bh=v0K38ZznNYSLQdigKMa4s/cgQI2s5r5+NZlF/aTX2Ro=;
	h=From:To:Cc:Subject:Date:References:From;
	b=FjlY85AHLueLxRQPT3Cp4FZrhaWBRsNgK4g6tNnnN/xNVtehisBHHfEKaMo7csACd
	 L6pwCg68Pt0pYUpT1FQP0VdZpVoXX72am0QRRofSEV3Co9YwsNlB+Ex01L7TXjD4pH
	 Gb6XFsu+gPOUpd7wl7O+mp0N6+DTuvotSLY2dIuM=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261209142347eucas1p125881a158ff485d0ae2de081d5a58bd5~vm_8mNEiR1687116871eucas1p1Y;
	Wed,  9 Dec 2026 14:23:47 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142347eusmtip270550b121d2a72e2bc27d989741e3000~vm_8MuzPr1081610816eusmtip2f;
	Wed,  9 Dec 2026 14:23:47 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 0/5] ARM: Exynos: Don't instrument the power down code
Date: Wed,  9 Dec 2026 15:23:06 +0100
Message-ID: <20261209142316.2669067-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261209142347eucas1p125881a158ff485d0ae2de081d5a58bd5
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142347eucas1p125881a158ff485d0ae2de081d5a58bd5
X-EPHeader: CA
X-CMS-RootMailID: 20261209142347eucas1p125881a158ff485d0ae2de081d5a58bd5
References: <CGME20261209142347eucas1p125881a158ff485d0ae2de081d5a58bd5@eucas1p1.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062352_848866_04F8C830 
X-CRM114-Status: GOOD (  14.29  )
X-Spam-Score: -5.2 (-----)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi All,

Code that powers down a CPU with the data cache disabled and the SMP
coherency switched off (the Exynos coupled AFTR, CPU hotplug and MCPM
power down paths) must not do any memory access that is not intended
there. The compiler instrumentation is free to add some: calls to
__sanitizer_cov_trace_pc() with KCOV, profile counters updated with
exclusive load/stores with GCOV and calls to mcount with the function
tracer. Such accesses bypass the caches, so they can read stale data, get
lost or even hang on the exclusive access.

Instrumenting only individual functions is not enough, as the code uses
static inline helpers (MMIO accessors, cache maintenance), which get
instrumented too, and the __cpuidle annotation doesn't disable KCOV with
GCC older than 12. So these patches disable the instrumentation for the
whole objects, like it is already done for the function tracer in
mcpm_entry.o:

Patch #1 fixes exynos_wfi_finisher() (pm.o), used by the coupled AFTR
mode. It is based on the "Fix long-standing issues in legacy
exynos-cpuidle driver" series.

Patch #2 fixes exynos_cpu_die() (platsmp.o), used for CPU hotplug.

Patch #3 fixes the Exynos MCPM cache disable callbacks (mcpm-exynos.o).

Patch #4 fixes the common MCPM power down code (mcpm_entry.o).

Patch #5 fixes the CCI port control code (arm-cci.o), which is called by
the Exynos MCPM callback after the cache is disabled.

Note: these patches have been developed with the help of an LLM-based
coding assistant under author's supervision. They have been tested only
by building with KCOV_INSTRUMENT_ALL, GCOV_PROFILE_ALL and the function
tracer enabled using GCC 13 and clang and checking the disassembly of
the affected functions for instrumentation after the data cache is
disabled.


Best regards
Marek Szyprowski, PhD
Samsung R&D Institute Poland


Patch summary:

Marek Szyprowski (5):
  ARM: exynos: Don't instrument the AFTR power down code
  ARM: exynos: Don't instrument the CPU hotplug code
  ARM: exynos: Don't instrument the MCPM cache disable code
  ARM: mcpm: Don't instrument the power down code
  bus: arm-cci: Don't instrument the port control code

 arch/arm/common/Makefile      |  8 ++++++++
 arch/arm/mach-exynos/Makefile | 31 +++++++++++++++++++++++++++++++
 drivers/bus/Makefile          |  9 +++++++++
 3 files changed, 48 insertions(+)

-- 
2.43.0


