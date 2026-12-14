Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256CB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ewrg+E9c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H65JX3HA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LQkd60TQRmAJkmk5Uu86k561oPiq7BnwesoNhBkcdKA=; b=ewrg+E9cC7JrSJ+pZ+gbAE13n2
	XCGQX/Mpq36W0XG4iBOLucV6aChIfBmoZRVFRmZzv3r7vmSo5JoZWOC8XhexR2EBhvLU14CW4ZUGp
	WAIKnF0c5Wh++p4tieGHFxiNUhl17Rl67qocWpWqN8K+f3wITdP+DJ68yeDX4h8QfvqDURdN96+HT
	urPGNxkEzTxC+07LAnPXouVxC2KkEiovY6crpG5D1JVoI71nSC/gQl7pekU/0zY0p+ThLGd5s34nI
	r8yKMeI3bh6POx5CqWENP1/nA9aBqIF9BbN45iB92Xxkzm//r9WCVv3r+qEyN8DpIbSd6MWs2z6od
	mx0gbjBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd76O-00000007ptb-3vLs;
	Mon, 14 Dec 2026 14:32:32 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd76N-00000007psx-3JT5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:32:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8A217413BF;
	Mon, 14 Dec 2026 14:32:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ABF01F00936;
	Mon, 14 Dec 2026 14:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258751;
	bh=LQkd60TQRmAJkmk5Uu86k561oPiq7BnwesoNhBkcdKA=;
	h=From:To:Cc:Subject:Date;
	b=H65JX3HAaPyWG3e6C535FWvlq1OX1eRbILuTk2Ip7HB7Z5xTdpDQHb9ykhAzyOOms
	 KyN7iRVz5VTXjVx0H4q5MT9s1Jo9/eFEcJLEvK7VPJ7sYL4ByZ51Z29eu2vur0lCVi
	 jXUHV+iajiABHTyMdJikk4wAzmzdhfBy5K/zp9s/alLe7DDb8c8BCpQTdvuPPzuFQi
	 idiwKn8i3AY+wDse+K6iCV/u0Zvw7/TwbMihWTTi++CflaIt0jwD7wDSvjZlPRBnGA
	 ws2bnWD7rYRm6zELB5oVn1R8rfLguaxgYoB6ggoBqPrmI3iOjf0KvGTvEK1oFHkP7Y
	 ALzHqH9t6c2dg==
From: Puranjay Mohan <puranjay@kernel.org>
To: Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Puranjay Mohan <puranjay@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	James Clark <james.clark@linaro.org>,
	Kunal Pathak <kupathak@meta.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel branches are recorded
Date: Mon, 14 Dec 2026 06:32:14 -0800
Message-ID: <20261214143216.238361-1-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

BRBCR_ELx.FZP is set for every branch stack event, so the branch records
stop at the counter overflow, while the sampled IP and callchain are
taken when the interrupt is taken. Branches in between make the newest
branch record disagree with the callchain leaf.

The freeze keeps the overflow handler's branches out of the records,
which only matters when EL1/EL2 branches are recorded. With only EL0
recording enabled, neither the handler's branches nor the exception into
it and the return from it are recorded, since exception and exception
return records are only enabled together with kernel branches.

Set FZP only when the merged BRBCR value, which is shared by all events
on the CPU, enables EL1/EL2 recording. With FZP clear, BRBE is no longer
already paused when the interrupt handler calls brbe_disable(), but the
ISB in the PMCR write that follows it still orders the pause before the
records are read, so only the comment needs updating.

On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
-j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
bogus traces with the freeze, and none without it.

Suggested-by: Kunal Pathak <kupathak@meta.com>
Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
---
 drivers/perf/arm_brbe.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/perf/arm_brbe.c b/drivers/perf/arm_brbe.c
index 2ee0d8e0c5327..974707f05283c 100644
--- a/drivers/perf/arm_brbe.c
+++ b/drivers/perf/arm_brbe.c
@@ -376,7 +376,7 @@ static u64 branch_type_to_brbfcr(int branch_type)
  */
 static u64 branch_type_to_brbcr(int branch_type)
 {
-	u64 brbcr = BRBCR_ELx_FZP | BRBCR_ELx_DEFAULT_TS;
+	u64 brbcr = BRBCR_ELx_DEFAULT_TS;
 
 	if (branch_type & PERF_SAMPLE_BRANCH_USER)
 		brbcr |= BRBCR_ELx_E0BRE;
@@ -511,6 +511,10 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
 		}
 	}
 
+	/* Freeze only if the overflow handler's branches can be recorded */
+	if (brbcr & BRBCR_ELx_ExBRE)
+		brbcr |= BRBCR_ELx_FZP;
+
 	/*
 	 * In VHE mode with MDCR_EL2.HPMN equal to PMCR_EL0.N, BRBCR_EL1.FZP
 	 * controls freezing the branch records on counter overflow rather than
@@ -536,8 +540,7 @@ void brbe_disable(void)
 {
 	/*
 	 * No need for synchronization here as synchronization in PMCR write
-	 * ensures ordering and in the interrupt handler this is a NOP as
-	 * we're already paused.
+	 * ensures ordering.
 	 */
 	write_sysreg_s(BRBFCR_EL1_PAUSED, SYS_BRBFCR_EL1);
 	write_sysreg_s(0, SYS_BRBCR_EL1);

base-commit: 1fb5bfd9ccd2b50ce6476f1a6a663342b9f36ce3
-- 
2.53.1-Meta


