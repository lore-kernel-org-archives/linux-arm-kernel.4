Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BCC606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 12:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fh0MysGt;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RIvAfY/B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QeD4O+fRxAOQdZVzuxcHNAS8Iyxhec+9+0AUH5F2JQI=; b=fh0MysGtwPsMnk8ac5SziE/IUZ
	p3wZ7mUz8xmqtm6f51heAiWv6U0IoPBdKl4aBoPtoQH7WTkFPWnnQXjfa/Y384L6uGdSPlW676PqR
	qpWvzVulCvqlchwcdLyC8/g5vUpplHmX1yueJLBbvMiWUqyet/j2pSGuJfEOX9eoTK5FALlNaNvoz
	zGLiDW8Qnizx8JGH0Y1/cBcN76dBd8N0YoXSHZMJwb/VnngN4VP0J2pUJzWinmZ1bWPkGclGXiqr2
	T/9RCaG9jF67UYgKL864m8uLX38QigIQMSky/mxhzv1KHPNm9wyZolpwIgg7lSm4W/7ZXfNGgzDBQ
	rloOHq9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWjF-00000003y2M-22Sz;
	Tue, 29 Dec 2026 12:55:01 +0000
Received: from mail-wr1-x448.google.com ([2a00:1450:4864:20::448])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiWj6-00000003xys-1aFC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 12:54:53 +0000
Received: by mail-wr1-x448.google.com with SMTP id ffacd0b85a97d-4f16e3816a2so797732f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 04:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798548890; x=1799153690; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QeD4O+fRxAOQdZVzuxcHNAS8Iyxhec+9+0AUH5F2JQI=;
        b=RIvAfY/BkBJa1RYAuD/j3RuxUooX8FaW0YTRFrAHeWRSE+nVFxFbVAkvCvCXB5SIcd
         r8kdeFHdAtRfSkXlorkbsWH7W2ZgrVmsXSHZbIDPa6lO2DdYuISorGfTvXrwdi6xBEzp
         qOxVaFdpLCMFXYB7zq37Wqy5P6w26uMLvMDA96JIYQySzULb364a/2ovXMSRdGVY7GnE
         wkCNW9Dm3dIA0h9qInHQGPgJhTBFS3bngHcAvZt+iMjdPrQJempj5pAGZgo1NISE5J36
         X0QeQeF+Zz40XiOeH4eUg/+cU1RRkTP6/1455fNk7uBzZapAzGjl+EIpi0YyT2JUsWxz
         LqRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548890; x=1799153690;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeD4O+fRxAOQdZVzuxcHNAS8Iyxhec+9+0AUH5F2JQI=;
        b=AZyDyYzxHoUG+3HAS40JfcgFO7GEcATT7wHIGKZKNRDWyBLWUSFVxT1oPTsWRrKH00
         2q0XHuSUsSd2A6D3ncOFe6RKu6Af1cUzj1Ac70IzRYzl7D9LrcwvOe5j5pfvR6nIVdhm
         mxXyyAYT4EX8V85Uq5L36jIPP3kxqHOw24ozRuMkUTPmOw/ujOrGcKTOx7W1Tf9Ga4j2
         s6N6U2DBmJA3vqWjo72MtsSOgIk95HOLUgHYk4U/FX+e0ZLc0/qvQmElCA+Pje6Kf41v
         iSmUu+Ql5zilw1kR73fGgTlIauUiFyYiKeEJuFZ8WVJvDvOHzOwCKPF+5xt3qztzjAz8
         1bug==
X-Gm-Message-State: AB4q+uH6SB75F9T6+Ti6h8y38WfXizaBcDmAVGBEdpYKxAcIaI0TBug5
	M11t2tVwWYRHVtC1M/zvxK3uL67T1GB94JJ8Of2MmLEkNwKif4WOThg8/M+zpq8ZvU6gudjvcbV
	8JDmwALSSNSNWGnPL0JIMLq7m7kZhqsLq+5bww9cfCGiapFBOi9tzsnIhAR3kROA7/xDKzuqpmH
	9wNXsyYfS0uRuEgbfJtM8S1aPfLHbQFSiVaKtF/57i1kRC1oIIVZuwlUsR7NGHNW+m9A==
