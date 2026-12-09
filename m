Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB17606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1C39nxwu;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=M0hx1b5J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I/IdBidiz9L8FzYpaYPPy+urEvs7VueZln+tIhNyFks=; b=1C39nxwueKE0sa
	h50cLuILTHlPg1Rjq52Z/ZhhlXN13AFa30z1ahcBXCvl9/UiEc/w8Hn9FdgpZzdmRgUBcRKuVxC80
	ef8Wjb20qkMdpneneL32deb2jYLAtXSzRGDBUbeWFUsE7x34eE9Leb9NBZq3tSVGhH1dnPqzhFxCB
	c4wYajttAuKOCL0Fz0DYGGeC9MrhK3IA0bqLIYC/dO+Wxxej+ZPncnepUv453BVcRVmkOp2NOR99x
	C0tCY7f0E8bUT5mI3J3D8jMf0nJv1FeoQkvWgtOUvC+nlelxzu7fYgkXE3bsDjqK4mp3rkferT6Xo
	9+tK09pid7irNydHqMSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaL-0000000CGCh-2SZS;
	Wed, 09 Dec 2026 14:23:57 +0000
Received: from mailout2.w1.samsung.com ([210.118.77.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaG-0000000CG9V-2LrC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:23:56 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142350euoutp02c008677f8ed4b31a1bd64fc3343d77f2~vm__skkfQ2192021920euoutp02D
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 14:23:50 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209142350euoutp02c008677f8ed4b31a1bd64fc3343d77f2~vm__skkfQ2192021920euoutp02D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826230;
	bh=I/IdBidiz9L8FzYpaYPPy+urEvs7VueZln+tIhNyFks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=M0hx1b5JJuo99HKMShnhzC+hWiEMrQ9GKPlec4Lp8+EXmHLo8xJ/pHjPEx3C7lGt5
	 y2BdNxvCcl0746BAc/GeG956vWDyWwy+/Xz6USMaCU3J2ki/5t4Vax29JxfZKXabW6
	 eXmehWvxfHSRXjumFasY8PuSw8+lZxWNh23D3IRc=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261209142349eucas1p15d1fc4f0b4b215fe0fc2384046fdf254~vm__B6FVn1687216872eucas1p1Y;
	Wed,  9 Dec 2026 14:23:49 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142348eusmtip200ae1e1aed2b08a21bd03988a1d99fde~vm_9pPgVg0728307283eusmtip2Y;
	Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 3/5] ARM: exynos: Don't instrument the MCPM cache disable
 code
Date: Wed,  9 Dec 2026 15:23:09 +0100
Message-ID: <20261209142316.2669067-4-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209142316.2669067-1-m.szyprowski@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261209142349eucas1p15d1fc4f0b4b215fe0fc2384046fdf254
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142349eucas1p15d1fc4f0b4b215fe0fc2384046fdf254
X-EPHeader: CA
X-CMS-RootMailID: 20261209142349eucas1p15d1fc4f0b4b215fe0fc2384046fdf254
References: <20261209142316.2669067-1-m.szyprowski@samsung.com>
	<CGME20261209142349eucas1p15d1fc4f0b4b215fe0fc2384046fdf254@eucas1p1.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062352_885780_CCA4DF01 
X-CRM114-Status: GOOD (  14.16  )
X-Spam-Score: -3.6 (---)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

exynos_cpu_cache_disable() and exynos_cluster_cache_disable() are called
by the MCPM code to disable the data cache and exit the coherency, so
they, like the rest of the code running after them, must not do any
memory access, which is not intended there. The compiler instrumentation
is free to add such accesses: with CONFIG_KCOV_INSTRUMENT_ALL calls to
__sanitizer_cov_trace_pc() are emitted after the cache is disabled, with
CONFIG_GCOV_PROFILE_ALL the profile counters are updated there using
exclusive load/stores and with CONFIG_FUNCTION_TRACER calls to mcount
are added. Such accesses bypass the caches and the dirty lines which
might still be held there, so they can read stale data, get lost or even
hang on the exclusive access.

Fix this by disabling the instrumentation for the whole mcpm-exynos.o.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/Makefile | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm/mach-exynos/Makefile b/arch/arm/mach-exynos/Makefile
index 4d5cbb1d62a6..b9b9f6eabcef 100644
--- a/arch/arm/mach-exynos/Makefile
+++ b/arch/arm/mach-exynos/Makefile
@@ -33,3 +33,13 @@ CFLAGS_REMOVE_platsmp.o		= $(CC_FLAGS_FTRACE)
 
 obj-$(CONFIG_EXYNOS_MCPM)	+= mcpm-exynos.o
 CFLAGS_mcpm-exynos.o		+= -march=armv7-a
+
+# exynos_cpu_cache_disable() and exynos_cluster_cache_disable() run with the
+# data cache and coherency disabled, so they must not be instrumented, as that
+# might access memory (including by using exclusive load/stores).
+KCOV_INSTRUMENT_mcpm-exynos.o	:= n
+GCOV_PROFILE_mcpm-exynos.o	:= n
+KASAN_SANITIZE_mcpm-exynos.o	:= n
+KCSAN_SANITIZE_mcpm-exynos.o	:= n
+UBSAN_SANITIZE_mcpm-exynos.o	:= n
+CFLAGS_REMOVE_mcpm-exynos.o	= $(CC_FLAGS_FTRACE)
-- 
2.43.0


