Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602F2606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EoCSBT3A;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=VuU5ZA80
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AF64KLSDIC137Yd0bhzGoHovIpq7/aZv9drWuM7WqGA=; b=EoCSBT3AXIVBX4
	fY6gb9SNg3hMTg8UXp3wP0HK5qcqabLEZvZhUh+d4f1iVCDl13nbcQ11lWScGJO9sEmUTDDbjQ6w+
	1s4XpI7XTz83hP+5pSw+/AL+DAtdj9IArnigPU+q7C3mrmR2u+cc3H22XxnfeAb/gPX6N4nK0xakt
	gyVckTYfVTYa0WsY8pC6+Q5Z+kNVp+fv2nRpw/53oN4/2SJKnYakS6ClujlqYfPFuEPIUC2+ET1By
	R+/vnMWkEX6Id8NWWcnAI40nJKR+XWJAvZCq7EZCpwnhuWgn5iRkZsGMWTfe55fVGkki+vKO0thmG
	VQiFf5hx0YPUPbrJnjKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWcM-00000002JTc-1lmb;
	Fri, 18 Dec 2026 11:59:22 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeWcC-00000002JOz-2ZH2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:59:13 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C96E216F3;
	Fri, 18 Dec 2026 03:59:08 -0800 (PST)
Received: from e134344.cambridge.arm.com (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id C6D6B3F99C;
	Fri, 18 Dec 2026 03:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797595151; bh=3nXin9Znyz6HlZaU0+KdsdUjAjXouUvuWJW6aPt2ETY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VuU5ZA80ZuDaQCG0Ca0ydLFSsaaYBC/QSaedphmY90x0ts0PgiKejw0+aUr7HXEvp
	 /XAIzu1ZqayxO0xIQnLWAzJexqkw8Tg1wbEhqk8GgbxkxOuVheIkF5iXMIzWQoLeJ0
	 YKGidO0MFZNFCJvY3UGOruwqsIhtDdoi8BU1vG5Q=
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
Subject: [PATCH 2/2] arm_mpam: resctrl: Configure resctrl_mon::max_num_mbm_cntrs
Date: Fri, 18 Dec 2026 11:58:55 +0000
Message-ID: <20261218115855.2962497-3-ben.horgan@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218115855.2962497-1-ben.horgan@arm.com>
References: <20261218115855.2962497-1-ben.horgan@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_035912_701338_5DD32B3E 
X-CRM114-Status: GOOD (  10.83  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

resctrl now expects the architectural code to tell it the maximum number of
mbm counters that are supported independent of configuration in
resctrl::max_mbm_cntrs. When CDP is enabled for any resource the number of
mbm counters from the point of view of resctrl is half that of when CDP is
disabled everywhere as each monitor group requires two hardware counters.

Set resctrl_mon::max_num_mbm_cntrs to the number of hardware bandwidth
counters.

Fixes: 779cfd653168 ("arm_mpam: resctrl: Pre-allocate assignable monitors")
Signed-off-by: Ben Horgan <ben.horgan@arm.com>
---
 drivers/resctrl/mpam_resctrl.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5468367776e2..57e960e44648 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -181,9 +181,11 @@ static void mpam_resctrl_monitor_sync_abmc_vals(struct rdt_resource *l3)
 	if (!mon->assigned_counters)
 		return;
 
-	l3->mon.num_mbm_cntrs = mon->class->props.num_mbwu_mon;
+	l3->mon.max_num_mbm_cntrs = mon->class->props.num_mbwu_mon;
 	if (cdp_enabled)
-		l3->mon.num_mbm_cntrs /= 2;
+		l3->mon.num_mbm_cntrs = l3->mon.max_num_mbm_cntrs / 2;
+	else
+		l3->mon.num_mbm_cntrs = l3->mon.max_num_mbm_cntrs;
 
 	/*
 	 * Continue as normal even if enabling cdp causes there to be
-- 
2.43.0


