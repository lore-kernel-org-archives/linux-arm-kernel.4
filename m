Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F65606A6AF
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mibtRYH0;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G/tRN4rN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l5UpizNLxZ7OalHrKzdDK3Hi/od9F2q+ScBJnXo1dkQ=; b=mibtRYH0/hmDnKKZueDjlXVxmw
	xTWShdkD80EehxTxvGiAYe5um+GUFPrYOljbt81+1gcKR0QBCWeY/cI/wBcYPJuN/rE6YL9xGfWSf
	1XTTjPoSzkH2KGUYddGKmLDI0EsvVL/Gv0wuQnMsbzN9Dc+Uj7tTozgRZ2umGS0cr3bfag/pfucyC
	S5Sd8Y/1/8ApmwI+ykpUmwcSNb7R923uu0hQL1ht6c1TiZR+yXhdTqu31NqRLtzvujcJtNt5HzXqS
	+SYN9WyWh4TQelUMEOtvVPhXdfvWoRuTEEIGXu8WsKfAbIvx0sBSy2UYgvM4DkYm4o1SsCFVib4lT
	FfaE2lkQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5HJ-00000001e2Z-219N;
	Fri, 11 Dec 2026 18:23:33 +0000
Received: from mail-ot1-x347.google.com ([2607:f8b0:4864:20::347])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Gz-00000001daX-1Y3p
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:23:20 +0000
Received: by mail-ot1-x347.google.com with SMTP id 46e09a7af769-8642a91b400so1480810a34.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013392; x=1797618192; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l5UpizNLxZ7OalHrKzdDK3Hi/od9F2q+ScBJnXo1dkQ=;
        b=G/tRN4rNllmD7nNoLGOQ2TuvR6aPxNQuZ69A5Aqx3Mix+9bAekDwdJx4MyGENY+M8Q
         a5K6Ynv2y0fSLNuC4j40WRKrbu9iJyxRQb+QTA5zaFWTo/mgBTejozoClTEFx1fQGQyt
         o0/w2Q7Jo0V1wWv+8WSoH5/H7fdc42yPSKKJ/uaBfyAjRPLz4kC35asoVxZ0f7QL0Tgo
         eyBb0R9Xb5vZzn3heC3ui4kN/oBr1i7+lY2vnFA4DHWPiPEjRIumCGNUwrUWBwv7kGwG
         Ro2e4mK3TDg7HdlIr6wLXQ7I//KQpjFQXDNMyCpmao92sAKXVDtMkrTkLpSO11TCJ0oQ
         5ZIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013392; x=1797618192;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l5UpizNLxZ7OalHrKzdDK3Hi/od9F2q+ScBJnXo1dkQ=;
        b=DRAJN+aS6UfnNTFvgVsnHY8PZH0Kb/GlEI2oDkD6KErtUuAZJWa5M00EUXo84iB+wX
         ugyg0kV5AKClm0O7qyfiuilUDiPKxTybgP1H2t5/xNXrGdfvdQXexNMEqXyIaRCK1bQ8
         dbbnOaQZqOmwIVoxbvsLG3T7JTzojenP8ucuX2BjbAsv7MlrtzWahc2mWrzD6Vxaaga7
         kud9XuMzZ9UeKTzly27UaCqK4s7ElincM4C2DrbhSULj8ZzL85ejEVqpJpzhL/8/srzr
         OzCpfcdu4IDHacwKSDXtlH77RcXkeUUj1gI857bZGR50EeQOs7xjxGXGZ8e4JrpWENLj
         wGDQ==
X-Forwarded-Encrypted: i=1; AL+hErE9AnDIxI+UN8tnS1TkInJJkGatoSU/c7ZfKJ210ZC/UvRtd7NjuhLK6P1xCW7ElJBmx+Gd0kYcYD2ygwgRstrf@lists.infradead.org
X-Gm-Message-State: APuU4Z+K/CjsXOZlhPCFdGfywjYDHoz3LicHghqOemJJHm6FkNdHwTUC
	9GQs041Qzc2K5+GiuM0Pqtomzh9MMiy/C09jCR3dJaCp0V4iV3Arh4aSNbM2Ps8Mt2/PX5OEQkT
	ll5A/JXWNcFbIZLMvyDBb5wHjvA==
