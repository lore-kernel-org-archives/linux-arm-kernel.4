Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C28C606A334
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 03:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j7a/xmww;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=XcNAaqgs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PrgrqS8nbJTgz1Ih4u48Vy7OLW3op5yggHLp/a2fPnk=; b=j7a/xmwwxUADjpOmPje/CJbGcQ
	1jdCfHxiqgTKGiq/akLrIJK6G40/raC1R73eBTqzX8txI9QgPQWumgBxE/VJbzmfMkrQnwq9sr5Gz
	AK+mV8gU1WTXQeWc7541E35NqCL6wQOigThowf2FBNBJNUMCMTPSx6jxh+KtaO7BdjmmKKQLH27pI
	5StDoZp/nXOFnkck/S8Yo2l1A+rYyyZLoJYXUowW2/95yON8xfhk9uBnJ8RoVK3K4XlRyZ5yksYnX
	IHeX7ktVAzUtxkKTW/40Elr80TdUtK69nsBEAEsaWWHTjIBJ4G9PiUTovl8oZ7HEcNB1NL/F4YXaR
	8XApjqvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqZN-00000009aII-3T1e;
	Tue, 22 Dec 2026 03:29:45 +0000
Received: from canpmsgout08.his.huawei.com ([113.46.200.223])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqZL-00000009aH2-0NVq
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 03:29:44 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=PrgrqS8nbJTgz1Ih4u48Vy7OLW3op5yggHLp/a2fPnk=;
	b=XcNAaqgsMjE5I3Q7fHb/UAHPw94XaCGZJdRB0v3cxN5H/t0UMUtYG0A6pLyWNFSqcvffc/C55
	JDiX2E2pdZu0xrg3LyfPEsf94jr9wF5ChY/8yJtH2rb9rga8JBUvq5XBB+kfWAMRvA1jFQHdT90
	3v1Wp+plSToWXPjQ02LqVYM=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jtgYm0W1ZzmV6H;
	Tue, 22 Dec 2026 11:27:56 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id DD95A40572;
	Tue, 22 Dec 2026 11:29:38 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 11:29:37 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <babu.moger@amd.com>, <catalin.marinas@arm.com>, <will@kernel.org>,
	<mark.rutland@arm.com>, <james.morse@arm.com>, <ben.horgan@arm.com>,
	<reinette.chatre@intel.com>, <fenghuay@nvidia.com>, <jic23@kernel.org>,
	<tan.shaopeng@jp.fujitsu.com>, <gshan@redhat.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <Dave.Martin@arm.com>, <arnd@arndb.de>, <ashish.kalra@amd.com>,
	<binbin.wu@linux.intel.com>, <bp@alien8.de>, <corbet@lwn.net>,
	<dapeng1.mi@linux.intel.com>, <darwi@linutronix.de>,
	<dave.hansen@linux.intel.com>, <elver@google.com>, <enelsonmoore@gmail.com>,
	<eranian@google.com>, <ewanhai-oc@zhaoxin.com>, <fustini@kernel.org>,
	<hpa@zytor.com>, <kim.phillips@amd.com>, <kmehltretter@gmail.com>,
	<linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<luiz.capitulino@linux.dev>, <mingo@redhat.com>, <nikunj@amd.com>,
	<peternewman@google.com>, <peterz@infradead.org>,
	<prathyushi.nangia@amd.com>, <prsampat@amd.com>, <rdunlap@infradead.org>,
	<ricardo.neri-calderon@linux.intel.com>, <rppt@kernel.org>,
	<seanjc@google.com>, <skhan@linuxfoundation.org>, <superm1@kernel.org>,
	<tglx@kernel.org>, <thomas.lendacky@amd.com>, <tony.luck@intel.com>,
	<x86@kernel.org>, <ruanjinjie@huawei.com>
Subject: [PATCH 1/2] arm_mpam: resctrl: Extract the CDP CLOSID to PARTID mapping
Date: Tue, 22 Dec 2026 11:29:40 +0800
Message-ID: <20261222032941.1852316-2-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222032941.1852316-1-ruanjinjie@huawei.com>
References: <cover.1797449633.git.babu.moger@amd.com>
 <20261222032941.1852316-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_192943_467561_CEF51434 
