Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB003606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 02:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gKB3XNwo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvRmEPyY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=amP5e9j+3faEfhXcFRlxc4UZq5aE0xMpMDTQZ0VkLKE=; b=gKB3XNwoqta9aN116N8i2efH/+
	VRn1b3wVUtp6eaFSoAdBJxQOVEaur9/jjSRc34h0V6Sc2lyELP+KFBO85yoY7X6omQ7NN0YmRDWZe
	fZymRurAS/rLgbbtxvHyzBDaaBcQDmmun/dgVwzPJRuJGwHyrZrIhjNVJQ9QMslWJ3oJTo7CN3goJ
	XFNBAZDHLjsva21bpbTMGFITcW89zVC9NJEktY9K9JkTiKynbuLHclOvpzt0LLUEkVGDSrubM4Sdd
	secLbd7RZKShux897wkYbkBeuWNSZaaSChFLZJH4sbMYbQ8lG5Bl9HMvhtK1fnCiA+RPwSvGtbvZ+
	OUOEYk7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBw1-0000000BxQ3-3Vt6;
	Wed, 23 Dec 2026 02:18:33 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBvy-0000000BxPb-1cXZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 02:18:31 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f738ca2b60so7633855ad.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 18:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797992308; x=1798597108; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=amP5e9j+3faEfhXcFRlxc4UZq5aE0xMpMDTQZ0VkLKE=;
        b=WvRmEPyYsPjl7fBvLJDoV65p2Q1f1sS+peWIS/YTUfMy2lqWAKgsx/VY6O3XXdpqlW
         6lD+c5zhAPWFvfVtGncW4MJ0yeFxIp0aH2HCX/YCkNpJUGjE5JvZmCylh4iWn4Br7E1/
         AV5kVKUKTqQ/3EoJ8TDaqqeOCFzIZmwhC/X4i/RhR+91iLV7QZ+3ReVPPbjDJ22ScEZk
         gOghdyYRFQIFiwdKt8pVSyc7VwmTkm4t1MTPzA5NmUh47XD8YLupXzgACYACpynweCxE
         ihOWgOKdr+Hh6Lez+8oieLbr6upv1YcJ3RF+H91fakHC44nLftSZYDPym0xyah438ENQ
         ugJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797992308; x=1798597108;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amP5e9j+3faEfhXcFRlxc4UZq5aE0xMpMDTQZ0VkLKE=;
        b=yv2L5A6yKJ7WcSdUe1808zQnO2cjU1TXUNyXJgYaI/20XvuofOWEGtc91E6thdOH/d
         FTk9wmSLNLaVUinwQgj5I+XXybhepL+x9jfqJ/mxq3T87vyG8pS+FxRiGGxBbKwzALWw
         oEs0xSQF5ovT5nhXrQB5xqbmlVi+1PHnibQUrges8CA8hBpqZiH7juf9phXBX/D2NApi
         rIgvjw89CLP+mHeZrYXukAB/GCDZoV+W/h2FVDpVRP2MVy+GA71PYYsf5pSYj9QGTfyA
         +rRgQGDAw8ihPtunynCVe/q6KI3V7P7eS11WPpXgHIht42QjYOqkFiOBO6axa9/ojvdR
         RyEA==
X-Gm-Message-State: AB4q+uGRnRG2cuqn/mGnuMdjH0DjKSggpHhe5ci3cElPYhIWf+8Tb3//
	uTZlOszlmlBj3oRHnKPjbXl/6SuujtJooURunpIlinK0ft7aTtZP5fFmOMJ8oF5r
