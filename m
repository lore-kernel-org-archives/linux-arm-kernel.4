Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0ED5606A331
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KUK2QGjt;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Oji1fLwN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=top+HnOpM+4RH0scm4jzna/HFUR/dd44kXQf3BTGLP4=; b=KUK2QGjtXLaT/0
	JSxAFVCnwyHb1grX2xHz1pyE0BDx3UorW+cHRkH3jJzipTMfUB5Viw4yRJ/cFT1YbguzcWutFaOB/
	vDq5+gsQD1MIGzpdpCAYx8xI7zOo5Z5KWuUzsYcpduuDm2Pisz4Yoo13kG7a5wT6+o930CycZdVTL
	miFkyyTGMlnDjLZndlgMq+G42Xsid9ySYD1+IZ0GPE5EBQeeGnm7DirSm+5Hv/4mMIQSTWFjV/cQT
	cu8srR85MAbXTEu8WtuqB5qVRUg0nktDk+gh+MBdoBylgjzSlo3UUpYxReZOwD42DC6dmn5btjMub
	toAYRwjexynscALYaRJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhH3-0000000B3CP-0fZM;
	Wed, 02 Dec 2026 10:09:17 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhGy-0000000B35w-2e9W
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:09:14 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso66707585e9.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796206151; x=1796810951; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=top+HnOpM+4RH0scm4jzna/HFUR/dd44kXQf3BTGLP4=;
        b=Oji1fLwNUNUAlU2QIGelGUuyYVQe+gzDlw6Z6GOVIkf6vbJJm+ZdhBrMyjShRHq8LU
         Za409iMi8jUX9amYYUKI9KLaYqlMHDS612y6FyWXJ7BOaeR1Kl5XjbFQZGaFA0UdJnf8
         IFArKGasmis03Kl2PGD0/YWv+5Sac4QTyqS4HJv78pu+OhqbcODb7aBLMeRAuiUGfdIH
         vQl4dh5ZA0tyRWXbnobu6JvRIkU7ggjlUDs0muQPqycKAcr4Vn1mFJLsIHaLWSANN4GS
         nLnQWZ+CdNk5ib5D5hGlbQH+DZP26r+vazTNLfoxQ1xQrDvngqG/S9EY1L/LqkU9XELX
         YAKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206151; x=1796810951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=top+HnOpM+4RH0scm4jzna/HFUR/dd44kXQf3BTGLP4=;
        b=Jon5cegN4x3tjPB2HaXSM79t0A04chCsMSurHYcRtDJ9WDEqZcdipeNrU4M1E7cF0k
         mVczOVZ+oIYSB6V8hzp6edfIC01Bl76UkvETWWQ/rdUtvv5jg8r42pwmAY5DyVwj2j8q
         lKJ1v/ElBNpta4jkqp+uhICSFSBXUtyVVA5M735m50hQipwC/lJxIMXtoo2bn/hWBlZ5
         h/4llMYtHG98CJPKN8zbVPO76ygxjtz1vdJsdEKcMrvZ4kXYsksB10hfjTnG4QscYxQr
         CnUEwd04daFJzOQvQteox1NoEtm0ZAbb93UN9RJRcNzyX/XtZEH/h8DnOz/VUswcYIBQ
         XhGw==
X-Forwarded-Encrypted: i=1; AL+hErGw9ivzN+oouBGYOJURGiyB6649nXLyXGmS1R45CZpZgaAuRPXj1lHdLQ5vgPtVL5bHCqYtaYVfKH1kHxHIFUBF@lists.infradead.org
X-Gm-Message-State: APuU4Z+RLpPqUm5pJzpFBdlLokFRiEGA3XvZpYAyn7miGc+VbXnalm3a
	KX6FyN0wbOJjHfq3+gXFEIir4OTCYp0nG3rMjqcMlPwCDnULrow9RazRWYoRRwB829o=
