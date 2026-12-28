Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B2B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k1fPsSkW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJQVfMh7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1gsAUgWzZ6C87DVZzqNwQP2YYab62KJGtn4sQQi0wAI=; b=k1fPsSkWTJ7E2z
	k9GaslAgjeZHvSOK+WA6JScx8qHXS9nos/55cgvlr0Nn397k0i7Iwi1ZtCy6f0yvkwUB0JS+Yqkgu
	q3npwwyiDQ5NGyoWz9ZBHnibP9hUCf91FyuQObDkMu5myFBpIX4Y2CAIpTWecNbZajSF82zGK2fLO
	Q1fW/7biZPkpfnPnzxbYIBN5OIegVV7MTHifS8fnHNrPlhGYjXlIJaNlLSG3Pg8eVyXxz5TEUkG4O
	CSWbVhQdBBTSS9FZw01Mfqf9BuQa6d8UNPMVTV2XnYUn5MLg3p/ps51XFCV97KvfkqpYg7bdEogoT
	xtQJ1bhiyoOZqIT8FGyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4mw-00000001jc8-0MSK;
	Mon, 28 Dec 2026 07:04:58 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4mm-00000001jTI-2NzS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:04:53 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso35707535e9.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 23:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441487; x=1799046287; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1gsAUgWzZ6C87DVZzqNwQP2YYab62KJGtn4sQQi0wAI=;
        b=QJQVfMh7CLt0xY+gqGPxP/kH5y/nTSOwjF0ii0llDpDWEHsejotJfTPOhuhCkGg45m
         dHjVIxntpUbbNqPX0oCU7ObLkzIobVzBr6pA0aIMn9vPn1ki6xeXb9wOdmfg4sWzssZT
         rlwYfnWvOUI7/+yO4qOymDzVzNkUgPsu8Ub/K5japE4Ea/bwil7U5djsx/tm/DXi4wuO
         f7hhEenYujz4Zcq4mJm5L6TtdpF4gBh/a6Dd4b481+gSO7ZXhSEka261Eo1zDHWZbWOI
         oC8ULKqNShx/o05V5i0KL/woI2yFbfhDjWM019I69oNvrQYTGl2THIEv0SRXj5VAbHFI
         eu3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441487; x=1799046287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1gsAUgWzZ6C87DVZzqNwQP2YYab62KJGtn4sQQi0wAI=;
        b=WLcN7q6IANCVxemDXmf4aDmh46eqJkfsP7VRAcO9sBelKPJNT72GBPbPRAU9VyB8cf
         Cn5yK3mARpMDfzSMRvUgzwvqClBQVDe8wAjCSLdGAk9baJkcYT6ulqPmILSK6/9zDoCL
         7C3WDU6fH0t48p7PrajgBtQXH8wvw/XzZln9e4kdlR4Ci0lZM3vYzCZ+UWRhrQ9A/1pK
         EDP5By6uwjQWLOE9yqljnkFCyo+eQxGL6ZKg9I/7sbH20chxYdKS3O4JruEAUJ/F0azl
         HKjI6uzHkYdQH7a0Ll1c8TEYWzuBLMsnKqzu4KVMIg5BGcUCg7ap2fHjVttbtvNxBWaM
         7r3Q==
X-Forwarded-Encrypted: i=1; AL+hErHvNbklEA03jeKcrgIOxMuQSghNRPRdKVABo8IReb6+HUFOVocD5CPqQ8j9MWwHQfvHqzZDrWz0JYxjQNGB9l4T@lists.infradead.org
X-Gm-Message-State: AB4q+uHzBm/0Cyu4KvyOhcXATzBA6ztIvPln/PKXsHj40Qw2SoFM8F9e
	SlNjlZk8uKirFsO2Lokdt2e2OUx4NlJsWQR8B7dkJDWQPiC4vYRFBwT1
