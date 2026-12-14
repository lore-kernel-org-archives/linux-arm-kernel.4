Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38F7606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zXINh9Wh;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=kFl/3Jld
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=J1ugD7xMGmqM0wVbtsspGEFIG/dzXaCmt3PwKjY8+H8=; b=zXINh9WhuZatPY
	6XDBQ9Hg9U9Svefl/2y5LJODDgmrHnXCTL1juVRJWNB6nWHOLG5KzEiU2DWGsnzOZ0cCcReytIG4d
	GrXVKOXlSqDNbUETl6aD4XjziYSBgz7RwLWlQYMVwo+V8y6GaN2ciYLiltUZkhA64hhg9VOFvhFfC
	JBuyMBednKYUaDDtZr8vjD3Q0gFvm1YqQPlFr65sVV6LBT2UBPEj7z0/Ct1B/zDwEQnktN+1znb0m
	MIk0p6x69ByP+BZvIbstNzpI+k0ExHyjNwRv2E6em2CzKKi4LEOxQA8cGoCS8N6auEhd08ASobgrg
	lAxcF0ILbSdD0txyycCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44a-00000007JTq-2n3O;
	Mon, 14 Dec 2026 11:18:28 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44X-00000007JSP-2smp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:18:27 +0000
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id DB6EB20B716B;
	Mon, 14 Dec 2026 03:18:17 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DB6EB20B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797247097;
	bh=J1ugD7xMGmqM0wVbtsspGEFIG/dzXaCmt3PwKjY8+H8=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=kFl/3Jld0HanXcUx2df3dq6LEejPhA5UaoKCUT9oX7LnRDohx080NORYDsoY3i7Py
	 Fxg3Dqfxm023e7zXmfFpCyrbnM4qnZDm8P3JrTbGQg2HtXq1t9ZsG2kJaS2B7EFQML
	 2eToRfxudDI4eds69K/9huRIR8kRLUEdR7iVOfoI=
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	akpm@linux-foundation.org,
	dianders@chromium.org,
	mrungta@google.com,
	pmladek@suse.com,
	ruanjinjie@huawei.com,
	kas@kernel.org,
	vladimir.murzin@arm.com,
	fuad.tabba@linux.dev,
	zhangpengjie2@huawei.com,
	sean@starlabs.systems,
	tzungbi@kernel.org,
	tzimmermann@suse.de,
	wenst@chromium.org,
	jonathan.cameron@oss.qualcomm.com,
	suzuki.poulose@arm.com,
	aneesh.kumar@kernel.org,
	steven.price@arm.com,
	edcr1790@gmail.com,
	feng.tang@linux.alibaba.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	ssengar@linux.microsoft.com,
	asdesai@microsoft.com,
	tgopinath@linux.microsoft.com
Subject: [RFC PATCH 1/3] nmi: decouple backtrace stall-check hooks from NMI_CHECK_CPU
Date: Mon, 14 Dec 2026 03:18:15 -0800
Message-ID: <20261214111817.1971632-2-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261214111817.1971632-1-ptsm@linux.microsoft.com>
References: <20261214111817.1971632-1-ptsm@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_031825_768784_30B6F2F5 
X-CRM114-Status: GOOD (  10.18  )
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

When a CPU fails to respond to a backtrace request, the NMI backtrace
framework calls nmi_backtrace_stall_snap() and nmi_backtrace_stall_check()
so the architecture can explain why. Currently these hooks are gated on
NMI_CHECK_CPU, an x86 debug option.

Introduce NMI_BACKTRACE_STALL_CHECK to gate the hooks independently and
have NMI_CHECK_CPU select it. Existing x86 behavior is unchanged.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 include/linux/nmi.h | 2 +-
 lib/Kconfig.debug   | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index af69712df5f4..c8d15863a28a 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -224,7 +224,7 @@ static inline void watchdog_update_hrtimer_threshold(u64 period) { }
 #include <asm/nmi.h>
 #endif
 
-#ifdef CONFIG_NMI_CHECK_CPU
+#ifdef CONFIG_NMI_BACKTRACE_STALL_CHECK
 void nmi_backtrace_stall_snap(const struct cpumask *btp);
 void nmi_backtrace_stall_check(const struct cpumask *btp);
 #else
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a..34be1278f396 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -1737,10 +1737,14 @@ config TRACE_IRQFLAGS_NMI
 	depends on TRACE_IRQFLAGS
 	depends on TRACE_IRQFLAGS_NMI_SUPPORT
 
+config NMI_BACKTRACE_STALL_CHECK
+	bool
+
 config NMI_CHECK_CPU
 	bool "Debugging for CPUs failing to respond to backtrace requests"
 	depends on DEBUG_KERNEL
 	depends on X86
+	select NMI_BACKTRACE_STALL_CHECK
 	default n
 	help
 	  Enables debug prints when a CPU fails to respond to a given
-- 
2.49.0


