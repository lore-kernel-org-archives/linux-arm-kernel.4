Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E24606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kxS8Mo62;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=bd/lDvOj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EoYx4IoaOFcZWxc1qhMzMe3DEEZVV0+bDsmFlnX0kBQ=; b=kxS8Mo62tK8g/p
	mG5gchmWh3BLeinnXmjDaA/yAkVduNBOULRC0GxI82aL8xKwl4evF3Rvp2pScUVLqrdluT96YDN9i
	bTOBkKCjBxWNBByKMD8QQDnNJbFVz4MZyh0KJkAE1+L3Uxjpz8Yqyuasjm+WsQI8QrW2W6tk1IxsX
	MHh0h5grmLD9blQVTb7SMquPT8+7H9N1Sw3NL1ySawuBcBN4//hzbU71ADCBIqxYu8jbswRmRxizr
	Ol1gBWk75Gh8MWG84zxVC601nSKaLtaB5WSsBa183it6i5oz8QSlWOy4eri6H6h5iGyqeWP0qWlDC
	6PDU9peQECQbH9A/MS9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOyE-0000000HDMw-1aX0;
	Fri, 04 Dec 2026 08:48:46 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOy5-0000000HDDY-0t3e
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:48:38 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso756780f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374115; x=1796978915; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EoYx4IoaOFcZWxc1qhMzMe3DEEZVV0+bDsmFlnX0kBQ=;
        b=bd/lDvOjLWgr5ggFlsvuX2x2wufumaBO6yihJM8Ab1DX/sz+4+xi3ZTxqHnyAJfc56
         C/+DnxLrWLgxG/xewojJLrlmZtYSc79OXKgEyRFYBh6pqZ4y0Vj8RSgzbvtQ5I30aogi
         K3OgJodP5HMDPlWZwFjREW6yqrPRmiZzhuXqpY1VHupBWZSnOMOQ3CUoM28heDCIKD5f
         whSv3pU2fDHh1j0slwybNX2KTfuBwOT58E1cRxCZbyzXUvvWq24iU2PIUtSPCEtidIVD
         RaXjkvxVaVdueRUIjq81rBHJ4fKfRcXGip8dswAqejZnniI7akccMkTfe6JgLwVKovHe
         3yaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374115; x=1796978915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EoYx4IoaOFcZWxc1qhMzMe3DEEZVV0+bDsmFlnX0kBQ=;
        b=zAcFDhYW953Q1sndcwXbHlo2uhTxY6D3KLqebY3pZriBUklTwxtR1NLngx4pU08BW7
         GVomQFup0NnzT2+659KBib3ftHoB9cyZrqXV2MWi1KH15HP5LCQx2pHI2Sc7FGZPoVtD
         k8TacfapabVAmqtfauGaf5hnLTf9ZAQEI/da4bpJfmKtrKDnuFxgtF5PB2JwcFSsAexK
         J13Bg5XGJnWdYz6pEOZVHQE7PiTr6R7t9oEDUKlDKtxyHpZcCdm+GAcJk6HdPwBAweR8
         UJtG5lBQ9+2G42tbb5G/FXtH/cyK2N7BDiBeKcTDV2OQh6Yh7pF7BtcfvE60q7nTIPt9
         KAaw==
X-Forwarded-Encrypted: i=1; AL+hErH5/TrHstna9mE63FZC2cL9ydTuuT9w8PQsZS5ooAgHeYp6C8yij6KPGfhzw7HPeV45biBwGylu2H0yOtlUdqrm@lists.infradead.org
X-Gm-Message-State: APuU4Z+1WWcxwPo1afiX7j+/r3Lg6df+TCd0HLtBG8tAIETLKo0Z+WVZ
	4YxDlUYXENkk0+54k5nwkO174I07vsp3r+W3L9mc8ToiPf234oyObrNPegWecFNvs8g=
