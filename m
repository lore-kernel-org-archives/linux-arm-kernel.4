Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF28606A338
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J8ZJpcUR;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Y8v8BhTO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YJeX8FqTnAPUZxWIjPVYPlzcc//IlmivnMFseV24JPY=; b=J8ZJpcURDyqJCj
	i02cWuQyBGANbYi8yT+DDC5oH4i0JOqPh/laZ++7Fd9i62a7sttCmm+yvhPtQqhwLawbjUWNsM7bl
	90zB9tpvSvriTBL4LCzq+rlYU2THGfFymjJ2WKF3Ro+oZZ6AkfFrXXQeETISCz22zCa9oYVMukXhX
	G/hjCEzf7MzYXEkVbptS9S1RuQniS8/h8+m4lNAG5SZtYIWGSFf8070y2ae6sXXlOK9DU+WISDGNt
	SGJR0sE5Q+OXkUPY+RtgtPd1MFBZeEVGwxGs+NmqExxc3P6S2aMCnzatA88a880Vcjs0j/KZzaymx
	FBVkJwdZ/SF5EdieDnJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaY-0000000CGNV-1hVR;
	Wed, 09 Dec 2026 14:24:10 +0000
Received: from mailout2.w1.samsung.com ([210.118.77.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaG-0000000CG9D-2LmE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:23:57 +0000
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142349euoutp0226e258ad86332e1190c91f1884e819b0~vm_9yojAf2191821918euoutp02H
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 14:23:49 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209142349euoutp0226e258ad86332e1190c91f1884e819b0~vm_9yojAf2191821918euoutp02H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826229;
	bh=YJeX8FqTnAPUZxWIjPVYPlzcc//IlmivnMFseV24JPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Y8v8BhTOmrlvJjLcl4uSIU5c/ojwBVL+/RS4zevnhzMmB1vcZg5njzs8wuxQUBeC1
	 XIXTsWSXX3sJiP36bnjqNMod7a2OMaSugT6TDfhsykL9bdfyIwFRpAFQDsx1TM4Iel
	 cgDzXCOoCCN78OY9QDqNw8onlk6ERsjc2g3jtghQ=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142348eucas1p2571690ab78ae698f9c816ff89d74593f~vm_9j6QSk1175611756eucas1p2h;
	Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142348eusmtip2ecad965d9fba0286cfcfdf76b1ab4fc6~vm_9Ka1gn1071610716eusmtip2z;
	Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 2/5] ARM: exynos: Don't instrument the CPU hotplug code
Date: Wed,  9 Dec 2026 15:23:08 +0100
Message-ID: <20261209142316.2669067-3-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209142316.2669067-1-m.szyprowski@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261209142348eucas1p2571690ab78ae698f9c816ff89d74593f
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142348eucas1p2571690ab78ae698f9c816ff89d74593f
X-EPHeader: CA
X-CMS-RootMailID: 20261209142348eucas1p2571690ab78ae698f9c816ff89d74593f
References: <20261209142316.2669067-1-m.szyprowski@samsung.com>
	<CGME20261209142348eucas1p2571690ab78ae698f9c816ff89d74593f@eucas1p2.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062352_881869_E1B2B777 
X-CRM114-Status: GOOD (  14.86  )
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

exynos_cpu_die() runs with the data cache disabled and the SMP coherency
switched off, so it must not do any memory access, which is not intended
there, between v7_exit_coherency_flush() and the moment the data cache is
enabled again. The compiler instrumentation is free to add such accesses
to any function: with CONFIG_KCOV_INSTRUMENT_ALL calls to
__sanitizer_cov_trace_pc() are emitted in the basic blocks of the
function and of the helpers it calls, with CONFIG_GCOV_PROFILE_ALL the
profile counters are updated there using exclusive load/stores and with
CONFIG_FUNCTION_TRACER calls to mcount are added to the called functions.
Such accesses bypass the caches and the dirty lines which might still be
held there, so they can read stale data, get lost or even hang on the
exclusive access.

Marking the individual functions as noinstr is not enough, because the
code also uses a number of static inline helpers (like the MMIO
accessors), which get instrumented too and are not inlined into
non-instrumentable functions in such builds. Fix this by disabling the
instrumentation for the whole platsmp.o instead.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/Makefile | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm/mach-exynos/Makefile b/arch/arm/mach-exynos/Makefile
index 33de1cac9ef5..4d5cbb1d62a6 100644
--- a/arch/arm/mach-exynos/Makefile
+++ b/arch/arm/mach-exynos/Makefile
@@ -21,5 +21,15 @@ CFLAGS_REMOVE_pm.o		= $(CC_FLAGS_FTRACE)
 
 obj-$(CONFIG_SMP)		+= platsmp.o headsmp.o
 
+# exynos_cpu_die() runs with the data cache and coherency disabled, so it
+# must not be instrumented, as that might access memory (including by using
+# exclusive load/stores).
+KCOV_INSTRUMENT_platsmp.o	:= n
+GCOV_PROFILE_platsmp.o		:= n
+KASAN_SANITIZE_platsmp.o	:= n
+KCSAN_SANITIZE_platsmp.o	:= n
+UBSAN_SANITIZE_platsmp.o	:= n
+CFLAGS_REMOVE_platsmp.o		= $(CC_FLAGS_FTRACE)
+
 obj-$(CONFIG_EXYNOS_MCPM)	+= mcpm-exynos.o
 CFLAGS_mcpm-exynos.o		+= -march=armv7-a
-- 
2.43.0


