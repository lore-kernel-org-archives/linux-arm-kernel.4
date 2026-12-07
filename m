Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD03606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3+BXVHEF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuVxns7r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=; b=3+BXVHEFD3SQB9kCCRNYMzCnpF
	VSjWZPwGeDTk2HH7+n53FlYCTznNUzYbmKtyEvUa78KCr67nKoA4LV8lrozgGSAJG9950ESpKTSJ3
	oVCLIeD6ZjCvtR7nAP9UId1n498Y7MFjyjirTpIVKDoybrDtT3XvGZt6aN+rJV2/rBINUgaouroMQ
	PP4qKyhFu852+UAqmc9Pr0T4fnRWVbhdUzAkYX2F7hzUSOBeIncsveK0w48im1Vl/TpW9rbdCNYWn
	8FJNLJdRputgRf2WykqFnsKiDY/ro/0JaKGqlLB0FgwgD9M+1wyVAYkUcdMf/6JWPjZGHK/sjpIyg
	MW086fAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZli-0000000609r-1OGz;
	Mon, 07 Dec 2026 14:32:42 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZlf-0000000608K-2aRP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:32:40 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1715823a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 06:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653958; x=1797258758; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
        b=xuVxns7rQGvWCvqmowo87gjgV/mHJKnTMgw6xKAfV/zdiDy+cmgzRDdKuN4Xu4Bftp
         9yqGkvvf0FYETU32siuwlD0odDiKnvpDTtAZUUjT4gA0Zf0q8oB2bsdM+hUGYdwgjQM/
         ilCtPHmD1L0MpugzyrT0upZCYdjvbV0CPt0a9TeRxlS/RY0uK8tfjlR467kqBvKq78vG
         glyL6/XZchkmJItuPcdACoXRBl/cMxS+kkPTQdlffnqM8tFYG3KaZbKsBVFkyjd+TQea
         boUsF+8LyN5AWVZGqGmFVCupt/saJ3U+0I8xlkr48iTkleoSuUWsig77JcpXC/Cb9l1L
         MivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653958; x=1797258758;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWFaGpytmW+igCHeDcIRd4hAeg0Kw1+9HgA65V5mr2Q=;
        b=bwqHYnoqh5TMCrlRuV5r074f1+XUbji/vQmGszUJgvdJIcMLufsN7H8y9TLFcIzvJU
         OerXi4oYgiiA5112+CKmLxBNIXQ7BtkYdgDKI0LAkkNcwhOpquJ/c4D/HRkIHktrKsHY
         2rhD789rwgjFRe8aaA4cytH4DwQro1RyCTKCsigvR/AQyNl7066zydGd2WZmFB5qIdD7
         rFERmSEVohTJU+80mjUXzKzqVF02RYbt+KtIDpZP5M3tAY+Lr6Fuby7KfKlZd0UDIiAp
         2nK2Re2rXuJfQik17z/sgaOd6FgGpAEgZBw5TqEo5DjA0JR3M8TuX7Q/edLRXorCG9DC
         ADvA==
X-Forwarded-Encrypted: i=1; AL+hErF4ViUrwt+r1wQUE7ss6GfSwjquguK/ePIWXNMyewVv8dKGGGoqJSgL1qSUKeLziPdXQNRHzXxqRBYr/Iv261hv@lists.infradead.org
X-Gm-Message-State: AB4q+uFYsL0Hx+bSfrY/divclkClKQITPhVaAUR4V6rcHdOtEd9Het+0
	DXu02CJNET7XkKZYCyLJrnqVmzbIyV5vZy6xY6sMayCufO99/TUpaPu9
X-Gm-Gg: AZFdTZeo4aNjhcGKUJnWH6p1McI/vntl5k3iuNhcW1A9dGgC8Y+xQFOHu6L6uXQ4hh8
	eFk6cW1X87EQYlKvenUIYH01hlSHH1GBqyE9Z5IetyfTeh/B3XysEFOaHy9C14H/wA8AvRm7TDb
	qxdfBggwCBfMqRaaSQvwMlCkhL1gdn69gWKE7/hMBzc77A98REGlYXd1BN19sxaSY2c/HGd5LkS
	52vRGRm0prVSAVUMymtB/8o4276Z7V/uhoT2xnCsMgDsr8Y7hn9ablvJnM/lfyTto6JMzTvh9gk
	Om57SMqZa0fzoaQun01TItBcHM1rHUfDqM8Vj7ouBp5GZhcOR+JFb2hCEhBaYcNtNVxraWFfimY
	J9dgVBkWzjnGezB2BvUUq85XvAnQTvaUWmRxHkOTrmC1KKHstk820WOnUJkNUB9GJQmW4G7ET/F
	VGnRqQfEaZhQME+5ZhuwK+4QtliIUopTB1i/iXwtLPtysSLkrZA8s1lvj/DEPyk2ZVpaRqdCoRo
	iy7jBGZSwqRS1pTOpXKaWtweW1WqCjO/GcpKRWd9Y2sQIrocHrCXH2LyzN9XYL3WHDheXjiYVtz
	gJpn3rnef8/NW7Qc5hfkSVj4FCQy/oCgn7a+hHoqoxhoAQ1aJRmu
