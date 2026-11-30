Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4E7606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xyh95BsS;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=T11PLc9D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X/E7xLLpqYCm5tqHKjYfIhZrwqAU7KnHSEgMt6vRZ50=; b=Xyh95BsSwKs2Iq1/Yixbyx+IPp
	mxiLVN3TZCa+WCDTBMa0d1SokiSOlxkLUutwYxBhQVYIANGg/J/gwsZz/pKAfHwRDS1/UQgIFsEI6
	fE90i+ZBCLd7iZC1jdRHUQDPOU8Rm0ilq3p+YaXRWr9pVQyof5VM3fX3legFY0PobEvxtV3qSe81m
	gqUIwfIdOpXwcRfy2uvk2RPZ9zoLvfUoqrgSIzTrBz3itdtk2r2WXg/Dk9X3r/c8Cz3Zx96SiisO8
	fc1E9naIMIB9tJUqlK6Rsnechch4AYZaZQ7MGlUIgpngzVhECin5sydB+DCDcFwFjk9+nr10wy85c
	mCjIBqNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs1U-000000036I4-1E3e;
	Mon, 30 Nov 2026 03:25:48 +0000
Received: from [113.46.200.224] (helo=canpmsgout09.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs0x-000000035xw-3qCm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:25:19 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=X/E7xLLpqYCm5tqHKjYfIhZrwqAU7KnHSEgMt6vRZ50=;
	b=T11PLc9DoefRbvaRoaPYFAST+eJLJr/MfcOqrGjOTptAm4z/qrYWYBNWfnJJT4Awi4r7uZJF2
	3LmNgJSS+CbGidU25k1YRyXE/sYOLbiwthAptvj1SklwJN8CHmDzTcJa6cVJ+7rKHCc6O2Nio4c
	G6/yYIgi5bcxWlYWKHOnmhY=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jd8XB5y1lz1cyNr;
	Mon, 30 Nov 2026 11:24:42 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id EB69F4056A;
	Mon, 30 Nov 2026 11:25:09 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:25:08 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tglx@kernel.org>, <mingo@redhat.com>,
	<bp@alien8.de>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <tan.shaopeng@fujitsu.com>, <quic_jiles@quicinc.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 10/12] fs/resctrl: Extract the counter assignment mode switch
