Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1676D606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F3kDW2sA;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=C2UzQDIX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i9s097le7X7o/p7l1897rpsdIffDhBF9pAtnPpoLcvE=; b=F3kDW2sAds0mZuxCJjhQJ/B6j7
	0cDxdkfyPfFeIg+Tq0lAva8G6upu/wSZgAtaM0dl/oJgInlPJk2g5ICN3luUTFj7Zh7c1LlIEp6MU
	yOL2s/ldg3ilm2eNpaFBX7+RziygaxGWBFvkhTinu8HWk/Nx5fOxAAUTCzZ5Dkf+244UBBVCoUcmU
	pNnRsUBl9gG72SmY4Dj6p8LrYuf72lkKLHWryTapbNWxc6IGiSRBL+pu2XmM/CtLM9H4CY/6s+G9s
	QE5LFTEpV/Ok84OUb2m4lbhxPuFWeGezrBRDmbZo1WMXsnsFwwCDJKuAwSomQP32WS5UXmfWQjdqm
	Uru9EAtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5b4-00000007YBK-3Ebd;
	Mon, 14 Dec 2026 12:56:06 +0000
Received: from canpmsgout06.his.huawei.com ([113.46.200.221])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5am-00000007Xtu-0PWF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:55:51 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=i9s097le7X7o/p7l1897rpsdIffDhBF9pAtnPpoLcvE=;
	b=C2UzQDIXIT0jOkPaihZzDqB+nTyodb3NU45oASmJqOaFO1ifa6N5O7rbC4Dfru30aWWxDTjzX
	U/TrcGfXBs+o8VOVbYND8bsffuDOY8zSJVAZi1xdIbtobABYWU4lbjxArYdCKN3ezhAmWphV2Pm
	fK4CjURsLOVHOmGkNR3NMYQ=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vn6xDdzRhQQ;
	Mon, 14 Dec 2026 20:54:09 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id EBECC4058B;
	Mon, 14 Dec 2026 20:55:41 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:55:41 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v11 5/9] arm_mpam: Map resctrl RMIDs onto the request PARTIDs
