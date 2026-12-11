Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B395E606A688
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 09:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PqIW0+TR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TuWUgQ9e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+ru1dUY/97LP9lWYwjpZIqwKJoxXplcy4RkKaqU3XoM=; b=PqIW0+TReFVux5tYrfWeEScLJS
	zmtui8ul29FHPHps1qb2e80RYsXrYgW1g98+E6i9zNztD/H0VxdMv1GyeS+/ySUszl2m4Peef7wT5
	QxYlpbYLm8ohAA8TE6Lx20WAekKqF5GPf7I9y3kW4vm6wry4LYXIs2cvKuPxwgdgUJ+RC9cEiEfS1
	KVNjZaJAtYQgwkgwIUuxM4i75MJVAPGVew2n0DPZVhLi0M2Yy0Zsa+/spMVkjCOBIDU2jlLUO2A+o
	VJxaEUI52lYZFfiWcd+GY+Pj0QjckrQIbgIVbOIiInbBlCa+y6G7f/bnS8bizbkrRoh6+439Ficwa
	J8Da5QWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxGa-00000000JfL-0bEb;
	Fri, 11 Dec 2026 09:50:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxGY-00000000JfC-3XOS
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 09:50:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E773060F08;
	Fri, 11 Dec 2026 09:50:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D1FB1F0092B;
	Fri, 11 Dec 2026 09:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796982613;
	bh=+ru1dUY/97LP9lWYwjpZIqwKJoxXplcy4RkKaqU3XoM=;
	h=From:To:Cc:Subject:Date;
	b=TuWUgQ9eWr4w6WO4fWZMUYNyjQ1A/aqaMjAVt9Xt5QPsz1J9kEGs6b4Pnd9ZKGRqM
	 JiK/poDcrgkhyMmLFHaKdWPTlr9KxpzKnN13CEePFMTCId80mhp5pOGoxZ5uzpHwQK
	 FQ0xiXcbpZyWgdI5txLAudWDJFHbeB37pxb0uzVxNjSTCTBy+NwBwZ8yG1QQ2ehXN3
	 PAmO7/AeTAsQWn0IVFG1nmyJ7+Bj5hfjzzsEm7FSPuqkk1iFOdtswt86G01+sUQyBT
	 7Un/kYj7qPxV7sH7K24Tc8mn+j9TkbeJmXvzB5hvI5Xwnd4qcmiQDlsjtmwSXoE24C
	 3sZZMDxf74lPg==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xbxGV-0000000A2r9-0vmR;
	Fri, 11 Dec 2026 09:50:11 +0000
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
	justin.he@arm.com,
	Dan Carpenter <dan@pereq.eu>,
	stable@vger.kernel.org
Subject: [PATCH] KVM: arm64: Revert "KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS"
Date: Fri, 11 Dec 2026 09:50:07 +0000
Message-ID: <20261211095007.2284301-1-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, justin.he@arm.com, dan@pereq.eu, stable@vger.kernel.org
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit 5651590be08a6dc7e36cbef415c8f23af1cda4d9.

Directly loading the vcpu on event injection opens a can of worm:
Nothing says that the vcpu is in a state where an exception can be
reliably injected, as it may not have been initialised yet, and
the state is essentially unknown.

The correct way to handle that is to ensure that the VM has gone
through an init phase beforehand, which is being handled by
separate changes (as per the link below).

Fixes: 5651590be08a6 ("KVM: arm64: Load the vcpu in KVM_SET_VCPU_EVENTS")
Link: https://lore.kernel.org/r/20261207142851.3709151-2-justin.he@arm.com
Signed-off-by: Marc Zyngier <maz@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/arm.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 997a920ba85fa..5ef62490f66cf 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -2013,7 +2013,7 @@ static int kvm_arm_vcpu_get_events(struct kvm_vcpu *vcpu,
 static int kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 				   struct kvm_vcpu_events *events)
 {
-	int i, ret;
+	int i;
 
 	/* check whether the reserved field is zero */
 	for (i = 0; i < ARRAY_SIZE(events->reserved); i++)
@@ -2025,11 +2025,7 @@ static int kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 		if (events->exception.pad[i])
 			return -EINVAL;
 
-	vcpu_load(vcpu);
-	ret = __kvm_arm_vcpu_set_events(vcpu, events);
-	vcpu_put(vcpu);
-
-	return ret;
+	return __kvm_arm_vcpu_set_events(vcpu, events);
 }
 
 /*
-- 
2.47.3