Date: Mon, 30 Nov 2026 11:24:45 +0800
Message-ID: <20261130032447.3400694-11-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032447.3400694-1-ruanjinjie@huawei.com>
References: <20261130032447.3400694-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_192516_681118_00884BA8 
X-CRM114-Status: GOOD (  17.77  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

resctrl_mbm_assign_mode_write() switches the counter assignment mode
inline: the call to the architecture, and the follow-up work of
resetting the event configuration, the assignment on mkdir, and the
counter and RMID state, which differs between the modes. The MBA
software controller needs to switch the mode too, with the same
follow-up work.

Move the switching into a resctrl_mbm_assign_mode_set() helper, and
call it from the write path. The helper does nothing when the mode is
already the requested one. The visibility of the BMEC files is left to
the caller: the files only exist while resctrl is mounted, and the
mount switches the mode before the files are created.

No functional change.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 fs/resctrl/internal.h |  2 ++
 fs/resctrl/monitor.c  | 62 ++++++++++++++++++++++++++-----------------
 2 files changed, 40 insertions(+), 24 deletions(-)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index e62a277dee85..79e2ad4e6ead 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -423,6 +423,8 @@ void *rdt_kn_parent_priv(struct kernfs_node *kn);
 
 int resctrl_mbm_assign_mode_show(struct kernfs_open_file *of, struct seq_file *s, void *v);
 
+int resctrl_mbm_assign_mode_set(struct rdt_resource *r, bool enable);
+
 ssize_t resctrl_mbm_assign_mode_write(struct kernfs_open_file *of, char *buf,
 				      size_t nbytes, loff_t off);
 
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index b9896a0df35b..8ca9477ed825 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -1583,11 +1583,47 @@ int resctrl_mbm_assign_mode_show(struct kernfs_open_file *of,
 	return 0;
 }
 
+int resctrl_mbm_assign_mode_set(struct rdt_resource *r, bool enable)
+{
+	struct rdt_l3_mon_domain *d;
+	int ret;
+
+	if (enable == resctrl_arch_mbm_cntr_assign_enabled(r))
+		return 0;
+
+	ret = resctrl_arch_mbm_cntr_assign_set(r, enable);
+	if (ret)
+		return ret;
+
+	/*
+	 * Initialize the default memory transaction values for
+	 * total and local events.
+	 */
+	if (resctrl_is_mon_event_enabled(QOS_L3_MBM_TOTAL_EVENT_ID))
+		mon_event_all[QOS_L3_MBM_TOTAL_EVENT_ID].evt_cfg = r->mon.mbm_cfg_mask;
+	if (resctrl_is_mon_event_enabled(QOS_L3_MBM_LOCAL_EVENT_ID))
+		mon_event_all[QOS_L3_MBM_LOCAL_EVENT_ID].evt_cfg = r->mon.mbm_cfg_mask &
+								   (READS_TO_LOCAL_MEM |
+								    READS_TO_LOCAL_S_MEM |
+								    NON_TEMP_WRITE_TO_LOCAL_MEM);
+	/* Enable auto assignment when switching to "mbm_event" mode */
+	if (enable)
+		r->mon.mbm_assign_on_mkdir = true;
+	/*
+	 * Reset all the non-achitectural RMID state and assignable counters.
+	 */
+	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
+		mbm_cntr_free_all(r, d);
+		resctrl_reset_rmid_all(r, d);
+	}
+
+	return 0;
+}
+
 ssize_t resctrl_mbm_assign_mode_write(struct kernfs_open_file *of, char *buf,
 				      size_t nbytes, loff_t off)
 {
 	struct rdt_resource *r = rdt_kn_parent_priv(of->kn);
-	struct rdt_l3_mon_domain *d;
 	int ret = 0;
 	bool enable;
 
@@ -1628,34 +1664,12 @@ ssize_t resctrl_mbm_assign_mode_write(struct kernfs_open_file *of, char *buf,
 			goto out_unlock;
 		}
 
-		ret = resctrl_arch_mbm_cntr_assign_set(r, enable);
+		ret = resctrl_mbm_assign_mode_set(r, enable);
 		if (ret)
 			goto out_unlock;
 
 		/* Update the visibility of BMEC related files */
 		resctrl_bmec_files_show(r, NULL, !enable);
-
-		/*
-		 * Initialize the default memory transaction values for
-		 * total and local events.
-		 */
-		if (resctrl_is_mon_event_enabled(QOS_L3_MBM_TOTAL_EVENT_ID))
-			mon_event_all[QOS_L3_MBM_TOTAL_EVENT_ID].evt_cfg = r->mon.mbm_cfg_mask;
-		if (resctrl_is_mon_event_enabled(QOS_L3_MBM_LOCAL_EVENT_ID))
-			mon_event_all[QOS_L3_MBM_LOCAL_EVENT_ID].evt_cfg = r->mon.mbm_cfg_mask &
-									   (READS_TO_LOCAL_MEM |
-									    READS_TO_LOCAL_S_MEM |
-									    NON_TEMP_WRITE_TO_LOCAL_MEM);
-		/* Enable auto assignment when switching to "mbm_event" mode */
-		if (enable)
-			r->mon.mbm_assign_on_mkdir = true;
-		/*
-		 * Reset all the non-achitectural RMID state and assignable counters.
-		 */
-		list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
-			mbm_cntr_free_all(r, d);
-			resctrl_reset_rmid_all(r, d);
-		}
 	}
 
 out_unlock:
-- 
2.34.1


