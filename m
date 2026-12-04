Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA9A4606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HdGMWr5P;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=faDA585j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7Yb8cBBFaSiz9En7Z6XhvBshjgPqD3yaVPHN8aR/uDA=; b=HdGMWr5PgpMg4s
	vNN9kaShOSCWW7F+Ne8AqyV+vIUc+mE9H4bhJXmvfNciTQQWqjfrCizj4tZq3PZWHc9U9AQs+JM7W
	A0U1M9a4L4tDAigTwnmlW5Q6HwtJsYUhK2J9qfBnQ5ypk99S3YrIBUAfLJ+6YFCCcagvJzGn4CLsX
	nyzGpqRSrVApDJYFAlHbe7XFt8wAsMPUwtKJAKb8xcmj1dqeWBFIQBkvqiuUPZWYSXcqkHj0PUAA6
	02lxD/tx6ZOzpzmMqPvn22sZ9ARto9OKa+Ubhn9J6FyBRWFo58MGdi+P5MSuYryjEtkxummho7leF
	dzk6Rr19iq+KTkO8gu6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOy6-0000000HDFa-0THS;
	Fri, 04 Dec 2026 08:48:38 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOy2-0000000HDBe-1U7S
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:48:36 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso4878245e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374112; x=1796978912; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Yb8cBBFaSiz9En7Z6XhvBshjgPqD3yaVPHN8aR/uDA=;
        b=faDA585jgvfMXS7x12PSqfMPuk0ghmu7FEfTUWzYn14RmpBghFE5dqJf4tsu2RnL9u
         piyCijcSjOKRrVzXRu3U6QOTG4L4/R0xmTF+rC6UWuRx9gkiHgdcilk1hZ/8T1d1BGRe
         ixR7lGAiZq7XNVpUiv46qK9R4pFwBplymQXemDQsovnUIncDEkc4ycBu27jbXPDwJKcU
         SEicZdRzI1oH5ew1SoOC8zqhi2oMia9NT1KbMLaLhss5+i/HITa3F3yh8aHusJ+Sq5N8
         8Mkn0TQ8ePawr0bDyHNq6FhCJSWKA9RWL+Fvfg7cav7Th1RmxUVhK0IAdFQsKSdZ6kgR
         uDgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374112; x=1796978912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Yb8cBBFaSiz9En7Z6XhvBshjgPqD3yaVPHN8aR/uDA=;
        b=24ZeUVUynSe40kpeKB/GVMiK9FCdAJzXqnrvQoEn95PRgMnMGdj7s9b0eKhXykCLfj
         hUL/dpDBZXoo/gUBklpLst9n3jccmMLC5ow06QL0v13gC1n6w36gR4jBnaUZZ+/06HIE
         Y+Q0pYyKMf2Nc52y1h+UflrPjYxr/ju+2id5jP/F3ruP5HWct7WnQlxW+yVyKqX2AvIv
         MoUzZXUJFIwAZF1hBJVit7rTIgu5yhje3hS51/mL8VT2ex+FaZSD5NI53KXMI2QpmKvd
         X80PXm7RjNqko//CKEFR4G6miOajFEiA9i9r08wiywQaV4PZo10gqkfSnqjlecSPw90W
         tVJA==
X-Forwarded-Encrypted: i=1; AL+hErEDShVlkc3PGPFqSYYETOOrGiYZ4JKi14fiYoRGcpTtDD/SMLEEpiUqLvt4l49wfllfR3cRfRV3jyo+jzXGRXjO@lists.infradead.org
X-Gm-Message-State: APuU4Z/8Nn+zwMhCc6udNwbmAlGqE1JN0Eq6wAwR1olfeYPcM+rh28vj
	VNrGk4BgURkhbUFDqtcYC4Bh70bTd5W2qRsY7W54bnrZqRFyecjRKhwMNM9f0uzhrV8=