X-Gm-Gg: AZFdTZfhtWdme9LjSJna4i3Rz9ZH1HX1bZBQdB2bBtuZjZ9R6FfpLzE5nE6/4IrNtne
	v48B6gNmAhMvH2vKpAmL6b0f86T9FIovUVoPrhpijBkO9kEi18cvwSCKMpm5L9wdTiFjK4Z97W/
	UFpdoKWvbx8OBVPDJHNTU8UTm4elSlLdV6OTl+Xqlos30n8VBIcoMKM+GnRnmYoAhBG7clNTe35
	IOR4kuhlkQOqB9FuRLSVz38JO4vb3YlRzsCOFVWxK/I7OoxFj2MsT7ZpA3Z2FnXo3ZRT8uYeNJl
	wdcRQHPrFzAP/OkHDhh7vKALZcRucBE6o1YZGE0qrRMv7rKY8RbSKpxBA+bQZzFwOLBShiVzWg2
	sbW5g107ZAeXZj3Ye1UglKuytZTkLHLBZKxvSLypSaSu0KwkIaX2XCSROg/yh6pKtx1Wae892Fp
	C7SEVtU+l985eEyY/dmXGOoB/0qbO6GkruSUPNBKPlnz+z0FH+koi+x56i+Qid7nE1Yvjcft/RE
	TIH41b1NB5D0b1vPj23X+Detax0puM/kEffu9dtnXY1J/jIrJfLPFk+gRqhX0u9orav13rbx0ZG
	j/Fzq5FetEGGjcbz5yJS3b8THvno94Jyk0xd5IVZ
X-Received: by 2002:a05:600c:3491:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bb8880014dmr826995955e9.10.1796206150652;
        Wed, 02 Dec 2026 02:09:10 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm74870925f8f.49.2026.12.02.02.09.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:09:10 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 02 Dec 2026 13:08:57 +0300
Subject: [PATCH v4 2/5] KVM: arm64: Load no-access permissions when S1PIE
 or S1POE is hidden
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nv-tcr2-v4_send-v4-2-6baf9cfdae8e@pereq.eu>
References: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
In-Reply-To: <20261202-nv-tcr2-v4_send-v4-0-6baf9cfdae8e@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020912_743720_25B2A49B 
X-CRM114-Status: GOOD (  17.35  )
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

A VMM can offer FEAT_TCR2 to a guest but hide FEAT_S1PIE or FEAT_S1POE,
for example to keep the VM migratable.

But the complication is that the guest can still write to the PIE, POE
and E0POE bits in TCR2_EL1, and when those bits are set the CPU uses
the permission registers.  So the guest runs with the permissions that
another VM left in PIR_EL1, PIRE0_EL1 and POR_EL1, or with the VMM's
POR_EL0.  By checking which accesses fault, the guest can work out
another VM's permission settings.  This is a kind of small information
leak.

Currently, KVM doesn't save or load PIR_EL1, PIRE0_EL1, POR_EL1 and
POR_EL0 for a guest where S1PIE or S1POE is hidden.  After this patch,
KVM switches these registers whenever the CPU has the feature, even for
a guest that doesn't have it: PIR_EL1, PIRE0_EL1 and POR_EL1 when the
vcpu is loaded and put, and POR_EL0, which the VMM uses, on every guest
entry and exit.  For a guest that doesn't have the feature, KVM loads 0
instead of the guest's value.  A permission of 0 allows no access, so if
the guest sets PIE, POE or E0POE anyway, the accesses all fault and the
information leak is gone.

Fixes: 58627b722ee2 ("KVM: arm64: Make PIR{,E0}_EL1 UNDEF if S1PIE is not advertised to the guest")
Fixes: b86c9bea6349 ("KVM: arm64: Save/restore POE registers")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v3: Load no-access permissions instead of trapping TCR_EL1 and TCR2_EL1
    writes, as Marc suggested.  This also covers nested virtualization, so
    the follow-up patch for it is gone.
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 40 ++++++++++++++++++++++--------
 arch/arm64/kvm/hyp/vhe/sysreg-sr.c         | 15 +++++++----
 2 files changed, 40 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index 4a008c8a696b..ca9c2f6ae5da 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -17,6 +17,7 @@
 #include <asm/kvm_mmu.h>
 
 static inline bool ctxt_has_s1poe(struct kvm_cpu_context *ctxt);