X-Received: from ilbep9-n2.prod.google.com ([2002:a05:6e02:2a09:20b0:51f:7667:1233])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6809:35c:10b0:572:6ee:8b65 with SMTP id 5614622812f47-57fc5e86e30mr2721403b6e.3.1797013391751;
 Fri, 11 Dec 2026 10:23:11 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:29 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-23-coltonlewis@google.com>
Subject: [PATCH v11 22/31] perf: arm_pmuv3: Handle IRQs for Partitioned PMU
 guest counters
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_102314_806783_EB41C2CC 
X-CRM114-Status: GOOD (  16.73  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Because ARM hardware does not directly inject PMU PPIs into guests,
overflows on partitioned guest counters raise physical PMU interrupts
that enter the host's armv8pmu_handle_irq() handler.

Update armv8pmu_handle_irq() to read PMOVSCLR_EL0 without blindly
clearing guest overflow bits:
- Pass pmovsr to kvm_pmu_handle_guest_irq(), which clears guest-reserved
  overflow bits in hardware and accumulates them atomically into
  vcpu->arch.pmu.pmovs_pending so vCPU context drains them into shadow
  PMOVSSET_EL0 outside interrupt/pseudo-NMI context.
- Mask out guest-reserved counter bits before clearing and processing
  host perf overflows, returning IRQ_HANDLED early when only guest
  counters overflowed or no host events are active.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 arch/arm/include/asm/arm_pmuv3.h   |  6 ++++++
 arch/arm64/include/asm/arm_pmuv3.h |  5 +++++
 arch/arm64/kvm/pmu-direct.c        | 25 +++++++++++++++++++++++++
 drivers/perf/arm_pmuv3.c           | 29 ++++++++++++++++-------------
 include/kvm/arm_pmu.h              |  2 ++
 5 files changed, 54 insertions(+), 13 deletions(-)

diff --git a/arch/arm/include/asm/arm_pmuv3.h b/arch/arm/include/asm/arm_pmuv3.h
index 46bdf452b1844..8ad4b34bed7d7 100644
--- a/arch/arm/include/asm/arm_pmuv3.h
+++ b/arch/arm/include/asm/arm_pmuv3.h
@@ -180,6 +180,11 @@ static inline void write_pmintenset(u32 val)
 	write_sysreg(val, PMINTENSET);
 }
 
+static inline u32 read_pmintenset(void)
+{
+	return read_sysreg(PMINTENSET);
+}
+
 static inline void write_pmintenclr(u32 val)
 {
 	write_sysreg(val, PMINTENCLR);
@@ -232,6 +237,7 @@ static inline u64 kvm_pmu_guest_counter_mask(void)
 	return 0;
 }
 
+static inline void kvm_pmu_handle_guest_irq(u64 pmovsr) {}
 static inline bool kvm_pmu_host_start(void) { return false; }
 static inline bool kvm_pmu_host_stop(void) { return false; }
 
diff --git a/arch/arm64/include/asm/arm_pmuv3.h b/arch/arm64/include/asm/arm_pmuv3.h
index cf2b2212e00a2..9037a28365951 100644
--- a/arch/arm64/include/asm/arm_pmuv3.h
+++ b/arch/arm64/include/asm/arm_pmuv3.h
@@ -110,6 +110,11 @@ static inline void write_pmintenset(u64 val)
 	write_sysreg(val, pmintenset_el1);
 }
 
+static inline u64 read_pmintenset(void)
+{
+	return read_sysreg(pmintenset_el1);
+}
+
 static inline void write_pmintenclr(u64 val)
 {
 	write_sysreg(val, pmintenclr_el1);
diff --git a/arch/arm64/kvm/pmu-direct.c b/arch/arm64/kvm/pmu-direct.c
index 80105a40e690a..d7d54dccb9cb5 100644
--- a/arch/arm64/kvm/pmu-direct.c
+++ b/arch/arm64/kvm/pmu-direct.c
@@ -818,6 +818,31 @@ static void kvm_pmu_set_guest_owned(struct kvm_vcpu *vcpu)
 	}
 }
 
