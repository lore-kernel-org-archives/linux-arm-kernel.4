Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E865B606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 10:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0PLUAUDL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CW10no8C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0phzU527MtQzvo59bSnOYZ8TTa+k1lH4yQD/De5RKlQ=; b=0PLUAUDLVoR7SQ
	TmJYh4ItGqa+tBGLrE4rKv27eziGUEpKVVPwluBHcoos+1yzOBc00v8xsZhTQKHXvtJiG2Xm7Jbog
	b7mRtVhORVP4UqJMnlz+YJ5dEsc+ZI5lhUNo2cAGoS+u3RH7+KRNNCZirZR1j3OtqrEMrwz7V42xA
	CUh+wnV0ou7mWSjDC6sVZKK3Mo9TYQX0X6bThCtdeX5WKg9Yz4gG3jK/x3/7qxHc2kNEvp8R8jJk8
	EYwSoX7raAIs61AuNt/Cbw3mJRPFe91GTYNiHu1eOuXM55D5u1U4W9G9JZ4cCqz/MliYE+mxlvsPD
	M1SDgosMf9quD7Kz3Xxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnDX-00000002IGH-21n8;
	Sat, 05 Dec 2026 10:42:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnD1-00000002Ht4-3F9d
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 10:41:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7F46940BDF;
	Sat,  5 Dec 2026 10:41:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61EB31F00936;
	Sat,  5 Dec 2026 10:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467299;
	bh=0phzU527MtQzvo59bSnOYZ8TTa+k1lH4yQD/De5RKlQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CW10no8CaWlST7MUWvppXlEWZdprYw/iy/BJhIeRxZsDxxq0MU6HarbleNGwIkSSw
	 QmqkoP4i0/xUDhKiWQjmrVugpW9CA8gHtrzgNYEmZ4KE6IQ0GGZDGSz3rhSYKoWIgT
	 YBZFrBRMkJhrc7D3QciRBVhvAievdoLKUONSS0TjC91KiocDSHhNNhr9ma8PFkf8zQ
	 DansHgksL4oi2YQrHPU2QhpNY4rSD4IUFBmVvDLzqwyQwt2zbmUyMkD32EuRtWAFOe
	 Nun9tiuYfSwL844RHplUW1Vd/wj7vU3VBOMPqYUaQYlArqpOD5Xgpn6g6hu+b0hXWL
	 zNgvayaGqOMLA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnCz-00000007UT8-13yD;
	Sat, 05 Dec 2026 10:41:37 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	stable@vger.kernel.org,
	Raghavendra Rao Ananta <rananta@google.com>,
	Stefan Teodorescu <fane@google.com>,
	Damiano Melotti <melotti@google.com>
Subject: [PATCH 6.12.y 4/5] KVM: arm64: vgic-its: Add signal checks in scan_its_table()
Date: Sat,  5 Dec 2026 10:41:30 +0000
Message-ID: <20261205104132.1432014-5-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104132.1432014-1-maz@kernel.org>
References: <20261205104132.1432014-1-maz@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org, rananta@google.com, fane@google.com, melotti@google.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Raghavendra Rao Ananta <rananta@google.com>

commit 0403edd7fc1c8d1263e179e85d0e987dcc838193 upstream.

During ITS table restore (KVM_DEV_ARM_ITS_RESTORE_TABLES), scan_its_table()
walks guest RAM to restore Device Table Entries (DTEs) and Interrupt
Translation Tables (ITTs) while holding kvm->lock, all vCPU mutexes,
kvm->arch.config_lock, and its->its_lock.

Because a guest can plant valid DTEs with num_eventid_bits = 16 (size = 15,
or 65,536 EventIDs per device) pointing to zeroed/sparse ITT memory
(!lpi_id), vgic_its_restore_ite() returns +1 for each unmapped entry. This
forces scan_its_table() to scan up to 65,536 entries per device (up to
4.30B reads for a 1-level flat table or 21.48B reads for a 2-level indirect
table).

Because scan_its_table() lacks signal checks, executing
KVM_DEV_ARM_ITS_RESTORE_TABLES monopolizes the host CPU in kernel
space for tens to hundreds of seconds.

Fix this by checking signal_pending(current) at the start of the
scan_its_table() loop to allow immediate cancellation (-EINTR) if a VMM
timeout or termination signal arrives.

Fixes: 920a7a8fa92a ("KVM: arm64: vgic-its: Add infrastructure for table lookup")
Reported-by: Stefan Teodorescu <fane@google.com>
Cc: stable@vger.kernel.org
Signed-off-by: Raghavendra Rao Ananta <rananta@google.com>
Signed-off-by: Damiano Melotti <melotti@google.com>
[maz: added cond_resched() for non PREEMPT_LAZY capable versions]
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index 3a4487d3da32f..00eb391c34729 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -2155,6 +2155,9 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		int next_offset;
 		size_t byte_offset;
 
+		if (signal_pending(current))
+			return -EINTR;
+
 		ret = kvm_read_guest_lock(kvm, gpa, entry, esz);
 		if (ret)
 			return ret;
@@ -2170,6 +2173,8 @@ static int scan_its_table(struct vgic_its *its, gpa_t base, int size, u32 esz,
 		id += next_offset;
 		gpa += byte_offset;
 		len -= byte_offset;
+
+		cond_resched();
 	}
 	return 1;
 }
-- 
2.47.3