X-Gm-Gg: AZFdTZfPI7SklmfT2wMUxc7JRp/h/lRsWVdYHJhJzB9pxfFkf376gVXcf2Pcmu8CnyH
	NNHD817+y4YzKSJPF+eC1Ut3USRUSMCTmnI8tEaudcNyu0l/S0mxMwljVygE2HeZj4Ih6GanR0G
	1JO7mtI7VtNkyfUHltiZAqr0vDCRZ5GuE2+ab/QzXvtk7NxMq9OGsSofFNnkt5elbrVsOJo5yVQ
	/1JUJX/NDpUET1o9gisc0mtf3wouGJ/rPwW2vc/D126apjDIlv1ufQ717b92TpfUZXfVXHWGgrN
	2UUqdOFl8SVt5R1JNlIMMJTqiDFTWoxSmeQA5xN/nAdlIdl/3AMNVZZlRzQeSnmuliWlVDUKyMB
	EOvKXFEAuSsqdskr38JRNb9+BSr+OaPySqXggwdCbBCiyK/24Xbrsf9lDhfY7fPYIC+HWMKVp9x
	M04Mf9uCd4xt+wPU85bOvhIoSQfVhMAzo/lOnDGWWGdmh4t9V4VTEnbjsdDVK4TGo6wg8V3zrVP
	PJspJ6ZE8FGIFcIEBrEmkMhEE7XPALkEY/lXLmPw6k7d01cBN6PFHsgZPS2ZJVJ9cgY7fqz60f8
	Euz6RRGTa1w6c1InQuE=
X-Received: by 2002:a5d:6f1b:0:b0:4a9:760f:1832 with SMTP id ffacd0b85a97d-4d1ec16d4abmr2323035f8f.45.1796374115185;
        Fri, 04 Dec 2026 00:48:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4292008f8f.44.2026.12.04.00.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:34 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:11 +0300
Subject: [PATCH v4 7/9] KVM: arm64: nv: Don't deliver a pending SError to
 the wrong guest
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-double_exception_v4-v4-7-523921511673@pereq.eu>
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
X-CRM114-CacheID: sfid-20261204_004837_271667_1697A0AC 
X-CRM114-Status: GOOD (  13.65  )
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

With nested virtualization, when we inject an SError that the guest
has masked, we set the VSE bit in ->hcr_el2 and the CPU delivers it once
the guest unmasks SErrors.  The problem is that the bit stays set when
we switch between L1 and L2, so an SError meant for L2 can be delivered
to L1, and the other way around.

When we switch, clear the VSE bit and set NESTED_SERROR_PENDING instead.

This matches what kvm_nested_sync_hwstate() does after every guest exit.
Then kvm_nested_flush_hwstate() injects the SError again and decides
where it should go in the new context.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-229065@kernel.org/
Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/emulate-nested.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index ee71dfc4b861..d1446081fbbf 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2792,6 +2792,18 @@ static u64 kvm_check_illegal_exception_return(struct kvm_vcpu *vcpu, u64 spsr)
 	return spsr;
 }
 
+/*
+ * HCR_EL2.VSE was set for the context we are leaving.  Store the SError
+ * instead, so that kvm_nested_flush_hwstate() routes it in the new context.
+ */
+static void kvm_nested_stash_serror(struct kvm_vcpu *vcpu)
+{
+	if (*vcpu_hcr(vcpu) & HCR_EL2_VSE) {
+		*vcpu_hcr(vcpu) &= ~HCR_EL2_VSE;
+		vcpu_set_flag(vcpu, NESTED_SERROR_PENDING);
+	}
+}
+
 void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 {
 	u64 spsr, elr, esr;
@@ -2823,6 +2835,7 @@ void kvm_emulate_nested_eret(struct kvm_vcpu *vcpu)
 	preempt_disable();
 	vcpu_set_flag(vcpu, IN_NESTED_ERET);
 	kvm_arch_vcpu_put(vcpu);
+	kvm_nested_stash_serror(vcpu);
 
 	if (!esr_iss_is_eretax(esr))
 		elr = __vcpu_sys_reg(vcpu, ELR_EL2);
@@ -2909,6 +2922,7 @@ static int kvm_inject_nested(struct kvm_vcpu *vcpu, u64 esr_el2,
 	__kvm_adjust_pc(vcpu);
 
 	kvm_arch_vcpu_put(vcpu);
+	kvm_nested_stash_serror(vcpu);
 
 	kvm_inject_el2_exception(vcpu, esr_el2, type);
 

-- 
2.53.0


