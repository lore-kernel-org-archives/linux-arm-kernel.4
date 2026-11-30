Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48935606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ThFx3hWH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=ZYlAbQDB;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=WyV5AIhY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BmIZY9W1Zpi+dDNRiNebCtu2jjmlrlSmrBb1MqenUNs=; b=ThFx3hWHo5qaPN+kotlNFszsDX
	YXf7REsj97NTktVDFfFcioKQlC8G2KjedHcLsIHegigZcMAcn1FA10w+9OaICTKTvkGqn2y2C5btE
	Xu7yyQxR+2mCDSLIkR43ebS5zhtxmav8hI+m7bbuWZoShR/sAPjeoQCC9GNJtXpSWJiEQiTaf/9Zt
	R91Qk/9hrBH2MT+vI3gDcQ8bzl5bm4qhRpa13ki/9B0Q7cX8uKte42Fn2Fhy8klOWcdkXIWIbO82U
	aVV4ChWiKGpPlWmbmCh1L8JHoeF+BAXA7q/cbmnr/znWn3hKgDf6I0iRKk3XG7co7Ei5fstmq6ScU
	XLyB9OHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs2t-0000000374D-2W6s;
	Mon, 30 Nov 2026 03:27:15 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs2O-000000036pS-0Iah
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 30 Nov 2026 03:26:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=BmIZY9W1Zpi+dDNRiNebCtu2jjmlrlSmrBb1MqenUNs=; b=ZYlAbQDB+HkLi6pLrKbZUFKKzJ
	MmLAFuHqvMGtqAekSCU6QYZaZYy3X/JCT8eY5mpd3EDoFdrh2oCtAjgDfJBM1MI34vHwIQvXjR86c
	cWwp7Rwc46HHonZuT+tISACz47H0zn4OtOKVl3ck/Nx4JBW8J1xSabzM7dRelouH1U6Sk7rJclXqk
	9yonBBO671MTIz3Sn/c06bTR8nrxSggf37EF9015/3dmPf3WoA5e1EM1uMYCyI6Sw80PXjeV5iLdJ
	VicYcmdqbnIDoALTzKF3Wu0Yq3HYWj982t5GhQD+fylmldl3pY8AEQcGI0t+5o6XiCxeAhu8rYUFs
	sUMPbZGg==;
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs1A-00000005OhF-2qba
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:26:40 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=BmIZY9W1Zpi+dDNRiNebCtu2jjmlrlSmrBb1MqenUNs=;
	b=WyV5AIhYW7Ek9JxZxVUXHu8Ll6FCQ0GZkCub0D0Mos37a3RnMqvXlueS05h8x7dEFgZgL9d/a
	zA+QCs+z7nEU1qiBODRUc0LLs++ZSFFDc9ryOpT7WeeFjAMXPfWDzmex6JWWPU09gS2IAISsX6O
	wnpS/kSRnm+07gTN8pshuf4=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jd8WB3CNmzcZxt;
	Mon, 30 Nov 2026 11:23:50 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id A24D240591;
	Mon, 30 Nov 2026 11:25:04 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:25:03 +0800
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
Subject: [PATCH 06/12] x86,fs/resctrl: Let the architecture refuse RMIDs
Date: Mon, 30 Nov 2026 11:24:41 +0800
Message-ID: <20261130032447.3400694-7-ruanjinjie@huawei.com>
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
X-CRM114-CacheID: sfid-20261130_032538_240193_D11D2A6E 
X-CRM114-Status: GOOD (  18.85  )
X-Spam-Score: -2.8 (--)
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

resctrl allocates an RMID by walking a free list over the whole rmid_idx
space. An architecture that assigns the counters from a shared pool caps
the monitoring groups to the number of counters while the default
assignment mode is used, and needs a way to tell resctrl which RMIDs are
beyond the cap. The rmid_idx space itself cannot change: rmid_ptrs[] is
set up on the first mount, and RMIDs in limbo outlive an unmount.

Add resctrl_arch_rmid_valid() and skip the RMIDs the architecture
refuses in resctrl_find_free_rmid().

resctrl_find_cleanest_closid() only considers the CLOSIDs that can
allocate one of the remaining RMIDs, so a CLOSID whose allowed RMIDs
are all in limbo does not hide another one that has a free RMID. When
no CLOSID can, the first unusable one is returned, and alloc_rmid()
then reports why the RMID allocation failed. A CLOSID with no RMID in
limbo has all its RMIDs on the free list, so it is taken without
scanning the list.

