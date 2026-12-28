Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07DBB606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 07:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WFNFhxEh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FnA7XAZG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YQxbe8upDD/kf5Ub+o8QTr7/QvjKEVLv0iPODc4as6s=; b=WFNFhxEhNw++n9
	13GP3jril5VQLRFu0SmRwbELUJ8lYz51fTwHD7cuHzxM5cVACzDswzFfeJAgZdxrvS+mtpjeh/AA4
	i8Zn2RtJoorkh7mtYMwm7NMnR3bGceADFm4ezkzTZJTYYXvxwUgEzDwBI7Ev8TI3uDFNVGcsoEvLr
	3IdIKvNcSCdUZplg91d2+syKJKgvuvtTWtuo+eAyzWAIvj5dB/x45SDYETz87ssBJTlrAjlQh8zpv
	WgSUbYGbuYk29weHGgGzE8Z2/8WyTWHRuJxEobFQjZdwqTVUmZIgoo8whHuBImxGiXeVA1Uc93Y2n
	WPub4JZIZEhR7GB9hrpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4n6-00000001jjY-28YJ;
	Mon, 28 Dec 2026 07:05:08 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4mu-00000001jZN-2cGn
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 07:05:03 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so45433075e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 23:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441495; x=1799046295; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQxbe8upDD/kf5Ub+o8QTr7/QvjKEVLv0iPODc4as6s=;
        b=FnA7XAZGf6EqHCCPFjnFxpZ2vOhP/8ugwDkO8gzHaUUk8y3PgoQYTmzd0VQT0dr18h
         B1l7qZHqnUcLoBUKYEdtYnwQDQaqx2LiuSsndpHf6WklZfM1B31e3lisD6YQH3avk7Q0
         VFybusmvtRWeZlmKUxBDdi9yBXds4YwB5a1vcJbQUiXho4IIg64nYz5dcL1PssLiUwcl
         GOamijODuGua9cRcrkSS02Jh6oqjJTvJhwxx+2CisvE+l1TA5rePY0sFuxIF6I/0OPCJ
         v1NbPeaEVBORi/3Nk4jrredKmRT4A6/PjuqqR5r4sdcINcka07refSB1yaVoHhXv1ZFp
         K7CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441495; x=1799046295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQxbe8upDD/kf5Ub+o8QTr7/QvjKEVLv0iPODc4as6s=;
        b=HLW4uz4XvqlLVCeL+CzHQKkm68YnMFwJ3v93ApWROGBvdZzy7jsND+28lE+HPzw+iF
         05M0i0kGsHsMPcMWcC+ePhrg1kCOtwoNmS15jp2Vr+Xkvsgky/D/gma2zQzjSSJ8m8lf
         P3ONV5ycmubTjl3gjAV59VIDfzxueR9xKYsPCQbte5hUlLD3Zx9SXHF6mWO6WmCf6RqY
         RWjm7lZRBVzg+jbV/wDxgh1/YrFVqMigz/VKxemWLTk+dt02FurJ2l68U9BMgirdbs05
         fdfDUGmhm1elbYNz3UarlI+ZMQwyuLIj4HgKLbR4XtRk+KuUajym1ZxrAlyEONG7hO33
         CTRw==
X-Forwarded-Encrypted: i=1; AL+hErFXOhd+C6gCcxfPpUD6YL8+Z1HIOTmymJ/WZJecfN+ypZVeV3rffNnxHZWa/FHIGCa5htM3/4Ffhk885IEwTrHO@lists.infradead.org
X-Gm-Message-State: AB4q+uGO4Nl+AJ7wGz6PvJNpWsdOAABPOte6Kx6aknt8eoE+3P6PJerX
	7KFOCXuDx8TQ3WMjYe8vI1NfqU9m7SGv23U1pV4FSvQct+JwTWQERLpF