+static inline u64 ctxt_s1poe_val(struct kvm_cpu_context *ctxt, u64 val);
 static inline bool ctxt_has_accdata(struct kvm_cpu_context *ctxt);
 
 static inline struct kvm_vcpu *ctxt_to_vcpu(struct kvm_cpu_context *ctxt)
@@ -60,7 +61,7 @@ static inline void __sysreg_save_common_state(struct kvm_cpu_context *ctxt)
 	*ctxt_mdscr_el1(ctxt)	= read_sysreg(mdscr_el1);
 
 	// POR_EL0 can affect uaccess, so must be saved/restored early.
-	if (ctxt_has_s1poe(ctxt))
+	if (system_supports_poe())
 		ctxt_sys_reg(ctxt, POR_EL0)	= read_sysreg_s(SYS_POR_EL0);
 }
 
@@ -117,6 +118,21 @@ static inline bool ctxt_has_s1poe(struct kvm_cpu_context *ctxt)
 	return kvm_has_s1poe(kern_hyp_va(vcpu->kvm));
 }
 
+/*
+ * A guest can turn on TCR2_EL1.PIE, POE or E0POE even when the feature is
+ * hidden from it.  Give it permissions of 0, which allow no access, instead
+ * of whatever another context left in the registers.
+ */
+static inline u64 ctxt_s1pie_val(struct kvm_cpu_context *ctxt, u64 val)
+{
+	return ctxt_is_guest(ctxt) && !ctxt_has_s1pie(ctxt) ? 0 : val;
+}
+
+static inline u64 ctxt_s1poe_val(struct kvm_cpu_context *ctxt, u64 val)
+{
+	return ctxt_is_guest(ctxt) && !ctxt_has_s1poe(ctxt) ? 0 : val;
+}
+
 static inline bool ctxt_has_ras(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu;
@@ -161,12 +177,12 @@ static inline void __sysreg_save_el1_state(struct kvm_cpu_context *ctxt)
 	if (ctxt_has_tcrx(ctxt)) {
 		ctxt_sys_reg(ctxt, TCR2_EL1)	= read_sysreg_el1(SYS_TCR2);
 
-		if (ctxt_has_s1pie(ctxt)) {
+		if (cpus_have_final_cap(ARM64_HAS_S1PIE)) {
 			ctxt_sys_reg(ctxt, PIR_EL1)	= read_sysreg_el1(SYS_PIR);
 			ctxt_sys_reg(ctxt, PIRE0_EL1)	= read_sysreg_el1(SYS_PIRE0);
 		}
 
-		if (ctxt_has_s1poe(ctxt))
+		if (system_supports_poe())
 			ctxt_sys_reg(ctxt, POR_EL1)	= read_sysreg_el1(SYS_POR);
 	}
 	ctxt_sys_reg(ctxt, ESR_EL1)	= read_sysreg_el1(SYS_ESR);
@@ -222,8 +238,9 @@ static inline void __sysreg_restore_common_state(struct kvm_cpu_context *ctxt)
 	write_sysreg(*ctxt_mdscr_el1(ctxt),  mdscr_el1);
 
 	// POR_EL0 can affect uaccess, so must be saved/restored early.
-	if (ctxt_has_s1poe(ctxt))
-		write_sysreg_s(ctxt_sys_reg(ctxt, POR_EL0),	SYS_POR_EL0);
+	if (system_supports_poe())
+		write_sysreg_s(ctxt_s1poe_val(ctxt, ctxt_sys_reg(ctxt, POR_EL0)),
+			       SYS_POR_EL0);
 }
 
 static inline void __sysreg_restore_user_state(struct kvm_cpu_context *ctxt)
@@ -263,13 +280,16 @@ static inline void __sysreg_restore_el1_state(struct kvm_cpu_context *ctxt,
 	if (ctxt_has_tcrx(ctxt)) {
 		write_sysreg_el1(ctxt_sys_reg(ctxt, TCR2_EL1),	SYS_TCR2);
 
-		if (ctxt_has_s1pie(ctxt)) {
-			write_sysreg_el1(ctxt_sys_reg(ctxt, PIR_EL1),	SYS_PIR);
-			write_sysreg_el1(ctxt_sys_reg(ctxt, PIRE0_EL1),	SYS_PIRE0);
+		if (cpus_have_final_cap(ARM64_HAS_S1PIE)) {
+			write_sysreg_el1(ctxt_s1pie_val(ctxt, ctxt_sys_reg(ctxt, PIR_EL1)),
+					 SYS_PIR);
+			write_sysreg_el1(ctxt_s1pie_val(ctxt, ctxt_sys_reg(ctxt, PIRE0_EL1)),
+					 SYS_PIRE0);
 		}
 
-		if (ctxt_has_s1poe(ctxt))
-			write_sysreg_el1(ctxt_sys_reg(ctxt, POR_EL1),	SYS_POR);
+		if (system_supports_poe())
+			write_sysreg_el1(ctxt_s1poe_val(ctxt, ctxt_sys_reg(ctxt, POR_EL1)),
+					 SYS_POR);
 	}
 	write_sysreg_el1(ctxt_sys_reg(ctxt, ESR_EL1),	SYS_ESR);
 	write_sysreg_el1(ctxt_sys_reg(ctxt, AFSR0_EL1),	SYS_AFSR0);
diff --git a/arch/arm64/kvm/hyp/vhe/sysreg-sr.c b/arch/arm64/kvm/hyp/vhe/sysreg-sr.c
index 0c4ef1ce32ae..b06d85cb085a 100644
--- a/arch/arm64/kvm/hyp/vhe/sysreg-sr.c
+++ b/arch/arm64/kvm/hyp/vhe/sysreg-sr.c
@@ -133,15 +133,20 @@ static void __sysreg_restore_vel2_state(struct kvm_vcpu *vcpu)
 	}
 
 	if (ctxt_has_tcrx(&vcpu->arch.ctxt)) {
+		struct kvm_cpu_context *ctxt = &vcpu->arch.ctxt;
+
 		write_sysreg_el1(__vcpu_sys_reg(vcpu, TCR2_EL2), SYS_TCR2);
 
-		if (ctxt_has_s1pie(&vcpu->arch.ctxt)) {
-			write_sysreg_el1(__vcpu_sys_reg(vcpu, PIR_EL2), SYS_PIR);
-			write_sysreg_el1(__vcpu_sys_reg(vcpu, PIRE0_EL2), SYS_PIRE0);
+		if (cpus_have_final_cap(ARM64_HAS_S1PIE)) {
+			write_sysreg_el1(ctxt_s1pie_val(ctxt, __vcpu_sys_reg(vcpu, PIR_EL2)),
+					 SYS_PIR);
+			write_sysreg_el1(ctxt_s1pie_val(ctxt, __vcpu_sys_reg(vcpu, PIRE0_EL2)),
+					 SYS_PIRE0);
 		}
 
-		if (ctxt_has_s1poe(&vcpu->arch.ctxt))
-			write_sysreg_el1(__vcpu_sys_reg(vcpu, POR_EL2), SYS_POR);
+		if (system_supports_poe())
+			write_sysreg_el1(ctxt_s1poe_val(ctxt, __vcpu_sys_reg(vcpu, POR_EL2)),
+					 SYS_POR);
 	}
 
 	write_sysreg_el1(__vcpu_sys_reg(vcpu, ESR_EL2),		SYS_ESR);

-- 
2.53.0