Date: Mon, 14 Dec 2026 20:55:43 +0800
Message-ID: <20261214125548.532139-6-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214125548.532139-1-ruanjinjie@huawei.com>
References: <20261214125548.532139-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_045548_485223_257ED5F6 
X-CRM114-Status: GOOD (  23.56  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current RMID encoding assumes one PARTID per CLOSID, which limits
the number of monitoring groups to the CLOSID count. With the extra
request PARTIDs, make the RMID a flat monitoring index.

When those PARTIDs are active, the task's PARTID and PMG are derived
from the RMID by modulo division; otherwise the legacy 1:1 mapping is
kept. No functional change yet, as resctrl_using_extra_partids is false.

The allocator picks a free RMID for a CLOSID by comparing the index
the free RMID has with the index it would have with the requesting
CLOSID. With the flat monitoring index the encoded values no longer
depend on the CLOSID, so the comparison accepts every free RMID, and
the allocator hands a control group an RMID that belongs to another
control group's request PARTIDs. Compare the CLOSID the free RMID was
decoded with instead: x86, where the RMID is independent of the
CLOSID, keeps taking the first free RMID.

Cc: James Morse <james.morse@arm.com>
Cc: Ben Horgan <ben.horgan@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>
Cc: Fenghua Yu <fenghuay@nvidia.com>
Suggested-by: James Morse <james.morse@arm.com>
Link: https://lore.kernel.org/all/2944b506-a462-42f8-95cf-404241fb27f0@arm.com/
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10 -> v11:
- Translate a request PARTID to its internal PARTID before halving it
  for CDP.
- Replace the resctrl_arch_rmid_idx_match() arch hook of v10 and the
  allocator's index comparison with a comparison of the CLOSID the
  free RMID was decoded with.
---
 drivers/resctrl/mpam_resctrl.c | 60 ++++++++++++++++++++++++++++------
 fs/resctrl/monitor.c           | 14 +++-----
 2 files changed, 54 insertions(+), 20 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 2860ddd94440..199869016b56 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -62,6 +62,9 @@ static DEFINE_MUTEX(domain_list_lock);
  */
 static bool cdp_enabled;
 
+/* If resctrl is leveraging extra request PARTIDs for monitoring. */
+static bool resctrl_using_extra_partids;
+
 /*
  * We use cacheinfo to discover the size of the caches and their id. cacheinfo
  * populates this from a device_initcall(). mpam_resctrl_setup() must wait.
@@ -279,8 +282,26 @@ u32 resctrl_arch_system_num_rmid_idx(void)
 	return (mpam_pmg_max + 1) * (mpam_partid_max + 1);
 }
 
+/*
+ * The monitoring group and PMG a flat RMID maps onto. The group's
+ * request PARTID is the group index, or the (data, code) pair of
+ * request PARTIDs 2*grp and 2*grp+1 with CDP.
+ */
+static u16 resctrl_rmid_to_grp(u32 rmid)
+{
+	return rmid / (mpam_pmg_max + 1);
+}
+
+static u8 resctrl_rmid_to_pmg(u32 rmid)
+{
+	return rmid % (mpam_pmg_max + 1);
+}
+
 u32 resctrl_arch_rmid_idx_encode(u32 closid, u32 rmid)
 {
+	if (resctrl_using_extra_partids)
+		return rmid;
+
 	return closid * (mpam_pmg_max + 1) + rmid;
 }
 
@@ -301,21 +322,32 @@ static void resctrl_closid_rmid_to_partid_pmg(u32 closid, u32 rmid,
 					      u32 *partid_d, u32 *partid_i,
 					      u8 *pmg_d, u8 *pmg_i)
 {
+	u16 grp = closid;
+	u8 pmg = rmid;
+
 	WARN_ON_ONCE(closid > U16_MAX);
-	WARN_ON_ONCE(rmid > U8_MAX);
+	WARN_ON_ONCE(!resctrl_using_extra_partids && rmid > U8_MAX);
 
+	/*
+	 * With the extra request PARTIDs the task's PARTID and PMG come from
+	 * the flat RMID, which is the monitoring group's index.
+	 */
+	if (resctrl_using_extra_partids) {
+		grp = resctrl_rmid_to_grp(rmid);
+		pmg = resctrl_rmid_to_pmg(rmid);
+	}
+
+	/*
+	 * When CDP is enabled, resctrl halves the closid range and we use
+	 * odd/even partid for one closid.
+	 */
 	if (!cdp_enabled) {
-		*partid_d = *partid_i = closid;
-		*pmg_d = *pmg_i = rmid;
+		*partid_d = *partid_i = grp;
 	} else {
-		/*
-		 * When CDP is enabled, resctrl halves the closid range and we
-		 * use odd/even partid for one closid.
-		 */
-		*partid_d = resctrl_get_config_index(closid, CDP_DATA);
-		*partid_i = resctrl_get_config_index(closid, CDP_CODE);
-		*pmg_d = *pmg_i = rmid;
+		*partid_d = resctrl_get_config_index(grp, CDP_DATA);
+		*partid_i = resctrl_get_config_index(grp, CDP_CODE);
 	}
+	*pmg_d = *pmg_i = pmg;
 }
 
 void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 closid, u32 rmid)
@@ -354,6 +386,14 @@ void resctrl_arch_set_closid_rmid(struct task_struct *tsk, u32 closid, u32 rmid)
 
 static bool resctrl_partid_in_closid(u16 partid, u32 closid)
 {
+	/*
+	 * Translate the request PARTID to its internal PARTID first, then
+	 * halve it for CDP. Doing it the other way round wraps the upper
+	 * odd internal PARTIDs and maps them to the wrong control group.
+	 */
+	if (resctrl_using_extra_partids)
+		partid = mpam_partid_to_intpartid(partid);
+
 	if (cdp_enabled)
 		partid >>= 1;
 
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index 9d796c55ad5a..ce21a923968a 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -236,20 +236,14 @@ bool has_busy_rmid(struct rdt_l3_mon_domain *d)
 static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
 {
 	struct rmid_entry *itr;
-	u32 itr_idx, cmp_idx;
 
 	list_for_each_entry(itr, &rmid_free_lru, list) {
 		/*
-		 * Get the index of this free RMID, and the index it would need
-		 * to be if it were used with this CLOSID.
-		 * If the CLOSID is irrelevant on this architecture, the two
-		 * index values are always the same on every entry and thus the
-		 * very first entry will be returned.
+		 * Any free RMID fits unless the RMID depends on the
+		 * CLOSID: then it must be one decoded with this CLOSID.
 		 */
-		itr_idx = resctrl_arch_rmid_idx_encode(itr->closid, itr->rmid);
-		cmp_idx = resctrl_arch_rmid_idx_encode(closid, itr->rmid);
-
-		if (itr_idx == cmp_idx)
+		if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) ||
+		    itr->closid == closid)
 			return itr;
 	}
 
-- 
2.34.1


