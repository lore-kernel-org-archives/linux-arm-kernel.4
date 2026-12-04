Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23346606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dH5uwKQS;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=QXo9hr3G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JCY/tV6o05Rb0own2l3tXN5yyU3Djl1jO8hdxhupb6A=; b=dH5uwKQS+ceVED
	oA7pQiszk9W49LjLL5mmqxNB6H84b/u7WYMwteGaD3506c0mGID2frtHx9PhQ+Tq2LI750xoL5ZyZ
	DWumw1bDUmkT55P8IKONs90NNh93cxpsHHRnOveEzcUuGd59Ac6S/A4MRv4EC/+DDx22Y4IWtWiwO
	wWyoFz1T7DS+QAJ25uxEOeKSyDCBrjsn7IxOYiCQU8L5iAd0KYalI4noiBnXty1T5TXnZh1KC8olU
	DmHFYHNlC/1IB72xsfWd9ypuCFZ9z/zu1KWppfSF6Gufb6m7rih5f/o4na1vkrmNue60jzb2otr0w
	AwTiVKOpOcObfiXkR37A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOxq-0000000HD6N-3dRB;
	Fri, 04 Dec 2026 08:48:25 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOxn-0000000HD4u-48Sk
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:48:21 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso429840f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:48:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374098; x=1796978898; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JCY/tV6o05Rb0own2l3tXN5yyU3Djl1jO8hdxhupb6A=;
        b=QXo9hr3G/ng8SVL3zMh6fhFHkVYHh88F4FwVOIe7wL7Fma09uAuidvscXJFdGqMJFC
         mNpvvRmg+WiiNGH1xOVngVn3hAVUF4SSwns67mxCEyJYhBMRZPdWloGJY2mDO6KvNljw
         ZSoBS+LoBAkrmZhAQhfCBu2tKnxzXI9srGd/HTPbbuTjS0PyvKWL/NVpFo1XvVWPM4Ch
         6IHMGAgTzUROI9efULWvRRiXxowP/phSdpoBnglgwg8cApxx0sgob6k9ATv6z6TlMO/4
         sfV2l1V7I1s+Xe98BD3ICT3TVJmCzNH7StfU+JFw4EbCtKlRK5U9dbYue2k28gWSfW20
         8GGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374098; x=1796978898;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JCY/tV6o05Rb0own2l3tXN5yyU3Djl1jO8hdxhupb6A=;
        b=O7e038bZDjndnFU/0ZXgkyahJhuRx3BPeq7/s5Rl8tkG57nQq2hJXdaiNRlFOngBOs
         PeM8JvN1fLx7Tvzn7P+7WK5AdjMJY1BGko2/jXY7UQ1sVx+U8pEQaGKwHQSsJAHv89Fz
         5CpdWrawL4H4bmxZBDz3yO2MRhLyUQ/Hi4h7J+4OA9bT7WygGeOVKLQdQJX7USIRatBs
         QgxieCtLSTFiUY7cx1xAhQ6AJeBrsZry3ylqTBdCi8yRvgAhiKWo6YHWcjkvGeeex7Y4
         2EDJiFPdEP+OYnMz7moWQpd2K39TLjhncuX7iWrgKtGb0V6wudtwun64o2TJd1DdWOHH
         kORw==
X-Forwarded-Encrypted: i=1; AL+hErEQ84dyuwlEpSyA/6bswpuXdR+ovVU87CfmZbQ81GmSoYufXyKg7x0vV1deNivkQ+8Ds0LTiIkKF6dTodhZ33d/@lists.infradead.org
X-Gm-Message-State: APuU4Z+o4uUGQRuu/NU688k2JJegqk0sviWKwMjuyvUK2AL3/RaCAh4P
	Sy+s8E/LBYJ0sefo87tXHsa9Md4xVW13sX4VQQ9OGFNaEDqAM3Zw5g+unEIE4ypLEBk=
X-Gm-Gg: AZFdTZcLkjq+9+MFbBogREuR5vr+N7RZ+TIGcvND4izSDr4lFsZP9timQlQJn5cC2Wa
	IxRLMxXABD3YbilEIMMMgPUWsiYdaxnECKI6QAKg+v/t+b3AcQ+ljzR1iLEoUDMQ3aKa318Pz5W
	2Buel2xXa9/Z75pTrULGLk11M4dNMUHU2B6y9jNLPRr+E7BjByY8SMN0PLDhgMhZOkoqXJPS24P
	pELnn5vaKoXQ+XFRrFdvJvRYf2MGvBPaCHJTqbvViSdJmleuDsPKn+Jq52v6zjIxkRiZxlKlHCD
	H28e6xSGHo1HNIbtwHW9PZTAIDjt9OvnEnad07HDu6yIJTzWewIDQtoTFnrXOC2dL6tGHYzt2YV
	akHksZzFZbdT29F6EClYf/LGNXqLhWI9LWtFvE+FVE8G6XFEj9uZ5yKyv0o3Su9Axpdipdt5FmT
	Xm54UqLIhjRrgZo42Ye3A9kD4uvb5Bk8WfkCTE/pFA9RKxxZxGKhkWwdknSx9PvMkvidELuwpZO
	vZHWgexaW/sakzyirkXX0z+PCWDMZIz6OrQYrLZ7lLw1pCYg0zcPdUMVqtFHD9yjePuy1WVfwXw
	4qvSrbnf8708RaQBCgs=
