Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75DAE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 06:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p1jG0LUP;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1AjhWBf2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1gwfOYjusgU818U0qw9rcCKIF/fxG6F+HMivs8B6Fbo=; b=p1jG0LUPDt31WtSi/QtQ8DDpOD
	F9Xgn4G5tNtYlv6BOfdWlGJeUywKDR1YfiyDGZTKS/JeRMnnqnf7Wd2B7eVmBuMWRxfwr2iohPpq5
	z7tIPqCRx/GgiBeVP8Yo/yRNNr1W3i0jcTriWE2rcCJ0iOQCmW91PcZ4bxefP/nFHwbZ+89xQmKd/
	36pbvrEGvWiY2/WVnNLCVWTv9AhBID2MzaMjQjolRqZlE6+ihmqDxUhl7G2q1ilSXQRsVHohA+wz0
	PuwWw4UWv0cWWwHzCAt6LMBF5v1EMm1zfDfKoFg5YoQ15isPSrU28FWTusGjhtSEevsexzcO3BsEP
	77oDC1DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHb4-00000006pFs-36Ln;
	Tue, 01 Dec 2026 06:44:14 +0000
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHaz-00000006pFJ-3uNY
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 06:44:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QZ93qmKv61Icd3Fg0+ILQRlsEm3dMqj4sExStjpw0SazcUQIB5dfWfkE87oNR1xNZl61+TOwyG9vIms8Rs7VPDDYnm5nUTQWk6vKkhz0pztmAcJDmjftkD06VTvC586HFRa6D5OPs5CipirTbuFoQaGfJbqxX3T5FVrSvrv9ns3z3FcZVnnW83I14fB8V3gtlmmKr31cmlW+4XSq+pAG0EZ2OdcxMnDFsJbxW8gIrOWTqNsrbZ/qlylUjMzWeYQVQ8GiXVfWoX5MOMgg7ZkSNWBPhG5fp8i0ZtgLUwuJplvaR8pHXRKVfBgtkss0gY8x9N8zHZQaaKAr2wKn9l9lEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1gwfOYjusgU818U0qw9rcCKIF/fxG6F+HMivs8B6Fbo=;
 b=Xngo4O7xn+SDZapZgnaZu9krpU6NUcDhyhKZRewk2tQZWyuQCiDN3ZggUqmYdFCTp7QHjGq3BST9lKCeknfTy9RDggKhQyjDdUjiA+akU1HklMxOgyxOsn2q/nff7C93D9DlcYL2TkyWSsY8kqFLUWIAff4/mOE0Jz4a9GNQaEQ7Wzr/iDyH9JCF2yg6p8ahPS6vL0tdZJAQTP2R0PnQqyFJ7n1Llrkyou5PjWY7wAotUvoqkdAcKIR/zowIjxOMrrAgPFCR1yzyohQ2ryBmCpVMza/XRXqH0aZFZTAmt/2pEF7LY0yWhl9Tg/JmIE9Qaf3YwPOa60tbiyapYCbzXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1gwfOYjusgU818U0qw9rcCKIF/fxG6F+HMivs8B6Fbo=;
 b=1AjhWBf2hTTH35+gD5TSk2F90Fyx1rn0MEkLuUSl8EpbBAiheC+V3ns4KdJMTfAGx0bmZO6/io87Hz7CJTVym/eTXW/tZhre6DQ5/zUJh/Us93af3k+OfYVythlUX4I84Po4P3DNzrlm6Ns32MQ0p2SS9KJiOgHRshectB5vu9E=
