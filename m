Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B263C606A6B8
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 11:18:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zNQzwKEh;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=rjXnm1lX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CUu8gnwTX23kwTj/WLsUcVfcIxcjbedHJoSg1hDdgto=; b=zNQzwKEh7cQFJf
	x6oYrRhiB4RXD8yWUc9AGX7p4DDuAEfHOrMERx3l1DIQljpNZyyZZcVSz4Fu5xT7MyP3k32YcQoET
	YpX00KtK3bFT78nIkgOwSyt+goOFRI5B9rt3w2NuTc5RnVtQq0sLHXfG6DPAX7vm4cwztl/QyYy8j
	oLD3p/VtwWks9BOqZSClYxivUy2rg+d5oEOJswL6YShjnk/ywNpF0z5BfIwikuhNVur8mwLTKwCF+
	KQWLR3OE/qZff5g5iu4vv3GChhWDQ8IKjqOxmVPfecMU6H7ou9a/uo9IkLQU/zsrrTf5WLD50EB3H
	J29TcjPI7cBvNyPJYp+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44l-00000007JZw-3kgI;
	Mon, 14 Dec 2026 11:18:39 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd44X-00000007JSU-3h4T
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 11:18:27 +0000
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id CCF8520B716D;
	Mon, 14 Dec 2026 03:18:18 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com CCF8520B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797247098;
	bh=CUu8gnwTX23kwTj/WLsUcVfcIxcjbedHJoSg1hDdgto=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=rjXnm1lXVSp4O6jE4yznDQ+Bw56WwUZJtQE6JjhfxY3ybL4KpVLQ3BwVrAgZRfG/D
	 m3kpdcBHq2ASrUr4LdhlEO3ggMgL5On07jtasPqe3JLPRqvjZQQ1yJ+OIrw46rQ0Np
	 AmS8ynKfryaVLilEQcpK5yy4K0mBDtmxGDLFTEBQ=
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
Subject: [RFC PATCH 2/3] arm64: add NMI backtrace stall-check dispatcher
Date: Mon, 14 Dec 2026 03:18:16 -0800
Message-ID: <20261214111817.1971632-3-ptsm@linux.microsoft.com>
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
X-CRM114-CacheID: sfid-20261214_031825_949236_4020DB69 
X-CRM114-Status: UNSURE (   8.54  )
X-CRM114-Notice: Please train this message.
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

Define nmi_backtrace_stall_snap() and nmi_backtrace_stall_check() on
arm64 when NMI_BACKTRACE_STALL_CHECK is enabled, and provide
arm64_register_nmi_stall_check() so platform or firmware drivers can
register a stall-check callback without symbol collisions.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
 arch/arm64/include/asm/irq.h |  4 ++++
 arch/arm64/kernel/smp.c      | 27 +++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)

diff --git a/arch/arm64/include/asm/irq.h b/arch/arm64/include/asm/irq.h
index e93548914c36..4b55ccbd7b17 100644
--- a/arch/arm64/include/asm/irq.h
+++ b/arch/arm64/include/asm/irq.h
@@ -11,6 +11,10 @@
 void arch_trigger_cpumask_backtrace(const cpumask_t *mask, int exclude_cpu);
 #define arch_trigger_cpumask_backtrace arch_trigger_cpumask_backtrace
 
+#ifdef CONFIG_NMI_BACKTRACE_STALL_CHECK
+int arm64_register_nmi_stall_check(void (*check)(const struct cpumask *btp));
+#endif
+
 struct pt_regs;
 
 int set_handle_irq(void (*handle_irq)(struct pt_regs *));
diff --git a/arch/arm64/kernel/smp.c b/arch/arm64/kernel/smp.c
index 014b163ce658..11d7d293ba02 100644
--- a/arch/arm64/kernel/smp.c
+++ b/arch/arm64/kernel/smp.c
@@ -972,6 +972,33 @@ void arch_trigger_cpumask_backtrace(const cpumask_t *mask, int exclude_cpu)
 	nmi_trigger_cpumask_backtrace(mask, exclude_cpu, arm64_backtrace_ipi);
 }
 
+#ifdef CONFIG_NMI_BACKTRACE_STALL_CHECK
+static void (*arm64_nmi_stall_check)(const struct cpumask *btp);
+
+int arm64_register_nmi_stall_check(void (*check)(const struct cpumask *btp))
+{
+	if (!check)
+		return -EINVAL;
+
+	if (cmpxchg(&arm64_nmi_stall_check, NULL, check))
+		return -EBUSY;
+
+	return 0;
+}
+
+void nmi_backtrace_stall_snap(const struct cpumask *btp)
+{
+}
+
+void nmi_backtrace_stall_check(const struct cpumask *btp)
+{
+	void (*check)(const struct cpumask *btp) = READ_ONCE(arm64_nmi_stall_check);
+
+	if (check)
+		check(btp);
+}
+#endif
+
 #ifdef CONFIG_KGDB
 void kgdb_roundup_cpus(void)
 {
-- 
2.49.0


