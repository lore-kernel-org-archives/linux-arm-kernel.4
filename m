Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A94E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4mO0Gmlt;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pNU0huwp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X3xKWaxFIzaetqAjLo/G2Dw7NIR6a7SfPBxmXAe3VSs=; b=4mO0GmltfGi/IM
	WpM2hgTVqA//KNNfql33h4IKAqOlfbLSf8/wLX3f5FtZn/BP7q7Ego2npHYr9KGXnbVTz4X2DixUs
	0y7lmbEIAJD8QPq/frToZC70Z1c/40NNwuDLc4+46mSicM1RaeG2ru7p3ff1ejNehaVDamSgVu5Zm
	+Tkwh/5HsRa5WW1HGa7vZ1/aFJUYTDgGkhcOGtG4Sn/5r0pwroOA9QK0DG5sM3YaDMvaIp0shdGed
	Oa33aBZDAHRh9PG/+LhNOfmEZGatIH9ueFMp9+4mBNpM4VFZCpGOZYg/wmZHYLYrbKHukVy9piMs6
	3tpnLX3LVK6yMuRPPcxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaL-0000000CGCI-130L;
	Wed, 09 Dec 2026 14:23:57 +0000
Received: from mailout1.w1.samsung.com ([210.118.77.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaG-0000000CG9A-2CDq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:23:56 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142348euoutp013ed3cbae5db2bddb928c99630fe20611~vm_9WvMM-0122601226euoutp01Y
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261209142348euoutp013ed3cbae5db2bddb928c99630fe20611~vm_9WvMM-0122601226euoutp01Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826228;
	bh=X3xKWaxFIzaetqAjLo/G2Dw7NIR6a7SfPBxmXAe3VSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pNU0huwpVe8ZS2uVEzEKpRyHJQYhZHj5VVBvOaHaTZR4TAfuHtkHyH/EAVh/Oh59w
	 XHLTgfamCMwZndoukJaTbd9VRDrbokYkR9ENh/qTRZC5kRXLpmGWtnoMee/BBEBP+O
	 ykDGPEG1p93hePTdP62FQVUONtnRDNCw2FjhnCB8=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360~vm_9FARxL1609216092eucas1p1i;
	Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142347eusmtip207b6768dd382616a4ac6aea4999f56ad~vm_8rlorQ1203512035eusmtip2R;
	Wed,  9 Dec 2026 14:23:47 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 1/5] ARM: exynos: Don't instrument the AFTR power down code
Date: Wed,  9 Dec 2026 15:23:07 +0100
Message-ID: <20261209142316.2669067-2-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209142316.2669067-1-m.szyprowski@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360
X-EPHeader: CA
X-CMS-RootMailID: 20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360
References: <20261209142316.2669067-1-m.szyprowski@samsung.com>
	<CGME20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360@eucas1p1.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062352_854371_ABB18AA4 
X-CRM114-Status: GOOD (  13.93  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

exynos_wfi_finisher() runs with the data cache disabled and the SMP
coherency switched off, so it must not do any memory access between
v7_exit_coherency_flush() and WFI. It is marked with __cpuidle, but that
relies on __no_sanitize_coverage, which expands to nothing with GCC older
than 12, so such compilers still emit a call to __sanitizer_cov_trace_pc()
in the function with CONFIG_KCOV_INSTRUMENT_ALL. The call accesses memory
bypassing the caches, so it can read stale data, get lost or even hang.
The same applies to the other instrumentation options, which can't be
fully disabled on a per-function basis because of the static inline
helpers the function uses.

Fix this by disabling the instrumentation for the whole pm.o.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/Makefile | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm/mach-exynos/Makefile b/arch/arm/mach-exynos/Makefile
index 53fa363c8e44..f54dfc1f8a36 100644
--- a/arch/arm/mach-exynos/Makefile
+++ b/arch/arm/mach-exynos/Makefile
@@ -8,6 +8,16 @@ obj-$(CONFIG_ARCH_EXYNOS)	+= exynos.o exynos-smc.o firmware.o
 obj-$(CONFIG_EXYNOS_CPU_SUSPEND) += pm.o sleep.o
 obj-$(CONFIG_PM_SLEEP)		+= suspend.o
 
+# exynos_wfi_finisher() in pm.c runs with the data cache and coherency
+# disabled, so it must not be instrumented, as that might access memory
+# (including by using exclusive load/stores).
+KCOV_INSTRUMENT_pm.o		:= n
+GCOV_PROFILE_pm.o		:= n
+KASAN_SANITIZE_pm.o		:= n
+KCSAN_SANITIZE_pm.o		:= n
+UBSAN_SANITIZE_pm.o		:= n
+CFLAGS_REMOVE_pm.o		= $(CC_FLAGS_FTRACE)
+
 obj-$(CONFIG_SMP)		+= platsmp.o headsmp.o
 
 obj-$(CONFIG_EXYNOS_MCPM)	+= mcpm-exynos.o
-- 
2.43.0