X-CRM114-Status: GOOD (  14.33  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MPAM emulates CDP by giving one CLOSID the even and the odd PARTID for
the data and the code fields of the MPAM_EL1 registers. The CLOSID to
PARTID translation is open-coded in resctrl_arch_set_cdp_enabled(),
resctrl_arch_set_cpu_default_closid_rmid() and
resctrl_arch_set_closid_rmid().

Extract it into mpam_resctrl_closid_to_partids() so that a change to
the translation only has to be made once. No functional change.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/mpam_resctrl.c | 57 ++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 27 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 548bfb336be5..572cb5f08fd8 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -62,6 +62,23 @@ static DEFINE_MUTEX(domain_list_lock);
  */
 static bool cdp_enabled;
 
+/*
+ * With CDP enabled resctrl halves its CLOSID range and one CLOSID gets the
+ * even and the odd PARTID for the data and code fields.
+ */
+static void mpam_resctrl_closid_to_partids(u32 closid, u32 *partid_d,
+					   u32 *partid_i)
+{
+	if (!cdp_enabled) {
+		*partid_d = closid;
+		*partid_i = closid;
+		return;
+	}
+
+	*partid_d = resctrl_get_config_index(closid, CDP_DATA);
+	*partid_i = resctrl_get_config_index(closid, CDP_CODE);
+}
+
 /*
  * We use cacheinfo to discover the size of the caches and their id. cacheinfo
  * populates this from a device_initcall(). mpam_resctrl_setup() must wait.
@@ -200,9 +217,9 @@ static void mpam_resctrl_monitor_sync_abmc_vals(struct rdt_resource *l3)
 
 int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 {
-	u32 partid_i = RESCTRL_RESERVED_CLOSID, partid_d = RESCTRL_RESERVED_CLOSID;
 	struct mpam_resctrl_res *res = &mpam_resctrl_controls[RDT_RESOURCE_L3];
 	struct rdt_resource *l3 = &res->resctrl_res;
+	u32 partid_d, partid_i;
 	int cpu;
 
 	if (!IS_ENABLED(CONFIG_EXPERT) && enable) {
@@ -245,13 +262,11 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 	if (!cdp_enabled && mpam_resctrl_controls[RDT_RESOURCE_MBA].class)
 		mpam_resctrl_controls[RDT_RESOURCE_MBA].resctrl_res.alloc_capable = true;
 
-	if (enable) {
-		if (mpam_partid_max < 1)
-			return -EINVAL;
+	if (enable && mpam_partid_max < 1)
+		return -EINVAL;
 
-		partid_d = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID, CDP_DATA);
-		partid_i = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID, CDP_CODE);
-	}
+	mpam_resctrl_closid_to_partids(RESCTRL_RESERVED_CLOSID, &partid_d,
+				       &partid_i);
 
 	mpam_set_task_partid_pmg(current, partid_d, partid_i, 0, 0);
 	WRITE_ONCE(arm64_mpam_global_default, mpam_get_regval(current));
@@ -306,21 +321,13 @@ void resctrl_arch_sched_in(struct task_struct *tsk)
 
 void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 closid, u32 rmid)
 {
+	u32 partid_d, partid_i;
+
 	WARN_ON_ONCE(closid > U16_MAX);
 	WARN_ON_ONCE(rmid > U8_MAX);
 
-	if (!cdp_enabled) {
-		mpam_set_cpu_defaults(cpu, closid, closid, rmid, rmid);
-	} else {
-		/*
-		 * When CDP is enabled, resctrl halves the closid range and we
-		 * use odd/even partid for one closid.
-		 */
-		u32 partid_d = resctrl_get_config_index(closid, CDP_DATA);
-		u32 partid_i = resctrl_get_config_index(closid, CDP_CODE);
-
-		mpam_set_cpu_defaults(cpu, partid_d, partid_i, rmid, rmid);
-	}
+	mpam_resctrl_closid_to_partids(closid, &partid_d, &partid_i);
+	mpam_set_cpu_defaults(cpu, partid_d, partid_i, rmid, rmid);
 }
 
 void resctrl_arch_sync_cpu_closid_rmid(void *info)
@@ -339,17 +346,13 @@ void resctrl_arch_sync_cpu_closid_rmid(void *info)
 
 void resctrl_arch_set_closid_rmid(struct task_struct *tsk, u32 closid, u32 rmid)
 {
+	u32 partid_d, partid_i;
+
 	WARN_ON_ONCE(closid > U16_MAX);
 	WARN_ON_ONCE(rmid > U8_MAX);
 
-	if (!cdp_enabled) {
-		mpam_set_task_partid_pmg(tsk, closid, closid, rmid, rmid);
-	} else {
-		u32 partid_d = resctrl_get_config_index(closid, CDP_DATA);
-		u32 partid_i = resctrl_get_config_index(closid, CDP_CODE);
-
-		mpam_set_task_partid_pmg(tsk, partid_d, partid_i, rmid, rmid);
-	}
+	mpam_resctrl_closid_to_partids(closid, &partid_d, &partid_i);
+	mpam_set_task_partid_pmg(tsk, partid_d, partid_i, rmid, rmid);
 }
 
 bool resctrl_arch_match_closid(struct task_struct *tsk, u32 closid)
-- 
2.34.1


