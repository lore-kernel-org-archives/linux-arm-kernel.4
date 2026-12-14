Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A85606A6AC
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zjCagYlO;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=F+DIclSd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3y8YZoxYxVKzJtKwDQByqxmBSfaJNN1Xu9OYH3MRczc=; b=zjCagYlOj4yook/Ms+l6CqiH90
	8pnQNndGlDnxw3O/OUpjQc2JhpoTJcpf7rN2EwugCuujHsFe6u/d8jexaJ/UnmFAG/qSEnIX1IWqC
	rWzN7qT2nG+GuwQbrZl1/+/PjJJB1LtiIuW7ghA9vo90z0Mrnhxw0rAJKAaas32M2NXlsnl70tH81
	vn052SHduTsr6VCNZc3HeiNAtBaYAKdKvPH+BmFD+6IcNh2+PVZFWd6PdSsg6b9dydotaHympQBZv
	bGTbSjq5Cxd//LLnOiGV6IKfOJCb+n9Ov4tofEHVL4mEvCaudhUtiRv1ScYsr7H5b6r1SI+pym352
	CSs4vpZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5an-00000007Xxs-2DKc;
	Mon, 14 Dec 2026 12:55:49 +0000
Received: from canpmsgout10.his.huawei.com ([113.46.200.225])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5aj-00000007Xu1-2OEZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:55:48 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=3y8YZoxYxVKzJtKwDQByqxmBSfaJNN1Xu9OYH3MRczc=;
	b=F+DIclSdW2gAVhz0e9d8rlSKqN6NMxXopvDR5tiDPfzjCTQ8g5C1dqvKqJG51QwXzsRAoTrrY
	o0li9T/urLgwyMFoUGyzh5ekeC1YQigNrPyNuF79AQq9W+zkXmX4hDHfRfUZV1Phkt+oQe7KYnY
	htxMJqXo6SsAAwliMo6HPhc=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vq6sxdz1K9C2;
	Mon, 14 Dec 2026 20:54:11 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 21EEA40586;
	Mon, 14 Dec 2026 20:55:43 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:55:42 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v11 6/9] arm_mpam: Identify the non-aliasing controls
Date: Mon, 14 Dec 2026 20:55:45 +0800
Message-ID: <20261214125548.532139-8-ruanjinjie@huawei.com>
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
X-CRM114-CacheID: sfid-20261214_045546_954514_69DDCF70 
X-CRM114-Status: GOOD (  12.17  )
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

A non-aliasing control can't be presented by writing the same value to
several PARTIDs, because its value is additive. This will be used to
decide whether the extra request PARTIDs can be used for monitoring.

A control that aliases shares the resource, so the same value in each
PARTID keeps its meaning. PARTIDs that narrow onto one internal PARTID
are configured as one.

Cc: James Morse <james.morse@arm.com>
Cc: Ben Horgan <ben.horgan@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>
Cc: Fenghua Yu <fenghuay@nvidia.com>
Suggested-by: James Morse <james.morse@arm.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10 -> v11:
- Record why priority is an aliasing control with the spec references
  (IHI 0099 9.6.15 and 5.2.10), and why proportional stride is not
  (v8 review).
---
 drivers/resctrl/mpam_internal.h | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 4873baf581de..40742634ac42 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -277,6 +277,35 @@ struct mpam_props {
 #define mpam_set_feature(_feat, x)	__set_bit(_feat, (x)->features)
 #define mpam_clear_feature(_feat, x)	__clear_bit(_feat, (x)->features)
 
+/*
+ * A non-aliasing control (e.g. a cache capacity) can't be presented by
+ * writing the same value to several PARTIDs: its value is additive, two 50%
+ * values add up to 100%. An aliasing control (e.g. a cache portion bitmap)
+ * shares the resource, so the same value written to each PARTID keeps its
+ * meaning.
+ *
+ * Priority is aliasing: MPAMCFG_PRI holds a priority value applied to the
+ * requests attributed to the selected PARTID (IHI 0099 9.6.15). Priority
+ * resolves conflicting requests but "does not directly affect the allocation
+ * of memory system resources" (5.2.10), so two request PARTIDs with the same
+ * priority are peers. Writing the same priority to every request PARTID of a
+ * control group doesn't make the group's requests any more important than
+ * one PARTID with that priority.
+ * Proportional stride is not aliasing: it divides bandwidth between the
+ * PARTIDs, so duplicating a stride changes each PARTID's share.
+ */
+static inline bool
+mpam_props_has_non_aliasing_controls(const struct mpam_props *props)
+{
+	return mpam_has_feature(mpam_feat_mbw_max, props) ||
+	       mpam_has_feature(mpam_feat_mbw_min, props) ||
+	       mpam_has_feature(mpam_feat_mbw_prop, props) ||
+	       mpam_has_feature(mpam_feat_cmax_cmax, props) ||
+	       mpam_has_feature(mpam_feat_cmax_cmin, props) ||
+	       mpam_has_feature(mpam_feat_cmax_cassoc, props) ||
+	       mpam_has_feature(mpam_feat_cmax_softlim, props);
+}
+
 /* Workaround bits for msc->quirks */
 enum mpam_device_quirks {
 	T241_SCRUB_SHADOW_REGS,
-- 
2.34.1


