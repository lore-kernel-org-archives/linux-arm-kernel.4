Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DB4606A69C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E4JUB7BE;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=XDEP/e+v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NM03CoAmd2dQWjQu6VHT/nNl5Qn/P3/wF6ymXHA0faA=; b=E4JUB7BEeHZxoQ
	UEtQlLQFawVhVYJxISoO/vyA+qxt4Bg0/cjUrjE5Vjg75ejWivwStTN+Sc4IIwAmoqNK20UdYPCcy
	18FbiYAf7XYMoVi9+bDK36eoi379x69km8BkeVgWbM6BkwGhX3cnoiLHRlVUUqGQuWfp4wT2+fWRy
	MQpYqXvDOQlUcRVyKY4wkyxaSqEPud1nf3HKfAFaDEsgVOtZBKywYeKT7JD0UV7JjhjIsSEU+RmT3
	U2wAJQXZ5LJjRZaY0No6azzEXCTdfVcHP4PxfQK0mThmz+tTBpg3Z7UEPR3Rqe28e9W0FrVZxB6TC
	uzoABMi/hTAvDMaA3xsw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOxv-0000000HD95-3DOP;
	Fri, 04 Dec 2026 08:48:27 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOxt-0000000HD6j-38Vo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:48:26 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so5956155e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374104; x=1796978904; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NM03CoAmd2dQWjQu6VHT/nNl5Qn/P3/wF6ymXHA0faA=;
        b=XDEP/e+vFq/NeWXRK8RfTXaTPUTJ0aO4Gf5VpZnoCEFCE5/Rdc2U/fSk28LxMKQUnL
         zkwHQbxjjByZVa+in3NyjGhPRbkOiJ9P94kQhWN8TRu18g3ikroaZoA6T1ypFUKO4d/f
         6ExvRWfnCB5iLTJw/knODO2ZCyLj6r/9BEMEXgPl/uUJCokSP8U7v7bPO5mp2X2nw25J
         nRshCfwW4fwtUiX9NL7HOo75euCFvrnbzHjqeul8+6pRmGmHMPnUtnHvbhw0rvUOTmBJ
         RmzhfQqlnD3CvPMOtfXNQp7M/iQ0nphA3OvOHITrZEQiPXHnJ2FauwDCA0/JQcJVw3Yz
         TAOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374104; x=1796978904;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NM03CoAmd2dQWjQu6VHT/nNl5Qn/P3/wF6ymXHA0faA=;
        b=Z3eJ6n7f0Yrq9558YfCPddGo08oFeNMfuhdi7tbOsPkSy9kvkATZJlEhw51klVzuct
         caxGhqavX09S3uk11yGtf42fmwseI5jx+Pmo6kWdP15X0IBoiy/hCyjbWKumdzi2c0Km
         u9zd5LgAJsMf3s+C7NyxbVYkPQCPUDgaN1zuC2UN+EvV1wJF93wINZyNQWykDAVfW230
         5h5kLGc2OQu4JWimLmKScq8PHyBf6COsNDacUuHQ1aNr29z1TIALPPcibVkM14SJw0fq
         hSibcY0nqGD34yvjJhrd84GNGCE/lBmNR4GrtHDVL+VFFRFs+0GUl2SFTc2CgRxcxi19
         n1dQ==
X-Forwarded-Encrypted: i=1; AL+hErFbxUHQfY6OvRRcfLEUxzU/oveKV30vCDpxVw8EJ6TIiL89mLcnefZvX4obFlzLK0C9xb5BqgIeJej/qUQzjngw@lists.infradead.org
X-Gm-Message-State: APuU4Z/UbOIAFSKTOJWuNzmTXEm3yYKaplPd9VpXH4DJCaa1Wjg0HrC1
	tD+zoacuWjLNxitB5npF6Hrk42edHVmctkFD232EF1gVqg1QyHNlV6H24hP2mvUrNn8=