X-Gm-Gg: AZFdTZe+ycY+imw8ddOLLG/YIndIut65NaUX6Au2ol/BJoHzI1mrTQTohLYh0ZG2jJq
	adoXlJX8WMwiyKYCG203Y5iH1Hlu5tgpguqxNM8dpiqVCY1T8CJaJKiyD3QR1WQGLF6lt8m8Pl4
	MsuDlH2PxWM2vOmvDrzUKhlyzItHDc2MCuTD6KPvK9qvxBhgfQIV8OOEfrXc6yBu1y2huEiv4wb
	aWIvPmu8qcm7bGvEXAs9l9TYCDrOKQia2pz4hp5nU9AR4IicZI1kqnJfQcuuSdHzVfA7O+2HK9j
	dfGHpc02N7XEaNNfhJeWM//zS7FajGnaBTaRiSEQpPbuopwjiMwWoTEpWXRYx8uCUf3Z/whsNj9
	9o1Tw6Yw0oEkVBEmOLePGDRC/NMdcNsh6ekP8yZL8o8gqekEXvMJvTuEgUjKesO0ythE0nyvPe4
	hPHalEO008WV9Ky7E7Vd/Iuwe5hHdnXYLhTXdEa/Afg5FTwxyfVxOxPoPfajp/DHEfJEOSpGyLC
	lL9Qy+SZVVbMBerAGVZj9ldnQx/VBgsfs/ETtihShu+Ux8mUu8kZuIJkw10Ty9egPmA4VDwsIVU
	Lh3+BA+f21/dFkF1xw/YRiWMb+j/BYqmDSM6h1XoThCboQ4LIRW+hyvgMPhuvnv08B/n2WWK8Y2
	ckyUvI8Aj3cPR0w==
X-Received: by 2002:a05:600c:e41a:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bdcf85be78mr246800625e9.2.1798441486546;
        Sun, 27 Dec 2026 23:04:46 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:04:46 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: maz@kernel.org,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Quentin Perret <qperret@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	Zaid Alali <zaidal@os.amperecomputing.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sean Christopherson <seanjc@google.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 2/5] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Mon, 28 Dec 2026 12:04:13 +0500
