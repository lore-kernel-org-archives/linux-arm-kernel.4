Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E98606A320
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J/3ZrIsN;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZrtIbjUq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QCDZ3uIFHAgiq6Bzjlv8hc8qpqtu5wKiwAwlWgg22po=; b=J/3ZrIsNR4q4Mbw6sbu9bJY7CK
	1LXY6ISSPQgkXAMVgoe5jAxMm6dkGAP5r2incXcvvh/YVl+wQheosO8tF/oCf8RyrF8rbnhru6PcG
	wWGprG2xde17DDnItuXO2hJBkMRZaxkM0RWBIYMWO3OMGb5BcwI3zYk9lqaDUGgvB5BeErUQO64MP
	9AZf+sHlTmOn7PB+GDTBznWvtLJMeJtWe4mtyheFKIViZr3wPN09NHmKpvOYfq6+IDWY12MasAbfg
	saR68kKJYhJPPUcTAIV9vVD65/jwpZlPykududW8etWXgPEtQfktRuO4+f6LslenSV5CdQXdmsg6k
	5nleuAWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdulu-0000000EuzL-21GI;
	Wed, 16 Dec 2026 19:34:42 +0000
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdulq-0000000EuxA-2J4y
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 19:34:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rxIU/b2MLkJI3vieWh4ATElndd2ckWRxz+sqzGcRdrTeQxzCa7+W2wd7IHQA7AZXKAIhLV4n+kRtyEbbluhctSzvXcdxJ/ir0yg5SThZuIUlyidQ0Vqb9Ok19xU5+NJtCQ3kJ7MdaBznH1XkBP8/+o19kPfSXwOM7NeXz7k/shJpijzLZmpDiESGy1vKRJAM08m4rhw/skML0WhZAythtZEbuD41u7jWKGIClO0a8I5quaLiTxYfOKBPjVDdueh5ulPh17akGh31RyyKAl9B9Q1OjKTKMK/5UXZGQQ82vugruNJnBtfWUn4NvMnacAJMDVI5CUUio0nhJt6yHxxRUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QCDZ3uIFHAgiq6Bzjlv8hc8qpqtu5wKiwAwlWgg22po=;
 b=ZOvvCUwvpBtJyStopNXct6KLMIy37tytcfpGZIAAcBNxJw4A6D/IGJFpt8nh3RNOexbeFFHTcWxFM3K+pl9sg/d/Nepdw89Q3fe/h1Ufvs9Kx0Xe0q4DPE1h4yb9npGy0Q+3tCzalm1MdloPaPHhD4k/Ns9Dkov7ik1xPyjkEenUlVtVCZa6UVECgKrsunQtxkHJtCCMiuTBRikVDhJ+w7FiDxSNyRtXtcJK/oF6eNbwhNJl2C1PFjHw6GZC/293ODFs1CLWIWn4NzlzYu6A/+YuV9jHtrCYdWT93Bt2Aoecb0if1f+V2lqfzE1QTkY67yPTFXo8SHL0mdFJ8FQc4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QCDZ3uIFHAgiq6Bzjlv8hc8qpqtu5wKiwAwlWgg22po=;
 b=ZrtIbjUqZ8Tu80zc45ptvRUh5W3j61PG16rf+YEOIIC1H+WGfF7P5DyI+GLc+YbzmjIjyJbUNtKYTn5FSyzJu/yVpm0jjP9aT+uBuWXqLUsEbIVOtc/qgCldaMf/LKwSs1rI4uBK+453GbSSYm4QT5YUgQIak8ooLRJ5Avdt4LY=
