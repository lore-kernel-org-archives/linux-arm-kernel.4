Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B651606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HLshojaJ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Pjk2q1X4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CQcZW5BHoCa8c3vcJKY1RUYPfAdjAwFsABVoTu9FSmY=; b=HLshojaJjKRykT
	zIRWAZRrCgltLh0cMgP9teTLypw5N6qJ8rES3b9ggON0UNRWudGvWcUqVgS8160f+ov2aej5kB+U8
	AYg9wIfBfmlNmX5p6CQCaMhrsS97tmWJzmfPvPPTzNpOKG66A2tA0csocoZHq6/Yj4HI0qPIIaOTF
	DzP4nLRCGjSBRCqi2oRgCwgFy4PsVdBBHF6CTuTt2x7N+LbfeSWwgex/+3P5b7OwfV0rpNmJC9mMz
	nVGMRmRA6R+7nOjWwZhxWqTvKyu8+nUifOO9pTI2GuEvTv6sC+kdbmR8E/mv47yoC9kS/WU6sev/w
	S3F6Z+52xaLy64UpHWYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayR2-00000009iIp-44E7;
	Tue, 08 Dec 2026 16:53:01 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayQj-00000009iAi-0WLe
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:52:50 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D8D201477;
	Tue,  8 Dec 2026 08:52:37 -0800 (PST)
Received: from LeoBrasDK.cambridge.arm.com (LeoBrasDK.cambridge.arm.com [10.2.212.21])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 81F263F86F;
	Tue,  8 Dec 2026 08:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796748760; bh=slrkU/Jv4lNsYtaoa4RVo4LqdCA7DlH6qrOwEqa+D38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Pjk2q1X4357vJFb4Ib8FitZCUyiXS78JrO7tIQoIf6fZVR0M8Om+g3bWQprr1dmVG
	 JLKpG/s6e5HlhAuYk2+0Wf7jb2Ab+gP4lpivih9AImdUS6LWohfDV3PhaQsevpgetj
	 D9vBK4/0nz8bxZ2WJfkU9fZ2MQF/GbzDy/5Q0He8=
From: Leonardo Bras <leo.bras@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Leonardo Bras <leo.bras@arm.com>,
	Xuheng Li <xuheng@cs.columbia.edu>
Cc: linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [PATCH v5 3/3] KVM: arm64: Make stage2_split_walker() skip unnecessary walks
Date: Tue,  8 Dec 2026 16:50:45 +0000
Message-ID: <20261208165047.3499840-5-leo.bras@arm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208165047.3499840-2-leo.bras@arm.com>
References: <20261208165047.3499840-2-leo.bras@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1281; i=leo.bras@arm.com; h=from:subject; bh=slrkU/Jv4lNsYtaoa4RVo4LqdCA7DlH6qrOwEqa+D38=; b=owGbwMvMwCX2pizjszvTwvWMp9WSGLIlTFNsHVyuXOeN3TzldliF5k/ju70ajvorLriKq5yqO X2gXliho5SFQYyLQVZMkUX20fxVPN+nZBy58mMBzBxWJpAhDFycAjARqWyGf1pm+5v2zNc6WFjT XpT6QWujhPZL4RDv3vJprlEz3+1eb87IsGjzUYPumIK6D0znb0sv1kgXfJURGM9V3cO04NvRfQn yTAA=
X-Developer-Key: i=leo.bras@arm.com; a=openpgp; fpr=36E6C95AE0F111CC5B6F4D2E688C33F8A0C5B0C5
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_085246_240988_94B07689 
X-CRM114-Status: GOOD (  11.14  )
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, when splitting, all the child nodes will be walked, with the
walker just returning earlier if there is nothing to do. This means all
pagetable entries in the splitting range get a callback from the walker
function, even if it was an KVM_PGTABLE_LAST_LEVEL entry.

Optimize splitting by skipping all KVM_PGTABLE_LAST_LEVEL entries, as they
are already the smallest block size and can't be split any further.

Signed-off-by: Leonardo Bras <leo.bras@arm.com>
---
 arch/arm64/kvm/hyp/pgtable.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/pgtable.c b/arch/arm64/kvm/hyp/pgtable.c
index f87006eb903f..bd59445f782f 100644
--- a/arch/arm64/kvm/hyp/pgtable.c
+++ b/arch/arm64/kvm/hyp/pgtable.c
@@ -1583,11 +1583,12 @@ static int stage2_split_walker(const struct kvm_pgtable_visit_ctx *ctx,
 int kvm_pgtable_stage2_split(struct kvm_pgtable *pgt, u64 addr, u64 size,
 			     struct kvm_mmu_memory_cache *mc)
 {
 	struct kvm_pgtable_walker walker = {
 		.cb	= stage2_split_walker,
-		.flags	= KVM_PGTABLE_WALK_LEAF,
+		.flags	= KVM_PGTABLE_WALK_LEAF |
+			  FIELD_PREP(KVM_PGTABLE_WALK_SKIP_LAST_LEVELS, 1),
 		.arg	= mc,
 	};
 	int ret;
 
 	ret = kvm_pgtable_walk(pgt, addr, size, &walker);
-- 
2.56.1