Message-ID: <a5882c208600997cd11050cb191d9af3244ee0e1.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_230448_683192_266B631E 
X-CRM114-Status: GOOD (  26.33  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

AmpereOne AC04 and AC04_1 r0p0 can invert the timer condition when the
compare value differs from the counter by 2^63 counts or more. An
enabled timer with an all-ones compare value can therefore assert its
interrupt instead of remaining pending.

Add erratum detection and, on affected CPUs with FEAT_ECV, trap the
guest's AArch64 physical and virtual timer registers in both VHE and
nVHE. Preserve guest CVAL in vCPU state, derive ISTATUS from that value,
and program hardware with a compare value no more than 2^63 - 1 counts
ahead, or the current counter for an expired deadline. Recalculate the
hardware value on vCPU load and timer-register access.

Do not use CNTPOFF under the workaround. Zero its hardware offset and
use the existing trapped-counter path for nonzero physical offsets.
Clamp virtual deadlines against the counter domain hardware uses,
including the existing broken-CNTVOFF workaround.

The workaround requires FEAT_ECV to trap the virtual timer registers.
Warn and leave guest timers affected when FEAT_ECV is unavailable.
Counter wrap is not covered by the far-deadline translation. Protected
KVM handling is added separately.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 Documentation/arch/arm64/silicon-errata.rst |  2 +
 arch/arm64/Kconfig                          | 21 ++++++++
 arch/arm64/kernel/cpu_errata.c              | 15 ++++++
 arch/arm64/kvm/arch_timer.c                 | 53 ++++++++++++++++++---
 arch/arm64/kvm/hyp/nvhe/timer-sr.c          |  4 ++
 arch/arm64/kvm/hyp/vhe/switch.c             | 11 +++++
 arch/arm64/tools/cpucaps                    |  1 +
 include/kvm/arm_arch_timer.h                | 34 ++++++++++++-
 8 files changed, 134 insertions(+), 7 deletions(-)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index bffaa46..e4074f5 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -62,6 +62,8 @@ stable kernels.
 +----------------+-----------------+-----------------+-----------------------------+
 | Ampere         | AmpereOne AC04  | AC04_CPU_10     | AMPERE_ERRATUM_AC03_CPU_38  |
 +----------------+-----------------+-----------------+-----------------------------+
+| Ampere         | AmpereOne AC04  | AC04_CPU_14     | AMPERE_ERRATUM_AC04_CPU_14  |
++----------------+-----------------+-----------------+-----------------------------+
 | Ampere         | AmpereOne AC04  | AC04_CPU_23     | AMPERE_ERRATUM_AC04_CPU_23  |
 +----------------+-----------------+-----------------+-----------------------------+
 | Ampere         | AmpereOne AC04  | AC04_CPU_29     | N/A                         |
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index dc4292f..b52f9de 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -440,6 +440,27 @@ config AMPERE_ERRATUM_AC03_CPU_38
 
 	  If unsure, say Y.
 
+config AMPERE_ERRATUM_AC04_CPU_14
+	bool "AmpereOne: AC04_CPU_14: Incorrect timer condition for far away compare values"
+	default y
+	help
+	  This option adds a workaround for Ampere erratum AC04_CPU_14 on
+	  AmpereOne AC04 and AC04_1 r0p0.
+
+	  The generic timer can invert its condition when the compare value
+	  is 2^63 or more counts away from the counter, so that a guest
+	  that programs CNTV_CVAL_EL0 to UINT64_MAX and enables the timer
+	  gets an interrupt that never goes away.
+
+	  The workaround makes KVM trap the guest accesses to the timer
+	  registers, keep the guest's compare value in the vcpu, and give
+	  the hardware a value derived from it. It needs FEAT_ECV to trap
+	  the virtual timer registers, and is not applied (with a warning)
+	  on systems that lack it. Accesses to the timer registers are
+	  slower in a guest with the workaround.
+
+	  If unsure, say Y.
+
 config AMPERE_ERRATUM_AC04_CPU_23
         bool "AmpereOne: AC04_CPU_23:  Failure to synchronize writes to HCR_EL2 may corrupt address translations."
 	default y
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d..b05550e 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -716,6 +716,14 @@ static const struct midr_range erratum_ac03_cpu_38_list[] = {
 };
 #endif
 
+#ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_14
+static const struct midr_range erratum_ac04_cpu_14_list[] = {
+	/* AmpereOne AC04 A0 and AC04_1 A0 */
+	MIDR_REV(MIDR_AMPERE1A, 0, 0),
+	{},
+};
+#endif
+
 #ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_23
 static const struct midr_range erratum_ac04_cpu_23_list[] = {
 	MIDR_ALL_VERSIONS(MIDR_AMPERE1A),
@@ -1086,6 +1094,13 @@ const struct arm64_cpu_capabilities arm64_errata[] = {
 		ERRATA_MIDR_RANGE_LIST(erratum_ac03_cpu_38_list),
 	},
 #endif
+#ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_14
+	{
+		.desc = "AmpereOne erratum AC04_CPU_14",
+		.capability = ARM64_WORKAROUND_AMPERE_AC04_CPU_14,
+		ERRATA_MIDR_RANGE_LIST(erratum_ac04_cpu_14_list),
+	},
+#endif
 #ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_23
 	{
 		.desc = "AmpereOne erratum AC04_CPU_23",
diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index da5546f..032b6b3 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -552,7 +552,9 @@ static void timer_save_state(struct arch_timer_context *ctx)
 	case TIMER_VTIMER:
 	case TIMER_HVTIMER:
 		timer_set_ctl(ctx, read_sysreg_el0(SYS_CNTV_CTL));
-		if (!has_broken_cntvoff() || !timer_get_offset(ctx))
+		/* With AC04_CPU_14 the HW CVAL is a translation: keep ours */
+		if (!has_broken_timer_cval() &&
+		    (!has_broken_cntvoff() || !timer_get_offset(ctx)))
 			timer_set_cval(ctx, read_sysreg_el0(SYS_CNTV_CVAL));
 
 		/* Disable the timer */
@@ -581,9 +583,11 @@ static void timer_save_state(struct arch_timer_context *ctx)
 		timer_set_ctl(ctx, read_sysreg_el0(SYS_CNTP_CTL));
 		/*
 		 * With an offset, memory already holds the guest's CVAL (the
-		 * trap handler or __deactivate_traps() wrote it).
+		 * trap handler or __deactivate_traps() wrote it). AC04_CPU_14
+		 * also keeps the guest's CVAL here because hardware CVAL is a
+		 * translation.
 		 */
-		if (!timer_get_offset(ctx))
+		if (!has_broken_timer_cval() && !timer_get_offset(ctx))
 			timer_set_cval(ctx, read_sysreg_el0(SYS_CNTP_CVAL));
 
 		/* Disable the timer */
@@ -668,6 +672,13 @@ static void timer_restore_state(struct arch_timer_context *ctx)
 		} else {
 			set_cntvoff(offset);
 		}
+		/*
+		 * Hardware compares against the counter minus its applied offset,
+		 * which is zero with the broken CNTVOFF workaround.
+		 */
+		if (has_broken_timer_cval())
+			cval = timer_hw_cval(cval, kvm_phys_timer_read() -
+					     (has_broken_cntvoff() ? 0 : offset));
 		write_sysreg_el0(cval, SYS_CNTV_CVAL);
 		isb();
 		write_sysreg_el0(timer_get_ctl(ctx), SYS_CNTV_CTL);
@@ -679,6 +690,9 @@ static void timer_restore_state(struct arch_timer_context *ctx)
 		set_cntpoff(offset);
 		if (offset)
 			cval = timer_apply_offset(cval, offset, kvm_phys_timer_read());
+		/* Without CNTPOFF_EL2 the HW compares with the raw counter */
+		if (has_broken_timer_cval())
+			cval = timer_hw_cval(cval, kvm_phys_timer_read());
 		write_sysreg_el0(cval, SYS_CNTP_CVAL);
 		isb();
 		write_sysreg_el0(timer_get_ctl(ctx), SYS_CNTP_CTL);
@@ -837,6 +851,12 @@ static void timer_set_traps(struct kvm_vcpu *vcpu, struct timer_map *map)
 			tvt = tpt = true;
 	}
 
+	/* AC04_CPU_14: trap the timer registers, whatever the context */
+	if (has_broken_timer_cval()) {
+		tvt = true;
+		tpt = true;
+	}
+
 	/*
 	 * We have two possibility to deal with a physical offset:
 	 *
@@ -1185,6 +1205,9 @@ static u64 read_timer_ctl(struct arch_timer_context *timer)
 	 */
 	u32 ctl = timer_get_ctl(timer);
 
+	if (has_broken_timer_cval())
+		ctl &= ~ARCH_TIMER_CTRL_IT_STAT;
+
 	if (!kvm_timer_compute_delta(timer))
 		ctl |= ARCH_TIMER_CTRL_IT_STAT;
 
@@ -1460,6 +1483,16 @@ static void kvm_timer_handle_errata(void)
 		static_branch_enable(&broken_cntvoff_key);
 		kvm_info("Broken CNTVOFF_EL2, trapping virtual timer\n");
 	}