X-Gm-Gg: AZFdTZeX8FLmXmYFCxMxlphOcw85Ws0T+fLqzUTDOvtPmce8BPFm2/XRphwZcH+OR6w
	Imp0+Ur4uYuKHR6eNPk1xQJNjFQh2pxvgKEWB4pSNACtrzkGNC3wIXDRkbf+yvicsMxpWvjlRvT
	MxLiciVY5l4qN1SQT05NaysnawQs4t0qnDnv5z4evoAvG5TxJmzlUnhvGcBT/eUGLO844gZH14s
	c8VN/L5cTmoq6KwPaMW65XMBdKfDxf59spzmWT3/x1omThtFa61D/zFGVrC3SBAhXghWUQ7h36w
	F6p0HqUOPyPHGjS2qcgy6b4weZ6DDv3FBtXxHroliGXDPcy6LgfJjB8iUUw4+0/yxcCBECYGzT+
	qTbQKvMije8IZNWzpdPYr5rkK43B85Y16Qjj/FSvm+Ka1EGky+jekzn1fAZfxO+ms6L5u1/8G1V
	8zUYTV/Bv4wkwOu3ZXu2/fpYAFyboJqHUy9ig56xSdQyqsQbj9MnMCRdwh3PjO+jCMeqGjfGWXB
	QKrwPaGGogd1N/IxHMsvauIjVjIFFkkvicZ3qPZ6yky1olH10iCpaA/u9tQFftINM8sd+5u4UaJ
	d4SV8evzhLzhW1mXuV2Paxrexv6TiG0umii5oxDrGhFZYEC06Mo3JVgDJKhEjF/E+DNg2Uf1zDy
	e63q5nepGqkkp+ZUhNbzPx7PDYnppN7Jrsv0=
X-Received: by 2002:a05:600c:a087:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdcf895ad1mr306166535e9.8.1798441494704;
        Sun, 27 Dec 2026 23:04:54 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.54.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm354616215e9.3.2026.12.27.23.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:04:54 -0800 (PST)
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
Subject: [PATCH v2 3/5] KVM: arm64: pkvm: Handle the protected vtimer in EL2
Date: Mon, 28 Dec 2026 12:04:14 +0500
Message-ID: <ae4d37f2a5f479bcb71fd74b45c52216b4ca27d6.1798440271.git.haseeb.ashraf@siemens.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798440271.git.haseeb.ashraf@siemens.com>
References: <cover.1798440271.git.haseeb.ashraf@siemens.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_230456_923000_ADC21B1A 
X-CRM114-Status: GOOD (  24.77  )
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

Protected guests also use the hardware virtual timer. Their CVAL must
be constrained on affected CPUs, but protected timer state belongs to
EL2 and cannot be emulated by forwarding the accesses to the host.

Handle protected CNTV CVAL, TVAL and CTL accesses in EL2. Keep the
guest's CVAL in the protected vCPU, program its translated value on
writes and entry, and do not replace it with hardware CVAL on exit.
Protected vCPUs have no timer offset.

The host learns the virtual timer of a protected vCPU only from the
hardware registers when the vCPU is put, for its background timer and
the timer interrupt level. Keep reading the hardware CVAL there for
protected vCPUs: the translated value expires at the same time as the
guest's.

Use the ordered physical-counter accessor for timer emulation. As in
read_timer_ctl(), report the timer condition in ISTATUS even when
disabled, where its architectural value is UNKNOWN.

When AC04_CPU_14 is absent, the Oryon CNTVOFF workaround may still trap
CNTV accesses. pKVM does not support that path, so inject UNDEF and
preserve the behavior before these descriptors were added.

Enable the common workaround in protected mode now that both the
virtual timer traps and EL2-owned register handling are available.

