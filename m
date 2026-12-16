Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35830606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ii/LBw/t;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rG69B8u9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=46da4nvQQ171lJH/b6Un4BVmvnNpLILQrdh2STC7PgQ=; b=ii/LBw/tjJV3w3cQlh8fzPbBos
	O+yOIpbKsGdS+BYXwRLlu5fu/Og7zyHkzQJc4qttY+q9S5U866ESxX+hsAdaWayz3wzfFdwPPRWVF
	WG+dHfyDBn7O9OZguTVEV+xa8uSIESjUQJRigVx+BFXbQQP2irRzlohx4DSzmqI4B7lJPfjiZMFI1
	/ACJ+U7hGAeJEpsCgf8BMflAOnb+f14MSviUhYPS8u4vDrU20+ZpsxI9ob8gGxrE+BVVx3590tIfd
	XnXZVRGM0SH8zi+Xg765X4/0b0FQeUPfydzMUQaBuLCJYbsL9KE7Hgx0jGbv8EB/K6ivsxfabp/rw
	wf0K4bDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdupI-0000000ExGv-3wwv;
	Wed, 16 Dec 2026 19:38:12 +0000
Received: from mail-eastusazlp170120007.outbound.protection.outlook.com ([2a01:111:f403:c101::7] helo=BL0PR03CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdup6-0000000Ex86-2Hlm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 19:38:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B2KVPtGgKkJGafPWL5YhBbEFKj52m7nFqtgMvoeiKBjYF15wuj/w1VOwE5O5L2rmAXS5rplKh7J7aqeOnssk5VOr6R9nwLy/VeoQwlYMePlD2hZ7tkjhggfZaTuhRCDHkYd3WdZTWkQ5eGSG541Ia9BUrOVBP1FWYFjmPL5A5kUYiHs9z/May7zr6ET86s2EX9Lxj9ZoTwlF/2IDGeJ0s03uipGd3QnwlHVHmvC10TJ/hrXz3jljfruwFwWsFoywkbeE4bkMzJTY3nSsA7/i8j6tU4pnC/fY36qwLfeuXaZH3phKyo4HYFoxLSjbj3hLlZVziquiLDqMn7F1wlDyyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=46da4nvQQ171lJH/b6Un4BVmvnNpLILQrdh2STC7PgQ=;
 b=r56rj3DrvtKdIIgK7/aljQnMgNWCHUJtBRPFQcf5EbMONZ/MlfHak2/mSuZUmlLSGbf1el3IN/WiVEzFbDjEAcJwFEVNqPmgWMgbnfH9cVb2m3eJneKEgx6CrBTeXGFve8aADOlm6gXTRNip2ZZmzacX/VAHeUiYflqGoKtbWyka26rR/QlM0pKUzhT580qCXYj5PodokM5c2+lNiRbfWfdKHZ8ZxaEwIiiKILJjFU/2fdRjeab5SeK1PRqVpUfkkyjg9A3JJVHQupkLDhwA+ATn8QpDPAUiu2ehoHYbALPIYVLEl/Rf/dTOXHdV+Sk/lXGxIrlGQNCUrma5kPINmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=46da4nvQQ171lJH/b6Un4BVmvnNpLILQrdh2STC7PgQ=;
 b=rG69B8u9jTI55TSWES5r/Fbu7HjTsmHWdfwRbRMKPfC46MKj8xg6ADAiMpakjPY9P5jXdzwcyiAmoGi2Yze1KMB7/LTtmtNXywPliyLQim4jfvjcPMOac9PkAR7Y7GOD7DfwWJWH6csvNfN9BwgBiKGXKcQmYPYgX9uRD1L/lxw=
Received: from CH0PR04CA0036.namprd04.prod.outlook.com (2603:10b6:610:77::11)
 by DS5PPFA3734E4BA.namprd12.prod.outlook.com (2603:10b6:f:fc00::65c) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 19:37:52 +0000
Received: from CH01EPF000BE94E.namprd02.prod.outlook.com
 (2603:10b6:610:77:cafe::12) by CH0PR04CA0036.outlook.office365.com
 (2603:10b6:610:77::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed,
 16 Dec 2026 19:37:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE94E.mail.protection.outlook.com (10.167.244.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:37:52 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:37:50 -0600
From: Babu Moger <babu.moger@amd.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<bp@alien8.de>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<x86@kernel.org>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <kmehltretter@gmail.com>, <arnd@arndb.de>,
	<rppt@kernel.org>, <dapeng1.mi@linux.intel.com>, <elver@google.com>,
	<enelsonmoore@gmail.com>, <luiz.capitulino@linux.dev>, <seanjc@google.com>,
	<binbin.wu@linux.intel.com>, <ewanhai-oc@zhaoxin.com>, <nikunj@amd.com>,
	<ricardo.neri-calderon@linux.intel.com>, <ashish.kalra@amd.com>,
	<peterz@infradead.org>, <thomas.lendacky@amd.com>, <superm1@kernel.org>,
	<kim.phillips@amd.com>, <prsampat@amd.com>, <prathyushi.nangia@amd.com>,
	<darwi@linutronix.de>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<eranian@google.com>, <peternewman@google.com>
Subject: [PATCH v8 15/20] fs/resctrl: Deactivate kernel mode when the backing group is removed
Date: Wed, 16 Dec 2026 13:33:48 -0600
Message-ID: <41edbf46ea82ef510420d7e9395fddcb80afe2d3.1797449633.git.babu.moger@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797449633.git.babu.moger@amd.com>
References: <cover.1797449633.git.babu.moger@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94E:EE_|DS5PPFA3734E4BA:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c7c5304-4879-4817-7b77-08df5bac132e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|36860700016|82310400026|11063799006|56012099006|261009223027099003|6133799003|3023799007|13003099007|22082099003|18002099003|260925021311599003|260925021911599003|261022105027099003|260925022911599003|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: G/Lc67WAV9gk/zyZOpKKq53WmXYhi0o00ahJF9tDCYeCtAXCQbR0Kl7VlW2KXJE9rz6oD/PiExO+gmaZ8JDs8aYdHS/N65jTIxLwBvChqvYn7ojPmzCGJE5xI364RqGjZLhtFXJXpzJKLIsr3Y/1EI1UYJT3TcemhBAaMJmlJmAJfBDuuWjEbCJoY/gNL/r1dLFfAJn7NzooiJ8tUd63hHylrys0M+Mp1XcqPewT0VvhJsX1SBy+pnbiDmCvtVrtdT1C2t2Khwh8r9BsT5RHmTo0Ee9GwALIzV1lsRBA4kQViHqdflogApplr2IgymPOsoeI4iy6zfaDyr9eNymRXkOmz4nLGUgw1uiyA5tYt4bqkKa8jHpY4Cda8oa+PbCC2CUFd7SatLTPrUPJWtdbTY2qY2TA+DgliWbybP3OonaFkECMSOiS1phdbk1+pHClUt1AXxFKwD8xU2XEdp8EjjaEyNySqsaIkSovZkAx0DeymhT+oPcyHhP2YOu2ZJxdKtjS+s0jAIjjlbYtZ9Fc3vLk++Kgk2/ToWwTB0xi0fFzNesmZRq5oUoEWIgbVFdjgDdRSk8NYGru8ZzTGqv175iqLmSwWu1aABgAjfhbGY5fuJTNniF7vh5Dz6GfoZ35DLNmg6jL+sEl5Z9TkVUiqQ==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(36860700016)(82310400026)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(13003099007)(22082099003)(18002099003)(260925021311599003)(260925021911599003)(261022105027099003)(260925022911599003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: bU6PP0CdmOjA3ldA/JVlDf9+8Tq/Hg+1AZTQ3GOFAmPWrVo6D+OsWfEqCLt/QSUxH+MywZ0vQ4tUxHFG28NyElERRrUs331nS6vICkZdx2orwFAKhYE10t46XReShFc6g6SXCxoxUYm+PmUg6HtIPVbjABPFM8TTRgfd3kTEedX4oOsoO9Q7awbIE1BxifPkd84mQNsvT5gvYnlVMg9939S63GCKwyElQVDEBDV7jQ1SYaKAAUfrucUAN4uD+b0eB1kF2zem9F4VTNhKcPt/5IUbh9D/YXOiYUXNxZ9bvysidOGtGKHR1MnhMJ9A4ucPQtqcFE1rBwexYZfgWmg2a3G7Gxm1uU3/au8F/Gk8HpYKD536IKbUDrqvcvScZxlO1C2H7YCSnIMtX6uuVwzLQY9ldw4dFbeaszGrilkUq9iyg2J6MVbkKB1Oed5yD8Sn
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:37:52.3588
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c7c5304-4879-4817-7b77-08df5bac132e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH01EPF000BE94E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPFA3734E4BA
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_113800_618806_A381F293 
X-CRM114-Status: GOOD (  21.21  )
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs kernel work with the
CLOSID and/or RMID of its backing resource group, and can thus only be
active while that group exists. The user can remove the backing group, and
unmounting resctrl tears down all resource groups. The mode must be
deactivated when its backing group is removed, which makes
RESCTRL_INHERIT_USER the active kernel mode.

Deactivate the RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode when its backing
group is removed or resctrl is unmounted, and restore the defaults of its
parameters. Reset the kernel mode on all online CPUs, including those on
which the mode was disabled, so that no CPU keeps the CLOSID or RMID of the
removed group.

Do not assign the default resource group to the mode instead. A task must
belong to a resource group and is thus moved to the default group when its
group is removed, but kernel work does not need a resource group:
RESCTRL_INHERIT_USER is how kernel work runs without one, and is how the
system behaves before any kernel mode is activated. Assigning the default
group would make kernel work use allocations and monitoring that the user
never selected for it.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Changelog Updated (Reinette).
    Deactivate the mode through rdtgroup_backs_kmode_global() and reset
    all online CPUs with resctrl_reset_kmode_global(). Clear
    resctrl_kmode.cpu_mask and restore the default inherit_user state,
    including the default backing group and KMODE_ASSIGN for ctrl and mon.
    Document the removal behavior in resctrl.rst.

v7: Removed rdtgroup_kmode_global_detach() and merged everything to
    rdtgroup_kmode_global_deactivate().
    Removed detach from rdtgroup_rmdir_ctrl().
    Updated the changelog and code comments.

v6: Rewrite changelog (not a bugfix).
    Shorten the code comments.

v5: Took care of couple of Sashiko comments on previous patch.
    https://sashiko.dev/#/patchset/cover.1783461016.git.babu.moger@amd.com?part=10
    Re-wrote the changelog.
    Renamed rdtgroup_config_kmode_reset() to rdtgroup_kmode_deactivate().

v4: Re-wrote the changelog.
    Added the call free_all_child_rdtgrp() and rmdir_all_sub()
    Simplified the code comments.

v3: New patch to handle the kernel_mode clean up.
---
 Documentation/filesystems/resctrl.rst |  3 +++
 fs/resctrl/rdtgroup.c                 | 31 +++++++++++++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index 4f2529e89a01..a3bd42c84111 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -592,6 +592,9 @@ The top level of the "info" directory contains the following file(s):
 			When "mon=inherit", or monitoring is unsupported, a CTRL_MON group
 			is shown as "<CTRL_MON>/".
 
+			Removing the backing group deactivates the "global_enable_per_cpu"
+			kernel mode and restores the active mode to "inherit_user".
+
 		When the mode is not active, the output lists the supported parameters
 		and their default values, which are used if the mode is activated
 		without new values.
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 9f8e6bcbbcd6..c6af9c3c9bc5 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -1208,6 +1208,30 @@ static void resctrl_kmode_global_offline_cpu(unsigned int cpu)
 	resctrl_reset_kmode_global(cpumask_of(cpu));
 }
 
+/*
+ * rdtgroup_kmode_global_deactivate() - Deactivate global kernel mode
+ * @rdtgrp: Resctrl group backing the active kernel mode.
+ *
+ * If @rdtgrp backs the active RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode,
+ * reset the default configuration on all online CPUs, clear the CPUs on
+ * which the mode is enabled, and make RESCTRL_INHERIT_USER the active mode
+ * with the default group as its backing group. Kernel work then uses the
+ * allocation and monitoring of the user task again.
+ */
+static void rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
+{
+	if (!rdtgroup_backs_kmode_global(rdtgrp))
+		return;
+
+	resctrl_reset_kmode_global(cpu_online_mask);
+	cpumask_clear(&resctrl_kmode.cpu_mask);
+
+	resctrl_kmode.active = RESCTRL_INHERIT_USER;
+	resctrl_kmode.rdtgrp = &rdtgroup_default;
+	resctrl_kmode.ctrl = KMODE_ASSIGN;
+	resctrl_kmode.mon = KMODE_ASSIGN;
+}
+
 void *rdt_kn_parent_priv(struct kernfs_node *kn)
 {
 	/*
@@ -3244,6 +3268,7 @@ static void free_all_child_rdtgrp(struct rdtgroup *rdtgrp)
 
 	head = &rdtgrp->mon.crdtgrp_list;
 	list_for_each_entry_safe(sentry, stmp, head, mon.crdtgrp_list) {
+		rdtgroup_kmode_global_deactivate(sentry);
 		rdtgroup_unassign_cntrs(sentry);
 		free_rmid(sentry->closid, sentry->mon.rmid);
 		list_del(&sentry->mon.crdtgrp_list);
@@ -3281,6 +3306,7 @@ static void rmdir_all_sub(void)
 		cpumask_or(&rdtgroup_default.cpu_mask,
 			   &rdtgroup_default.cpu_mask, &rdtgrp->cpu_mask);
 
+		rdtgroup_kmode_global_deactivate(rdtgrp);
 		rdtgroup_unassign_cntrs(rdtgrp);
 
 		if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP ||
@@ -3376,6 +3402,7 @@ static void resctrl_fs_teardown(void)
 		return;
 
 	rmdir_all_sub();
+	rdtgroup_kmode_global_deactivate(&rdtgroup_default);
 	rdtgroup_unassign_cntrs(&rdtgroup_default);
 	mon_put_kn_priv();
 	rdt_pseudo_lock_release();
@@ -4411,6 +4438,8 @@ static int rdtgroup_rmdir_mon(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
 	u32 closid, rmid;
 	int cpu;
 
+	rdtgroup_kmode_global_deactivate(rdtgrp);
+
 	/* Give any tasks back to the parent group */
 	rdt_move_group_tasks(rdtgrp, prdtgrp, tmpmask);
 
@@ -4461,6 +4490,8 @@ static int rdtgroup_rmdir_ctrl(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
 	u32 closid, rmid;
 	int cpu;
 
+	rdtgroup_kmode_global_deactivate(rdtgrp);
+
 	/* Give any tasks back to the default group */
 	rdt_move_group_tasks(rdtgrp, &rdtgroup_default, tmpmask);
 
-- 
2.43.0