X-Received: from wrpt10.prod.google.com ([2002:adf:f60a:0:b0:4ea:aa1a:37ee])
 (user=smostafa job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:25ca:b0:4f1:5493:5cc5 with SMTP id ffacd0b85a97d-4f15493601emr21007543f8f.46.1798548889475;
 Tue, 29 Dec 2026 04:54:49 -0800 (PST)
Date: Tue, 29 Dec 2026 12:54:17 +0000
In-Reply-To: <20261229125417.3639792-1-smostafa@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261229125417.3639792-1-smostafa@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261229125417.3639792-3-smostafa@google.com>
Subject: [PATCH 2/2] KVM: arm64: selftests: Test irqfd resampling in vgic_irq
From: Mostafa Saleh <smostafa@google.com>
To: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kselftest@vger.kernel.org
Cc: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev, 
	joey.gouly@arm.com, seiden@linux.ibm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	suzuki.poulose@arm.com, seanjc@google.com, pbonzini@redhat.com, 
	shuah@kernel.org, Mostafa Saleh <smostafa@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_045452_449839_34EE9B35 
X-CRM114-Status: GOOD (  19.76  )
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test that injects a level-triggered SPI through an irqfd with a
resamplefd, acks and EOIs it without forcing an exit in between, and
checks for exactly one resample notification. It fails without the
previous patch.

The existing level-sensitive tests cannot catch this: they lower the
line with a ucall before the EOI, so KVM sees the SPI active, and their
irqfds have no resamplefd.

Only run the test without split EOI, as a DIR write can trap while the
SPI is active. Also drop the claim that wait_for_and_activate_irq() is
only used by test_inject_preemption().

Signed-off-by: Mostafa Saleh <smostafa@google.com>
---
 tools/testing/selftests/kvm/arm64/vgic_irq.c | 65 +++++++++++++++++++-
 1 file changed, 63 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_irq.c b/tools/testing/selftests/kvm/arm64/vgic_irq.c
index 3cb85932ee85..cc3169defba4 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_irq.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_irq.c
@@ -29,6 +29,7 @@ struct test_args {
 	bool level_sensitive; /* 1 is level, 0 is edge */
 	int kvm_max_routes; /* output of KVM_CAP_IRQ_ROUTING */
 	bool kvm_supports_irqfd; /* output of KVM_CAP_IRQFD */
+	bool kvm_supports_irqfd_resample; /* output of KVM_CAP_IRQFD_RESAMPLE */
 	u32 shared_data;
 };
 
@@ -58,6 +59,7 @@ typedef enum {
 	KVM_SET_IRQ_LINE_HIGH,
 	KVM_SET_LEVEL_INFO_HIGH,
 	KVM_INJECT_IRQFD,
+	KVM_INJECT_IRQFD_RESAMPLE,
 	KVM_WRITE_ISPENDR,
 	KVM_WRITE_ISACTIVER,
 } kvm_inject_cmd;
@@ -339,8 +341,7 @@ static void guest_restore_active(struct test_args *args,
 /*
  * Polls the IAR until it's not a spurious interrupt.
  *
- * This function should only be used in test_inject_preemption (with IRQs
- * masked).
+ * This function should only be used with IRQs masked.
  */
 static u32 wait_for_and_activate_irq(void)
 {
@@ -488,6 +489,22 @@ static void test_restore_active(struct test_args *args, struct kvm_inject_desc *
 		guest_restore_active(args, MIN_SPI, 31, f->cmd);
 }
 
+static void guest_irqfd_resample(void)
+{
+	u32 intid;
+
+	local_irq_disable();
+	KVM_INJECT(KVM_INJECT_IRQFD_RESAMPLE, MIN_SPI);
+
+	/* KVM must not see the SPI active, so don't exit before the EOI. */
+	intid = wait_for_and_activate_irq();
+	GUEST_ASSERT_EQ(intid, MIN_SPI);
+	gic_set_eoi(intid);
+	GUEST_SYNC(0);
+
+	GUEST_ASSERT_IAR_EMPTY();
+}
+
 static void guest_code(struct test_args *args)
 {
 	u32 i, nr_irqs = args->nr_irqs;
@@ -507,6 +524,11 @@ static void guest_code(struct test_args *args)
 	reset_priorities(args);
 	gic_set_priority_mask(CPU_PRIO_MASK);
 
+	/* An EOI write alone doesn't deactivate the SPI with split EOI. */
+	if (level_sensitive && !args->eoi_split &&
+	    args->kvm_supports_irqfd_resample)
+		guest_irqfd_resample();
+
 	inject_fns  = level_sensitive ? inject_level_fns
 				      : inject_edge_fns;
 
@@ -663,6 +685,41 @@ static void kvm_routing_and_irqfd_check(struct kvm_vm *vm,
 		kvm_close(fd[f]);
 }
 
+static void test_irqfd_resample(struct kvm_vcpu *vcpu, u32 intid, u32 max_routes)
+{
+	struct kvm_vm *vm = vcpu->vm;
+	struct kvm_irqfd irqfd = {
+		.fd = kvm_new_eventfd(),
+		.gsi = intid - MIN_SPI,
+		.flags = KVM_IRQFD_FLAG_RESAMPLE,
+	};
+	int resamplefd, ret;
+	eventfd_t count;
+	struct ucall uc;
+
+	resamplefd = eventfd(0, EFD_NONBLOCK);
+	TEST_ASSERT(resamplefd >= 0, __KVM_SYSCALL_ERROR("eventfd()", resamplefd));
+	irqfd.resamplefd = resamplefd;
+	kvm_set_gsi_routing_irqchip_check(vm, intid, 1, max_routes, false);
+	vm_ioctl(vm, KVM_IRQFD, &irqfd);
+
+	ret = eventfd_write(irqfd.fd, 1);
+	TEST_ASSERT(!ret, __KVM_SYSCALL_ERROR("eventfd_write()", ret));
+
+	vcpu_run(vcpu);
+	if (get_ucall(vcpu, &uc) == UCALL_ABORT)
+		REPORT_GUEST_ASSERT(uc);
+	TEST_ASSERT_EQ(uc.cmd, UCALL_SYNC);
+
+	ret = eventfd_read(resamplefd, &count);
+	TEST_ASSERT(!ret, "Missing resample notification for SPI %u", intid);
+	TEST_ASSERT_EQ(count, 1);
+
+	kvm_deassign_irqfd(vm, irqfd.gsi, irqfd.fd);
+	kvm_close(resamplefd);
+	kvm_close(irqfd.fd);
+}
+
 /* handles the valid case: intid=0xffffffff num=1 */
 #define for_each_intid(first, num, tmp, i)					\
 	for ((tmp) = (i) = (first);						\
@@ -714,6 +771,9 @@ static void run_guest_cmd(struct kvm_vcpu *vcpu, int gic_fd,
 					test_args->kvm_max_routes,
 					expect_failure);
 		break;
+	case KVM_INJECT_IRQFD_RESAMPLE:
+		test_irqfd_resample(vcpu, intid, test_args->kvm_max_routes);
+		break;
 	case KVM_WRITE_ISPENDR:
 		for (i = intid; i < intid + num; i++)
 			kvm_irq_write_ispendr_check(gic_fd, i, vcpu,
@@ -761,6 +821,7 @@ static void test_vgic(u32 nr_irqs, bool level_sensitive, bool eoi_split)
 		.eoi_split = eoi_split,
 		.kvm_max_routes = kvm_check_cap(KVM_CAP_IRQ_ROUTING),
 		.kvm_supports_irqfd = kvm_check_cap(KVM_CAP_IRQFD),
+		.kvm_supports_irqfd_resample = kvm_check_cap(KVM_CAP_IRQFD_RESAMPLE),
 	};
 
 	print_args(&args);
-- 
2.98.0.rc2.307.g244b56dba8-goog