Received: from PH8P220CA0066.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:2d9::29)
 by BY5PR12MB4305.namprd12.prod.outlook.com (2603:10b6:a03:213::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 19:34:20 +0000
Received: from PH7PEPF0000000C.namprd04.prod.outlook.com
 (2603:10b6:510:2d9:cafe::8a) by PH8P220CA0066.outlook.office365.com
 (2603:10b6:510:2d9::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:34:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH7PEPF0000000C.mail.protection.outlook.com (10.167.243.43) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 19:34:20 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:34:18 -0600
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
Subject: [PATCH v8 01/20] x86/cpufeatures: Support Privilege Level Zero Association (PLZA)
Date: Wed, 16 Dec 2026 13:33:34 -0600
Message-ID: <c25b74d8625c2beef4a8e9ac96f914104575695e.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000C:EE_|BY5PR12MB4305:EE_
X-MS-Office365-Filtering-Correlation-Id: 95a66b05-a7c6-4b04-7528-08df5bab94c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|82310400026|376014|23010399003|7416014|22082099003|18002099003|10067099003|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261102124527099003|261009223027099003|56012099006|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: VLvuaQj5JUKyP5BRJcTU2HiK21SzeCwYLZGxcb4akNw/iAlkNxw+lU+WBNcv/TWEIbY9NHltXFP2AhnDLkOVpp2DpYYds23o8pRhfgeK7KwBzHg1omslV2cITwbC8j/yVT5zj56YXSzc9IHc/yPaMT1Fr7hhFCXtPakoIotlD89lQZu0HLsmSOnxs1DTJP6oVwu3isuqSZ6SzfZy9Say2rKiU+hgu0nkgQv1x61CEEnLSx+ofIPQ5VWR4TYQieJZ6xYOYHlqJonqGodWSZOHUQrHGlS8jm/7kj1KvAEjPYx9WeToE39d0Q0nQvKgKbihZtCWhf0U0LbHGQmTLb/k6U9oDr3bsF3atxczxrxGEdd7Yj75g8iN9UafsjoLrmhgc871cm0W0Ktbed1pB+Cc0jnyqLuEwf1ghD9DuTLyK6QbF+NqGMi5+JB+71rsg+oHjf6FvfPh+s96hgduhU08g9G9jcZYVz10JXEI8k+N1CM4+L+Jpf+b7ipo7cfWKvRuQuBi+oZzr3bcRqjYJhXdx1stS6ukdT1e4M0pMWt5px0DnFH9veasiYvI8CWcYvTNVCFoSMrdt4XNqpTVns4ZG4OjF9QF6V/YNgkNsHJ0deeE3mPoG8n2aM3SKeffXPOGW7j2w/vSEY0fSe5LjgUBig==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(82310400026)(376014)(23010399003)(7416014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261102124527099003)(261009223027099003)(56012099006)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lbT83Cf0BcZPRsQAfFhXxLl8jn4H0oxpEFuc9we9Y8QGLaXGtywBLuas8H9BQW/SVecnW0P888cz3pysJZ2Ryip0+Hsp5WZEYciOBdrhRs1n/cdSSTsXrsRCFbNfEFDIeWGTPh9q1kEGt3geaXmW6bUnyOrYvcV7rrs81bG/4E7Po23IC5EZYR4ukDdbLk2j+AfZtGbpRBw2qoR0QCPDw0/S0Ld6TpsBtrWITT6cOI4yUvm4/1gBK8TiTTmCru7Zvl1xXyf+oOlc2MbWuVdHYNCDxX/Xs0u/s34d1woTOSmwxucsIFx2SCrmXiA5uT021+qNPVXAasVizb6pMOiDGNQmj3r62wOMY59WaTSyTNhhiInovfJbd9zaOnO+/RwfZ19EIq1n/+/wieEEIzKieqW30uyT9ZIxBzT6CS7qXBtQBMqrA1hZ+uaaHGnQpmtb
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:34:20.2858
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 95a66b05-a7c6-4b04-7528-08df5bab94c8
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR12MB4305
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_113438_609603_8BC91339 
X-CRM114-Status: GOOD (  17.67  )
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

When memory bandwidth associated with a CLOSID is aggressively throttled,
and a task with that CLOSID moves into kernel mode, the kernel operations
are also aggressively throttled. This can stall forward progress and
eventually degrade overall system performance.

AMD hardware supports a feature Privilege Level Zero Association (PLZA),
which enables a CPU to use a different CLOSID and/or RMID when executing in
kernel mode than those used in user mode. This allows the kernel to run
using a different CLOSID and/or RMID than user space, which can improve
system performance and/or allow kernel work to be monitored separately.

Note that PLZA feature associates CLOSID and/or RMID to kernel work, and
therefore influences resource allocation and/or monitoring for all
resources, not only memory bandwidth.

The feature is detected via CPUID_Fn80000020_EBX_x00 [Bit 9]: Privilege
Level Zero Association (PLZA).

The PLZA feature details are documented in [1] available from [2].

[1] AMD64 Zen6 Platform Quality of Service (PQOS) Extensions:
    Publication # 69193 Revision: 1.00, Issue Date: March 2026

Signed-off-by: Babu Moger <babu.moger@amd.com>
Link: https://bugzilla.kernel.org/show_bug.cgi?id=206537 # [2]
---
v8: Removed "association and transition" wording.
    Also removed Reviewed-by and Acked-by tag as the commit message has changed.
    Please confirm if it is ok.

v7: Added Reviewed-by: tag(Reinette).

v6: Highlight that CLOSID/RMID association affects all resources,
    not just memory bandwidth.

v5: Added Acked-by from Boris.
    Updated the changelog to include cache allocation and monitoring.
    Moved the Link tag last.
    Updated subject line for cpufeatures.

v4: Split the patch into 2. This patch only handles x86 changes.
    Re-wrote the changelog along the ABMC changes.

v3: Code did not change. Patch order changed.
    Added documentation link.

v2: Rebased on top of the latest tip.
---
 arch/x86/include/asm/cpufeatures.h | 1 +
 arch/x86/kernel/cpu/scattered.c    | 1 +
 2 files changed, 2 insertions(+)

diff --git a/arch/x86/include/asm/cpufeatures.h b/arch/x86/include/asm/cpufeatures.h
index 303467a498b8..3090fb28ce06 100644
--- a/arch/x86/include/asm/cpufeatures.h
+++ b/arch/x86/include/asm/cpufeatures.h
@@ -536,6 +536,7 @@
 						      * and purposes if CLEAR_CPU_BUF_VM is set).
 						      */
 #define X86_FEATURE_X2AVIC_EXT		(21*32+20) /* AMD SVM x2AVIC support for 4k vCPUs */
+#define X86_FEATURE_PLZA		(21*32+21) /* Privilege Level Zero Association */
 
 /*
  * BUG word(s)
diff --git a/arch/x86/kernel/cpu/scattered.c b/arch/x86/kernel/cpu/scattered.c
index c990245d29d6..be387ba1cbea 100644
--- a/arch/x86/kernel/cpu/scattered.c
+++ b/arch/x86/kernel/cpu/scattered.c
@@ -62,6 +62,7 @@ static const struct cpuid_bit cpuid_bits[] = {
 	{ X86_FEATURE_BMEC,			CPUID_EBX,  3, 0x80000020, 0 },
 	{ X86_FEATURE_ABMC,			CPUID_EBX,  5, 0x80000020, 0 },
 	{ X86_FEATURE_SDCIAE,			CPUID_EBX,  6, 0x80000020, 0 },
+	{ X86_FEATURE_PLZA,			CPUID_EBX,  9, 0x80000020, 0 },
 	{ X86_FEATURE_AMD_WORKLOAD_CLASS,	CPUID_EAX, 22, 0x80000021, 0 },
 	{ X86_FEATURE_TSA_SQ_NO,		CPUID_ECX,  1, 0x80000021, 0 },
 	{ X86_FEATURE_TSA_L1_NO,		CPUID_ECX,  2, 0x80000021, 0 },
-- 
2.43.0


