Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C3C606A685
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ySyqEqUo;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lfp24sXA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CSHbdk3opg4guaqJ13b+nbOR2MJlsob7EUwT2i0Q8kI=; b=ySyqEqUo4wVh8j
	WROTOHtyudfJZhQW1You3hS30iYxz+Mezb0oEYBh1tETPulMPNkM2448ukiGQQTB7w0MfjeIJXPJF
	msqEkiUt/PQi7Y56vJ2X5tpwZej3O0YRkL6381oMa6akCFWucAPStBm6/xjZGvLL99h17L1tZEp1o
	pbwiv7dDNS4hWvSq7PXMQ3hWU0Oxbn67txiBDGmyUv1EoLHT6tFbJDZ+NoXt+7xoU3Xgqeg6MLWsP
	ud3LP4gp0GYGAgmeEcd/zXnc4DLdRSmh+wVxh4T2wMX6h55RPDFZXb7KdMwWzVoyUTw9ye7Nb7aMu
	x5RFn25qPbayZXK/csqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9q9-0000000Gc43-3nB4;
	Thu, 17 Dec 2026 11:40:05 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9pX-0000000Gbbz-11Ox
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:39:28 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 30C0619F6;
	Thu, 17 Dec 2026 03:39:24 -0800 (PST)
Received: from e133894.arm.com (e133894.arm.com [10.2.80.62])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 807E43F871;
	Thu, 17 Dec 2026 03:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797507566; bh=YpPoBuSQWkxjRmnXOdKmreGv6vV3gbSfJuQt0mGQVwg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=lfp24sXAvXy0vC5E7wacxGMKlwIZM2VZdMrN9EzgUvWkX6bMEplEm3D6s/eaX0RNk
	 rDG11r47l+H8LQt5pGsoGBI3D74NmmPlgLtb5D4GVSnfgKwGk2REkJHUe8ef2dQmVf
	 BDuJ64v9yIxOczniX1JhrEkhbatxyb7n6dzMkjCw=
From: Sascha Bischoff <sascha.bischoff@arm.com>
Date: Thu, 17 Dec 2026 11:38:37 +0000
Subject: [PATCH 10/10] KVM: selftests: Check irqfd resampling capability on
 VGICv5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-kvm-vgicv5-fixes-v1-10-4e187e919e8f@arm.com>
References: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
In-Reply-To: <20261217-kvm-vgicv5-fixes-v1-0-4e187e919e8f@arm.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sascha Bischoff <sascha.bischoff@arm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_033927_375126_CD987E09 
X-CRM114-Status: UNSURE (   8.67  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace can use the VM's KVM_CAP_IRQFD_RESAMPLE result as soon
as it creates a VGICv5. If KVM only changes the result during VGIC
initialisation, userspace can still select a resampling path that
won't work for that VM.

Query the VM before and immediately after KVM_CREATE_DEVICE to
check that support disappears at creation. Check the system query
and the ordinary irqfd capability as controls. Initialise the
VGICv5 before assigning and deassigning a plain irqfd, since
assignment requires an initialised interrupt controller.

Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
---
 tools/testing/selftests/kvm/arm64/vgic_v5.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_v5.c b/tools/testing/selftests/kvm/arm64/vgic_v5.c
index 46af291b231c5..0e40b4661fb29 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_v5.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_v5.c
@@ -2071,11 +2071,39 @@ static void test_vgic_v3_its_with_vgic_v5(void)
 	kvm_vm_free(vm);
 }
 
+static void test_vgic_v5_irqfd_resample_cap(void)
+{
+	struct kvm_vm *vm = __vm_create(VM_SHAPE_DEFAULT, 1, 0);
+	int gic_fd, eventfd;
+
+	TEST_ASSERT_EQ(vm_check_cap(vm, KVM_CAP_IRQFD_RESAMPLE), 1);
+	gic_fd = kvm_create_device(vm, KVM_DEV_TYPE_ARM_VGIC_V5);
+
+	/* The capability changes as soon as userspace creates a VGICv5. */
+	TEST_ASSERT_EQ(vm_check_cap(vm, KVM_CAP_IRQFD_RESAMPLE), 0);
+	TEST_ASSERT_EQ(kvm_check_cap(KVM_CAP_IRQFD_RESAMPLE), 1);
+	TEST_ASSERT_EQ(vm_check_cap(vm, KVM_CAP_IRQFD), 1);
+
+	vm_vcpu_add(vm, 0, NULL);
+	kvm_device_attr_set(gic_fd, KVM_DEV_ARM_VGIC_GRP_CTRL,
+			    KVM_DEV_ARM_VGIC_CTRL_INIT, NULL);
+
+	eventfd = kvm_new_eventfd();
+	kvm_irqfd(vm, 0, eventfd, 0);
+	kvm_irqfd(vm, 0, eventfd, KVM_IRQFD_FLAG_DEASSIGN);
+	close(eventfd);
+	close(gic_fd);
+	kvm_vm_free(vm);
+}
+
 void run_tests(u32 gic_dev_type)
 {
 	pr_info("Test VGICv5 and GICv3 ITS model mismatch\n");
 	test_vgic_v3_its_with_vgic_v5();
 
+	pr_info("Test VGICv5 irqfd resampling capability\n");
+	test_vgic_v5_irqfd_resample_cap();
+
 	pr_info("Test VGICv5 address attrs\n");
 	test_vgic_v5_addr_attrs();
 

-- 
2.34.1


