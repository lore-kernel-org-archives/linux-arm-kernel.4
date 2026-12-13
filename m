Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D493606A69E
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wU+eZfSm;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mTdH8AMV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RntB3NryAVXd8qbKp+kFC4HBtdVe7BL0T5pryn0VUvw=; b=wU+eZfSmnN4ewY
	/gEO9dPtKAQC0pPRQy2Ww/Bp8XA7kK4mQDQet6o9sTjVP/RlBSSO1K1OwKwMK6xfpI17Y4YRp2DMp
	ZPliOvnAbG63k4A0xAoVRVc/tyylL+smBd7URQ/UiuIVRW05XJePwuFVyLn0dBCem37R9ixlUVWbK
	7RRHHo0J8XaQocMPdS59gk2t8bciJbilOalLq3om3DjgBfGSVyvZ6zXd/LZummERtQSvAPfhPEXy7
	LzCh6uZX3QVoL7UsrqOWakgG8+VnBCPcj1UYQeHMiR8mUq71uH3q+eHOw9RB0Y4rkW96pD2daEvZM
	0kA+xCJla0hY7mrDMpdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSH-00000004WRl-2hQE;
	Sun, 13 Dec 2026 10:05:21 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRc-00000004VT6-3hn8
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:42 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C465B1476;
	Sun, 13 Dec 2026 02:04:36 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DAC893F959;
	Sun, 13 Dec 2026 02:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797156279; bh=9mdVNpseBXdZAv1wPOUYmpdj0usU8CjczN33G+0IO2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mTdH8AMVXMgQxk1jiQVoD95wmsxpxWwKz+8M5bK++ONHuSYFBNmIp4z5KFJtiaAx1
	 XOWV/9MjjkM77hftyIwRQOfNydkHkaobxKzW+/25tEuHg4TczrpwnwYKwYAOJQIFQz
	 NNXtRLDyHSmXMP35MGtoyrRfSlQ7rqHnSqQ3w9bA=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH v3 2/3] KVM: arm64: gic-v5: Leave WFI on an IRS reload request
Date: Sun, 13 Dec 2026 10:00:42 +0000
Message-Id: <20261213100043.741587-3-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261213100043.741587-1-justin.he@arm.com>
References: <20261213100043.741587-1-justin.he@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020440_984096_3D226D07 
X-CRM114-Status: UNSURE (   8.58  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A vCPU entering WFI with the IRS disabled does not request a doorbell.
Enabling the IRS on another vCPU wakes the thread, but the block loop
can put it back to sleep with the reload request still pending.

Let a vCPU in WFI leave the block loop on KVM_REQ_RELOAD_GICv5. Test
the request here and leave it for check_vcpu_requests() to consume.

Fixes: 0829416d816e ("KVM: arm64: gic-v5: Set IRICHPPIDIS based on IRS enable state")
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/arm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index a148e80d0aef..6b5587330ae7 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -966,6 +966,10 @@ int kvm_arch_vcpu_runnable(struct kvm_vcpu *v)
 {
 	bool irq_lines = *vcpu_hcr(v) & (HCR_EL2_VI | HCR_EL2_VF | HCR_EL2_VSE);
 
+	/* Leave WFI to reload the vPE after an IRS enable change. */
+	if (vcpu_get_flag(v, IN_WFI) && kvm_test_request(KVM_REQ_RELOAD_GICv5, v))
+		return vcpu_can_run(v);
+
 	irq_lines |= (!irqchip_in_kernel(v->kvm) &&
 		      (kvm_timer_should_notify_user(v) ||
 		       kvm_pmu_should_notify_user(v)));
-- 
2.34.1