X-Gm-Gg: AZFdTZcOxDAHmALpTD64Csv5wgjzDewM6bBcPJvtZrUq2tkaBUWVAcpCIdLdf2xdP9q
	HTrXvCqQIae+HL4q0z5FhH1IRundV8nhi/79h31SFgBcwhv2CQsNjlZjCZg6SUoJFPcEsEMB9b/
	H3nQK7RuXju/+yEEbukFI7WZf8hYizAJu86OkUEJYStzGF7Ay0msgVpEvjK5cy0aiZqz7s0j4Z7
	cOfQ8EcLOj3fpQ0JyyIll/t5k9WmHCtUxEkxfoIKidIa2tlghGjZup9vy574N/+EMVkC3xmXf4N
	yj+97SHsbgA9RR/o1qV5HWA8kyHz1joFFXAuLlzF6ojoTt8YdEBjmsJWrZpqgpp8mJQdK07ARgq
	2F3VrxDmJPKoSZrQ4C8jLxJr41KVHMom3HMXgqkvnqbS+MYIVeaAEszX0XzGxOfhwNXBtAbxqeD
	8met19WBwDhtd+4IJ6LleZEN/Ko5ea8Ea9nBQZL3VKfj+G9gs65f5uCpsx+U9g7kaLmdiGnv5Oj
	dxq758vt2fjZQkAEsp4AZeAhdJAry9rXpiHmHWxHbc3Gs2h0UKjKVvcFFKepDfZA0L58zMo/ifO
	W+j4FzEJhwntcGvWq4JSy8PJ8oFPAEmZ/mwgkasdIeH+qI+1JukXSugq
X-Received: by 2002:a17:902:fc85:b0:2f0:382c:5597 with SMTP id d9443c01a7336-2f7723dbeaamr30309975ad.62.1797992307649;
        Tue, 22 Dec 2026 18:18:27 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm8184425ad.32.2026.12.22.18.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:18:27 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: errata: Add Cortex-A720AE 4679312 workaround