X-Gm-Gg: AZFdTZcqx/Up4c5pvZvMqcUK4sGKAM7N+NTIhXzKlF1Ronock3HgjbQKM6s7iskEdjG
	70ooaBAaZI+5joskctHS+/3g4ZWLZf3UgK1sA9FO4GNb5Az7/RvduhFSpbVPvwKsjGFegKRWWjO
	FVhYNgd7WZx48kQeLQ194tetgm2hqkBOoy+bRN8fz/IG7dwKjLNkmuSoiOohTd7kpJwRzsn+raP
	HjRvdvt8yzHFsEAv0aruVRrGM4/2LwFL0AYBAD32VTNxeyc6psKekoDSjBrqlYvXSxRgj6GjpmZ
	URqs+Z3xsaVmYQTnVnofuLhvoeLNGUWYK1LFSyILxxPBLHwD+DnA2RRM3+hAKJMvGnQj0k5Bmqv
	hT8MSUH3cCkFNL7rAZ6Yl/fkxtaEfWuxDCk+dr3zc7SU7dolwO49l/M2R9qau8yBRIxMS1uM3nG
	l/TGt5FTTNhaybAWyFFTmVqDaNxwdOoWwL/IrdUAgSPISag3yV+HgEWW+hL7GrvVXzxLrzMYmlT
	Ry2/BuqWzB9UGe8C4C82CPKWbIzcblGHE24Df1bYHxkHF3x6tnY4X+fP+6uExys4PWgm2btO7ua
	wy1Zd0Jx3gOFeKr9tG0=
X-Received: by 2002:a05:600c:1d0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bbeb8e0cb7mr24740755e9.24.1796374112322;
        Fri, 04 Dec 2026 00:48:32 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm36324285e9.7.2026.12.04.00.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:31 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:10 +0300
Subject: [PATCH v4 6/9] KVM: arm64: nv: Replace a pending SError when
 injecting a new one
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-double_exception_v4-v4-6-523921511673@pereq.eu>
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
X-CRM114-CacheID: sfid-20261204_004834_451264_4868C8CF 
X-CRM114-Status: GOOD (  20.32  )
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

The kvm_inject_serror_esr() function injects SErrors as the name
implies.  The bug is that it doesn't handle already pending errors
correctly in nested virtualization.

In vanilla KVM the kvm_inject_serror_esr() function always sets
the SError to pending.  However with nested KVM, it might set it
to pending or it might deliver the SError directly.  We can only
have one pending error at a time.  Imagine we enter the function
with an SError pending already.  In the current code if we decide
to pend the new error that's fine, everything works.  However if
we decide to deliver it directly then the pend flags should be
cleared but they are not.  So we deliver the SError directly and
then deliver the SError that was pending on the next exit or entry.

This bug can be triggered in the current code, however in a later patch
in this series "KVM: arm64: nv: Re-inject a stored SError after the exit
is handled" the bug will become much easier to trigger.

In the current code this can only happen when userspace changes where
the SError goes between two KVM_RUN calls.  For example, userspace
injects an SError with the KVM_SET_VCPU_EVENTS ioctl while the vcpu is
at vEL2 with SErrors masked, so KVM sets HCR_EL2.VSE.  Then userspace
uses KVM_SET_ONE_REG to move the vcpu to L2 and injects a second SError.
L1 takes SErrors from L2, so KVM delivers the second SError to L1
straight away, but HCR_EL2.VSE is still set.  When L1 unmasks SErrors,
it takes the first SError as well.

After the "KVM: arm64: nv: Re-inject a stored SError after the exit
is handled" commit then kvm_nested_sync_hwstate() only stores a pending
SError when the guest exits.  Then kvm_nested_flush_hwstate() re-injects
the SError before the next entry.  In between, KVM handles the exit and
may return to userspace.  If userspace injects an SError during that
time, for example on an MMIO exit, the stored SError is still pending,
without any change to the routing or masking.  So this patch has to come
first before the re-inject path.

Clear the pend flags unconditionally at the start of the function.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-229065@kernel.org/
Fixes: ce66109cec86 ("KVM: arm64: nv: Take "masked" aborts to EL2 when HCRX_EL2.TMEA is set")
Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: Add how the bug is triggered to the commit message
v2: New patch
---
 arch/arm64/kvm/inject_fault.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/kvm/inject_fault.c b/arch/arm64/kvm/inject_fault.c
index aa2011cc0d5a..0f6a89b65074 100644
--- a/arch/arm64/kvm/inject_fault.c
+++ b/arch/arm64/kvm/inject_fault.c
@@ -361,6 +361,10 @@ int kvm_inject_serror_esr(struct kvm_vcpu *vcpu, u64 esr)
 {
 	lockdep_assert_held(&vcpu->mutex);
 
+	/* A new SError replaces any that is already pending. */
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
+	*vcpu_hcr(vcpu) &= ~HCR_EL2_VSE;
+
 	if (is_nested_ctxt(vcpu) && kvm_serror_target_is_el2(vcpu))
 		return kvm_inject_nested_serror(vcpu, esr);
 

-- 
2.53.0