The hook is a no-op on x86 and, for now, on MPAM.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/x86/include/asm/resctrl.h |  6 ++++++
 fs/resctrl/monitor.c           | 29 +++++++++++++++++++++++------
 include/linux/arm_mpam.h       |  6 ++++++
 3 files changed, 35 insertions(+), 6 deletions(-)

diff --git a/arch/x86/include/asm/resctrl.h b/arch/x86/include/asm/resctrl.h
index 8f6edcdcfd87..0cd5e17857a4 100644
--- a/arch/x86/include/asm/resctrl.h
+++ b/arch/x86/include/asm/resctrl.h
@@ -181,6 +181,12 @@ static inline u32 resctrl_arch_rmid_idx_encode(u32 ignored, u32 rmid)
 	return rmid;
 }
 
+/* x86 can use every RMID */
+static inline bool resctrl_arch_rmid_valid(u32 closid, u32 rmid)
+{
+	return true;
+}
+
 /* x86 can always read an rmid, nothing needs allocating */
 struct rdt_resource;
 static inline void *resctrl_arch_mon_ctx_alloc(struct rdt_resource *r,
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index 6da838a41200..b9896a0df35b 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -216,12 +216,13 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
 		 * to be if it were used with this CLOSID.
 		 * If the CLOSID is irrelevant on this architecture, the two
 		 * index values are always the same on every entry and thus the
-		 * very first entry will be returned.
+		 * very first entry will be returned. Skip the RMIDs the
+		 * architecture does not allow.
 		 */
 		itr_idx = resctrl_arch_rmid_idx_encode(itr->closid, itr->rmid);
 		cmp_idx = resctrl_arch_rmid_idx_encode(closid, itr->rmid);
 
-		if (itr_idx == cmp_idx)
+		if (itr_idx == cmp_idx && resctrl_arch_rmid_valid(closid, itr->rmid))
 			return itr;
 	}
 
@@ -235,7 +236,9 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
  *
  * MPAM's equivalent of RMID are per-CLOSID, meaning a freshly allocated CLOSID
  * may not be able to allocate clean RMID. To avoid this the allocator will
- * choose the CLOSID with the most clean RMID.
+ * choose the CLOSID with the most clean RMID. A CLOSID the architecture
+ * cannot allocate an RMID for is skipped: some of its RMIDs may be refused,
+ * and the rest may all be in limbo.
  *
  * When the CLOSID and RMID are independent numbers, the first free CLOSID will
  * be returned.
@@ -245,6 +248,7 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
 int resctrl_find_cleanest_closid(void)
 {
 	u32 cleanest_closid = ~0;
+	u32 unusable_closid = ~0;
 	int i = 0;
 
 	lockdep_assert_held(&rdtgroup_mutex);
@@ -262,6 +266,16 @@ int resctrl_find_cleanest_closid(void)
 		if (num_dirty == 0)
 			return i;
 
+		/*
+		 * Leave a CLOSID that cannot allocate for last so that
+		 * alloc_rmid() can still report why the RMID allocation failed.
+		 */
+		if (IS_ERR(resctrl_find_free_rmid(i))) {
+			if (unusable_closid == ~0)
+				unusable_closid = i;
+			continue;
+		}
+
 		if (cleanest_closid == ~0)
 			cleanest_closid = i;
 
@@ -269,10 +283,13 @@ int resctrl_find_cleanest_closid(void)
 			cleanest_closid = i;
 	}
 
-	if (cleanest_closid == ~0)
-		return -ENOSPC;
+	if (cleanest_closid != ~0)
+		return cleanest_closid;
+
+	if (unusable_closid != ~0)
+		return unusable_closid;
 
-	return cleanest_closid;
+	return -ENOSPC;
 }
 
 /*
diff --git a/include/linux/arm_mpam.h b/include/linux/arm_mpam.h
index 002f56e15362..76c192302bc6 100644
--- a/include/linux/arm_mpam.h
+++ b/include/linux/arm_mpam.h
@@ -63,6 +63,12 @@ u32 resctrl_arch_rmid_idx_encode(u32 closid, u32 rmid);
 void resctrl_arch_rmid_idx_decode(u32 idx, u32 *closid, u32 *rmid);
 u32 resctrl_arch_system_num_rmid_idx(void);
 
+/* MPAM does not limit the RMIDs yet. */
+static inline bool resctrl_arch_rmid_valid(u32 closid, u32 rmid)
+{
+	return true;
+}
+
 struct rdt_resource;
 void *resctrl_arch_mon_ctx_alloc(struct rdt_resource *r, enum resctrl_event_id evtid);
 void resctrl_arch_mon_ctx_free(struct rdt_resource *r, enum resctrl_event_id evtid, void *ctx);
-- 
2.34.1