Received: from CH5P220CA0008.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1ef::12)
 by LV8PR12MB9619.namprd12.prod.outlook.com (2603:10b6:408:2a1::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 06:44:03 +0000
Received: from CH2PEPF000166BA.namprd04.prod.outlook.com
 (2603:10b6:610:1ef:cafe::15) by CH5P220CA0008.outlook.office365.com
 (2603:10b6:610:1ef::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.12 via Frontend Transport; Tue, 1
 Dec 2026 06:44:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH2PEPF000166BA.mail.protection.outlook.com (10.167.252.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 06:44:02 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 00:44:01 -0600
Received: from xhdradheys41.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 00:43:58 -0600
From: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
To: <sboyd@kernel.org>, <bmasney+clk@redhat.com>, <jbrunet+clk@baylibre.com>,
	<michal.simek@amd.com>, <shubhrajyoti.datta@amd.com>
CC: <linux-clk@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Subject: [PATCH 0/3] clk: zynqmp: fix out-of-bounds accesses in firmware clock parsing
Date: Tue, 1 Dec 2026 12:13:50 +0530
Message-ID: <20261201064353.238312-1-radhey.shyam.pandey@amd.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166BA:EE_|LV8PR12MB9619:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a9dd0bf-e851-4808-b8c4-08df4f767ce3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|18002099003|56012099006|11063799006|261009223027099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0EPeU8loxFhnZnY4XnwsAhNSHzvLo37mSaD6CXeNUAFpPhM9dZd4HDr0Oy6JAoaIg/Amfg/nmHssNTRjiojWgdTHhw5BBo0bVcZE5MtsRCecAlaaoKQtqJnkbSK3s4CjNOplWXXp7nhDBL96yKcgiucGrMEEzOWPZTyA3hlXtWWmnyX3kp3/3aa9qpOhPRd0YacdaZsRK3oarLdrMklco+2po3MwWi0pLESAZMv7GI/iIreWvn3Z++I++B5zTMWVVc0E/XqYWfCaEiUsduBAT6qXGIkP4dNZv9ksxqigu0pybEuSnCaY9HKR2b00e3fCOHlm1M2jSCasUQI8W9BboNwZSGMifnXfckNdM+r1FHER0zZYBEpoWLEC+l81SosPa/T6t7mST7v02/aNcZKClHqGl4uBrpGSZDeXuCosgPJtszmh4ao1LiyRGoLdsIlohPPN14QNJ0AuhIHrymKyaImstDpxB96cCSuqDJE5mvXB2Oamqo371V/gbe9zdC4Cmhbtei93p/83sMEDR0TeZuW9PY2zzc4KyLFoB9z28Qs36ypia1QPu6tcrVzfGOZhbOxpbkufq2V1GFjyzaz3+nhqZWNo/hUulg3iOIADoGm1p6kDkX6AGWEvtkDhWU2eHFrsgD3XwQeQKvkVQjKZSE2IMntYVC1YrV3ON+OI4oNWh62V+DRsnSYRa13SxRaiQsti+VTlxOq+ijXN2dsjTw==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(18002099003)(56012099006)(11063799006)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: v5+X1ZwsNBbPtNkLO5w9UPH8iRWJl17xlZ40hEnszqgLApgkPxuOycsaEiwmeHR9VrBrZ84pZ4n/LbPH+z4pHTrufxBBkkt670CqOFL71kJPmIpUg+H1ybPZKb971fMDis9F6CPsU+YA4er7/JkG0ahRb77oJ9a/d0vqVEPAtMM6N8QpEjCce2X7dasfta2/MtyZScNZwPga2edvmv3qg7ZJoa7ZS5U1ZB3Kust25U6QWxoVOkKf0LnS5fXSjq6JmjHywBvbd1tqS9z6tVH29I2gkUYV33g+9gbmTqC1M+KNb79boUnYfftkKPJZulFgYQl0UG1EeufpIEhXVbpK5dZOiFvD8zikVBa3TB7Z3m0FGo935lMb/7ZBA81wK5rFLrfR1emAuVvSWyw+MoF/xga+5dBTLrUx5ja4YixOepd0mxlDKRfFNiruUhwy8Nyl
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:44:02.9387
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a9dd0bf-e851-4808-b8c4-08df4f767ce3
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF000166BA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9619
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_224410_019371_F464818C 
X-CRM114-Status: UNSURE (   7.53  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ZynqMP clock driver builds its clock tree from PM firmware query
responses. The parsing helpers in clkc.c bound their writes by loop
arithmetic alone and never validate the values firmware returns, so a
response can be written past the end of the destination array or used
as an unchecked table index.

All three issues have been present since the driver was added:

  1/3  The topology fetch loop runs one iteration too many, writing up
       to three entries past the MAX_NODES topology array.

  2/3  The parent lookup is bounded by the count of resolved parents,
       which lags the write index, so parents[] can be overrun.

  3/3  The 4-bit topology type from firmware indexes clk_topology[] and
       clk_type_postfix[], which hold only seven entries; an
       out-of-range value can reach a function-pointer dereference.

Valid firmware responses are unaffected by this series.

Beesam Sridhar Sagar (3):
  clk: zynqmp: Fix off-by-one loop bound in zynqmp_clock_get_topology()
  clk: zynqmp: Fix unbounded parent array overflow in clock parent
    lookup
  clk: zynqmp: Fix unchecked type index into clock topology tables

 drivers/clk/zynqmp/clkc.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)


base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.43.0


