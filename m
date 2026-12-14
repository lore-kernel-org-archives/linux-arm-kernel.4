Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6D3606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3qvMyYff;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=5OWyb6x+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S2K69556jpZ+w2qHcFfzcsXJ1rwKgp/n9Li/wFNQmNY=; b=3qvMyYff8MxNpf0RnDr8V451ID
	OVAeuQaiJlR5oZfL/nz6suRI3rJVuMR6QZ5vkhNAkq0+nICEZZD5dGhe/OxjKC2MX35J/2ai0G8jb
	KMMgL0DNZsKiiJASPeTQ6T/RbnP1xcmFWKX0szP5TAlh+w7U6jwAxcfV1k2Y5J6GYi/FF1af3q5ZJ
	obCpVsnFmwd3LAme3z9LvLu573VOD6ShGCUWb3ShOjM8UZA2evsc1rIWN43/3VzX0JG/wW1SWltIP
	NGMCLjDq9PBIAW258+RxjHR4ajoi1AqHQF9VGBdW91qeAxZ18vzKZyQd0Xn7op7elMBOngFrIqlj+
	FdjrGS1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5b3-00000007Y8J-0naa;
	Mon, 14 Dec 2026 12:56:05 +0000
Received: from canpmsgout08.his.huawei.com ([113.46.200.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5aj-00000007Xth-1F6G
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:55:49 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=S2K69556jpZ+w2qHcFfzcsXJ1rwKgp/n9Li/wFNQmNY=;
	b=5OWyb6x+tkQ+qxv8lEnrjnFor5r4IcKcDHlIxl/n+H0K7Funf4SIWtuuimUKFLGkYxUrhmztJ
	Rn1opJIttpIJIHoH25o56oR4O/jxdYOl35pORkHBZ6c2jwy4Vx4P16PieU3gWXn257Ds3K+T3wI
	newG0NoWAnIY5N19CqtMPq4=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vg1kLhzmV70;
	Mon, 14 Dec 2026 20:54:03 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 5A25340572;
	Mon, 14 Dec 2026 20:55:41 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:55:40 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v11 4/9] arm_mpam: Divide the PARTIDs between the control groups
Date: Mon, 14 Dec 2026 20:55:42 +0800
Message-ID: <20261214125548.532139-5-ruanjinjie@huawei.com>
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
X-CRM114-CacheID: sfid-20261214_045546_961413_1BC83F9C 
X-CRM114-Status: GOOD (  20.47  )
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

To program a narrowing class once per control group, the driver needs
to know which request PARTIDs belong to which group. Add a map from
request PARTID to control group.

A group's configuration is written to every PARTID that maps onto it.
Interleaving keeps the request PARTIDs below the control group count
1:1, so the reserved PARTIDs are unaffected. The map is empty until
resctrl sets one up, so the behaviour is unchanged.

Cc: James Morse <james.morse@arm.com>
Cc: Ben Horgan <ben.horgan@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>
Cc: Fenghua Yu <fenghuay@nvidia.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10 -> v11:
- Step through the request PARTIDs that map to a control group instead
  of scanning the whole range for every group.
---
 drivers/resctrl/mpam_devices.c  | 66 ++++++++++++++++++++++++++++++---
 drivers/resctrl/mpam_internal.h |  2 +
 2 files changed, 63 insertions(+), 5 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 85472da0766b..59729974a2f2 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -154,6 +154,27 @@ u8 mpam_pmg_max;
 static bool partid_max_init, partid_max_published;
 static DEFINE_SPINLOCK(partid_max_lock);
 
+/*
+ * How resctrl groups the request PARTIDs into control groups. Zero means
+ * resctrl support is not active, and every PARTID maps onto itself.
+ */
+static u32 mpam_num_closid;
+static u32 mpam_num_partid;
+
+/*
+ * Map a request PARTID onto its owning control group using modulo
+ * interleaving, which keeps the request PARTIDs below the control group
+ * count 1:1, so the reserved PARTIDs are unaffected. A PARTID outside
+ * the grouped range maps onto itself.
+ */
+u16 mpam_partid_to_intpartid(u16 partid)
+{
+	if (!mpam_num_closid || partid >= mpam_num_partid)
+		return partid;
+
+	return partid % mpam_num_closid;
+}
+
 /*
  * mpam is enabled once all devices have been probed from CPU online callbacks,
  * scheduled via this work_struct. If access to an MSC depends on a CPU that
@@ -1858,16 +1879,26 @@ static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
 
 	if (mpam_has_feature(mpam_feat_partid_nrw, rprops)) {
 		/* Update the intpartid mapping */
+		u16 intpartid = mpam_partid_to_intpartid(partid);
+
 		ret = mpam_write_partsel_reg(msc, INTPARTID,
-					     MPAMCFG_INTPARTID_INTERNAL | partid);
+					     MPAMCFG_INTPARTID_INTERNAL | intpartid);
 		if (ret)
 			return ret;
 