+
+	if (IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
+	    cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
+		if (has_broken_timer_cval())
+			kvm_info("AmpereOne AC04_CPU_14, translating the guest timer CVAL\n");
+		else if (cpus_have_final_cap(ARM64_HAS_ECV))
+			kvm_err("AmpereOne AC04_CPU_14: workaround unavailable in this KVM mode\n");
+		else
+			kvm_err("AmpereOne AC04_CPU_14: FEAT_ECV missing, workaround not applied, guest timers remain affected\n");
+	}
 }
 
 int __init kvm_timer_hyp_init(bool has_gic)
@@ -1663,11 +1696,19 @@ no_vgic:
 	return 0;
 }
 
-/* If we have CNTPOFF, permanently set ECV to enable it */
+/*
+ * If we have CNTPOFF, permanently set ECV to enable it. It is not used with
+ * AC04_CPU_14, so make sure that no stale offset applies to a guest.
+ */
 void kvm_timer_init_vhe(void)
 {
-	if (cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF))
-		sysreg_clear_set(cnthctl_el2, 0, CNTHCTL_ECV);
+	if (!cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF))
+		return;
+
+	sysreg_clear_set(cnthctl_el2, 0, CNTHCTL_ECV);
+
+	if (has_broken_timer_cval())
+		write_sysreg_s(0, SYS_CNTPOFF_EL2);
 }
 
 int kvm_arm_timer_set_attr(struct kvm_vcpu *vcpu, struct kvm_device_attr *attr)
