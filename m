Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F16606A686
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LAe+Ayoy;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NKBW+/Ng
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OW2hskGMa+hpFXgmzMH7k8g3RHgwvmWonmzURvMlv4U=; b=LAe+AyoyNtY6YuNA4clCdKisI4
	wDlSY14zxQgCcqOr8ddbxZDwQaSxxhkiqVAPyzBzyzFki6kjBR8hUdhc4FmXL0rcU52MNOOSr74Og
	uT4QJLv7hQUOjiWY0n4f0GWpDoceYDpOeOxqu1vNXIjpz6J1fZnDbFU2NU3jlucGr9hpaO2bXUVyW
	+OUE7WVk5wG1mYHR1p8WBrpytVlwFID+fV5h8CHam4X5UJGlEdABlyjQLrADalDaXEBxQ++Ra17iY
	wtcex89MRLQv2HqhFZ8AsSpyrb6TXcZlKbiIcTA0hd4tbM4YVGZI+AkK/WnaJzQdw0//IA6uXXAtg
	0sGt5hxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacxf-00000006ngD-0NQN;
	Mon, 07 Dec 2026 17:57:15 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacxb-00000006net-1AUj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:57:13 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9278B1476;
	Mon,  7 Dec 2026 09:57:03 -0800 (PST)
Received: from e137867.arm.com (unknown [10.57.32.51])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9204C3F7B4;
	Mon,  7 Dec 2026 09:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796666226; bh=uDokor5SSoWhWERUyeSZJguuaEhwz1Yt/aXewcoSzso=;
	h=From:To:Cc:Subject:Date:From;
	b=NKBW+/NgTQ0NPmq1InGuc+j9jbfSQD+F7TY+HK9EkDtA8WyxN68jf30g+KcLhivVl
	 GTvNRU1SQQ3GE6HzJnFTyhu6HCQ2m1T1FVjRRv2iGiWXEsMy/ZDxr83n5mPMMnzTVf
	 pjd16BsnXLAnEF9QAi2XypIpVSjKOK/+aE6ncZpA=
From: Ada Couprie Diaz <ada.coupriediaz@arm.com>
To: linux-arm-kernel@lists.infradead.org,
	Will Deacon <will@kernel.org>
Subject: [PATCH v2 0/4] arm64: insn: fix sysreg encodings, simplify dependent code
Date: Mon,  7 Dec 2026 17:56:47 +0000
Message-ID: <20261207175651.254449-1-ada.coupriediaz@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_095711_354126_90F87FFC 
X-CRM114-Status: UNSURE (   7.27  )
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
Cc: Mark Rutland <mark.rutland@arm.com>, Barry Song <baohua@kernel.org>, Vladimir Murzin <vladimir.murzin@arm.com>, Puranjay Mohan <puranjay@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Xu Kuohai <xukuohai@huaweicloud.com>, Lucas Wei <lucaswei@google.com>, Andre Przywara <andre.przywara@arm.com>, Mark Brown <broonie@kernel.org>, Marc Zyngier <maz@kernel.org>, Tejun Heo <tj@kernel.org>, Oliver Upton <oupton@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

This series cleans up errors and duplication in the system register
encodings used in the insn framework, coming out of the discussion in [0].
See [v1] cover letter for more details.

This is a small v2 rebasing on for-next/sysreg and the small fixes
pointed out by Vladimir.

Thanks,
Ada

Based on commit 9d3009259f0aa ("arm64/sysreg: Define TRBSR_EL1.EC
event classes") (for-next/sysreg)

Changes in v2:
 - Include Reviewed-by tags
 - Prefix the macro function with __ for consistency (Vladimir)
 - Small fixes in patch 2 and 4 commit messages (Vladimir)

[0]: https://lore.kernel.org/r/20260928133034.243541-1-ada.coupriediaz@arm.com
[v1]: https://lore.kernel.org/r/20261016164648.251258-1-ada.coupriediaz@arm.com 

Ada Couprie Diaz (4):
  arm64: sysreg: generate TPIDR, SP and DAIF encodings
  arm64: insn: fix system register inconsistencies
  arm64: insn: operate on MSR/MRS sysreg field via defines
  arm64: insn: clean-up sysregs handling

 arch/arm64/include/asm/insn.h          | 41 ++++++++++----------------
 arch/arm64/include/asm/sysreg.h        |  8 -----
 arch/arm64/kernel/probes/decode-insn.c |  2 +-
 arch/arm64/lib/insn.c                  |  8 ++---
 arch/arm64/tools/sysreg                | 37 +++++++++++++++++++++++
 5 files changed, 57 insertions(+), 39 deletions(-)


base-commit: 9d3009259f0aa0fe2179f5e09c9c6fc5e4560a0d
-- 
2.43.0