+		/*
+		 * The internal PARTID holds the configuration. Only the
+		 * request PARTID that maps onto itself writes the controls,
+		 * the others share the same internal PARTID.
+		 */
+		if (partid != intpartid)
+			goto post_config_change;
+
 		/*
 		 * Then switch to the 'internal' partid to update the
 		 * configuration.
 		 */
-		ret = __mpam_intpart_sel(ris->ris_idx, partid, msc);
+		ret = __mpam_intpart_sel(ris->ris_idx, intpartid, msc);
 		if (ret)
 			return ret;
 	}
@@ -1977,6 +2008,7 @@ static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
 			return ret;
 	}
 
+post_config_change:
 	mpam_quirk_post_config_change(ris, partid, cfg);
 
 	return 0;
@@ -2158,9 +2190,33 @@ struct mpam_write_config_arg {
 static int __write_config(void *arg)
 {
 	struct mpam_write_config_arg *c = arg;
+	int ret;
+
+	if (!mpam_num_closid)
+		return mpam_reprogram_ris_partid(c->ris, c->partid,
+						 &c->comp->cfg[c->partid]);
 
-	return mpam_reprogram_ris_partid(c->ris, c->partid,
-					 &c->comp->cfg[c->partid]);
+	/* c->partid is the control group, and must be a valid one. */
+	WARN_ON_ONCE(c->partid >= mpam_num_closid);
+
+	/*
+	 * A control group owns every request PARTID that maps onto it. Write
+	 * the group's configuration into each of them. Resources that
+	 * implement narrowing collapse them back onto a single internal
+	 * PARTID, so only the first write changes the hardware.
+	 */
+	for (u32 p = c->partid; p < mpam_num_partid; p += mpam_num_closid) {
+		ret = mpam_reprogram_ris_partid(c->ris, p, &c->comp->cfg[c->partid]);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static u32 mpam_num_cfg(void)
+{
+	return mpam_num_closid ? : mpam_partid_max + 1;
 }
 
 static void mpam_reprogram_msc(struct mpam_msc *msc)
@@ -2188,7 +2244,7 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 		arg.comp = ris->vmsc->comp;
 		arg.ris = ris;
 		reset = true;
-		for (u32 partid = 0; partid <= mpam_partid_max; partid++) {
+		for (u32 partid = 0; partid < mpam_num_cfg(); partid++) {
 			cfg = &ris->vmsc->comp->cfg[partid];
 			if (!bitmap_empty(cfg->features, MPAM_FEATURE_LAST))
 				reset = false;
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 1db70fee1aed..4873baf581de 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -514,6 +514,8 @@ extern struct list_head mpam_classes;
 extern u16 mpam_partid_max;
 extern u8 mpam_pmg_max;
 
+u16 mpam_partid_to_intpartid(u16 partid);
+
 /* Scheduled work callback to enable mpam once all MSC have been probed */
 void mpam_enable(struct work_struct *work);
 void mpam_disable(struct work_struct *work);
-- 
2.34.1


