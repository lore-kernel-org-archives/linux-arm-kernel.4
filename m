Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883F4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AOsLpQOG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fu4uO8K5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4BDS3eH438yvFZcdhSsWpFCcCiqE6fuzZGx4mNiVRHU=; b=AOsLpQOGirGcZdcFfQrw70hny8
	OmnOdCA66A24KQH4JyweAoi0D8fc+UcBDJJmG3o1J/MxoxVrZVP8tzu/eH5HaRhlzAwdr5XIjvR28
	bIAxEyWVUsZkckl/gu/CBzLkxV7zDoJuOHu4ZK+EUR7iQPV4+KKrzXG27wzsHpD9/fU1XyTx6ySZp
	KiAMy3lVbx3hldOAWWT0hPUf9lnUyElu4tjw8r1EwZC9a48PEIFCA+l0ahdY4QM/OQm3bu3Y69WBF
	hSHEQiNdamv6HCD5fkeJAJEJfEPD8O/Z6JX0m+4BQXeyEpndvh47UW6X1vh2n64D0Mt9KQLILG7Wh
	xnEhAqEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY37-00000005f2b-3vGA;
	Mon, 07 Dec 2026 12:42:33 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY36-00000005f2G-2vsF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:42:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0EF4A42383;
	Mon,  7 Dec 2026 12:42:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3A281F00936;
	Mon,  7 Dec 2026 12:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647351;
	bh=4BDS3eH438yvFZcdhSsWpFCcCiqE6fuzZGx4mNiVRHU=;
	h=From:To:Cc:Subject:Date;
	b=fu4uO8K53hUJWPo1+2toui2wOu35+gQagJe1L1XdlDI0+EAsH28bDzjzJovUOBKhM
	 HG7gpFL1csYlw2VIoxKwOJAwZAXdRkWRKTrMsd5WnvfkyNMgBCaZHU+QYs/EbD0aKE
	 uH0nMrxlH+ee/eqMbYf1iPLevsqRDBIB3SO4LxmdWs5EYJZQeIEQgGGTsYeVxo4Uvt
	 9TtBCbN2Etf02/0xnT+w2WBKnUrPI7RnFeTgkwu1FgbgGlVpDCXm1RiqopE/RXuZdN
	 WmcTA3b/uMvhdu/OjEaFks0FwI5xfCOa14i4FXVfdH1fygbjPsW3osNnmVKnseVbpI
	 zN5NkokxpVggQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xaY33-000000088n6-3h3h;
	Mon, 07 Dec 2026 12:42:30 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Dan Carpenter <dan@pereq.eu>,
	stable@vger.kernel.org
Subject: [PATCH] KVM: arm64: Fix fault reporting when the walk configuration is invalid
Date: Mon,  7 Dec 2026 12:42:27 +0000
Message-ID: <20261207124227.1569755-1-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, dan@pereq.eu, stable@vger.kernel.org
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

In all cases where the parameters defining a walk are invalid, the
reported fault is at level 0, and just 0. The start level is never used.

Fix the nonsense introduced by dabf9f73fed86 ("KVM: arm64: Report faults
from S1 walk setup at the expected start level") and stick to 0.

Reported-by: Dan Carpenter <dan@pereq.eu>
Link: https://lore.kernel.org/r/awk7z5-ZlzQDqfcz@stanley.mountain
Fixes: dabf9f73fed86 ("KVM: arm64: Report faults from S1 walk setup at the expected start level")
Signed-off-by: Marc Zyngier <maz@kernel.org>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/at.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 30d8f062b2c29..9884c4afa36cb 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -422,8 +422,8 @@ static int setup_s1_walk(struct kvm_vcpu *vcpu, struct s1_walk_info *wi,
 	return -EFAULT;
 
 transfault:
-	/* Translation Fault on start level */
-	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(wi->sl), false);
+	/* Translation Fault on level 0 */
+	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(0), false);
 	return -EFAULT;
 }
 
-- 
2.47.3


