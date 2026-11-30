Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0832F606A698
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VvyEhJfg;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=LVkW0xxK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6uTSobnL4k4ybO4ZXY4EpWCjeat9pQnMAIUKoVaT0bk=; b=VvyEhJfgYEdKwB
	DWQLN2CipTmtpFz/5GNZr+XWWE5+yKp3vZI9ZojLk5dWSqYozKTR/KOzOMSp9hfivhCltD5Cykohi
	I6EnmjGUBy9QRfvePh8S6p8CWggkQZxYtq35LUflLZEU4Nbl2/xNw+AIM9REaiy24A1vvcNsvHyDf
	eb4GQ6h9NwA75qwLSUPMVJCurDFGEyyHb9Xw7+tpL8/f6Oh/GSzCcbqsWPpk0CCdeZV3hJhD9W7oL
	EgeWWFcli/UKYGn4HhQ2TnoMfaARNnHGQv0cj+J88hLdcJhHlRqm1dbZCuC+ZE56gzvenuCeudU5g
	A/9v804CyAip5l/AWOqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx3v-00000003orN-1w6K;
	Mon, 30 Nov 2026 08:48:39 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx3q-00000003opK-1KLV
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:48:35 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-49412eb1474so6753215f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028512; x=1796633312; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6uTSobnL4k4ybO4ZXY4EpWCjeat9pQnMAIUKoVaT0bk=;
        b=LVkW0xxKeiwu/JFRWoJiHh37zNQK1Gx59b6mzms3k8GxrjE0kUR0fN6xcbGX/oMPWn
         Y2Iy1Pq77JnSo4nG4T913c4/WrLTwrWsju7ikeeilQREmJ8QxyfXyQAkiFt+87RaTw0z
         cP196OphFXar5hlyhYG/jt9czDc/vl7e3xZsQdon1wg2++ReVB7rRYO32/vCA07JgMii
         Ow7mVBxcRp3in52JhF3XOOsu8zvGd5g+oolAfwy5JWmzVlKWQuxWfYCnBOVlfH6QUDf0
         7gJQFsBW4fokDu+7E3FmT3uzIBk8SfmLOpnBOZEVne/T1g9YBD6Zzh3UWf0h3qQlQZra
         RxsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028512; x=1796633312;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uTSobnL4k4ybO4ZXY4EpWCjeat9pQnMAIUKoVaT0bk=;
        b=oAaj77H+9TXyuEu/Psar2TNcRJMQp67FCOpLpv1UMFt+sEhcB2u87Gm4TxdihHRLET
         fi1gBSbz8lEzeRARPMmOwGUu6Z9um6PYuPu27FXtyFzoeiXtWkxxwME8Qe/LmgsZ6SWI
         95zNSWpL4Z76CL+obEiHXbVJnE6neo11p8YdULjtzEBphFmAgnlAHfasKLeZlFY4cyMG
         u4pqlB6NHmWOSL29tAshho/1LUP0Hk4N+ViP1gSM401upKloxRpIHpYAtprvuAj4u3kB
         se+RRd1MXrPQtv4Ho/xVSLC0ZuOBluz9Nobsl6QEfviCgqR50LC6u6ENim22n3x7ocRG
         5MPw==
X-Forwarded-Encrypted: i=1; AL+hErG0aT9D4El9eX4Y07Zf38E0Yq9eL8bcypYsar5enIOy1qMTFS/9jw9inMDeSvr6kMGbZNyw5wUtB6nODwrgrZ6/@lists.infradead.org
X-Gm-Message-State: APuU4Z9gOoTu55KZcRiMBHgucWPv2h8NAgIF91Fdw+W8psDfMEIS8BVS
	uP+f292cYYefBrcuZEhzRgLk2gZ5WXVKVl1GwneHzQ/DfOxCJIc8atgjO/Er9xRdci8=
X-Gm-Gg: AZFdTZcgWzL5sCqV4BJQ6IGedXHkJELvQemWiJG24cx27md9PyYvmytPeQtw1PdAJvA
	vDJUAD4yS89dCRDi6L8eUy+i//bYWEfko3I1DVbotYapHWw9QUC5lY/F3ETq/twNL4aLsJHg00k
	6TytFlfVvAMILbiH5dYRMz1kKGgVFm+v1GZr6EPa+m8FM78mVEaZUgD3OLt1NO3jSLAOmwC8No7
	p4MQOGRD8t+4zYrvKl3YcfprLL+WzQSjXwYUpdjOAFnrTT0+DeX8cCh0D8fpehb0X/36W5F3MTf
	lHz61QzZaK7r4ryoNa7IDXep1eWJ+u0IYQW8tBm0TGsxoScZ86YBpYwfbvvI2eTyLjdM0rWb9le
	l91zicEmaIiYu3+JNmbQwhVW4NnZNYfXQMiJN2x6fh62hooGhMQZK6zaYW8H/GoxlSn23wSsgdY
	LpXQV+Uf08S4x5fHylxmVCGIhScVEnVN/T6iDHkw7eLI71qrkvfuszTWkKpK8o/adX7wl/uiN57
	HnZ92AOPjhHlkbd9Mze3e+TT8uiS2YPsLsO3q2HOOn1BH8MX5U6YTWX18ZXvRRv99XhQiHIkM0F
	TlAH9FXxRcDSY9z0ijY=
X-Received: by 2002:a05:6000:2f87:b0:4a6:bc53:246b with SMTP id ffacd0b85a97d-4abb5144ebdmr62647432f8f.30.1796028512349;
        Mon, 30 Nov 2026 00:48:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad6403fdbbsm52857691f8f.15.2026.11.30.00.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:31 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:15 +0300
Subject: [PATCH v3 3/9] KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when
 resetting a vcpu
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-double_exception_v3-v3-3-864856664b26@pereq.eu>
References: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
In-Reply-To: <20261130-double_exception_v3-v3-0-864856664b26@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Rusty Russell <rusty@rustcorp.com.au>, 
 Marcelo Tosatti <mtosatti@redhat.com>, James Morse <james.morse@arm.com>, 
 Sebastian Ott <sebott@redhat.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_004834_383235_E691F592 
X-CRM114-Status: GOOD (  14.74  )
X-Spam-Score: -1.8 (-)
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
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: Suzuki K Poulose pointed out this should be done in
    kvm_reset_vcpu_core() instead of kvm_reset_vcpu().
v2: new patch
---
 arch/arm64/include/asm/kvm_emulate.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_emulate.h b/arch/arm64/include/asm/kvm_emulate.h
index 2d7c82cfb8a4..a40f434b64f0 100644
--- a/arch/arm64/include/asm/kvm_emulate.h
+++ b/arch/arm64/include/asm/kvm_emulate.h
@@ -777,6 +777,9 @@ static inline void kvm_reset_fpsimd(struct kvm_vcpu *vcpu)
 /* Reset a vcpu's core registers. */
 static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
 {
+	/* NULL on s390 */
+	u64 *elr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, ELR_EL1);
+	u64 *spsr_el1 = __ctxt_sys_reg(&vcpu->arch.ctxt, SPSR_EL1);
 	u32 pstate;
 
 	if (vcpu_el1_is_32bit(vcpu))
@@ -790,6 +793,11 @@ static inline void kvm_reset_vcpu_core(struct kvm_vcpu *vcpu)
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