Cc: Will Deacon <will@kernel.org>
Cc: Quentin Perret <qperret@google.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c        | 11 ++++--
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 10 ++++-
 arch/arm64/kvm/hyp/nvhe/sys_regs.c | 62 ++++++++++++++++++++++++++++++
 include/kvm/arm_arch_timer.h       |  1 -
 4 files changed, 77 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 032b6b3..315d112 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -552,8 +552,13 @@ static void timer_save_state(struct arch_timer_context *ctx)
 	case TIMER_VTIMER:
 	case TIMER_HVTIMER:
 		timer_set_ctl(ctx, read_sysreg_el0(SYS_CNTV_CTL));
-		/* With AC04_CPU_14 the HW CVAL is a translation: keep ours */
-		if (!has_broken_timer_cval() &&
+		/*
+		 * With AC04_CPU_14 the HW CVAL is a translation: keep ours. EL2
+		 * owns the CVAL of a protected vCPU, and the HW value, which
+		 * expires at the same time, is the host's only view of it.
+		 */
+		if ((!has_broken_timer_cval() ||
+		     vcpu_is_protected(timer_context_to_vcpu(ctx))) &&
 		    (!has_broken_cntvoff() || !timer_get_offset(ctx)))
 			timer_set_cval(ctx, read_sysreg_el0(SYS_CNTV_CVAL));
 
@@ -1488,8 +1493,6 @@ static void kvm_timer_handle_errata(void)
 	    cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
 		if (has_broken_timer_cval())
 			kvm_info("AmpereOne AC04_CPU_14, translating the guest timer CVAL\n");
-		else if (cpus_have_final_cap(ARM64_HAS_ECV))
-			kvm_err("AmpereOne AC04_CPU_14: workaround unavailable in this KVM mode\n");
 		else
 			kvm_err("AmpereOne AC04_CPU_14: FEAT_ECV missing, workaround not applied, guest timers remain affected\n");
 	}
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 0c023ee..00e30bd 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -12,6 +12,7 @@
 #include <linux/irqchip/arm-gic-v3.h>
 #include <uapi/linux/psci.h>
 
+#include <asm/arch_timer.h>
 #include <asm/pgtable-types.h>
 #include <asm/kvm_asm.h>
 #include <asm/kvm_emulate.h>
@@ -588,13 +589,17 @@ static void sync_hyp_vgic_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 static void flush_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 {
 	struct kvm_vcpu *vcpu = &hyp_vcpu->vcpu;
+	u64 cval;
 
 	if (!pkvm_hyp_vcpu_is_protected(hyp_vcpu))
 		return;
 
 	/* A hyp vcpu has no offset, and sees vtime == ptime. */
 	write_sysreg(0, cntvoff_el2);
-	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CVAL_EL0), SYS_CNTV_CVAL);
+	cval = __vcpu_sys_reg(vcpu, CNTV_CVAL_EL0);
+	if (has_broken_timer_cval())
+		cval = timer_hw_cval(cval, arch_timer_read_cntpct_el0());
+	write_sysreg_el0(cval, SYS_CNTV_CVAL);
 	isb();
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CTL_EL0), SYS_CNTV_CTL);
 }
@@ -610,7 +615,8 @@ static void sync_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 	 * Preserve the vtimer state so that it is always correct,
 	 * even if the host tries to make a mess.
 	 */
-	__vcpu_assign_sys_reg(vcpu, CNTV_CVAL_EL0, read_sysreg_el0(SYS_CNTV_CVAL));
+	if (!has_broken_timer_cval())
+		__vcpu_assign_sys_reg(vcpu, CNTV_CVAL_EL0, read_sysreg_el0(SYS_CNTV_CVAL));
 	__vcpu_assign_sys_reg(vcpu, CNTV_CTL_EL0, read_sysreg_el0(SYS_CNTV_CTL));
 }
 
diff --git a/arch/arm64/kvm/hyp/nvhe/sys_regs.c b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
index e5502d5..92ea8f7 100644
--- a/arch/arm64/kvm/hyp/nvhe/sys_regs.c
+++ b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
@@ -6,6 +6,8 @@
 
 #include <linux/irqchip/arm-gic-v3.h>
 
