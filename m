Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D3C606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B3Gn+YlF;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=cdc6c5s/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2JecxgIMROBb0XkNYMvFTvfEePcycJpAzSEpbw+73eI=; b=B3Gn+YlFdxovL5GU8u/Pb/8Nk1
	PMRKWQxapTtLznsaJQV8J+rH+6wGrY7pAJV685jZp/aJjLIT/lD1bkaPjdfKxQp8JKaokuh+6TDDI
	o+jNP6Xg5CwOGZVz4XjpzhtXZdQoZG2NTYk2ZKCpml4BpufoOzsjxtS61zcWPoqHovkLsLyghpW9v
	IdvJTuWkZ7i5jQ4KpWQh7WFu8vjLxzuzfep2Hiq1UM6r2+87Sr1iHUkyKtXjGOnP+3ud77d++jSRo
	TUhfVEVpqnp+CuvtSGsu3ZnEcIyZfhM1eYSdEyz2ZnksIAQuMdFUiBVg/j1F8tayBCMbmTkhzoA2E
	2El3TwzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWcM-00000002JTm-2Aii;
	Fri, 18 Dec 2026 11:59:22 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWcA-00000002JNY-1UVn
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:59:14 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B6468143D;
	Fri, 18 Dec 2026 03:59:04 -0800 (PST)
Received: from e134344.cambridge.arm.com (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id AB7D23F632;
	Fri, 18 Dec 2026 03:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797595147; bh=L293haUQywL65znIyTiX5bhVWHCOCVqPwOQU7qFgPIM=;
	h=From:To:Cc:Subject:Date:From;
	b=cdc6c5s/WSPGjod3sfwWRw4WSVwREY5aok/gMqsVFmdIdyOLOXa69/gqJSpW54mp6
	 MiIkzR7URISBx8d4NimgOTeVXJXBG7xpkVaHc2s6ynuJyskpJDAmy6M4hqFYZFrAJq
	 J2Xm/P4nZ1lhCOhRl2W97fpfIoQy3GVJfXwNi2t8=
From: Ben Horgan <ben.horgan@arm.com>
To: ben.horgan@arm.com
Cc: tony.luck@intel.com,
	reinette.chatre@intel.com,
	x86@kernel.org,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	fenghuay@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 0/2] arm,x86,fs/resctrl: Fix out of bounds access when using MPAM, CDP and mbm cntrs
Date: Fri, 18 Dec 2026 11:58:53 +0000
Message-ID: <20261218115855.2962497-1-ben.horgan@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035910_575492_7D844560 
X-CRM114-Status: UNSURE (   7.40  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Yet another problem caused by MPAM's emulation of CDP.  This time
related to the number of mbm cntrs allocated. This is in a similar
spirit to Jinjie's fs/resctrl: Fix some resctl bugs related to mpam [1].

The two patches belong together so I expect that it would be best for
this to go via tip.

The related sashiko bug[2] can't be hit as mbm_cntr_free_all() is not
reachable from MPAM code.

[1] https://lore.kernel.org/lkml/20261217080816.1253135-1-ruanjinjie@huawei.com/
[2] https://sashiko.dev/#/bug/linux-c1dec21e-e8c9-4f9f-9d5c-8ce1a68cf9ee

Ben Horgan (2):
  x86,fs/resctrl: Introduce resctrl_mon::max_num_mbm_cntrs
  arm_mpam: resctrl: Configure resctrl_mon::max_num_mbm_cntrs

 arch/x86/kernel/cpu/resctrl/monitor.c | 1 +
 drivers/resctrl/mpam_resctrl.c        | 6 ++++--
 fs/resctrl/monitor.c                  | 2 +-
 fs/resctrl/rdtgroup.c                 | 2 +-
 include/linux/resctrl.h               | 2 ++
 5 files changed, 9 insertions(+), 4 deletions(-)

-- 
2.43.0


