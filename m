Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92826606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sJQGpF/H;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LN4xB3ug
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hfZknyn4UM65tZMo8xyDKWpP9juAxMjn8e1KW63NGpE=; b=sJQGpF/Hfw7CjK
	bPckmibLxUoTKC8ORNQkiIgvEVkeh+ckWcPAj9JEjgg+hiP7+K2mHif0YMUpDkRcNO6U1NwT7HQAE
	uXEgBOnGvjIiqi2NuLJogFyZaamwURDTLAWbA4Pdb1ycnhPNxCTrQaRJ05H5gXW/5xm+2Ywtvkw9i
	zYlYawYlE5/tN7Xz0gljt9P+cLOw/mhdhMLIYe5A8EIUJDVX+9n1BLVg3RE1fxEAhauSBpeociGR2
	Laemb0G+ohOYF8jMc0152UXfA/3FnsDIZsZVh+kEdIzLNsjVXlYS3u6icWdJTFF3jGY4T/Xr+Ma7o
	Rn9R21EkNUGq30s54Xxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiplL-00000005K7P-28uc;
	Wed, 30 Dec 2026 09:14:27 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiplC-00000005K2z-3zgV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:14:20 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so48400365e9.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 01:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622057; x=1799226857; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hfZknyn4UM65tZMo8xyDKWpP9juAxMjn8e1KW63NGpE=;
        b=LN4xB3ugmdKbZ+R5o5xMxjcZ1PMf7zBtRyXKviqeg0ohkVvoZPy+MA/21Di1Y8SqYA
         rN/Ndv8iqN3WxJrGpl/XwZDoob9Vv7GrdkpkciBgoDQOldNyAlPHtV9A1x/RQgQ9lq1x
         VuahEX+V836XvYGBmDbb1+6Zefoj6LoJHp/DzVb6PSw+LGaWY1zxTQTlxxOBaktlBq/b
         anOq75Lm0XNiU+tOszd5JjSQWkXvUOrArAhqbxufMI54MVsCGR4rSyM+Fumy0Ntg8MyZ
         5lloo4rxXn52Dxh1WrAdAG3AldZyfI0n93UKWLDHUr6a5Vr31l0maQktSKwwBK93KV8B
         6pQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622057; x=1799226857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hfZknyn4UM65tZMo8xyDKWpP9juAxMjn8e1KW63NGpE=;
        b=oUbWkcvllqnLYXKuu+5NU3I6njkeepfl5IQm2fd9jVHmxtITPjeUCX9U9dZdTogjju
         l9r9Gt1edB837KoihOeXLyElMYhZbNxxC59U/19MATx57JDl5uNyYcA9Oif48SDDPTFN
         7sqTD8SZDY2s3LVmr7EemA0LHYDmnbU2RKKM28cPKKY9iaiQgw5CFQA3tbsgGtovCJyZ
         dwftwQLdtlKH5BEnmQ1uy/+iG2CbUZOFDOE4k41crGXuTLM0E8tosIkGZfEbiTXXm3wL
         Td+OF1hbOontd2eaDW7aI5O66UliBeimSzOeOfE91EkVYyd5uLe8Mj0VlI1h1RODg/qp
         2yxw==
X-Gm-Message-State: AB4q+uE2bHuholtwmJQg/cnIZtc0if4EqFpe828RlQTKS3EioDn/oWUl
	xgMtVDoG82edEV5w3gmtPeyj4kzCEd8Ixxaw7hOxi7RDFe+K2sfjEZIotNgEJgb9refeig==