diff --git a/arch/arm64/kvm/hyp/nvhe/timer-sr.c b/arch/arm64/kvm/hyp/nvhe/timer-sr.c
index 9930657..03b402f 100644
--- a/arch/arm64/kvm/hyp/nvhe/timer-sr.c
+++ b/arch/arm64/kvm/hyp/nvhe/timer-sr.c
@@ -66,5 +66,9 @@ void __timer_enable_traps(struct kvm_vcpu *vcpu)
 	if (has_broken_cntvoff() && timer_get_offset(vcpu_vtimer(vcpu)))
 		set |= CNTHCTL_EL1TVT | CNTHCTL_EL1TVCT;
 
+	/* AC04_CPU_14: trap the virtual timer registers (the physical ones are) */
+	if (has_broken_timer_cval())
+		set |= CNTHCTL_EL1TVT;
+
 	sysreg_clear_set(cnthctl_el2, clr, set);
 }
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 5f7a46c..ee01335 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -289,6 +289,17 @@ static bool kvm_hyp_handle_timer(struct kvm_vcpu *vcpu, u64 *exit_code)
 	if ((esr & ESR_ELx_SYS64_ISS_DIR_MASK) != ESR_ELx_SYS64_ISS_DIR_READ)
 		return false;
 
+	/* With AC04_CPU_14 the HW CVAL and status are not the guest's: slow path */
+	if (has_broken_timer_cval() && vcpu_el2_e2h_is_set(vcpu)) {
+		switch (esr_sys64_to_sysreg(esr)) {
+		case SYS_CNTP_CTL_EL0:
+		case SYS_CNTV_CTL_EL0:
+		case SYS_CNTP_CVAL_EL0:
+		case SYS_CNTV_CVAL_EL0:
+			return false;
+		}
+	}
+
 	switch (esr_sys64_to_sysreg(esr)) {
 	case SYS_CNTP_CTL_EL02:
 		val = compute_emulated_cntx_ctl_el0(vcpu, CNTP_CTL_EL0);
diff --git a/arch/arm64/tools/cpucaps b/arch/arm64/tools/cpucaps
index a0a0ee3..2645bb4 100644
--- a/arch/arm64/tools/cpucaps
+++ b/arch/arm64/tools/cpucaps
@@ -111,6 +111,7 @@ WORKAROUND_2658417
 WORKAROUND_4193714
 WORKAROUND_4311569
 WORKAROUND_AMPERE_AC03_CPU_38
+WORKAROUND_AMPERE_AC04_CPU_14
 WORKAROUND_AMPERE_AC04_CPU_23
 WORKAROUND_TRBE_OVERWRITE_FILL_MODE
 WORKAROUND_TSB_FLUSH_FAILURE
diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index 80f96ea..da2014f 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -157,9 +157,41 @@ static inline bool has_broken_cntvoff(void)
 	return static_branch_unlikely(&broken_cntvoff_key);
 }
 
+/*
+ * AmpereOne AC04_CPU_14: the HW inverts the timer condition when CVAL is 2^63
+ * or more counts away from the counter. The guest timer registers trap (the
+ * virtual ones need FEAT_ECV), the vcpu holds the guest's CVAL, and the HW
+ * gets a value derived from it: see timer_hw_cval().
+ */
+static inline bool has_broken_timer_cval(void)
+{
+	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
+	       !is_protected_kvm_enabled() &&
+	       cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14) &&
+	       cpus_have_final_cap(ARM64_HAS_ECV);
+}
+
 static inline bool has_cntpoff(void)
 {
-	return (has_vhe() && cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF));
+	return has_vhe() && cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF) &&
+	       !has_broken_timer_cval();
+}
+
+/*
+ * CVAL to program for a guest CVAL, where 'now' is the counter that the HW
+ * compares it with. The HW inverts its condition when CVAL differs from the
+ * counter by 2^63 or more counts. Use the guest's CVAL for a future deadline
+ * closer than that, the farthest safe value for a later deadline, and the
+ * counter itself for an expired timer. KVM never reads the HW CVAL back.
+ * The translated value remains valid for 2^63 - 1 counts unless the counter
+ * wraps; KVM derives it again on a timer restore or trapped access.
+ */
+static inline u64 timer_hw_cval(u64 cval, u64 now)
+{
+	if (cval <= now)
+		return now;
+
+	return cval - now < BIT_ULL(63) ? cval : now + BIT_ULL(63) - 1;
 }
 
 #ifdef __KVM_NVHE_HYPERVISOR__
-- 
2.43.0