X-Received: by 2002:a05:6000:98d:b0:4d0:97a8:e1b1 with SMTP id ffacd0b85a97d-4d1eb4f8be2mr1986780f8f.57.1796374097962;
        Fri, 04 Dec 2026 00:48:17 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c8csm3852742f8f.2.2026.12.04.00.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:17 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:05 +0300
Subject: [PATCH v4 1/9] KVM: arm64: nv: Use a vcpu request to reprogram the
 PMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-double_exception_v4-v4-1-523921511673@pereq.eu>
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_004820_078572_A75ECD02 
X-CRM114-Status: GOOD (  15.22  )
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

Sashiko pointed out a sleeping in atomic bug in
kvm_pmu_nested_transition().

BUG: sleeping function called from invalid context at ./include/linux/sched/mm.h:322
 kmem_cache_alloc_node_noprof (mm/slub.c:4679)
 perf_event_alloc (kernel/events/core.c:13522)
 perf_event_create_kernel_counter (kernel/events/core.c:14500 kernel/events/core.c:14477)
 kvm_pmu_create_perf_event (arch/arm64/kvm/pmu-emul.c:743 (discriminator 1))
 kvm_pmu_nested_transition (arch/arm64/kvm/pmu-emul.c:1360)
 kvm_inject_nested (arch/arm64/kvm/emulate-nested.c:2932)
 kvm_inject_nested_serror (arch/arm64/kvm/emulate-nested.c:2984)
 kvm_inject_serror_esr (arch/arm64/kvm/inject_fault.c:365)
 kvm_nested_sync_hwstate (arch/arm64/kvm/nested.c:2245 (discriminator 1))
 kvm_arch_vcpu_ioctl_run (arch/arm64/kvm/arm.c:1560)

The problem is that kvm_arch_vcpu_ioctl_run() calls preempt_disable()
and perf_event_alloc() does a sleeping allocation.  Fix this by moving
the transition into a vCPU request.  It is safe to delay the transition
because the request is still handled before the vcpu runs again.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-232776@kernel.org/
Suggested-by: Oliver Upton <oupton@kernel.org>
Fixes: ae323e035801 ("KVM: arm64: nv: Reprogram PMU events affected by nested transition")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: New patch
---
 arch/arm64/include/asm/kvm_host.h | 1 +
 arch/arm64/kvm/arm.c              | 3 +++
 arch/arm64/kvm/emulate-nested.c   | 4 ++--
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 0614c3b3a40d..6a22156c9107 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -62,6 +62,7 @@
 #define KVM_REQ_MAP_L1_VNCR_EL2		KVM_ARCH_REQ(10)
 #define KVM_REQ_VGIC_PROCESS_UPDATE	KVM_ARCH_REQ(11)
 #define KVM_REQ_RELOAD_GICv5		KVM_ARCH_REQ(12)
+#define KVM_REQ_NESTED_PMU_TRANSITION	KVM_ARCH_REQ(13)
 
 /* Bit indices for kvm_arch::flags */
 enum {
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a148e80d0aef..fe5e4e47b935 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1310,6 +1310,9 @@ static int check_vcpu_requests(struct kvm_vcpu *vcpu)
 			return 0;
 
 		check_nested_vcpu_requests(vcpu);
+
+		if (kvm_check_request(KVM_REQ_NESTED_PMU_TRANSITION, vcpu))
+			kvm_pmu_nested_transition(vcpu);
 	}
 
 	return 1;
diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index 39136a89d74b..ee71dfc4b861 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2837,7 +2837,7 @@ void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 	preempt_enable();
 
 	if (kvm_vcpu_has_pmu(vcpu))
-		kvm_pmu_nested_transition(vcpu);
+		kvm_make_request(KVM_REQ_NESTED_PMU_TRANSITION, vcpu);
 }
 
 static void kvm_inject_el2_exception(struct kvm_vcpu *vcpu, u64 esr_el2,
@@ -2929,7 +2929,7 @@ static int kvm_inject_nested(struct kvm_vcpu *vcpu, u64 esr_el2,
 	preempt_enable();
 
 	if (kvm_vcpu_has_pmu(vcpu))
-		kvm_pmu_nested_transition(vcpu);
+		kvm_make_request(KVM_REQ_NESTED_PMU_TRANSITION, vcpu);
 
 	return 1;
 }

-- 
2.53.0


