Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87425606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TDOVjLZL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=biS2mcyB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i22lKNDAWw9HnSByxO8ONsa7jAmpipJIFAoDWnMlWFY=; b=TDOVjLZLGa5AK6
	w9ptmCEhARo9CYuoY4rYJAL4x1kG9IlcrCUqJvtPvczMwu0eAz9wjAaVx8ct3E1IvKrXy+yElF6sq
	lCX2H7A9xGRNu7VYvcslLPsuz76l/K3Gp1GOkLj8xSvZyOip2baAeakEi3mI9XxxuI4I+aivApq3P
	Tqen3Skvrq2G0ZWb7jp/v7vcV/TTnDeom0OV7qhNnJBZxpp1R1svSucgGQOcwDndW93Tq27qYpaX0
	XFlzOQ0u6O2NXZWPHpMAvIfW64NR/N7GlquOf0OgfVEW9YqDOL0DJIBqYErPTqIDSshIF+049d2WD
	2KWHnKyHpGdJb+7Bd9nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4US-00000005IvG-0C7q;
	Mon, 30 Nov 2026 16:44:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4Td-00000005ILe-0KF3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:43:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8883F62219;
	Mon, 30 Nov 2026 16:43:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9DA81F00923;
	Mon, 30 Nov 2026 16:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796057020;
	bh=i22lKNDAWw9HnSByxO8ONsa7jAmpipJIFAoDWnMlWFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=biS2mcyBBWRZneHHATwRq7GYn+Cg5y86/rrbYHlyjFFh1L8XiLwJl88fBoHpcyQ/y
	 kU1N3J/hBs5qwccMWFbqkGBndoYNkoy1xFDJtNFwiubuogx1ZdH/sMPdEeaEyOSLW1
	 ifFmg8UOq9uvINHoAT0iCxxaFXzXlv2yp+xhgK/ZjQsm5KTcOATtK7lVM9QqJqBBVu
	 ErPWOv3MOOY07myHhKFB58QhhBa4lCz2r/368Et6c+gNaXaVgQ4nebM+UV1QvagNPC
	 YtBYyGKObP4DzJ6IhuhEkNEJg9BtHvqHUNkltoN6nYZo1ODLjh4Dr9F5WjdNmMf+0G
	 4rKvIyena6CIQ==
From: Mark Brown <broonie@kernel.org>
Date: Mon, 30 Nov 2026 16:35:50 +0000
Subject: [PATCH v22 09/16] KVM: arm64: Fully implement GCS in the stage-1
 walker
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-arm64-gcs-v22-9-80454edf47ea@kernel.org>
References: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
In-Reply-To: <20261130-arm64-gcs-v22-0-80454edf47ea@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>, 
 Joey Gouly <joey.gouly@arm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Shuah Khan <shuah@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Leonardo Bras <leo.bras@arm.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
 Yao Yuan <yaoyuan@linux.alibaba.com>, linux-arm-kernel@lists.infradead.org, 
 linux-doc@vger.kernel.org, kvmarm@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1739; i=broonie@kernel.org;
 h=from:subject:message-id; bh=KaY9oMJvFMJsXViTp9Ne7+frZDSR4+bs3TabqR39o+Q=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5l7dfYpIJkQjabbqseNntdaXeDhFf97/cwuYqczj4U
 OLOaKYfHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjI49kM/2y/KQRvdouM/h7A
 8GzZ9SMafvE/Lx150vRjzdwvaT031RoZGU7/61aZ8ydReqvINoaDOu/vBkYefFwbN++hbkuz6J3
 J07gA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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

When the VM exposes FEAT_GCS the GCS encoding 0b1001 grants read and
GCS access.  In the EL1&0 and EL2&0 translation regimes, DDI0487 R_VFPJF
removes all base permissions when privileged execute or GCS access
coincides with unprivileged write or GCS access.  Include it on both
sides of that check so software AT reports the same permission fault as
hardware.

Note that (as with the current code's handling of readability for GCS
pages) we don't gate anything on the guest having FEAT_GCS, this matches
the hardware behaviour if a guest uses this encoding on a host with GCS.
A guest that does not see FEAT_GCS should not be creating any pages with
GCS permissions and the effects are only visible within the guest.

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 arch/arm64/kvm/at.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 30d8f062b2c2..42180f694093 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -1128,7 +1128,7 @@ static void compute_s1_hierarchical_permissions(struct kvm_vcpu *vcpu,
 		(wr)->uwxn = (v);	\
 	} while (0)
 
-/* Similar to AArch64.S1IndirectBasePermissions(), without GCS  */
+/* Decode the read, write and execute bits of S1IndirectBasePermissions(). */
 #define set_perms(w, wr, ip)						\
 	do {								\
 		/* R_LLZDZ */						\
@@ -1222,7 +1222,7 @@ static void compute_s1_indirect_permissions(struct kvm_vcpu *vcpu,
 	wr->uov = wi->e0poe && !(up & BIT(3));
 
 	/* R_VFPJF */
-	if (wr->px && wr->uw) {
+	if ((wr->px || pp == PIE_GCS) && (wr->uw || up == PIE_GCS)) {
 		set_priv_perms(wr, false, false, false);
 		set_unpriv_perms(wr, false, false, false);
 	}

-- 
2.47.3


