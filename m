Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C30606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 07:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z13IXnPN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=boD443k4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=circ1vesImZqjfXy9BNMTg5bMoLU3uTmFsIfHXc9RaQ=; b=z13IXnPNe9mCVI
	/YM8WcqLj0/ej4WJfRMfEvWWDeqwnv5Jcs9KvtvVVo92HLrVs741kISzKAFqU7RIAUnqhOibWRYBz
	VmcfPlo9SDrv/MxJsulznS3PyDx1X2lHIEqD+jPTIYoVH9VZk9swPwLWCJkPLEj1uW37/B3Z18F8q
	B7Lzrl4OM30LUKIlQR6IYn5ndjYwaUNXk/ig+QnKMhg1V7f/2oQYafqf+swoNzr8CHWIZ0KGUlo2c
	w7ucD+VAHiVPG4mDFfjtKCneeOQsUf7BrWiNWrgbNCSJjYbnjUQqVOXqxwfk/C4y1DUD8cUAADr5p
	tSLKkT+pmWJjR9KPfRIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtHt-00000002BwK-36YH;
	Sat, 02 Jan 2027 07:12:25 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtHq-00000002Bux-38X9
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 07:12:24 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso69442265e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 23:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873941; x=1799478741; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=circ1vesImZqjfXy9BNMTg5bMoLU3uTmFsIfHXc9RaQ=;
        b=boD443k4K/BygvxcLqrHnz+e6vMK01FqVjtIlqiN6iCG9zb0Sbsw5WQpWr60XJmji5
         pTuIDH/W52uDsxXJetHpkFK8Nyo/dxlMTln0mCHcswoUEpcPv5mV959h2xIsWQR7cVbU
         HGSdnKZGBPxLwV2TmQ05j/3J+ZaqmiqR0Gev3p3NPSUkaA/MpjTYfK+/Kb4UxnY6Fb6B
         rakqwipiGZthYKjNjyK8pwUBihnl13YGk42o2bKULugiNIITm8RGQstmf2RmtOnN5O4H
         DSP3Jxugow+Syhiw+NCRc+uA9CsSBIiLddOpaaVDkxAv25GgVMlucTn46zAxKQEbNsE4
         rVxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873941; x=1799478741;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=circ1vesImZqjfXy9BNMTg5bMoLU3uTmFsIfHXc9RaQ=;
        b=N+QS2ckpT6XNoXtmKSqoYYNKb5Tvw4hhC1HTLrRtlnYgiQYHywkS+KLy2jl3KBNAdc
         EHdvZu3IvURyjx2FYW37ZWgkYBkpT/2b5o3y02tVBIdmlo5O1S9dG2UbjtqmuMjdz1mV
         qFBCH9huZxDMoc8aO5AldsAua76FS8QJ+hTYO29sH7g6OEGI/1smWrXsPvj7nI/rCIKO
         UIhYOsPKxKdQUCQ60q03Xm8LEZZzmYlgrUK1ZapF4QOZLxkDkNeX29E5qM8yDBkpCOyh
         uQ8KFJ4uAd/n9/67Cg78vRDnnL75tf3b0ikD1enYgSNT0JgfHzccETBx4G+VOYyQ4+44
         egww==
X-Gm-Message-State: AB4q+uGuaftwd/uZLOkEWy5a+cI1s08TK64tA67AvXt2zURkr4Fr4d21
	/bwJL0915rvlC8/NkSCRbFrSDhcm/w6GpIZupYCUhjoQMNjW0TNhv1KI18PIdyrzgW4=
