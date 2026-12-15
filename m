Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AA5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 16:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cnbbZNiQ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ceI/9WVy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=usA5y4PWzAN05WzTUHMueU8RhC6nroAfcO7Pb7atUMc=; b=cnbbZNiQmsjvpmJ+5g73iyg/M2
	7VVKbNFsZzd/mtS4hbUzpg/4or2rb9i/z/1209QkJXAuKCCRe/wEWwdtnqNpy8H8LjOCfO+gABlx7
	k9e5W60H1qWNEToWbrlkVSljp63hae+IYHakWQOHd3Ybpzi4T/Sr6YTSr/aYh8NYeD9u9Fw6o8Cbm
	rlrCRqyzmup8mQ7Fbj89Rh+DO+iygEt2Yk8CmCh5OKFo8zG1CJi777gEVtIbxWCx529cTPq1suOZT
	7aDdAAiAZTkkiKyD1+dWaFMT2rtWcbQA2ytXxdlb+52rOexTZfO6M5BjGOciDVkELn0iP1BoHmSSz
	CNNzwIrA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV5P-0000000B8Da-1IQ6;
	Tue, 15 Dec 2026 16:09:07 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdV5N-0000000B8Ch-09R2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 16:09:06 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D7D75497;
	Tue, 15 Dec 2026 08:08:59 -0800 (PST)
Received: from gentoo-vm (kajpuc01-mac-mini.manchester.arm.com [10.33.9.44])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 48F483F632;
	Tue, 15 Dec 2026 08:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797350942; bh=kL1id6KmI6cV8pOFKZ/rC5e6/V+9uSiUQm/d/D+Hmbk=;
	h=From:To:Cc:Subject:Date:From;
	b=ceI/9WVyfkXPLjDD/UFCQonh8KPepKage+uuHbtGQ6JZuPHHNIZkv2wNhCsU7zhlG
	 H924itAqrVSz3ApXZnWqRi+Gty08kvdaN567tfCb1H35yLob4nVyF/+j/6C5YtzeOg
	 Q0oGIrO9j0ZkVyv3BBmw/IP4QkdpuYqbyR/Z6X3s=
From: Kajetan Puchalski <kajetan.puchalski@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Kajetan Puchalski <kajetan.puchalski@arm.com>,
	stable@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [PATCH] KVM: arm64: nv: Apply L1's ECV trapping at L2
Date: Tue, 15 Dec 2026 16:08:25 +0000
Message-ID: <20261215160825.947831-2-kajetan.puchalski@arm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080905_114162_87E8E456 
X-CRM114-Status: UNSURE (   7.84  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We expose ECV to guest hypervisors, but currently do not respect their
virtual EL1TVT and EL1TVCT settings. Consequently, a guest hypervisor
can request timer traps, enter L2 and have the traps not materialise.

Consider the relevant virtual bits when deciding whether to set their
respective hardware traps, as per DDI0487M.d D24.10.2.

Cc: stable@vger.kernel.org
Fixes: 8b0b98ebf34d ("KVM: arm64: Advertise FEAT_ECV when possible")
Signed-off-by: Kajetan Puchalski <kajetan.puchalski@arm.com>
---
 arch/arm64/kvm/arch_timer.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/arch_timer.c b/arch/arm64/kvm/arch_timer.c
index b2c5ba499aa5..f7eb93c9ee74 100644
--- a/arch/arm64/kvm/arch_timer.c
+++ b/arch/arm64/kvm/arch_timer.c
@@ -848,6 +848,9 @@ static void timer_set_traps(struct kvm_vcpu *vcpu, struct timer_map *map)
 	if (is_nested_ctxt(vcpu)) {
 		u64 val = __vcpu_sys_reg(vcpu, CNTHCTL_EL2);
 
+		tvt |= (val & CNTHCTL_EL1TVT);
+		tvc |= (val & CNTHCTL_EL1TVCT);
+
 		/* Use the VHE format for mental sanity */
 		if (!vcpu_el2_e2h_is_set(vcpu))
 			val = (val & (CNTHCTL_EL1PCEN | CNTHCTL_EL1PCTEN)) << 10;
-- 
2.56.1