+/**
+ * kvm_pmu_handle_guest_irq() - Record IRQs in guest counters
+ * @pmovsr: Overflow flags reported by driver
+ *
+ * Clear hardware overflow flags for guest-reserved counters and accumulate
+ * them into pmovs_pending so vCPU context drains them into PMOVSSET_EL0
+ * without modifying vcpu->arch.ctxt.sys_regs from interrupt/NMI context.
+ */
+void kvm_pmu_handle_guest_irq(u64 pmovsr)
+{
+	struct kvm_vcpu *vcpu = kvm_get_running_vcpu();
+	u64 govf;
+
+	if (!vcpu || !vcpu->arch.pmu.loaded_on_cpu)
+		return;
+
+	govf = pmovsr & kvm_vcpu_pmu_guest_counter_mask(vcpu);
+	if (!govf)
+		return;
+
+	write_pmovsclr(govf);
+	isb();
+	atomic64_or(govf, &vcpu->arch.pmu.pmovs_pending);
+}
+
 /**
  * kvm_pmu_host_start() - Publish host PMU enablement and enable host counters
  *
diff --git a/drivers/perf/arm_pmuv3.c b/drivers/perf/arm_pmuv3.c
index ff86dcf48c1cc..0550ccdd5081d 100644
--- a/drivers/perf/arm_pmuv3.c
+++ b/drivers/perf/arm_pmuv3.c
@@ -777,18 +777,9 @@ static void armv8pmu_disable_event_irq(struct perf_event *event)
 	armv8pmu_disable_intens(BIT(event->hw.idx));
 }
 
-static u64 armv8pmu_getreset_flags(void)
+static u64 armv8pmu_getovf_flags(void)
 {
-	u64 value;
-
-	/* Read */
-	value = read_pmovsclr();
-
-	/* Write to clear flags */
-	value &= ARMV8_PMU_CNT_MASK_ALL;
-	write_pmovsclr(value);
-
-	return value;
+	return read_pmovsclr() & ARMV8_PMU_CNT_MASK_ALL;
 }
 
 static void update_pmuserenr(u64 val)
@@ -913,9 +904,9 @@ static irqreturn_t armv8pmu_handle_irq(struct arm_pmu *cpu_pmu)
 	int idx;
 
 	/*
-	 * Get and reset the IRQ flags
+	 * Get the IRQ flags
 	 */
-	pmovsr = armv8pmu_getreset_flags();
+	pmovsr = armv8pmu_getovf_flags();
 
 	/*
 	 * Did an overflow occur?
@@ -923,6 +914,18 @@ static irqreturn_t armv8pmu_handle_irq(struct arm_pmu *cpu_pmu)
 	if (!armv8pmu_has_overflowed(pmovsr))
 		return IRQ_NONE;
 
+	kvm_pmu_handle_guest_irq(pmovsr);
+
+	pmovsr &= ~kvm_pmu_guest_counter_mask();
+	if (!pmovsr)
+		return IRQ_HANDLED;
+
+	write_pmovsclr(pmovsr);
+	isb();
+
+	if (bitmap_empty(cpuc->used_mask, ARMPMU_MAX_HWEVENTS))
+		return IRQ_HANDLED;
+
 	/*
 	 * Handle the counter(s) overflow(s)
 	 */
diff --git a/include/kvm/arm_pmu.h b/include/kvm/arm_pmu.h
index 146828a9d3c6f..67c6452bb6953 100644
--- a/include/kvm/arm_pmu.h
+++ b/include/kvm/arm_pmu.h
@@ -110,6 +110,7 @@ void kvm_pmu_reload_part(struct kvm_vcpu *vcpu);
 u64 kvm_pmu_guest_counter_mask(void);
 void kvm_pmu_load(struct kvm_vcpu *vcpu);
 void kvm_pmu_put(struct kvm_vcpu *vcpu);
+void kvm_pmu_handle_guest_irq(u64 pmovsr);
 bool kvm_pmu_host_start(void);
 bool kvm_pmu_host_stop(void);
 
@@ -293,6 +294,7 @@ static inline u64 kvm_pmu_guest_counter_mask(void)
 	return 0;
 }
 
+static inline void kvm_pmu_handle_guest_irq(u64 pmovsr) {}
 static inline bool kvm_pmu_host_start(void) { return false; }
 static inline bool kvm_pmu_host_stop(void) { return false; }
 
-- 
2.56.1.987.g2ec0ab4260-goog


