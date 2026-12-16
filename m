Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2794A606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 19:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S8LVDs/A;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MWWnLemK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F/WFtU597S3T6IFu+TvelxbPcSmvjhx9appQceCOHJc=; b=S8LVDs/A87FTEgGeeOA4B+/Uhr
	wJEPQ58E/uxCmExWmt2LfYptu5AW39OZjV4IDTPdRxIsWpiUmay7/ilRSYC1XKMY4ctwyBYl0aAEV
	iyl5QlAIr5e7rD6hzFI78q5dVVkvfpyOGxg3NXXL5Ya8FrWw2NXIcoKfb7L2x3bpvVTy6Dm2R649n
	rrNllXSn4k8IApzx1+1ZQOmrndOop1DA/XXZ3yukJHqOxgwY1R8NRj7bHJ6LArUVRpY12EzpYxb17
	POqNbvqcNPNBA0hZprD/3EtxQNmOOe3YVECIDOw7JUI63MWmQGiY2SSh+QFJACBdFk1hR9QNzIznT
	/GyjwuVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xduoF-0000000Ewf2-3jH8;
	Wed, 16 Dec 2026 19:37:07 +0000
Received: from mail-northcentralusazon11012058.outbound.protection.outlook.com ([40.107.200.58] helo=CH5PR02CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdune-0000000EwKA-0E5I
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 19:36:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HhKqBOQPcOMpUX4aDJJPIdQ6yaf6LobqwxKjLyI2MbnVnL+Bh5YjbnwAgyCuUcoL1M/M06Rb2tCQNLrwzMIJkYIwva+3Y2ikuYmFpdU+8YtUHaKt48eBj/M8IlP+A1QHOCEOCgQ6J2OXewoY/A0TjTvCVm1CvFJ+fRprJbfJMt9BeR90nHgtnw+7ehuZu7shZlxd9ZgId8hAdLSEqDE34/kO3yryZ9mRuSUH2EzjnWwzoEO9beYI8EYng7TJ3MYbleYeeDMdPjcQwuzvYK0XAFxsyMx6jJbMXnSum2QXuNizu2RWMQYzgv/wd5Tj9idvL6WU23/V7v9MX0G4dHP09Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F/WFtU597S3T6IFu+TvelxbPcSmvjhx9appQceCOHJc=;
 b=X116ZgcaMUO71Ar7C46ni943QJxGdZ8E5qclgATObvPQHEKfObY2LVtpiRQ92qRCl1XRO2yZwVzxqRk8b4O7X/g182Yt2SMG3vnFhE1OeYepsgfHzrrtaUPdp+EiFk4Fm1oA7ki+JKOZF9Q98ZRIFS6V98N1jctHBqzTa1KGal7cVLXl4XxR98UY038oacZczcFJVZydfNW3rIB/SlbAxz76JWVieozQYe59YTtqUhLJVis/JqmqqqJ186jqk5aRgasC47CpXgkWaMsonP8QASbkZA5ffTTsLXVmPP/vM5TyqK8DnCUaZret3HSq841YAKW6aKShOBoAb5Ne6XMhtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F/WFtU597S3T6IFu+TvelxbPcSmvjhx9appQceCOHJc=;
 b=MWWnLemKoa98TFIBLKc0e0NDtPfhv5Q9QtULkhJZgNy8ChsInb8C6G3dqOPmuu4OuB/ujVnI7FXe1QbuhDTKEOE+Bn0Itpuuq9YQQS4EErLTSBBimIc6SULEvlCelY88oPgoppjlNEMUGl9IBa8iZPLSzScSgiQGz9j8U+l5cwQ=
Received: from MW4PR03CA0182.namprd03.prod.outlook.com (2603:10b6:303:b8::7)
 by CY1PR12MB9649.namprd12.prod.outlook.com (2603:10b6:930:106::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 19:36:20 +0000
Received: from PH7PEPF0000000F.namprd21.prod.outlook.com
 (2603:10b6:303:b8:cafe::54) by MW4PR03CA0182.outlook.office365.com
 (2603:10b6:303:b8::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 19:36:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 PH7PEPF0000000F.mail.protection.outlook.com (10.167.243.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Wed, 16 Dec 2026 19:36:20 +0000
Received: from bmoger-ubuntu.amd.com (10.180.168.240) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 13:36:19 -0600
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
Subject: [PATCH v8 08/20] x86/resctrl: Register RESCTRL_GLOBAL_ENABLE_PER_CPU when PLZA is available
Date: Wed, 16 Dec 2026 13:33:41 -0600
Message-ID: <67790b3b7cc03c6257941fb92eeaa60d0c52b664.1797449633.git.babu.moger@amd.com>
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
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000F:EE_|CY1PR12MB9649:EE_
X-MS-Office365-Filtering-Correlation-Id: 64951b40-a699-4f09-49d8-08df5babdc7d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|23010399003|1800799024|56012099006|5023799004|11063799006|18002099003|22082099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6HMVTwklqAvUu7oYWsS/9tgg/DmBxe6X0ZQDXIyjztfgxVOp6PHR7RAN88LT3xrkmsy/UF6TFaaFwYMKITgq55AbTas7rIRNzTN37brWV7gtkRZLU6LX6z1g3b+3A2mXxbme5pXzkVsc/bAHA3yYEjCelue2rIyx5qGJhJEHdosiUPaqF5jmA13jlLUyK2tQS+AKYJ0UrpOhH8hFepX4z/B6M5LTZfS9U/NW2DI/vSURnu/t77GhTa5OO0XdshoFLc5gOFSHMhCt/wD9VcL+3RyuW0z3BkV0sCoGRIdKBVXG/SV8fLmoOlw5JrdTkCMk+79vXPyAOPy6oGkqZAxUGJ0ZmfY9DsWRqgZbrMY6mDvDGcJyaI9S0qnKOclFp+B0ZP8K60E6yH7lzpvPo0t9GethRtqS2C88HdvIrpjJNvZFSCd5kZLAaF5SF/imY/ylqsAkUSb4WBBA5FFW6ut8HbsYSeg+JVoVb6cG8M9rZVfnB/C+OXYjjYKkPOcSuAIV0UYqMFmD7buCsq0ZuzjiyjN77n2AvFl6iCGbggch8JCKga9G1kn/5uAcHWVe2iQq3Vf4l197S4Ccr/v2DxrUvPDlx+Ye4TZMl6uMNHYVbVci+Qbyt1hxFIVy45GOwaLOawrRyPnQKHIA4lZHsDPxbEEHkl4ZWXc54aSTcKTe1giRaNYuGQqVJYsK2NMNZh5Z171l9ksHSoDRPbsxEVhgOw==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(23010399003)(1800799024)(56012099006)(5023799004)(11063799006)(18002099003)(22082099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UNEYTora7GfDQ6VC9k9wfeisnH9+RUq1l8D1RddIoznBNsqo7LVYNr/vJ8iHOtAAuMGHFRwGJjawkMopfVlUN6N8hOlhaTtjqqDfMOxXOHpsbyPy40eIB3PVG1newGy5WO2hphtxdtmID9WZ4JKiCvH+ak/MiIejP3oVpCR1JIkRQo5NXnvGp++XG0NDtXsxfksB+nVbUFQIQomt4XvQOJdSQP0R6P1GBYwLIPCXHnDMDsCSEWLo7Pj4mMzzyMyZzMom4hecx4WaXSiGJbNedhW0iyZAlOhlcO3sFcpkGcQvq8P8fC+dNHTalyfrMbFbBJw5gPLg1V+4Jqxznyjsl8hYGw3IL5yUU8qKWWC6r/QpSkQEsc3Ln4Kh6+EaWgC2xp1Wy3JfFMdkZkMccncdHzua5F/PhttJnKXq2p2343aJZEsIUK6gsx7kbfHQzbTt
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:36:20.5833
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 64951b40-a699-4f09-49d8-08df5babdc7d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: PH7PEPF0000000F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9649
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_113630_126832_D67FA1C5 
X-CRM114-Status: GOOD (  13.46  )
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

PLZA (Privilege Level Zero Association) provides the global per-CPU kernel
mode, RESCTRL_GLOBAL_ENABLE_PER_CPU, which enables a CPU to use a different
CLOSID and/or RMID when executing in kernel mode than those used in user
mode.

Register the RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode with the resctrl
kernel mode infrastructure when PLZA is supported.

Signed-off-by: Babu Moger <babu.moger@amd.com>
---
v8: Removed Association in changelog. No other changes.

v7: Changelog Update for consistancy.

v6: Use RESCTRL_GLOBAL_ENABLE_PER_CPU.
    Rewrite changelog (not a bugfix).

v5: Update the patch to adapt new data structure and resctrl_set_kmode_support()
    changes.

v4: New patch to set the supported features during arch init.
---
 arch/x86/kernel/cpu/resctrl/core.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/kernel/cpu/resctrl/core.c b/arch/x86/kernel/cpu/resctrl/core.c
index a35c65035475..b84c458549f6 100644
--- a/arch/x86/kernel/cpu/resctrl/core.c
+++ b/arch/x86/kernel/cpu/resctrl/core.c
@@ -998,6 +998,10 @@ static __init bool get_rdt_resources(void)
 	rdt_alloc_capable = get_rdt_alloc_resources();
 	rdt_mon_capable = get_rdt_mon_resources();
 
+	if (rdt_cpu_has(X86_FEATURE_PLZA) &&
+	    (rdt_alloc_capable || rdt_mon_capable))
+		resctrl_set_kmode_support(RESCTRL_GLOBAL_ENABLE_PER_CPU);
+
 	return (rdt_mon_capable || rdt_alloc_capable);
 }
 
-- 
2.43.0


