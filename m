Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CF8606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UGnQ7FXs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=rZgDUpE+;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o2x43hV4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LHnEL+sKVjxLO9DEReV+BR2IMy2r9Wo84AhastuMM3I=; b=UGnQ7FXsi/KiHamQegAyvo9cdR
	LY7yd0v2i9UvQFy3sAJzaidPMC5qmTttVeIljbplkJ4/1A8HUFYFWAMGfbSNm19g/t2V4OUX9ydak
	buj/xzO8TSFRQbvJG8SqVjOohHbKpd0bM8LrO1xA1S0NfQWMsSZuqxQKhwETuW8Rpv27FCkoLGCiV
	hGWa0l0zhyRZL9wg0v7YXCnHSO7YuJkgdy9ju4o9lR0NLPh1zmD+0SYQescetlmgKt41s2uLp30zs
	B7dwHRkQ7Bj1BxBNOby+gx7bFSJDZPlqXy1lqd+545SV2n/r/PpDWGkbdTnXVasuY95aaRfEe4G0L
	sDskuG9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduns-0000000EwQp-2KJU;
	Wed, 16 Dec 2026 19:36:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdunV-0000000EwF0-13V9
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 16 Dec 2026 19:36:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=LHnEL+sKVjxLO9DEReV+BR2IMy2r9Wo84AhastuMM3I=; b=rZgDUpE+5GT5sxxPPbJnzEgZKQ
	ooeYzGL9+IHS8IZ3I8EmgHx3Je8WxccDNZnnsJmrZOqSbUNnD4n9RL/y3KS5d9be02PIXzxjMubLe
	kHC8tiXfa3SdY5cm3pyr4v8ZecIsLpovTFbgFjcFzqXKR/i7h2XUlomD91xU02eBbQqkQCs5CqXcB
	KknFB449sy6/K/tcpfsDbsvLSTbg8ZoYAMp12rUrzEaXuJMxzym+a8fATppdHGb9HCDT3txw4NT9m
	1fnRH8trFGc2LnklXlApBx0h5Ohwpgy/uda5H8hKUt8lfJZTZXzNA0SNbaXwAm6B+fgJKvVh4pJuy
	azd9VplQ==;
