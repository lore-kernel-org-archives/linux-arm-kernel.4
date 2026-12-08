Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FA1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 15:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J0mac06K;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e1FeXWGC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cuh9lfYhQTX173QnJCeg1gJf1p8kSJXwaq//efn1+bg=; b=J0mac06KuvPGMEJryxCsaS0k8x
	BJWXtxibS6zr70H0v/nu5WeuLGBddZBLVieG8CIOIBMUxEfvFSiqkYiKjQaYdP756YM/wF5Js6D7z
	VCMDirlK5s1grUOe+UVQI3E2ytBquPZdoyFaLvYodeFr/elygIK9/hj52JWtXeSvRXcrB4OkT2eci
	IAeCLI00//JGu06+Ck4wujlOcKFugFi9Y5XJjTfhxde9hg/FilKYi6PtGH6ZKTh06AhlxV0mBTSh0
	F6Z/IFBBV2twSVZSUPrP3z2hSpUyXZk/4UmKaFwGN5xnRDPCwwzWhntCz6bbCmqJOTvjPGwKsVn05
	d0qdAhbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax4q-00000009OuE-03z4;
	Tue, 08 Dec 2026 15:26:00 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xax4Z-00000009Or9-0kiH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 15:25:45 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6DE601476;
	Tue,  8 Dec 2026 07:25:39 -0800 (PST)
Received: from gentoo-vm (kajpuc01-mac-mini.manchester.arm.com [10.33.9.44])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 933C23F632;
	Tue,  8 Dec 2026 07:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796743542; bh=yiGvN7Ls3CqIGD0csEmGnYZuhCuacBcXaX/fvtSNwDg=;
	h=From:To:Cc:Subject:Date:From;
	b=e1FeXWGClWe8JC+TPbUZrls6HKLdcp6rrxksUym5q+gm94wzVaaSccwjLqqUpYgbF
	 BPb5AJ1bdc7naEVloRu5X3e8yby1DphYX2rXNbTyzaZBDGlRyba/dc2sTUQLTyPyrM
	 8Klr+aZfSCIc+JiOif5E0VzfEQSttOfrWe0ixGXs=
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
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: [PATCH] KVM: arm64: Fix transfault level in setup_s1_walk()
Date: Tue,  8 Dec 2026 15:25:21 +0000
Message-ID: <20261208152521.703937-2-kajetan.puchalski@arm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_072543_699639_41F2923D 
X-CRM114-Status: GOOD (  10.31  )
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

All 6 conditions in setup_s1_walk() which result in a goto transfault
should, according to their referenced Arm ARM rules, be generating a
level 0 Translation fault as opposed to a Translation fault at the
configured starting level.

This is in contrast to the transfault label in walk_s1, which should be
generating a Translation fault at the current level.

Fix the transfault label to generate level 0 faults accordingly.

Fixes: dabf9f73fed8 ("KVM: arm64: Report faults from S1 walk setup at the expected start level")
Signed-off-by: Kajetan Puchalski <kajetan.puchalski@arm.com>
---
 arch/arm64/kvm/at.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 30d8f062b2c2..b4da308ff532 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -422,8 +422,8 @@ static int setup_s1_walk(struct kvm_vcpu *vcpu, struct s1_walk_info *wi,
 	return -EFAULT;
 
 transfault:
-	/* Translation Fault on start level */
-	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(wi->sl), false);
+	/* R_YXNYW, R_SXWGM, R_VZZSZ: Translation fault at level 0. */
+	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(0), false);
 	return -EFAULT;
 }
 
-- 
2.56.1