Date: Wed, 23 Dec 2026 10:18:22 +0800
Message-Id: <20261223021822.934843-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_181830_462938_3950617A 
X-CRM114-Status: GOOD (  19.68  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On A720AE r0p0/r0p1, PMSEVFR_EL1[15:13] and
PMSNEVFR_EL1[15:13] are writable although they should be RAZ/WI.
Setting the PMSEVFR_EL1 bits can discard SPE records when event
filtering is enabled. The SPE PMU probe also advertises these bits as
supported after writing all ones to PMSEVFR_EL1.

Add a local CPU erratum for A720AE r0p0-r0p1 and exclude these bits
from the probe write and the PMU capability mask. Mask the probed RES0
bits from final filter writes so any invalid bits cannot reach either
register. The original values remain subject to existing event filter
validation, which rejects them with -EOPNOTSUPP.

Tested on Cortex-A720AE r0p1 with a Linux 6.18.34+ backport:
  - bits [15:13] are cleared in the advertised event_filter caps;
  - perf rejects all six positive and inverted filters using any
    reserved bit with -EOPNOTSUPP;
  - perf record succeeds without a filter and with event_filter=0x2.

Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 Documentation/arch/arm64/silicon-errata.rst |  2 ++
 arch/arm64/Kconfig                          | 15 +++++++++++++++
 arch/arm64/kernel/cpu_errata.c              |  8 ++++++++
 arch/arm64/tools/cpucaps                    |  1 +
 drivers/perf/arm_spe_pmu.c                  | 12 ++++++++++--
 5 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index bffaa46c664b..073f60774b1a 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -181,6 +181,8 @@ stable kernels.
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-A720     | #4689339        | ARM64_ERRATUM_3821522       |
 +----------------+-----------------+-----------------+-----------------------------+
+| ARM            | Cortex-A720AE   | #4679312        | ARM64_ERRATUM_4679312       |
++----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-A720AE   | #4689340        | ARM64_ERRATUM_3821522       |
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-A725     | #3456106        | ARM64_ERRATUM_3194386       |
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..81bad69b5910 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -1248,6 +1248,21 @@ config ARM64_ERRATUM_4193714
 
 	  If unsure, say Y.
 
+config ARM64_ERRATUM_4679312
+	bool "Cortex-A720AE: 4679312: Reserved SPE event filter bits are writable"
+	default y
+	help
+	  This option adds the workaround for ARM Cortex-A720AE erratum 4679312.
+
+	  On affected Cortex-A720AE r0p0 and r0p1 cores, PMSEVFR_EL1 and
+	  PMSNEVFR_EL1 bits 15:13 are writable instead of RAZ/WI. Setting
+	  PMSEVFR_EL1 bits 15:13 may incorrectly discard SPE records.
+
+	  Work around this problem by treating these bits as reserved and
+	  clearing them before writing either event filter register.
+
+	  If unsure, say Y.
+
 config ARM64_ERRATUM_4118414
 	bool "Various: Completion of affected memory accesses might not be guaranteed by completion of a TLBI"
 	default y
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d7cbec..a6ec68bd678b 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -1071,6 +1071,14 @@ const struct arm64_cpu_capabilities arm64_errata[] = {
 		MIDR_FIXED(MIDR_CPU_VAR_REV(1, 2), BIT(0)),
 	},
 #endif
+#ifdef CONFIG_ARM64_ERRATUM_4679312
+	{
+		.desc = "ARM erratum 4679312",
+		.capability = ARM64_WORKAROUND_4679312,
+		/* Cortex-A720AE r0p0 - r0p1 */
+		ERRATA_MIDR_RANGE(MIDR_CORTEX_A720AE, 0, 0, 0, 1),
+	},
+#endif
 #ifdef CONFIG_ARM64_WORKAROUND_SPECULATIVE_UNPRIV_LOAD
 	{
 		.desc = "ARM errata 2966298, 3117295",
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee33fd09..2933457d270a 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -110,6 +110,7 @@ WORKAROUND_2645198
 WORKAROUND_2658417
 WORKAROUND_4193714
 WORKAROUND_4311569
+WORKAROUND_4679312
 WORKAROUND_AMPERE_AC03_CPU_38
 WORKAROUND_AMPERE_AC04_CPU_23
 WORKAROUND_TRBE_OVERWRITE_FILL_MODE
diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 707778c67dab..838523082827 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -91,6 +91,8 @@ struct arm_spe_pmu {
 #define SPE_PMU_FEAT_DEV_PROBED			(1UL << 63)
 	u64					features;
 
+#define SPE_PMU_PMSEVFR_RESERVED		GENMASK(15, 13)
+
 	u64					pmsevfr_res0;
 	u16					max_record_sz;
 	u16					align;
@@ -896,10 +898,12 @@ static void arm_spe_pmu_start(struct perf_event *event, int flags)
 	write_sysreg_s(reg, SYS_PMSFCR_EL1);
 
 	reg = arm_spe_event_to_pmsevfr(event);
+	reg &= ~spe_pmu->pmsevfr_res0;
 	write_sysreg_s(reg, SYS_PMSEVFR_EL1);
 
 	if (spe_pmu->features & SPE_PMU_FEAT_INV_FILT_EVT) {
 		reg = arm_spe_event_to_pmsnevfr(event);
+		reg &= ~spe_pmu->pmsevfr_res0;
 		write_sysreg_s(reg, SYS_PMSNEVFR_EL1);
 	}
 
@@ -1108,6 +1112,7 @@ static void __arm_spe_pmu_dev_probe(void *info)
 {
 	int fld;
 	u64 reg;
+	u64 pmsevfr_res0 = 0;
 	struct arm_spe_pmu *spe_pmu = info;
 	struct device *dev = &spe_pmu->pdev->dev;
 
@@ -1225,8 +1230,11 @@ static void __arm_spe_pmu_dev_probe(void *info)
 	}
 
 	/* Write all 1s and then read back. Unsupported filter bits are RAZ/WI. */
-	write_sysreg_s(U64_MAX, SYS_PMSEVFR_EL1);
-	spe_pmu->pmsevfr_res0 = ~read_sysreg_s(SYS_PMSEVFR_EL1);
+	if (IS_ENABLED(CONFIG_ARM64_ERRATUM_4679312) &&
+	    this_cpu_has_cap(ARM64_WORKAROUND_4679312))
+		pmsevfr_res0 = SPE_PMU_PMSEVFR_RESERVED;
+	write_sysreg_s(U64_MAX & ~pmsevfr_res0, SYS_PMSEVFR_EL1);
+	spe_pmu->pmsevfr_res0 = ~read_sysreg_s(SYS_PMSEVFR_EL1) | pmsevfr_res0;
 
 	dev_info(dev,
 		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
-- 
2.34.1