X-Received: by 2002:a17:90b:4d0d:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b5e0536d9bmr9995859a91.5.1796653958427;
        Mon, 07 Dec 2026 06:32:38 -0800 (PST)
Received: from localhost.localdomain ([2001:569:fe33:d600:f41a:cfd7:aa3a:31b8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b61660944fsm7059360a91.1.2026.12.07.06.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:32:38 -0800 (PST)
From: Kenyan Nagy <kenyan.nagy@gmail.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: arm64: selftests: Verify resumption after a forwarded SMCCC call
Date: Mon,  7 Dec 2026 07:32:10 -0700
Message-Id: <20261207143210.1445-1-kenyan.nagy@gmail.com>
X-Mailer: git-send-email 2.36.1.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_063239_658394_42A2CDEA 
X-CRM114-Status: GOOD (  14.47  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kenyan Nagy <kenyan.nagy@msvu.ca>

test_filter_fwd_to_user() checks the hypercall exit and its metadata,
then frees the VM. It does not check that userspace can supply a return
value and resume the guest.

Verify the function ID in x0, write a known return value to x0 and run
the vCPU again. Require a synchronization ucall carrying that value.
Reuse the existing guest code and conduit selection.

Tested the selftest built from v7.4-rc3 on Raspberry Pi 4 (Cortex-A72,
Linux 6.18.60+rpt-rpi-v8), with HVC and SMC at EL1, and on a modeled
KVM host (QEMU 11.1.3 TCG, Linux 7.0.0-44-generic) with HVC and SMC
at EL1 and SMC at vEL2. The modeled guest exception level was verified
using a separate diagnostic build.

A test-only wrong-return mutation (0x12345679 instead of 0x12345678)
failed at the expected assertion on the Pi and in both modeled modes.
A separate SMC-only mutation also failed in both modeled modes.
Restored binaries matched the candidate and passed again. Physical
nested virtualization was not tested.

AI assistance: ChatGPT (GPT-6.2) helped identify the test coverage gap,
draft the change, and prepare the qualification harness and changelog.
The work was prompted by downstream ARM64 KVM bring-up and the request
to extend existing upstream regression coverage. Claude reviewed the
reported physical result and suggested additional mode coverage.

Signed-off-by: Kenyan Nagy <kenyan.nagy@msvu.ca>
---
 tools/testing/selftests/kvm/arm64/smccc_filter.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/smccc_filter.c b/tools/testing/selftests/kvm/arm64/smccc_filter.c
index a41ed3e01..4e1aaec1b 100644
--- a/tools/testing/selftests/kvm/arm64/smccc_filter.c
+++ b/tools/testing/selftests/kvm/arm64/smccc_filter.c
@@ -242,9 +242,11 @@ static void expect_call_fwd_to_user(struct kvm_vcpu *vcpu, u32 func_id,
 /* SMCCC calls forwarded to userspace cause KVM_EXIT_HYPERCALL exits */
 static void test_filter_fwd_to_user(void)
 {
+	const u64 ret = 0x12345678;
 	enum smccc_conduit conduit;
 	struct kvm_vcpu *vcpu;
 	struct kvm_vm *vm;
+	struct ucall uc;
 
 	for_each_conduit(conduit) {
 		vm = setup_vm(&vcpu);
@@ -255,6 +257,15 @@ static void test_filter_fwd_to_user(void)
 		vcpu_run(vcpu);
 		expect_call_fwd_to_user(vcpu, PSCI_0_2_FN_PSCI_VERSION, conduit);
 
+		TEST_ASSERT_EQ(vcpu_get_reg(vcpu, ARM64_CORE_REG(regs.regs[0])),
+			       PSCI_0_2_FN_PSCI_VERSION);
+		vcpu_set_reg(vcpu, ARM64_CORE_REG(regs.regs[0]), ret);
+		vcpu_run(vcpu);
+		if (get_ucall(vcpu, &uc) != UCALL_SYNC)
+			TEST_FAIL("Unexpected ucall: %lu", uc.cmd);
+
+		TEST_ASSERT_EQ(uc.args[1], ret);
+
 		kvm_vm_free(vm);
 	}
 }

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3