+#include <clocksource/arm_arch_timer.h>
+#include <asm/arch_timer.h>
 #include <asm/kvm_asm.h>
 #include <asm/kvm_mmu.h>
 
@@ -372,6 +374,63 @@ static bool pvm_idst_access(struct kvm_vcpu *vcpu,
 	return false;
 }
 
+static bool pvm_access_vtimer(struct kvm_vcpu *vcpu,
+			      struct sys_reg_params *p,
+			      const struct sys_reg_desc *r)
+{
+	u64 now, cval, ctl;
+
+	/*
+	 * Without AC04_CPU_14, the Oryon CNTVOFF workaround may trap these
+	 * accesses. pKVM does not support that path, so preserve the old UNDEF.
+	 */
+	if (!has_broken_timer_cval()) {
+		inject_undef64(vcpu);
+		return false;
+	}
+
+	/* Order the counter sample with respect to the trapped access. */
+	now = arch_timer_read_cntpct_el0();
+	cval = __vcpu_sys_reg(vcpu, CNTV_CVAL_EL0);
+	ctl = __vcpu_sys_reg(vcpu, CNTV_CTL_EL0);
+
+	switch (reg_to_encoding(r)) {
+	case SYS_CNTV_TVAL_EL0:
+		if (p->is_write)
+			cval = now + (s32)p->regval;
+		else
+			p->regval = (u32)(cval - now);
+		break;
+	case SYS_CNTV_CTL_EL0:
+		/* Match read_timer_ctl(): disabled ISTATUS is architecturally UNKNOWN. */
+		if (p->is_write)
+			ctl = p->regval & (ARCH_TIMER_CTRL_ENABLE | ARCH_TIMER_CTRL_IT_MASK);
+		else
+			p->regval = (ctl & ~ARCH_TIMER_CTRL_IT_STAT) |
+				    (cval <= now ? ARCH_TIMER_CTRL_IT_STAT : 0);
+		break;
+	case SYS_CNTV_CVAL_EL0:
+		if (p->is_write)
+			cval = p->regval;
+		else
+			p->regval = cval;
+		break;
+	default:
+		inject_undef64(vcpu);
+		return false;
+	}
+
+	if (p->is_write) {
+		__vcpu_assign_sys_reg(vcpu, CNTV_CVAL_EL0, cval);
+		__vcpu_assign_sys_reg(vcpu, CNTV_CTL_EL0, ctl);
+		write_sysreg_el0(timer_hw_cval(cval, now), SYS_CNTV_CVAL);
+		isb();
+		write_sysreg_el0(ctl, SYS_CNTV_CTL);
+	}
+
+	return true;
+}
+
 /* Mark the specified system register as an AArch32 feature id register. */
 #define AARCH32(REG) { SYS_DESC(REG), .access = pvm_access_id_aarch32 }
 
@@ -524,6 +583,9 @@ static const struct sys_reg_desc pvm_sys_reg_descs[] = {
 	HOST_HANDLED(SYS_CNTP_TVAL_EL0),
 	HOST_HANDLED(SYS_CNTP_CTL_EL0),
 	HOST_HANDLED(SYS_CNTP_CVAL_EL0),
+	{ SYS_DESC(SYS_CNTV_TVAL_EL0), .access = pvm_access_vtimer },
+	{ SYS_DESC(SYS_CNTV_CTL_EL0), .access = pvm_access_vtimer },
+	{ SYS_DESC(SYS_CNTV_CVAL_EL0), .access = pvm_access_vtimer },
 
 	/* Performance Monitoring Registers are restricted. */
 };
diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index da2014f..32a150b 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -166,7 +166,6 @@ static inline bool has_broken_cntvoff(void)
 static inline bool has_broken_timer_cval(void)
 {
 	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-	       !is_protected_kvm_enabled() &&
 	       cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14) &&
 	       cpus_have_final_cap(ARM64_HAS_ECV);
 }
-- 
2.43.0