X-Gm-Gg: AZFdTZeVi7SAwYbFsbVYe0VO2WPJwxTArFofdGYKrlYlliit4+GVl9RjXyh/K65ZLMD
	X9KRY+9WlTWBMTIrQ0TYDgjZebI099oPhkq9Zo9TmUHdm2AZpr5bJCIIjQFpOKMqUvZWV5rybsJ
	RDNPEsAsee/g7vaFwQ38Uy+yrm3Dtr/KqrMQL1pBH+3uqZPSHhlK+KQjHGZYJlM6FIcetLjSvwk
	OwC1BR4XFQBqcuoQIvnj7lBp5NRdig224eNDSbxXZ72g22pIexVOS+mgqkmJR0g1U3sJ/Enkv+c
	YitLpjgYyxKhRqbP99tMTAbiN//OL6EgyUxbnSKt4cPKGBLBBp8eLlptBKbzwMo/3ZHn1T2c5+L
	+ARmRsR2eivdALEp5mpH4WMcvzI00z1ojexWnZVTIShraVlxqnys6qPtZ5ipeQC0La2rUshuVoV
	k+Vx7fTq8MGZ9Zir4OKXO5ltPg7Qvy35cirhV8aNktQkFOm+5Cbr+RvCBaQnIJrKZtb8l5Xlhii
	cE/DGeyJftuAePBwtZQyztBgDkto2/jCGHLW+GwciVrn2JCLdBDx7Z+i6Z2hg9ipUkIJnP2kHBh
	f1b8sVEWnhdFYqDMLLGodf6PSQkjcarhp2iPcxsHkxhSXq+nDiOyVwQkJvAFY/522NJJ/80TZkl
	uPSp404hv9+kvzA==
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr531316315e9.10.1798873940658;
        Fri, 01 Jan 2027 23:12:20 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:20 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>,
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
	linux-doc@vger.kernel.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v4 2/4] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Sat,  2 Jan 2027 12:11:56 +0500
Message-ID: <20270102071158.347246-3-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102071158.347246-1-haseebashraf091@gmail.com>
References: <20270102071158.347246-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_231222_977863_15322A30 
X-CRM114-Status: GOOD (  31.76  )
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

Reuse the emulation that KVM has for a broken CNTVOFF_EL2 and a missing
CNTPOFF_EL2, and force it on these CPUs, also with a zero offset: the
timer registers trap, the vCPU keeps the guest's CVAL, and the hardware
gets a value derived from it by timer_apply_offset(). As for a broken
CNTVOFF_EL2, WFxT is hidden from the guests.

The new part is a distance limit in timer_apply_offset(). The hardware
gets the current counter if the deadline has passed, the deadline if it
is less than 2^63 counts ahead, and the counter plus 2^63 - 1 if it is
further (all ones if that wraps, as without the erratum). The value is
derived again whenever the timer is loaded or accessed. Counter wrap is
not covered: if the guest counter wraps while a derived value is
loaded, the timer may be seen as met until the next trapped access.

A guest hypervisor leaves the workaround to L0, as for a broken
CNTVOFF_EL2: only match CPUs with FEAT_VHE and FEAT_E2H0, which KVM does
not expose together to a guest hypervisor. This is a CPU capability as
has_cntpoff() needs it before kvm_timer_hyp_init(). Protected KVM is
handled in the next patch.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 Documentation/arch/arm64/silicon-errata.rst |  2 +
 arch/arm64/Kconfig                          | 21 +++++++
 arch/arm64/kernel/cpu_errata.c              | 34 +++++++++++
 arch/arm64/kvm/arch_timer.c                 | 46 +++++++++++----
 arch/arm64/kvm/hyp/nvhe/timer-sr.c          | 12 +++-
 arch/arm64/kvm/hyp/vhe/switch.c             |  8 ++-
 arch/arm64/tools/cpucaps                    |  1 +
 include/kvm/arm_arch_timer.h                | 63 +++++++++++++++++++--
 8 files changed, 167 insertions(+), 20 deletions(-)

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
index dc4292f..146bb70 100644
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
+	  the hardware a value derived from it, as it does for a broken
+	  CNTVOFF_EL2, including the virtual counter when the VM has a
+	  counter offset. Accesses to the timer registers are slower in a
+	  guest with the workaround.
+
+	  If unsure, say Y.
+
 config AMPERE_ERRATUM_AC04_CPU_23
         bool "AmpereOne: AC04_CPU_23:  Failure to synchronize writes to HCR_EL2 may corrupt address translations."
 	default y
diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d..d66079e 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -716,6 +716,31 @@ static const struct midr_range erratum_ac03_cpu_38_list[] = {
 };
 #endif
 