X-Gm-Gg: AZFdTZe0qqEvqBEiKOnfHl2hUr7gEhNEaSld1OmndeGXBxvgjaZYzfKEqoAPeiy/0W7
	xi4D4rCXTscVDiXI6b00rhh7/mqUgXHv7rTg6jUsdTr2Yg7S/pAIbugGTE1e76JEwu2BMePJmpP
	miJFoNC+xDrus6zLVTEgfves4l57lCXECgw/mW4KP50QnltQLxxx8ef5tqU1bTN+5gvHKX6Dm+t
	NGwJpFoI2TPhTLy5u/rUv4BFUJ96Fz4HMcf5fNiUbY00i2mh86pruV/JoyBgfeZMb3uY+v0cS27
	HrIDoDhcwitR6U8ZUndQ3KHdQN0G6nT6LUw2jwwEUhhYbmqs7H5T8bpxBNiYDvEL5wRug0JVgSM
	i/TRHiPLiBHBCHKCHnJR19Dag9Q2TtHXv269E0feNWhmrI4piABCHYzCOGq97nFAmHCyIpncSwR
	tErvMbQnpMrG3zNsWfIg/fU0pohcDzXExYGLZCVYSdA0K9PX0khPvxdSxQUL1OP/oRYDMlnQ18b
	OBeRDRFdAmU6iXwje0LrJ82zOkk2YtWJBhc415IDm4uw+PIhStpaxTJ64qzStlIQuAjl/6Ex0g4
	IYvTx/6TllXoFmlB5pkFAiF6DNGmAthMWWUMuYkJO8RN3yI38Wln7HlqOFOt3lQd+Xa+jl8ciYb
	AV4+S2wMGbNa5Yw==
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr417535695e9.34.1798622056909;
        Wed, 30 Dec 2026 01:14:16 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.39.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm346351305e9.0.2026.12.30.01.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:15 -0800 (PST)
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
Subject: [PATCH v3 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Wed, 30 Dec 2026 14:13:46 +0500
Message-ID: <20261230091347.346701-4-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091347.346701-1-haseebashraf091@gmail.com>
References: <20261230091347.346701-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_011419_021960_CE0D99A2 
X-CRM114-Status: GOOD (  17.73  )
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

The timer registers of a protected guest are not part of the protected
register set: the host already emulates its physical timer, and relies
on the virtual timer to emulate WFI. The AC04_CPU_14 workaround traps
the virtual timer registers, which pKVM turns into an UNDEF as it does
for any register that is not listed.

Hand these traps to the host, as is done for the physical timer, and
allow the workaround in protected mode. EL2 must then stop writing its
own copy of CVAL and CTL back to the hardware on each entry, which
would undo the emulation. Nothing changes without the erratum, as the
registers are not trapped.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
 arch/arm64/kvm/arch_timer.c        | 3 ---
 arch/arm64/kvm/hyp/nvhe/hyp-main.c | 9 +++++++++
 arch/arm64/kvm/hyp/nvhe/sys_regs.c | 3 +++
 include/kvm/arm_arch_timer.h       | 1 -
 4 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index 67afbcc..c5a51f4 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -1471,9 +1471,6 @@ static void kvm_timer_handle_errata(void)
 	if (has_broken_timer_cval()) {
 		static_branch_enable(&broken_cntvoff_key);
 		kvm_info("AmpereOne AC04_CPU_14, trapping the timers\n");
-	} else if (IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-		   cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14)) {
-		kvm_err("AmpereOne AC04_CPU_14: workaround not available in protected mode\n");
 	}
 }
 
diff --git a/arch/arm64/kvm/hyp/nvhe/hyp-main.c b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
index 0c023ee..9f24916 100644
--- a/arch/arm64/kvm/hyp/nvhe/hyp-main.c
+++ b/arch/arm64/kvm/hyp/nvhe/hyp-main.c
@@ -594,6 +594,11 @@ static void flush_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 
 	/* A hyp vcpu has no offset, and sees vtime == ptime. */
 	write_sysreg(0, cntvoff_el2);
+
+	/* AC04_CPU_14: the host emulates the vtimer and owns its HW state */
+	if (has_broken_timer_cval())
+		return;
+
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CVAL_EL0), SYS_CNTV_CVAL);
 	isb();
 	write_sysreg_el0(__vcpu_sys_reg(vcpu, CNTV_CTL_EL0), SYS_CNTV_CTL);
@@ -606,6 +611,10 @@ static void sync_hyp_timer_state(struct pkvm_hyp_vcpu *hyp_vcpu)
 	if (!pkvm_hyp_vcpu_is_protected(hyp_vcpu))
 		return;
 
+	/* AC04_CPU_14: the host emulates the vtimer and owns its HW state */
+	if (has_broken_timer_cval())
+		return;
+
 	/*
 	 * Preserve the vtimer state so that it is always correct,
 	 * even if the host tries to make a mess.
diff --git a/arch/arm64/kvm/hyp/nvhe/sys_regs.c b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
index e5502d5..40fbb51 100644
--- a/arch/arm64/kvm/hyp/nvhe/sys_regs.c
+++ b/arch/arm64/kvm/hyp/nvhe/sys_regs.c
@@ -524,6 +524,9 @@ static const struct sys_reg_desc pvm_sys_reg_descs[] = {
 	HOST_HANDLED(SYS_CNTP_TVAL_EL0),
 	HOST_HANDLED(SYS_CNTP_CTL_EL0),
 	HOST_HANDLED(SYS_CNTP_CVAL_EL0),
+	HOST_HANDLED(SYS_CNTV_TVAL_EL0),
+	HOST_HANDLED(SYS_CNTV_CTL_EL0),
+	HOST_HANDLED(SYS_CNTV_CVAL_EL0),
 
 	/* Performance Monitoring Registers are restricted. */
 };
diff --git a/include/kvm/arm_arch_timer.h b/include/kvm/arm_arch_timer.h
index 97f7768..8a1bf35 100644
--- a/include/kvm/arm_arch_timer.h
+++ b/include/kvm/arm_arch_timer.h
@@ -167,7 +167,6 @@ static inline bool has_broken_cntvoff(void)
 static inline bool has_broken_timer_cval(void)
 {
 	return IS_ENABLED(CONFIG_AMPERE_ERRATUM_AC04_CPU_14) &&
-	       !is_protected_kvm_enabled() &&
 	       cpus_have_final_cap(ARM64_WORKAROUND_AMPERE_AC04_CPU_14);
 }
 
-- 
2.43.0


