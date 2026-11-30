Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6E6606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xoCgdfKg;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Icm/pHdp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9Uu7SJVciUVRBD54igsENm5KVha62oQwpgXU1M0a59Q=; b=xoCgdfKgt0iWOE
	BKThqiDr99SRL/xKv5PgwV2M/v/+35Q5hZhHTKuALRXM/l2aXaQzN6aIVYc7SxZBg40UeouHe/qKm
	eMomtS3AYkbBv+FRMrReKGigYLKDJ/sA7sCGQq5ybbQBkSNykKq/FCWQmbyBFGtDX7NcpPeAuXdpo
	lJfeQpgXkiVRr0FWnjHSBCbq71zJzrfgIasD/d49+V2gm0K7XW+W9MpHWBjkZVlQj1K0Q6szYkxgl
	iJKSRb5yBDJJieEouKXaAMngwZYxaYNQcJLlc+bkmyYUn5hI0KxlBHHCF+Nt2IRPh1r+rW/6WGKSI
	ptOfo+51k5Qj1qtlpZjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx4Y-00000003pGA-40gU;
	Mon, 30 Nov 2026 08:49:18 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXx3y-00000003ouM-3xUX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:48:44 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so104617035e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796028521; x=1796633321; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Uu7SJVciUVRBD54igsENm5KVha62oQwpgXU1M0a59Q=;
        b=Icm/pHdpwZNJnKWXta7LPKZc+/Sjy0pHdDpNjF6RlOlUVX6FpZ9oMwg3zF0iouod11
         /f/M9zAjPDq6+XhtcFMkKwD3NOvplhW2FljOijAw/LjI2VmHrUTz4yg06tI8C57IBV8r
         P5Rog8tckCVU8WejH/S0Hxogb0U8g6tnKOApPVRHgmXWWtuJimokxn8ozWBvVHWF+p9T
         qoGXBaNmtq7LSi9YYJzYk6RYSdmOud64H0xs3i/TTmq0mIG+Uw8Mj85G0wiFxODu6TCN
         FrAtYAxkvqi3qNIPQsIacq8GNLpyQDJ0/gClmn4zms/QiIG0gQNjGho/bdX+MZwDHmkN
         zHUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028521; x=1796633321;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Uu7SJVciUVRBD54igsENm5KVha62oQwpgXU1M0a59Q=;
        b=2ReFj818tH7DG/IBGuj30RJtNfqaDY1kgqFBd/oPwnTVW+6QIzg+3v+McvCsKkQ9mv
         wPyFyQPletdtN0zvldidVvcDrefQrtOxr3jhwiAQT37phH7nP302YxelIBgAn7TfuDK+
         xQ+NZL7yKVtISRlMF0yLHK50i8X57FftRlcV5y6q729P9xk04Ga9A+hPFNIJ0ThD73ws
         pzXDgGWaFEDXQLXCcp6l+8SNUlWpSMIJyUd6FDErkcpJw374O9rag+As7QFeWfmyHGQr
         T5MUQdiZHhMWtmvF8X9qXpD9qCUocD2TX48Lh/Ur/7YdquVOd2Dd5tziswNy1F5hIXtv
         lZxw==
X-Forwarded-Encrypted: i=1; AL+hErGlHltuNT2Sx+LKQyzCYJd9YSGQOAErCgxOKVMzfbqYtEp1NDHk8wjd1G6w7oA5+qQZtzmyWVsak7gQVUXf1ePN@lists.infradead.org
X-Gm-Message-State: APuU4Z/Tj21cxgJIjm/FcHmUG124iyyE6y+Wx+uziWUKyocPGTNeeIFD
	UGAeat65QCPYqCrrAMb58K9dlx+MN9QAuM8X1MNoSwcGReQt7jbivkRpZjG5vtALvcE=
X-Gm-Gg: AZFdTZemQFs7Ni/7GddLdvIre+B/1FW6knpnc50xlFS8yI5ZEc8jOL9UFkELbt372A2
	vm8tdsOLExFItU5ja5bZ+rdQFuICyuussfGpeOP46muoV2wX0xCB1znJALScA5S0rtSkttZWvM9
	pI9EfAA0gXsYJlIPYAN3YCM39rjOjLn7RiQQFCLkD8OhlfJ8NCxUVm4PreSozlx9pu9Gkas2k2M
	jn6DuMCHR6P/PQTGoDAIgmfjKDtTKE7pmB0oEoMQ+BiECSP0SnlRjLGLhFiDpEXWuw8R0hjhJiQ
	fFLG091ao+/4w058l0lRlHZhwXrG3RRhYzyhIovrYSvnU3TUTO07KpoQKFfYf8cD0qcjHz+H0U8
	GTW/jGwT4D6yBJZTNiyw+SdjyGuoUUpXm9blgdu4MXhmGWZhwW2v8nEyEXLZ2KnZdBVz5GLUIHU
	I2trsfQrJDzIhH+aBHY7clwsiCMOGxOyDVWK/+Int0g4YP2gP2PaIQRxWWBxsH1lNZOgnd3IHW5
	rpcX0wKhrZirbPHLcpa39qiqmgC98dDTMwazUkhc4JkXb4PBvLvErKwJfFj2G6M1ow0irsmmRIA
	MpqSNTs06WCF4Y+x6BMEd8486eIklEH6eEMOWn6/
X-Received: by 2002:a05:600c:e558:10b0:4bb:c9f8:aeb with SMTP id 5b1f17b1804b1-4bbc9f80cb1mr3657735e9.1.1796028520907;
        Mon, 30 Nov 2026 00:48:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1019819865e9.3.2026.11.30.00.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:40 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Mon, 30 Nov 2026 11:48:18 +0300
Subject: [PATCH v3 6/9] KVM: arm64: nv: Replace a pending SError when
 injecting a new one
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-double_exception_v3-v3-6-864856664b26@pereq.eu>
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
X-CRM114-CacheID: sfid-20261130_004843_016414_86A7DB7A 
X-CRM114-Status: GOOD (  21.03  )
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