+#ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_14
+static const struct midr_range erratum_ac04_cpu_14_list[] = {
+	/* AmpereOne AC04 A0 and AC04_1 A0 */
+	MIDR_REV(MIDR_AMPERE1A, 0, 0),
+	{},
+};
+
+static bool
+has_ampere_ac04_cpu_14(const struct arm64_cpu_capabilities *entry, int scope)
+{
+	u64 mmfr1 = read_sysreg_s(SYS_ID_AA64MMFR1_EL1);
+	u64 mmfr4 = read_sysreg_s(SYS_ID_AA64MMFR4_EL1);
+
+	/*
+	 * As for the broken CNTVOFF_EL2 erratum, leave the erratum to L0 in a
+	 * guest hypervisor rather than trapping at every level. The affected
+	 * CPUs implement FEAT_VHE and FEAT_E2H0, which KVM never exposes
+	 * together to a guest hypervisor.
+	 */
+	return is_affected_midr_range_list(entry, scope) &&
+	       SYS_FIELD_GET(ID_AA64MMFR1_EL1, VH, mmfr1) &&
+	       !SYS_FIELD_GET(ID_AA64MMFR4_EL1, E2H0, mmfr4);
+}
+#endif
+
 #ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_23
 static const struct midr_range erratum_ac04_cpu_23_list[] = {
 	MIDR_ALL_VERSIONS(MIDR_AMPERE1A),
@@ -1086,6 +1111,15 @@ const struct arm64_cpu_capabilities arm64_errata[] = {
 		ERRATA_MIDR_RANGE_LIST(erratum_ac03_cpu_38_list),
 	},
 #endif
+#ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_14
+	{
+		.desc = "AmpereOne erratum AC04_CPU_14",
+		.capability = ARM64_WORKAROUND_AMPERE_AC04_CPU_14,
+		.type = ARM64_CPUCAP_LOCAL_CPU_ERRATUM,
+		.matches = has_ampere_ac04_cpu_14,
+		.midr_range_list = erratum_ac04_cpu_14_list,
+	},
+#endif
 #ifdef CONFIG_AMPERE_ERRATUM_AC04_CPU_23
 	{
 		.desc = "AmpereOne erratum AC04_CPU_23",
diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 942720e..cff273f 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -544,7 +544,7 @@ static void timer_save_state(struct arch_timer_context *ctx)
 	case TIMER_VTIMER:
 	case TIMER_HVTIMER:
 		timer_set_ctl(ctx, read_sysreg_el0(SYS_CNTV_CTL));
-		if (!has_broken_cntvoff() || !timer_get_offset(ctx))
+		if (!vtimer_cval_translated(timer_get_offset(ctx)))
 			timer_set_cval(ctx, read_sysreg_el0(SYS_CNTV_CVAL));
 
 		/* Disable the timer */
@@ -573,9 +573,10 @@ static void timer_save_state(struct arch_timer_context *ctx)
 		timer_set_ctl(ctx, read_sysreg_el0(SYS_CNTP_CTL));
 		/*
 		 * With an offset, memory already holds the guest's CVAL (the
-		 * trap handler or __deactivate_traps() wrote it).
+		 * trap handler or __deactivate_traps() wrote it), and it
+		 * does with AC04_CPU_14 as well.
 		 */
-		if (!timer_get_offset(ctx))
+		if (!has_broken_timer_cval() && !timer_get_offset(ctx))
 			timer_set_cval(ctx, read_sysreg_el0(SYS_CNTP_CVAL));
 
 		/* Disable the timer */
@@ -655,7 +656,7 @@ static void timer_restore_state(struct arch_timer_context *ctx)
 		offset = timer_get_offset(ctx);
 		if (has_broken_cntvoff()) {
 			set_cntvoff(0);
-			if (offset)
+			if (vtimer_cval_translated(offset))
 				cval = timer_apply_offset(cval, offset, kvm_phys_timer_read());
 		} else {
 			set_cntvoff(offset);
@@ -669,7 +670,7 @@ static void timer_restore_state(struct arch_timer_context *ctx)
 		cval = timer_get_cval(ctx);
 		offset = timer_get_offset(ctx);
 		set_cntpoff(offset);
-		if (offset)
+		if (offset || has_broken_timer_cval())
 			cval = timer_apply_offset(cval, offset, kvm_phys_timer_read());
 		write_sysreg_el0(cval, SYS_CNTP_CVAL);
 		isb();
@@ -791,7 +792,7 @@ static void kvm_timer_vcpu_load_nested_switch(struct kvm_vcpu *vcpu,
 static void timer_set_traps(struct kvm_vcpu *vcpu, struct timer_map *map)
 {
 	bool tvt, tpt, tvc, tpc, tvt02, tpt02;
-	u64 clr, set;
+	u64 clr, set, poff, voff;
 
 	/*
 	 * No trapping gets configured here with nVHE. See
@@ -838,16 +839,26 @@ static void timer_set_traps(struct kvm_vcpu *vcpu, struct timer_map *map)
 	 * - or neither of these condition apply:
 	 *   we trap accesses to the HW, but still use it
 	 *   after correcting the physical offset
+	 *
+	 * AC04_CPU_14 also traps the registers, with a zero offset too.
 	 */
-	if (!has_cntpoff() && timer_get_offset(map->direct_ptimer))
-		tpt = tpc = true;
+	poff = timer_get_offset(map->direct_ptimer);
+	if (ptimer_cval_translated(poff))
+		tpt = true;
+	if (!has_cntpoff() && poff)
+		tpc = true;
 
 	/*
 	 * For the poor sods that could not correctly subtract one value
 	 * from another, trap the full virtual timer and counter.
+	 * AC04_CPU_14 traps the timer registers with any offset, and the
+	 * counter with a non-zero one, as for a broken CNTVOFF_EL2.
 	 */
-	if (has_broken_cntvoff() && timer_get_offset(map->direct_vtimer))
-		tvt = tvc = true;
+	voff = timer_get_offset(map->direct_vtimer);
+	if (vtimer_cval_translated(voff))
+		tvt = true;
+	if (has_broken_cntvoff() && voff)
+		tvc = true;
 
 	/*
 	 * Apply the enable bits that the guest hypervisor has requested for
@@ -1452,6 +1463,19 @@ static void kvm_timer_handle_errata(void)
 		static_branch_enable(&broken_cntvoff_key);
 		kvm_info("Broken CNTVOFF_EL2, trapping virtual timer\n");
 	}
+
+	/*
+	 * AC04_CPU_14 is mitigated with the same emulation, even though
+	 * CNTVOFF_EL2 works on these CPUs. The capability only matches where L0
+	 * has to mitigate it, so there is nothing else to check here.
+	 */
+	if (has_broken_timer_cval()) {
+		static_branch_enable(&broken_cntvoff_key);
+		kvm_info("AmpereOne AC04_CPU_14, trapping the timers\n");
+	} else if (IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
+		   cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
+		kvm_err("AmpereOne AC04_CPU_14: workaround not available in protected mode\n");
+	}
 }
 
 int __init kvm_timer_hyp_init(bool has_gic)
@@ -1654,7 +1678,7 @@ no_vgic:
 /* If we have CNTPOFF, permanently set ECV to enable it */
 void kvm_timer_init_vhe(void)
 {
-	if (cpus_have_final_cap(ARM64_HAS_ECV_CNTPOFF))
+	if (has_cntpoff())
 		sysreg_clear_set(cnthctl_el2, 0, CNTHCTL_ECV);
 }
 
diff --git a/arch/arm64/kvm/hyp/nvhe/timer-sr.c b/arch/arm64/kvm/hyp/nvhe/timer-sr.c
index 9930657..ef46b05 100644
--- a/arch/arm64/kvm/hyp/nvhe/timer-sr.c
+++ b/arch/arm64/kvm/hyp/nvhe/timer-sr.c
@@ -41,6 +41,7 @@ void __timer_disable_traps(struct kvm_vcpu *vcpu)
 void __timer_enable_traps(struct kvm_vcpu *vcpu)
 {
 	u64 clr = 0, set = 0;
+	u64 voff;
 
 	/*
 	 * Disallow physical timer access for the guest
@@ -61,10 +62,15 @@ void __timer_enable_traps(struct kvm_vcpu *vcpu)
 
 	/*
 	 * Trap the virtual counter/timer if we have a broken cntvoff
-	 * implementation and non zero offset as in timer_set_traps()
+	 * implementation and non zero offset as in timer_set_traps().
+	 * AC04_CPU_14 traps the timer registers with any offset, and the
+	 * counter with a non-zero one, as for a broken CNTVOFF_EL2.
 	 */
-	if (has_broken_cntvoff() && timer_get_offset(vcpu_vtimer(vcpu)))
-		set |= CNTHCTL_EL1TVT | CNTHCTL_EL1TVCT;
+	voff = timer_get_offset(vcpu_vtimer(vcpu));
+	if (vtimer_cval_translated(voff))
+		set |= CNTHCTL_EL1TVT;
+	if (has_broken_cntvoff() && voff)
+		set |= CNTHCTL_EL1TVCT;
 
 	sysreg_clear_set(cnthctl_el2, clr, set);
 }
diff --git a/arch/arm64/kvm/hyp/vhe/switch.c b/arch/arm64/kvm/hyp/vhe/switch.c
index 5f7a46c..717d3b4 100644
--- a/arch/arm64/kvm/hyp/vhe/switch.c
+++ b/arch/arm64/kvm/hyp/vhe/switch.c
@@ -304,7 +304,9 @@ static bool kvm_hyp_handle_timer(struct kvm_vcpu *vcpu, u64 *exit_code)
 		break;
 	case SYS_CNTP_CVAL_EL0:
 		if (vcpu_el2_e2h_is_set(vcpu)) {
-			if (!has_cntpoff() && timer_get_offset(vcpu_hptimer(vcpu)))
+			u64 offset = timer_get_offset(vcpu_hptimer(vcpu));
+
+			if (ptimer_cval_translated(offset))
 				val = __vcpu_sys_reg(vcpu, CNTHP_CVAL_EL2);
 			else
 				val = read_sysreg_el0(SYS_CNTP_CVAL);
@@ -330,7 +332,9 @@ static bool kvm_hyp_handle_timer(struct kvm_vcpu *vcpu, u64 *exit_code)
 		break;
 	case SYS_CNTV_CVAL_EL0:
 		if (vcpu_el2_e2h_is_set(vcpu)) {
-			if (has_broken_cntvoff() && timer_get_offset(vcpu_hvtimer(vcpu)))
+			u64 offset = timer_get_offset(vcpu_hvtimer(vcpu));
+
+			if (vtimer_cval_translated(offset))
 				val = __vcpu_sys_reg(vcpu, CNTHV_CVAL_EL2);
 			else
 				val = read_sysreg_el0(SYS_CNTV_CVAL);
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
index 80f96ea..891ff45 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -157,9 +157,40 @@ static inline bool has_broken_cntvoff(void)
 	return static_branch_unlikely(&broken_cntvoff_key);
 }
 
+/*
+ * AmpereOne AC04_CPU_14: the HW inverts the timer condition when CVAL is 2^63
+ * or more counts away from the counter. It is mitigated like a broken
+ * CNTVOFF_EL2 and a missing CNTPOFF_EL2, even with a zero offset: the timer
+ * registers trap, the vcpu holds the guest's CVAL, and the HW gets a value
+ * derived from it by timer_apply_offset().
+ */
+static inline bool has_broken_timer_cval(void)
+{
+	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
+	       !is_protected_kvm_enabled() &&
+	       cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14);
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
+ * Whether KVM applies the offset to the CVAL of a timer itself, and so holds
+ * the guest's CVAL: a broken CNTVOFF_EL2 or a missing CNTPOFF_EL2 with an
+ * offset, and AC04_CPU_14 with any offset. 'offset' is the offset of the
+ * timer, see timer_get_offset().
+ */
+static inline bool vtimer_cval_translated(u64 offset)
+{
+	return has_broken_timer_cval() || (has_broken_cntvoff() && offset);
+}
+
+static inline bool ptimer_cval_translated(u64 offset)
+{
+	return has_broken_timer_cval() || (!has_cntpoff() && offset);
 }
 
 #ifdef __KVM_NVHE_HYPERVISOR__
@@ -199,13 +230,37 @@ static inline void timer_set_offset(struct arch_timer_context *ctxt, u64 offset)
  * CVAL to program when the hardware won't apply the timer's offset, so that
  * its compare against the raw counter matches the guest's at 'now'. An
  * expired timer stays expired; one past the wrap never fires.
+ *
+ * AC04_CPU_14: the HW only compares CVAL with the counter correctly when
+ * they are less than 2^63 counts apart. So limit the distance:
+ *
+ * - expired: the current counter, which is met at once and stays met for
+ *   2^63 counts;
+ * - less than 2^63 counts ahead: the deadline itself;
+ * - further: the counter + 2^63 - 1, which is not met in the meantime. The
+ *   value is derived again on each load and trapped access, so it never gets
+ *   close to being reached.
+ *
+ * If the result would wrap, use all ones, as without the erratum.
+ *
+ * Counter wrap is not covered.
  */
 static inline u64 timer_apply_offset(u64 cval, u64 offset, u64 now)
 {
-	u64 hw = cval + offset;
+	bool expired = now - offset >= cval;
+	u64 hw;
+
+	if (has_broken_timer_cval()) {
+		if (expired)
+			return now;
 
-	if (now - offset >= cval)
-		return 0;
+		hw = now + min_t(u64, cval - (now - offset), S64_MAX);
+	} else {
+		if (expired)
+			return 0;
+
+		hw = cval + offset;
+	}
 
 	return hw > now ? hw : U64_MAX;
 }
-- 
2.43.0


