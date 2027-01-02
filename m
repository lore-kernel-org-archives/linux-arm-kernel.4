Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B4A606A685
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 07:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wc69ShXR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rJdtsg6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XtxStI+NXlyAxTY0gz/4xdbZ2IMJZyF7ZQlekPxa9Z0=; b=Wc69ShXRWL938Z
	qOqV35cwQtP71kUFN2RYdyJou0OXVvuTm38y8PWKH4FRWsyoW4Ke+LJkuR99Kzvgi9+FDKzk4G10W
	o8ydpyOmHYv0DWfqpAVCco6FI9Risz1lT479I8lVtq7ony0b+QW8/E/qEMQ8bUYlkdRV5sTBumtHx
	E8Owzqu6gErKvRfkFByUfNr940Pt+wqsCGZxZKTeAJYZrWYDoRzFM6LIfcqv/DtVC0mDTdOcDuQBh
	XhG6cSzgcsYK2Js/MJCJiq8O5/uv029mWYVRgARZNGOc5OcSeH28VA1Ft1QQ+N2pyvFbro0VE2ZCl
	K4ZVPiJGNhFddwfdF4bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtHy-00000002ByR-3Syh;
	Sat, 02 Jan 2027 07:12:30 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjtHw-00000002Bwy-37P7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 07:12:29 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso69442545e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 01 Jan 2027 23:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798873947; x=1799478747; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XtxStI+NXlyAxTY0gz/4xdbZ2IMJZyF7ZQlekPxa9Z0=;
        b=0rJdtsg69LJYuAsOrSatZEXq8KKekbtPuuWD4bJyRL74photb0hpGxdZrXJ++ZBdMH
         /l8r/vYet+opS/se2L6+Qi0KZaZ3zDZ9qqQGjXiS5fYPoWqYNIeX9iI8Llj25tSUsWDB
         laXTdBe0nPR5O5GlAWOZyvoRKg5F9DbJUD4VueWiG7xH/PfEbvogUiFmD9UwLqAzJ3ZD
         eCmB72iq0AXHafhNx0hXlvYi0bAFl/028fAAD76Ok9CxBOLgWLDEuzyP8dwFPZ5TESa2
         MJymZ+Mvdz23IAAfiLyOmMlaOE5ctavbvUuO2+F0xnV5QZvP3sCHVhp9XscqxfZxeg3O
         sKjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798873947; x=1799478747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XtxStI+NXlyAxTY0gz/4xdbZ2IMJZyF7ZQlekPxa9Z0=;
        b=UVDNiK8TH0UgFHKHpH9tO+ZrtL0xRy5Bnq6iBqG6740/xcMEpaPnHRgLbEO5ekszhn
         U9y5p+rAvd1YrITkKyTCv1U+xUjwRJpMYIz9s0OZ1yfFUzFaUG6oW+0bye98OKtiGTe3
         PCQ7qJ+QlbSCl8ub4UhOVYlpXwtUA5BE/THyNpgl88G7ZJrbvi+w757G5ubD269v0eJF
         zJFa76BLGuTI+zjuJKwMoY6PgYX/qvPR7sN9QS2P10zUHxRIljQHVjx5paNYQtTKBG31
         8DaXFtY2vFklCxTX3uC53QZNj5PC/eJ1nqaNW4jOka3xXxYTBVIfr//dpBa8v2NNTLzH
         8+qQ==
X-Gm-Message-State: AB4q+uHrSBj+XwUXLn04ieBJKHkgLTv1Xeqw6NgK1w8UKIb9QiloEpjn
	33/CWNqDSXfDPq6DE9hjy5/v8TOdvn+S1vbS9G8E8eXFiZT1cDlK2C3Sxac32p5/eqk=
X-Gm-Gg: AZFdTZd1jgJ1YzleLd5Sfsf6UhSQnfXl6doMslJEojCVDmBDx7bkg7LSZpm+zvoSs0X
	1WzJWfywy5bBiHo74mKps2wGkNfnQL84sRDrEBFK0sfrz0BFjRM2BF2kTuzRIoInJC2w8dXhVzt
	moD/6eu+qF7NHk6bBZjtOaU8hTIRKScbYcEA1Wr7OMqYkn9asY0o1tsTGs6vvCG21oJE/38+OKs
	LpcKl4jUlPQhDtB61AC9SnuP2HyA4hQ93Zh1Jkz/PJkn0vPkm9tmKQTepqRReFltlS0tvcmHj+D
	prjAhzjvd3lM4I6WRQ5wzJr7tsTIFp6ockmSW578Iy/KXxn0E/zV+XJs8BIT2OABWaxdH3pYhLK
	+oItyCZViGss0P97c5gwSeehiYhhDKwrtjaJHGo3BZAy8gCjZrBuCem8j1zc8Hp5INUhZjjhUn1
	NNuOxLkx1WGQ3Du4EP9rToWH6DQEteLy4zUz+DiHYIM2u2Y6anQM1x7EU1m2eKz+wsSIYlzwx7E
	Hgt9dESqA7veyaHYcXPqESCq5NeiI6hOE8oQEKnVMAKLAayuD+qLahRY3iWZM/lSZCRMHwoc9zb
	dPxsXQeYK247SF1P+HixMEFdh05rGcGFwisrgx1cuUIzg1mxZASDbQ70V0XbBIvayuUkZT6v1Ty
	u68oAS3EGcRvDbnNDZdRn0+3qc1kyPwo1J9w=
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id 5b1f17b1804b1-4bdd20f7be9mr485613835e9.3.1798873946946;
        Fri, 01 Jan 2027 23:12:26 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.16.242])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm728456775e9.0.2027.01.01.23.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 23:12:26 -0800 (PST)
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
Subject: [PATCH v4 3/4] KVM: arm64: pkvm: Let the host emulate the vtimer registers
Date: Sat,  2 Jan 2027 12:11:57 +0500
Message-ID: <20270102071158.347246-4-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102071158.347246-1-haseebashraf091@gmail.com>
References: <20270102071158.347246-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_231228_819652_9E254C84 
X-CRM114-Status: GOOD (  18.26  )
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
index cff273f..547f1e6 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -1472,9 +1472,6 @@ static void kvm_timer_handle_errata(void)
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
index 891ff45..640a91c 100644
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


