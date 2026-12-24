Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D77606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 12:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u/rqrGhq;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qWYRGifY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ES72/pQKNy1xO7lk67ebyx7Gj8STpZyRM6GndW1Dk3Y=; b=u/rqrGhq+Uo9E9Ci64EduoRdep
	CMy/PbJqtgsxN+01c2/NqOffrQcuzqBxQ6iShv+g87GMgXUnvAwqGYV216wKRlopKCqIyqBkwVqgq
	o9q1tY/6zyxgIke3FP47ApJXMzQLei5nGcOajNC+Mg/DSHUlibFv9o5jzsy+/QHnh6O6yrJEkJkT9
	b/z+34bNXwSEjv+C9zzRI5U2jhRRM+QW56h0aV1mJ5wsNcA+/p3f6A0qF9KkIl53/QnEg6dEYQfQh
	Ya6SlVmiPdzGnPX2mnNh5QoGRMV6mItc/slBBrIXrnMvPrBbZekh21hPT4o8fqjPxosS/IuRcR/pl
	ruMx+GUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi92-0000000F5oy-49AA;
	Thu, 24 Dec 2026 12:42:08 +0000
Received: from canpmsgout08.his.huawei.com ([113.46.200.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgi8q-0000000F5k0-24QI
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 12:42:00 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ES72/pQKNy1xO7lk67ebyx7Gj8STpZyRM6GndW1Dk3Y=;
	b=qWYRGifYG49RUI0Ulnrf5GMS0r7YT4sfbSJ2Bw9h6jSMw8pPpkkENH4rEQ04RNqnNbdRsf7Fw
	BbUyI2JGTpjELCgvchqZoZOl7p+1sy5GPVZyYPd1U/rzijQA7uVweHzJ+pYcModaHTdkPHDxcnH
	5ldEpR5hmIkKrmutlutMAyw=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jw7jv2zw3zmV7q;
	Thu, 24 Dec 2026 20:40:03 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id B0C1D40578;
	Thu, 24 Dec 2026 20:41:47 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:41:46 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <bp@alien8.de>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <gshan@redhat.com>, <x86@kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [RFC PATCH 4/4] arm_mpam: resctrl: Expose the MBWU read/write bandwidth filter
Date: Thu, 24 Dec 2026 20:42:02 +0800
Message-ID: <20261224124202.2712922-5-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224124202.2712922-1-ruanjinjie@huawei.com>
References: <20261224124202.2712922-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_044157_220154_1965C86E 
X-CRM114-Status: GOOD (  18.70  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MBWU monitors can count all traffic, only reads, or only writes when
MPAMF_MBWUMON_IDR.HAS_RWBW is set. The driver probes this feature but
always programs RWBW as 0b00 (count both) and does not expose the filter
to resctrl.

Mark assignable counters configurable when the MSMON supports RWBW so
that event_filter becomes writable for mbm_total_bytes, with reads and
writes as the supported transactions. Translate the selected filter when
reading counters.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 Documentation/arch/arm64/mpam.rst     |  4 ++
 Documentation/filesystems/resctrl.rst | 16 ++++++-
 drivers/resctrl/mpam_resctrl.c        | 68 +++++++++++++++++++++------
 3 files changed, 73 insertions(+), 15 deletions(-)

diff --git a/Documentation/arch/arm64/mpam.rst b/Documentation/arch/arm64/mpam.rst
index e445f4078ee1..a218f7f8278e 100644
--- a/Documentation/arch/arm64/mpam.rst
+++ b/Documentation/arch/arm64/mpam.rst
@@ -82,6 +82,10 @@ The supported features are:
   have a corresponding L3 cache. 'mbm_local_bytes' is not exposed as MPAM
   cannot distinguish local traffic from global traffic.
 
+  If the MBWU monitors support the read/write bandwidth filter (HAS_RWBW),
+  the 'event_filter' file for 'mbm_total_bytes' allows selecting whether
+  read bandwidth, write bandwidth, or both are counted.
+
   All these restrictions based on L3 cache are due to resctrl, currently, only
   supporting monitoring at the L3 scope. It is expected that going forward more
   MBWU monitors can be exposed to the user after support for more monitoring
diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index 2750f2eabf70..01c84f1eaeab 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -445,7 +445,7 @@ with the following files:
 	is configured with. The file is accessible only when "mbm_event" counter
 	assignment mode is enabled.
 
-	List of memory transaction types supported:
+	List of memory transaction types supported on x86:
 
 	==========================  ========================================================
 	Name			    Description
@@ -459,6 +459,20 @@ with the following files:
 	local_reads                 Reads to memory in the local NUMA domain
 	==========================  ========================================================
 
+	On Arm MPAM systems that support the read/write bandwidth filter the
+	supported transaction types are:
+
+	==========================  ========================================================
+	Name			    Description
+	==========================  ========================================================
+	reads                       Reads only
+	writes                      Writes only
+	==========================  ========================================================
+
+	Selecting both "reads" and "writes" counts all bandwidth. On such
+	systems the default is to count both, and an empty configuration is
+	rejected.
+
 	For example::
 
 	  # cat /sys/fs/resctrl/info/L3_MON/event_configs/mbm_total_bytes/event_filter
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 6c00ebd86abb..0aa684e04427 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -48,11 +48,33 @@ static struct mpam_resctrl_res mpam_resctrl_controls[RDT_NUM_RESOURCES];
 #define MPAM_MAX_EVENT QOS_L3_MBM_TOTAL_EVENT_ID
 static struct mpam_resctrl_mon mpam_resctrl_counters[MPAM_MAX_EVENT + 1];
 
+/* Bits describing the MPAM MSMON_CFG_MBWU_FLT.RWBW filter in evt_cfg. */
+#define MPAM_MBM_FILTER_READ	BIT(0)
+#define MPAM_MBM_FILTER_WRITE	BIT(1)
+
+static const struct resctrl_mbm_transaction mpam_mbm_transactions[] = {
+	{ "reads", MPAM_MBM_FILTER_READ },
+	{ "writes", MPAM_MBM_FILTER_WRITE },
+};
+
 const struct resctrl_mbm_transaction *
 resctrl_arch_mbm_transactions(unsigned int *num)
 {
-	*num = 0;
-	return NULL;
+	*num = ARRAY_SIZE(mpam_mbm_transactions);
+	return mpam_mbm_transactions;
+}
+
+static enum mon_filter_options mpam_evt_cfg_to_opts(u32 evt_cfg)
+{
+	switch (evt_cfg) {
+	case MPAM_MBM_FILTER_READ:
+		return COUNT_READ;
+	case MPAM_MBM_FILTER_WRITE:
+		return COUNT_WRITE;
+	default:
+		/* RWBW 0b00 counts all traffic. */
+		return COUNT_BOTH;
+	}
 }
 
 #define for_each_mpam_resctrl_mon(mon, eventid)					\
@@ -106,7 +128,16 @@ bool resctrl_arch_mon_capable(void)
 
 bool resctrl_arch_is_evt_configurable(enum resctrl_event_id evt)
 {
-	return false;
+	struct mpam_resctrl_mon *mon;
+
+	if (evt != QOS_L3_MBM_TOTAL_EVENT_ID)
+		return false;
+
+	mon = &mpam_resctrl_counters[evt];
+	if (!mon->class)
+		return false;
+
+	return mpam_has_feature(mpam_feat_msmon_mbwu_rwbw, &mon->class->props);
 }
 
 void resctrl_arch_mon_event_config_read(void *info)
@@ -482,8 +513,9 @@ static int mon_idx_from_cntr_id(struct mpam_resctrl_mon *mon, int cntr_id,
 
 static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
 		      enum mpam_device_features mon_type,
-		      int mon_idx,
-		      enum resctrl_conf_type cdp_type, u32 closid, u32 rmid, u64 *val)
+		      int mon_idx, enum resctrl_conf_type cdp_type,
+		      u32 closid, u32 rmid,
+		      enum resctrl_event_id eventid, u64 *val)
 {
 	struct mon_cfg cfg;
 
@@ -513,12 +545,19 @@ static int __read_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_c
 		.pmg = rmid,
 	};
 
+	if (mon_type == mpam_feat_msmon_mbwu) {
+		u32 evt_cfg = resctrl_get_mon_evt_cfg(eventid);
+
+		cfg.opts = mpam_evt_cfg_to_opts(evt_cfg);
+	}
+
 	return mpam_msmon_read(mon_comp, &cfg, mon_type, val);
 }
 
 static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
 			     enum mpam_device_features mon_type, bool is_cntr,
-			     int mon_idx, u32 closid, u32 rmid, u64 *val)
+			     int mon_idx, u32 closid, u32 rmid,
+			     enum resctrl_event_id eventid, u64 *val)
 {
 	if (cdp_enabled) {
 		int code_idx = mon_idx, data_idx = mon_idx;
@@ -531,12 +570,12 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
 		}
 
 		err = __read_mon(mon, mon_comp, mon_type, code_idx,
-				 CDP_CODE, closid, rmid, &code_val);
+				 CDP_CODE, closid, rmid, eventid, &code_val);
 		if (err)
 			return err;
 
 		err = __read_mon(mon, mon_comp, mon_type, data_idx,
-				 CDP_DATA, closid, rmid, &data_val);
+				 CDP_DATA, closid, rmid, eventid, &data_val);
 		if (err)
 			return err;
 
