Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5477B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yfJQKDRZ;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=TP2oxL/k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version:In-Reply-To:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SjZY3B4zI+vjVD0PJTDK4IL6677wfjQSgXn2FgZbTdU=; b=yfJQKDRZz1c0ql
	/Vo8EChZnZzIRYDoapdlLb6BOzYEQJqUC3f8/0YjAdT0bBNqzlazxB1FMcNkFxNY/vvBZ9gGjIi+Q
	UoVovtWLUAzBWPD58sL+K/XwoYcw9DnjK7sShaxYzQ3D+ulyUDNwE6hp/YdVHi9L+rk+eSUsuwkyH
	7VN8Po4AlPa1XS8/1hXA8pzHkaSug6Rqm7Dlq0eh9Br3nsxpwnPACX3OrtTli+UkmVyB5aAUHd2Hl
	zmsShsmMgHytCEuk2VvfRfQCHP4kdGKLiHCwkYztfnjqtJpGekT9PgGytzlhMVpOkJuRjMiPpxH+r
	t3XUSYNGZRPV7tVZg2yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaX-0000000CGMY-3Rdo;
	Wed, 09 Dec 2026 14:24:10 +0000
Received: from mailout2.w1.samsung.com ([210.118.77.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIaG-0000000CG9c-2Ltw
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:23:56 +0000
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142350euoutp02b0a5921dcf28afa6a1b4bf8a9e5ffdd8~vm_-PfEx92222522225euoutp02z
	for <linux-arm-kernel@lists.infradead.org>; Wed,  9 Dec 2026 14:23:50 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209142350euoutp02b0a5921dcf28afa6a1b4bf8a9e5ffdd8~vm_-PfEx92222522225euoutp02z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826230;
	bh=SjZY3B4zI+vjVD0PJTDK4IL6677wfjQSgXn2FgZbTdU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TP2oxL/kXT7YmbZf9LYLD7FQs8RJUGEkbBkIsvhKoNAT/bIC/+2bK1fkpMo3OoaSn
	 hEBWJp4z4OBzy2kaZSNbkT1opUw+O8RXePEDHBTomDFVjxefpUUETrHWalrNCcsDMF
	 zrL4uAfUDxVjBokT2hCl92TksV4LVR9kS09W7tzo=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142350eucas1p261ab68b7b6634e4326f563182045ae78~vm___3xmr2281922819eucas1p2M;
	Wed,  9 Dec 2026 14:23:50 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142349eusmtip2cb38c6e1f3a344820348e38b91436cf3~vm__liwL11071610716eusmtip20;
	Wed,  9 Dec 2026 14:23:49 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 5/5] bus: arm-cci: Don't instrument the port control code
Date: Wed,  9 Dec 2026 15:23:11 +0100
Message-ID: <20261209142316.2669067-6-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209142316.2669067-1-m.szyprowski@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261209142350eucas1p261ab68b7b6634e4326f563182045ae78
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142350eucas1p261ab68b7b6634e4326f563182045ae78
X-EPHeader: CA
X-CMS-RootMailID: 20261209142350eucas1p261ab68b7b6634e4326f563182045ae78
References: <20261209142316.2669067-1-m.szyprowski@samsung.com>
	<CGME20261209142350eucas1p261ab68b7b6634e4326f563182045ae78@eucas1p2.samsung.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062352_905649_EE47A1C4 
X-CRM114-Status: GOOD (  14.08  )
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

cci_disable_port_by_cpu() is called by the platform MCPM code right after
the data cache is disabled and the coherency is exited, so it must not
do any memory access, which is not intended there, as the comment above
the code says. The functions are marked as notrace, which keeps only
the function tracer away. The compiler can add other instrumentation:
with CONFIG_KCOV_INSTRUMENT_ALL calls to __sanitizer_cov_trace_pc() are
emitted in the function and in the static inline helpers it uses, with
CONFIG_GCOV_PROFILE_ALL the profile counters are updated there using
exclusive load/stores. Such accesses bypass the caches and the dirty
lines which might still be held there, so they can read stale data, get
lost or even hang on the exclusive access.

Fix this by disabling the instrumentation for the whole arm-cci.o.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/bus/Makefile | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/bus/Makefile b/drivers/bus/Makefile
index a01f97fef3e8..e8399ad28204 100644
--- a/drivers/bus/Makefile
+++ b/drivers/bus/Makefile
@@ -5,6 +5,15 @@
 
 # Interconnect bus drivers for ARM platforms
 obj-$(CONFIG_ARM_CCI)		+= arm-cci.o
+# The CCI port control code is called with the data cache and coherency
+# disabled, so it must not be instrumented, as that might access memory
+# (including by using exclusive load/stores).
+KCOV_INSTRUMENT_arm-cci.o	:= n
+GCOV_PROFILE_arm-cci.o		:= n
+KASAN_SANITIZE_arm-cci.o	:= n
+KCSAN_SANITIZE_arm-cci.o	:= n
+UBSAN_SANITIZE_arm-cci.o	:= n
+CFLAGS_REMOVE_arm-cci.o		= $(CC_FLAGS_FTRACE)
 obj-$(CONFIG_ARM_INTEGRATOR_LM)	+= arm-integrator-lm.o
 obj-$(CONFIG_HISILICON_LPC)	+= hisi_lpc.o
 obj-$(CONFIG_BRCMSTB_GISB_ARB)	+= brcmstb_gisb.o
-- 
2.43.0


