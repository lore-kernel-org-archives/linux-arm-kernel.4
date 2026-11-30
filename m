Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAF7606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 15:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kA/iSBRT;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TaRgj3Yv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SjcdRMCGj7y7+kS3wHEYPAJe4MDnKBhIWUiIk9OabLk=; b=kA/iSBRTSu8I3+
	kfErsK4pzczGXboeyh5VekzJY5k+Y81kFmYf48+WdSPz4t3a5uCw0kff+tXMIbHc3mShpldWEQArA
	ujAuxvOjPU4G4bu8zq4/9g8vq1BB2nLsXhO1ZHxkayVIEEROmQrZDNFSvPuobpbyMV6zcwNZYn5rQ
	K0p1oDjl5u91feMYxfeWc90Oien/hKtlLpdVYe8DAZJwDAS9YCoiP4cLFtFLsTtVG0Ifx5mJbIFNt
	L0cvNyl55pX8OgG6tUFo3Se07VK13D2l5PlfHiDWG7gh6IJj2x+7g2opBZvvT4T8Hd4AvU8WUE4gG
	ZdJG0POsTVEcqoA8NMbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3jR-00000005656-04tk;
	Mon, 30 Nov 2026 15:55:57 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3jN-0000000562l-302T
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 15:55:54 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0C94C176B;
	Mon, 30 Nov 2026 07:55:50 -0800 (PST)
Received: from login2.euhpc2.arm.com (login2.euhpc2.arm.com [10.58.100.22])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 3CE613F86F;
	Mon, 30 Nov 2026 07:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796054152; bh=mS8L31B4VjRjbe/ijEwUSVuCrR7cg3UzR23d6hntfME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TaRgj3YvD1+fvL9hZ91m9RNKLWn5tJfeST1o2wNC+HhOCa1TexRryKssDfp74QJoB
	 Z+CE9cKiCB2LHOKSnMdTU1xxk1yOh+0YSQ6nW0hegWX0TzrtoZAzyNsrtdG2vgofUa
	 IsPdBToBC/+KpjzMVbDQI5DrZ+Oy3weaB9ZJ4EBg=
From: Vladimir Murzin <vladimir.murzin@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	lpieralisi@kernel.org,
	ruanjinjie@huawei.com,
	liaochang1@huawei.com,
	ashok.raj@oss.qualcomm.com,
	maz@kernel.org,
	kas@kernel.org
Subject: [PATCH v3 06/44] arm64: smp: Prefer hardware NMI over SDEI NMI
Date: Mon, 30 Nov 2026 15:54:28 +0000
Message-Id: <20261130155506.118408-7-vladimir.murzin@arm.com>
X-Mailer: git-send-email 2.24.0
In-Reply-To: <20261130155506.118408-1-vladimir.murzin@arm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075553_791777_08FC8F9E 
X-CRM114-Status: GOOD (  11.93  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SDEI NMI is expected to be used when hardware-based NMI is either
unavailable or disabled. However, when both are available,
arch_trigger_cpumask_backtrace() still prefers SDEI NMI.

Historically, we could not guarantee that an IPI was backed by a
hardware NMI, as the interrupt controller could lack NMI support or
refuse to configure the IPI as an NMI.

Now that we can check whether an IPI is backed by a hardware NMI,
prefer it over SDEI NMI in arch_trigger_cpumask_backtrace().

Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
---
 arch/arm64/kernel/smp.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kernel/smp.c b/arch/arm64/kernel/smp.c
index 7d4a31ee9a4c..9e5b4bcc6316 100644
--- a/arch/arm64/kernel/smp.c
+++ b/arch/arm64/kernel/smp.c
@@ -955,14 +955,29 @@ static void arm64_backtrace_ipi(cpumask_t *mask)
 	arm64_send_ipi(mask, IPI_CPU_BACKTRACE);
 }
 
+static bool arm64_nmi_trigger_cpumask_backtrace(const cpumask_t *mask, int exclude_cpu)
+{
+	if (!ipi_is_nmi(raw_smp_processor_id(), IPI_CPU_BACKTRACE))
+		return false;
+
+	nmi_trigger_cpumask_backtrace(mask, exclude_cpu, arm64_backtrace_ipi);
+
+	return true;
+}
+
 void arch_trigger_cpumask_backtrace(const cpumask_t *mask, int exclude_cpu)
 {
+	/*
+	 * Backtrace IPI is NMI, use that.
+	 */
+	if (arm64_nmi_trigger_cpumask_backtrace(mask, exclude_cpu))
+		return;
+
 	/*
 	 * Prefer the SDEI cross-CPU NMI provider when active: firmware
 	 * dispatches the event out of EL3 and reaches CPUs that have
 	 * interrupts locally masked, without the per-IRQ-mask cost that
-	 * pseudo-NMI pays for the same reach. The plain IPI path below
-	 * can't reach such a CPU unless pseudo-NMI is enabled.
+	 * pseudo-NMI pays for the same reach.
 	 */
 	if (sdei_nmi_trigger_cpumask_backtrace(mask, exclude_cpu))
 		return;
-- 
2.34.1