@@ -548,7 +587,7 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
 		mon_idx = mon_idx_from_cntr_id(mon, mon_idx, CDP_NONE);
 
 	return __read_mon(mon, mon_comp, mon_type, mon_idx,
-			  CDP_NONE, closid, rmid, val);
+			  CDP_NONE, closid, rmid, eventid, val);
 }
 
 /* MBWU when not in ABMC mode (not supported), and CSU counters. */
@@ -579,7 +618,7 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
 	mon_type = mpam_feat_msmon_csu;
 
 	return read_mon_cdp_safe(mon, mon_comp, mon_type, false, mon_idx,
-				 closid, rmid, val);
+				 closid, rmid, eventid, val);
 }
 
 /* MBWU counters when in ABMC mode */
@@ -601,7 +640,7 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
 	mon_comp = l3_dom->mon_comp[eventid];
 
 	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu, true,
-				 cntr_id, closid, rmid, val);
+				 cntr_id, closid, rmid, eventid, val);
 }
 
 static void __reset_mon(struct mpam_resctrl_mon *mon, struct mpam_component *mon_comp,
@@ -1353,7 +1392,8 @@ static int mpam_resctrl_monitor_init_abmc(struct mpam_resctrl_mon *mon)
 
 	l3->mon.mbm_cntr_assignable = true;
 	l3->mon.mbm_assign_on_mkdir = true;
-	l3->mon.mbm_cntr_configurable = false;
+	l3->mon.mbm_cntr_configurable =
+		mpam_has_feature(mpam_feat_msmon_mbwu_rwbw, &class->props);
 	l3->mon.mbm_cntr_assign_fixed = true;
 
 	mpam_resctrl_monitor_sync_abmc_vals(l3);
@@ -1404,8 +1444,8 @@ static int mpam_resctrl_monitor_init(struct mpam_resctrl_mon *mon,
 		if (err)
 			return err;
 
-		static_assert(MAX_EVT_CONFIG_BITS == 0x7f);
-		l3->mon.mbm_cfg_mask = MAX_EVT_CONFIG_BITS;
+		l3->mon.mbm_cfg_mask = MPAM_MBM_FILTER_READ |
+				       MPAM_MBM_FILTER_WRITE;
 	}
 
 	if (!resctrl_enable_mon_event(type, false, 0, NULL))
-- 
2.34.1