X-Gm-Gg: AZFdTZdH+C1iuN+LnfAPdSHox3Az18k2EoDp2O3RnLgdCr5upbY6Dv6Z9VNfHXf7N6d
	o3gTo/TPAW3cuYKEvhcRHla4zx6tReNybECcKyNuV7WnyM5vXuQFrCJ58rT94JdtfwU5YKLyakd
	3eyk2Fqod6hKM8M6ItDqlUhwYKat7SobXjA4P0QOsDqTuZ1EOs09FmNKZjUODVgACOXesuqVKt0
	uuu6tH306Vmhj54SZzSgHtq+ye+NIZKSpThLR/zaT52u1rnYAf2fr3dPZaVTcbN/qwlwsysLCJK
	v08y7f+1A3IuYMaTe4D7DgBqT7o1vlShFWuJ8tkh0h78Z7NVNl9/hrptRvAacclxfr4xmgncIgB
	BIhBr5jlptR/CX3NAQfVaNZ0dkR33hfQVseS4bDkLU9GsGTlrxGd/8fWozy4RfvLWzoZc76WC+o
	eM8MK4R7abn6vyr7ozhHPt9MuLYks2/RZFhHlGfuCa9LhQInKTRIy8pGqJOzml8Y49nqHWKLyjI
	y6qVz7QsEenAV57KaWGBInTvKw5qUbbaUnLkY9DGmseBVUWGb6iDQFFqvGTM+I2LvzfHcQ9svRh
	0yc/2yRMEAB4UIL47mY=
X-Received: by 2002:a05:600c:a4b:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bbeb8d0de5mr20720805e9.28.1796374103631;
        Fri, 04 Dec 2026 00:48:23 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm34676285e9.13.2026.12.04.00.48.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:23 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:07 +0300
Subject: [PATCH v4 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when
 resetting a vcpu
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-double_exception_v4-v4-3-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_004825_818759_4E73F889 
X-CRM114-Status: GOOD (  13.08  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Resetting a vcpu keeps the old values of SP_EL1, ELR_EL1 and SPSR_EL1.
Commit e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
changed the reset to only clear the general purpose registers, SP, PC
and PSTATE, and later commits moved these three registers to the system
register array without a reset value.  Commit 85d703746154 ("KVM: arm64:
Fully zero the vcpu state on reset") fixed the FP registers and the
32-bit SPSRs the same commit missed, but not these three.

The impact is that the guest that boots next can read the previous
kernel's stack pointer and exception return address.  KVM_GET_ONE_REG
also returns the old values to userspace, and a rebooted VM doesn't
start in the same state as a new one.

Zero them in kvm_reset_vcpu_core(), which pkvm_reset_vcpu() also uses
when a protected vcpu is turned on with PSCI CPU_ON.

Fixes: e47c2055c68e ("KVM: arm64: Make struct kvm_regs userspace-only")
Fixes: 9d4ec80be2eb ("KVM: arm64: Handle PSCI calls for protected VMs at EL2")
Cc: stable@vger.kernel.org
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: Drop the "NULL on s390" comment (Steffen Eiden)
v3: Suzuki K Poulose pointed out this should be done in
    kvm_reset_vcpu_core() instead of kvm_reset_vcpu().
v2: new patch
---
 arch/arm64/include/asm/kvm_emulate.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 2d7c82cfb8a4..b66689818515 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -777,6 +777,8 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
 /* Reset a vcpu's core registers. */
 static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 {
+	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
+	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
 	u32 pstate;
 
 	if (vcpu_el1_is_32bit(vcpu))
@@ -790,6 +792,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 	memset(vcpu_gp_regs(vcpu), 0, sizeof(vcpu_gp_regs(vcpu)));
 	*vcpu_pc(vcpu) = 0;
 	*vcpu_sp_el0(vcpu) = 0;
+	*vcpu_sp_el1(vcpu) = 0;
+	if (elr_el1)
+		*elr_el1 = 0;
+	if (spsr_el1)
+		*spsr_el1 = 0;
 	kvm_reset_fpsimd(vcpu);
 	vcpu->arch.ctxt.spsr_abt = 0;
 	vcpu->arch.ctxt.spsr_und = 0;

-- 
2.53.0


