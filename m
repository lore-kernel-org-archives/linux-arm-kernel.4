Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F244606A6BF
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O8TToWnY;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BDcgu2dl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1AboCuHyT/HNKRfIVcOuMV94guqhCFUPYw5L0V9TKaE=; b=O8TToWnY4H+4ur
	xhsqSR0ThkBZIgVJOK0U8Nj7LWkDwyxyysmLnxd21cxbkkKqm2Qa9KQBE0JNw3tlFRXompF3XiHd2
	YhfppI8oZtA01IMn+HtFOlfZGqJQhGUAiRROKVRpRin6OVL32kLa7qAYdSTiZ7EsgfaqEpk8BTn+r
	HqOF2l6mfMc4gW0DpZXJvoZlnFLM2Hd96jo5JdaUQSqfnPqPx2KBfFcjJLYeTAD0RtUE/wCCvsNMt
	2ToPHZprpTxm1GTSO/SrnNQRqRMLmCeX42uFFz7K9KRONeHOtAzYO/vGBSd4+ItrZo9tY4RMnAs2B
	AKxuUnGw+KHvvnmz6JQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx3v-00000003or0-1AHT;
	Mon, 30 Nov 2026 08:48:39 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx3k-00000003ona-2q4x
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:48:30 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso96321125e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:48:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028507; x=1796633307; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AboCuHyT/HNKRfIVcOuMV94guqhCFUPYw5L0V9TKaE=;
        b=BDcgu2dluZ2tsV2ZDyRilBQI/dMBSIKqksbwVUBC1i8kTmgO7DYSBSpoLiCbFN4gc5
         MSDL0ocAV4v9KnBiTPSI+sismGGidY3wMZa9kqxAPO7ByszUA27U8xaJEVKG3DieYj3B
         Gm9Kwa3QSK312AAakveLcm+YaIWtIiU0W6fY8rLK7YdbB1SqVXVI4J8JdBjRV10ZGweS
         0oaHslccSuaEBQwIuWOyFpJrHVMcZjsLEHUpspDN6xYKG68VLG3M/iIq7M4JV8KpQEX/
         FPgHC+Dj0/tuRYyI30mO0DmI5T2jEBQxGNSndIWJLESDAuxBJ7DCPsSqm/pTgwUI1QmU
         U4iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028507; x=1796633307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AboCuHyT/HNKRfIVcOuMV94guqhCFUPYw5L0V9TKaE=;
        b=aVFf59/cX+3kf9DKFrh8RkcONltMEtaNNAHMOdE3T4iXWdFr88JLGl/V3DB0QDjn9O
         liQrwsdS+FWZZfsi53lI2V4BsdfGh5denWUiGVHwUiz/iVv0OX+hBVFXaU/DZksMGcFI
         ZJa7JRrS/X+r8Ojuk7lTM+ihGg5fImUjoUwbKsygb/HxUvNhB9xnLejuufRiXU4wgeyU
         uDdivB0kXHm3nopWQCRJlZjmkd86Yswt67+BrcUOR+wpc9VolPxQMPiIF2ddrtPd+Yun
         d1cuhx8RhGsslDF47My/LWyNjxcNZQD0LcIEh5bDFz1HKCgYDzpR3z9U+Rat1tpK1SmQ
         fiVQ==
X-Forwarded-Encrypted: i=1; AL+hErEzrCkokluCaFTU0iUoUgaqZDF1lbE8uPWudT/vsYSWDSZx64MrAEir5h/hzgKdZWEge7A53XdCc0T0rC/YhBEC@lists.infradead.org
X-Gm-Message-State: APuU4Z9WSF90IxkImsQoAbSdxlcpKfwUV0AUMVBNNdzqwUERvRawT8XE
	HHQDMZSOIbzAV398Yk8Uedus4eZ7fv+0xMEp1kPY8LsPrIpjQwYY7fahpUX9lyNw4qA=
X-Gm-Gg: AZFdTZeNspnUTGfMigWrhKWO+MMHJFIVxRc2JbDwTrgPUdHg8CwZN2/0ZCDFlWIf3tr
	wHpmOSkPvMZjfZDMjJlE7MqNVti41NQDxf06N2Vk41Ia8e6yDaiZlg4ZRcKyT0R/zuTJYEXYqdY
	NO8v0mE5KbyZf5GvrJRmzGWWZ6LvAIMBT2isMMm40JVagMarrhO8D8derY39mTpvcSgsQ8GnZcE
	XACa1T68b7+vMCv4ruXmzDcJsU3t0XFB2ZDtoy8pQS+cX/7GPhKPxQOQaFJvHSBY39GCF4fS728
	NEUZz/JFqIEZORgrbg8zLz8eREq2LZCMRCTVEw2Z+iZZE2WrRlr3ydCeCsN2b34Gtd+EdzCnEF2
	6WO2xKl6BbhQE2Igoq/gGjjebjwASazqHwTu9rh/obdLUK3GSZG6Cjp4A2C1VTXOUAVl55zicpn
	I3iRltIHA0z8/4SmZOXYS8wyERHJZ9Pp4p1GLy5m0vUeyP0yP2mpb4KGntMynMxpjYIZObMXeJ7
	YqB6BR1sS+4FGdZXvaoIq01xvgUT3DEHLijThB0E56xasQuiND8QtJamHEFr0eg0GEp6+C9nMxQ
	+M0aZKdwWxobpnJXDiA=
X-Received: by 2002:a05:600c:b8a:b0:4a0:20b4:ba93 with SMTP id 5b1f17b1804b1-4bb88818156mr653208665e9.16.1796028506625;
        Mon, 30 Nov 2026 00:48:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1660666875e9.4.2026.11.30.00.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:13 +0300
Subject: [PATCH v3 1/9] KVM: arm64: nv: Use a vcpu request to reprogram the
 PMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-double_exception_v3-v3-1-864856664b26@pereq.eu>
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
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_004828_745544_89E3AD82 
X-CRM114-Status: GOOD (  16.00  )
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