Received: from mail-westus3azlp170120001.outbound.protection.outlook.com ([2a01:111:f403:c107::1] helo=PH8PR06CU001.outbound.protection.outlook.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdunR-00000006uau-1MWu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 19:36:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z1ut72ehpWcEXf5VfJdVoqCjq749Foo5L8NoT2HHKtNe1C/0zxI0a14Q5LSAO1hf+9v83uEn1wS1RL29P8cyaMmd+yPJX0OuJv0TdekGLbwZfoLNnISGM5fwgVBI2TZxZJCqA+U+U6VNe3viuocLgR2uNjtxbLq8RTJCzmCHKWFvlLjt1c0OeGysh4Dp0Qv6krP1e8HdszNI0BcSBNw5ZYmld6+0vq+qBs2gD+VDFfFI19ejGRSpJ629GG4FgJt4e8FENaKlPbTGp1yHa/d1t4rMsijFk+g+AOeU/6vF7dNs3rIklcJ2oKM5/pQfz/d99pKDI+Scgy2n5I+Qd8FYBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LHnEL+sKVjxLO9DEReV+BR2IMy2r9Wo84AhastuMM3I=;
 b=Sl6ts+3qAnkv4OGOijYrsfb+1YZRvhe1nA8FhZKyQ0GIdW02/olmNy8QQxf4lMmcNjJiWzQig7ueVfqCofls0yFM0Drj+u3YYYFJWKIXlN2ntx/BD07TapH9UwkGWpXvT2558KTJbkt4v563EAO+QlXRGMZE+Q4VlqhsLQU2eF26hQeayJoMKhcGf8gKySEesQ0bMkUiHQl7YSbR4W1ir2ZjbK3BsoqJg3obOky5ESfFdL2Ncr1DjGS+TpSZW8koApafir+nqZogQU0CKKbSEIJlrQFTmWt9q5Td223dkSyr5Lfq8pM+iMXBP3VCBIeTYMOrH0eMpfFnlMfgGoqxng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LHnEL+sKVjxLO9DEReV+BR2IMy2r9Wo84AhastuMM3I=;
 b=o2x43hV4kcFDHH6AbWW2cnEIw/auJg/k5rmDLj9GdiFYPuSVtyF2KXd6otjiVghsyt1D11FuP1y1q53bSvjIz0j6otsM24tpabHrLuTLJRmSsBrrhZhnE/+U9YszMsZwD2QhXXd8rlzyCRxaD/8v0onOpqS7XAUU1aTjXgrdAcs=
Received: from PH7PR02CA0023.namprd02.prod.outlook.com (2603:10b6:510:33d::30)
 by DS0PR12MB6560.namprd12.prod.outlook.com (2603:10b6:8:d0::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 19:36:09 +0000
Received: from PH7PEPF00000011.namprd21.prod.outlook.com
 (2603:10b6:510:33d:cafe::53) by PH7PR02CA0023.outlook.office365.com
 (2603:10b6:510:33d::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:36:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH7PEPF00000011.mail.protection.outlook.com (10.167.243.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 19:36:07 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:36:06 -0600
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
Subject: [PATCH v8 07/20] fs/resctrl: Introduce resctrl_set_kmode_support() to register supported modes
Date: Wed, 16 Dec 2026 13:33:40 -0600
Message-ID: <8792443836c8aaf7aa5477016524b55a2514799e.1797449633.git.babu.moger@amd.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797449633.git.babu.moger@amd.com>
References: <cover.1797449633.git.babu.moger@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb09.amd.com
 (10.181.42.218)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF00000011:EE_|DS0PR12MB6560:EE_
X-MS-Office365-Filtering-Correlation-Id: 114d2f1c-4d74-4db4-cdca-08df5babd4d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|36860700016|82310400026|22082099003|18002099003|10067099003|261022075727099003|261009223027099003|261026121527099003|261102123227099003|261021121427099003|6133799003|56012099006|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: DjjbyyAX3rsF3aouXocGdyuXWzHw8IyM8Y00qg11J6sd0sztWdNo+kcM5Bqc1KmFHv1m5T5/nYMGUlqnIAl+dIJ9oAkMxH7hTXKN/ikf8AQcgcOl32iqhLlec8+EsSn5wNIWh7B+rYlBt5qi3MkgzklGDzyCp8el+0gnvLoNyNo2i3Yxa+XR9RKBxmyEBFpv6Q9QQJgtQ4iQ+8p0hXG6P/++9FyCLjFK00OKZJv7nTJoAC6vCBY5liPmc0CSuAbjBp1YV8sB/nYSeXx4DzkkBXlJP7m+qSCcTRiuQAKOp1hrHNvgsWPAI6tHGrKtHKiJO0UCo2JTxpLH+VYGxtKyFaTrSBk5OJaZhXnrWG92QKyXpKPIj1Psm4nnmxoCM7aAM8pT8JimwJ6FeAMcinLruJbI8x+tgeR8SKcFUUlZlON+4wPoElJh6iIREyuBcRgCnDjWkLFLLNN1nrcKECmPPwdvCt/go93FofFDQ6FetPGlHvrjdvWTZuZON2bO6ouHYtoURlj/KQ8m3OMd29/FPAkWK0gY5wzie3PU0/99ExlELQHcGpGI3emMhL1+O3fo359kn3vxdrXChWKUaUPkkh//II1FiJKoD/PC4AdF3gDjJ//8VMmvqjAHCG5Jl/Qj018vgg1yB+VBthMPqPCZQg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(36860700016)(82310400026)(22082099003)(18002099003)(10067099003)(261022075727099003)(261009223027099003)(261026121527099003)(261102123227099003)(261021121427099003)(6133799003)(56012099006)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: MTv5yxJbxu06QaPO1wQnimKlSgW60hHv3sYsxlF0x2t9B+GVQEKetvUarOZYteyVkJlsRrgb4Ch5oYw43pCkAuy54RGNeQdi/8Jy8+cjVH6omL22u9dmIFx7cujxUFPeXQz4URHUQ89568QSOEcvBW2NjyC4v9nRFTHBT5e2qWxnRv9X58m82zPWSkygo5v6eL0774BwBGloxiEbVa5JkbA9X4jGbYAmtJ/2C1/PwuA3oGrrYzeTUI1Bfc1g+EOd3nhMwfyCchd7q1XnB+CZdaHN/9XnLEdBhUHUlq/Uw+DBXQlFpVkSa5Ep0OzI+z3SZpf4ySest+DH1XRWax5zn4ZrwWooBZhhMnh9qRgei5cEnXlvnC9McZWpG7dAf/lPvF7KwEieAYFR0gsymDWWsnK/PYq7+ToCxygvJO7wyUo6jTvmVrQQ+hSy30sxlv1f
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:36:07.6931
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 114d2f1c-4d74-4db4-cdca-08df5babd4d4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF00000011.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6560
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_193617_249012_ACD391FE 
X-CRM114-Status: GOOD (  24.37  )
X-Spam-Score: -1.7 (-)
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

Architectures may support different kernel modes that need to be exposed to
user space via the resctrl filesystem. resctrl needs to track which kernel
modes are supported and the configuration of the active mode.

Add the kernel mode configuration and resctrl_set_kmode_support() for an
architecture to register the kernel modes it supports. Initialize the
configuration to describe a system on which no kernel mode is activated:

- Mark RESCTRL_INHERIT_USER as supported and active. Kernel work using the
  CLOSID and RMID of the user task is how every system behaves without
  kernel mode support. This mode needs no registration and is active until
  user space activates another mode.

- Set the parameters of RESCTRL_GLOBAL_ENABLE_PER_CPU to their defaults:
  kernel work is assigned the CLOSID and RMID of the backing resource
  group, and the backing resource group is the default resource group. User
  space sees these values while the mode is not active, and they are used
  if the mode is activated without new values. They take effect only after
  an architecture registers support for the mode and user space activates
  it. resctrl ignores the default of a parameter that the system does not
  support.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: changelog update(Reinette).
    Few code comments update.

v7: Moved the static initialization for resctrl_kmode in here as it is used
    here first.
    Updated the changelog and code comments.

v6: Use resctrl_kmode.kmode_sup after the struct flatten. Drop duplicate
    kernel-doc from the .c definition and place the function next to
    resctrl_kmode_init(). Rewrite changelog (not a bugfix).

v5: New patch split from resctrl_kmode_cfg initialization. Register modes
    in resctrl_kmode_cfg.caps.kmode_sup using RESCTRL_INHERIT_USER and
    RESCTRL_ASSIGN_GLOBAL_ENABLE_PER_CPU. Ignore out-of-range mode values.

v4: New patch to initialize supported kernel modes.
    https://lore.kernel.org/lkml/737a4228-52fb-4583-ac64-8efe79c107e6@intel.com/
---
 fs/resctrl/rdtgroup.c   | 15 +++++++++++++++
 include/linux/resctrl.h | 12 ++++++++++++
 2 files changed, 27 insertions(+)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index ec99b2741a51..3bf99cbc12d5 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -76,6 +76,15 @@ static void rdtgroup_destroy_root(void);
 
 struct dentry *debugfs_resctrl;
 
+static struct resctrl_kmode_cfg resctrl_kmode = {
+	.supported = { BIT(RESCTRL_INHERIT_USER) },
+	.active = RESCTRL_INHERIT_USER,
+	.ctrl = KMODE_ASSIGN,
+	.mon = KMODE_ASSIGN,
+	.rdtgrp = &rdtgroup_default,
+	.cpu_mask = CPU_MASK_NONE,
+};
+
 /*
  * Memory bandwidth monitoring event to use for the default CTRL_MON group
  * and each new CTRL_MON group created by the user.  Only relevant when
@@ -2297,6 +2306,12 @@ static void io_alloc_init(void)
 	}
 }
 
+void resctrl_set_kmode_support(enum resctrl_kernel_mode kmode)
+{
+	if (kmode < RESCTRL_NUM_KERNEL_MODES)
+		__set_bit(kmode, resctrl_kmode.supported);
+}
+
 void resctrl_file_fflags_init(const char *config, unsigned long fflags)
 {
 	struct rftype *rft;
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 43c41445c6fc..91c4e480fc18 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -741,6 +741,18 @@ enum resctrl_kernel_mode {
 
 #define RESCTRL_NUM_KERNEL_MODES (RESCTRL_KMODE_LAST + 1)
 
+/**
+ * resctrl_set_kmode_support() - Register a supported kernel mode
+ * @kmode:	Kernel mode supported by the architecture.
+ *
+ * %RESCTRL_INHERIT_USER is the default mode and does not need to be
+ * registered.
+ *
+ * Architectures must call this before resctrl_init() so that the supported
+ * kernel modes are known when the resctrl filesystem is initialized.
+ */
+void resctrl_set_kmode_support(enum resctrl_kernel_mode kmode);
+
 /**
  * resctrl_arch_configure_kmode_global() - Program RESCTRL_GLOBAL_ENABLE_PER_CPU
  *
-- 
2.43.0


