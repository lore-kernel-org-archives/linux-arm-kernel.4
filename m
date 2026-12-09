Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DEB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KLWpP+Zp;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=S2jEJ28l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K0dn/GLHOn3BrLbVOjxjyNfldJVdDihzrrcxXvrqCGI=; b=KLWpP+Zp/OuPb9
	ElDa197228Bytm6J6nhZWa6hfJA1S+04L2VwK8zsvbDu1EB8Hv743sMCMRBphxt1ViGSQwRfNlOvK
	qQLHoVeVOod0hka7PG5ApCBxLebyyE8nsFH4wbjY1pnVrbiYPYehSJVGNWP5dQIL5dK76E/7CRC9O
	fZbG5UUqaXmWOFJvkm30B7q9L7C/q9djxmjtV9Mkmb+EGtV7TwPNb2LGZzZjwb3LrM9/Cy4Sas5H2
	xChk1ypXKyV4TpFBO2SE+f3wFi7Kx6gL6F3W4XM/SZVIxdohz3iho6VT5m57dfN0L//8BoePNidTX
	zngUl2hkQFQlyC/iv6IA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaL-0000000CGCS-1yV0;
	Wed, 09 Dec 2026 14:23:57 +0000
Received: from mailout2.w1.samsung.com ([210.118.77.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaG-0000000CG9W-2Knw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:23:56 +0000
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142350euoutp0244cf162de90276eddd317e8366e0e162~vm__xMamX2222522225euoutp02y
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 14:23:50 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209142350euoutp0244cf162de90276eddd317e8366e0e162~vm__xMamX2222522225euoutp02y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826230;
	bh=K0dn/GLHOn3BrLbVOjxjyNfldJVdDihzrrcxXvrqCGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=S2jEJ28lS83VnkiknKCOCDZbv6zWhUiQZTICmN56iErr7CfmrxEQzz6FNDNds5K/F
	 oN/Sg+KvyipdfKxib2YejKr/qcdLZmPOzZ17CpSPThB58tU0WjsuWQ8j4CfXsCnrFG
	 Fne4ghIv7fjWLUlikPs8LQQyjgXEBeUDzvWDuxqw=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142349eucas1p23d2a3265a13337db75dc24e44421f834~vm__gMU951175211752eucas1p2m;
	Wed,  9 Dec 2026 14:23:49 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142349eusmtip2d69fe6b95d8debf7a10bf9bdfd464a25~vm__HaB8G0728307283eusmtip2Z;
	Wed,  9 Dec 2026 14:23:49 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 4/5] ARM: mcpm: Don't instrument the power down code
Date: Wed,  9 Dec 2026 15:23:10 +0100
Message-ID: <20261209142316.2669067-5-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209142316.2669067-1-m.szyprowski@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261209142349eucas1p23d2a3265a13337db75dc24e44421f834
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142349eucas1p23d2a3265a13337db75dc24e44421f834
X-EPHeader: CA
X-CMS-RootMailID: 20261209142349eucas1p23d2a3265a13337db75dc24e44421f834
References: <20261209142316.2669067-1-m.szyprowski@samsung.com>
	<CGME20261209142349eucas1p23d2a3265a13337db75dc24e44421f834@eucas1p2.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062352_888307_3C2A3E6F 
X-CRM114-Status: GOOD (  14.41  )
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

mcpm_cpu_power_down() disables the data cache and exits the coherency
using the platform callbacks and then updates the MCPM state, executes
WFI and finally resets the CPU, so it must not do any memory access,
which is not intended there, after the platform callbacks are called.
The compiler instrumentation is free to add such accesses: with
CONFIG_KCOV_INSTRUMENT_ALL calls to __sanitizer_cov_trace_pc() are
emitted in the basic blocks of the function and of the helpers it calls,
with CONFIG_GCOV_PROFILE_ALL the profile counters are updated there
using exclusive load/stores. Such accesses bypass the caches and the
dirty lines which might still be held there, so they can read stale data,
get lost or even hang on the exclusive access.

Fixing the function (and its static helpers) with noinstr is not enough,
because the sync_cache_*() helpers called from them are static inline
ones and get instrumented too. Fix this by disabling the instrumentation
for the whole mcpm_entry.o, extending the opt-out that is already done
for the function tracer.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/common/Makefile | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm/common/Makefile b/arch/arm/common/Makefile
index 9733381074e0..8f4f3f6fcbbe 100644
--- a/arch/arm/common/Makefile
+++ b/arch/arm/common/Makefile
@@ -13,5 +13,13 @@ obj-$(CONFIG_SHARP_SCOOP)	+= scoop.o
 obj-$(CONFIG_CPU_V7)		+= secure_cntvoff.o
 obj-$(CONFIG_MCPM)		+= mcpm_head.o mcpm_entry.o mcpm_platsmp.o vlock.o
 CFLAGS_REMOVE_mcpm_entry.o	= -pg
+# mcpm_cpu_power_down() runs with the data cache and coherency disabled, so
+# it must not be instrumented, as that might access memory (including by using
+# exclusive load/stores).
+KCOV_INSTRUMENT_mcpm_entry.o	:= n
+GCOV_PROFILE_mcpm_entry.o	:= n
+KASAN_SANITIZE_mcpm_entry.o	:= n
+KCSAN_SANITIZE_mcpm_entry.o	:= n
+UBSAN_SANITIZE_mcpm_entry.o	:= n
 obj-$(CONFIG_BL_SWITCHER)	+= bL_switcher.o
 obj-$(CONFIG_BL_SWITCHER_DUMMY_IF) += bL_switcher_dummy_if.o
-- 
2.43.0


