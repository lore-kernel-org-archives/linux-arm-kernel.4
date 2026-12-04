Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F76F606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 05:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OyA1iSjG;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rgbGVrfN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=V59oPbcNJ5M6n5fIT3jjIEyLJbFKC6POZ8FTO3rZjP8=; b=OyA1iSjGY35XVQJMyFB7+BORqg
	K5GbqqgnUBeL+XEbD/U0hJTNLx1u1i9elATMmTKDH4ykA78KZop+a5u7hr5W4NwMr3UJqPmSGb1Rw
	ulneJqtoEmAiAmdX4BrItMw1eQnzLIi2KS7gRe5SCM4juWBsZG4DWsMXJSS2vP7sMfW4W9zfuaAj/
	wu9+vG7+y6MgHK/s+Pbbnj4dcsWHxve9TgjiRAUw4M5z7MkgbnFDB7W+4KFWFYWj/kuzqaXcYcaho
	D6YU8wgyOxcr0/66wMtAsnMBT/lNVzkxz6skbhIJngdq8H0JzJ0omdXbxwlGsI/Ywe7xcma1JD7/V
	e2TlIqDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZLoU-0000000GhXm-3l3g;
	Fri, 04 Dec 2026 05:26:30 +0000
Received: from mail-southcentralusazon11011049.outbound.protection.outlook.com ([40.93.194.49] helo=SN4PR0501CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZLoR-0000000GhXE-3DoI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 05:26:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UyNK9JVhRIjwC2DSEr0ZbuWA0SPtfTmXHDjfrlfbg3F/IcCrUyxR4rjjOwiprwUjCOGNFlOaQqDkOOOSGVEYuptJDM4+mvz/UKkSONMGDu73PlFxdAEVFyizlMqG+CEoTqi8RXNhoj+GrzNtZSfRBE7sB3eG6WCfQfvU0stjpmrN/9susV5HcC6hRykxlz3i1/DM1LoB6ScwtwT+7GSYN1vKeTERKjS7B9jWd4gCIVH8m0fX9Zn4I3fOc6iBX9slyScA8+d8Ddp0BR7oUp1i/Y9cw9e1VWsBFk2wDI0APUU4t0AKCmaI3tr29mQwrcEDL6JGsCKzgTMsQgvT8nxtbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V59oPbcNJ5M6n5fIT3jjIEyLJbFKC6POZ8FTO3rZjP8=;
 b=cwkBXRfF+oioGFLOlyP1ppFfF+hgZRdizoX8kFzwmdWX5NVdYn1Rjiyl86hinklFmsGqtsdmJoKmTRKBhP4VfEx+2b7dMLs77HnWql+T8f1qLl8WdIlaoaiPCTvTGgE3ZlnvVaROQ9D0EhdCFkrzGolhvaU1m0qyYOyaCgbYbnuvrdhSRMbcEQW3fMqEvXiUn7ms/LawCHVPy8OYFsbBnxil+CDGL4aMK00kdW6ERdUD1D/ga0srz/B+53fenHDDx94ruS0AsSJelPqEmM2/xUmnkYO+XB1/yPOoipG4gnF0GzH8dgbEDZ+HWBoui4odobjynN3ciuhbxUJ1CQIExw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V59oPbcNJ5M6n5fIT3jjIEyLJbFKC6POZ8FTO3rZjP8=;
 b=rgbGVrfN+b4au5GCwwoITo9NzvEcs2XX6j4J3tO0LIJjmjlNseQFg623bOEoqf874sSBt5o9VSTgvwTaVzgCT+Hy4c/D6vLZsO4V0nWE9zuTjhKsSDg3QbLCcJeKkFDWSMQ8T/7Y985++/mzQhc8CLqvEfGyUzVg6py5RYS0y40=
Received: from MW4PR04CA0379.namprd04.prod.outlook.com (2603:10b6:303:81::24)
 by PH7PR12MB7284.namprd12.prod.outlook.com (2603:10b6:510:20b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 05:26:20 +0000
Received: from BY1PEPF0002696A.namprd05.prod.outlook.com
 (2603:10b6:303:81:cafe::ab) by MW4PR04CA0379.outlook.office365.com
 (2603:10b6:303:81::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 05:26:19 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 BY1PEPF0002696A.mail.protection.outlook.com (10.167.244.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 05:26:19 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 3 Dec
 2026 23:26:17 -0600
Received: from xhdakumarma40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 3 Dec 2026 23:26:15 -0600
From: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
To: Michal Simek <michal.simek@amd.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <git@amd.com>, <amitrkcian2002@gmail.com>,
	Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
Subject: [PATCH] arm64: versal-net: Remove cdns,is-dma property
Date: Fri, 4 Dec 2026 10:56:05 +0530
Message-ID: <20261204052605.1707151-1-amit.kumar-mahapatra@amd.com>
X-Mailer: git-send-email 2.44.4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0002696A:EE_|PH7PR12MB7284:EE_
X-MS-Office365-Filtering-Correlation-Id: 088bb5a8-f1c0-44fc-24b0-08df51c72050
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|10067099003|261021121427099003|261021123027099003|261026121527099003|261028144727099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: dlNM6okyZkuUccUAKIUX4YLP4t4iAx/DL5sicxnVZSIG+WJZdO2NZx/TzoFbFXPcO74XCZsTGSmdHnNqpisgtvVyqD+VQfQcZiTTc8GN8S9VOy3C1mL+qwk0XzPzjn3+RoTs1g7V6nxkD96trkZHXHcPhBXkI5QheJxEuZsuCHOMzjg6QspkmDk8872mDU0DJneEa496qbCAFjZdAk69uUi5xbvcDrhMcvjFiO9adMBn2S/grMFkhm+TNczhi+FZBZHM7+rCxwz6fba51puSWfufs4uWNZVk+VenIOcqzcsvo+I2da5o3W+58OK0ZQZQE3W2tVVC73hPWUYdewLf9UdrlU32olR/eOmMVSeQKz4l5693nsge57tVQDgmpxIlce/cNMrfMkHBNEY/rULpsrpyVnS1lf3acRKYlDJ/2lEzkFf1YVdKwBGmiRziasAZbJcJp+uh7aYX6JzR7Yi3HoAHX/Yj1Xbh/Kth3aYbHvhk6qPHuxsENczKmXQN3kPBEc+UHj/5K+83hzkPLkfZiOXzuhOY9CNjbTUxrzP/QhsGK+/0XYfmyL1/RJ3yf7mf+oyG0dme7mL2CqFpW94ZYHxqAJcTqjTR9Pz5BDnl9OnWW2yMQ3f+X/HfUqEsMJ8rFWyx+IA/AVGrwPwPxYm8wYwBgB4Vfgk3NwqB/4Kl0RSV1WD04s5VI0QNIi3DVOTYV6ZC76vdF2PMfJnG1C2svA==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261028144727099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261009223027099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oeIjhojwuTfSu6OnDPstyttRlLLGjvpvGOyEBDiCltNgP3cvir/GdcoPlU/6zQmzGl6Fbpvfz4T1woqAJ/38KxezjqmRBcccYD/a9jRyWsKMKPwiAZo4OmC1ggM5yFO3WCmmaFv3emdd4t8FAEBTksR4nxjik00BwF+mtX0J/+cbh5RZhcdUdX0Z6Dhnk4z9vJwqmaP+XBg3MuWaDmYD33WmBD0Dvu2NVur77Sbt8R8rDBNg2Hl81/VFh7Hnq7mJnWAH4KuwXCvBlct/jwLDikE79tBVEzyLuu2h808Wa2cq3+p05UNtivQKVhj/RUjSPQm/hfcxyJmklXcc7oWF0TVfuaGm7628RvXhLFkZTNB8QZab/ivc0F4T6QR/exLYqJ9iU5wDFgnKzocQpkmxBsTV+LEd6ItNUVc+mrNj2yj1TpJq6ewO04R+1N8K8x/7
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 05:26:19.1311
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 088bb5a8-f1c0-44fc-24b0-08df51c72050
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF0002696A.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7284
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_212627_813010_E0B0FF2A 
X-CRM114-Status: GOOD (  11.42  )
X-Spam-Score: -2.3 (--)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

cdns,is-dma is not documented in the Cadence QSPI binding. dt-validate
cannot determine its type, and a board that enables the OSPI controller
fails dtbs_check with "'cdns,is-dma' was unexpected".

The property was only ever read by U-Boot, and U-Boot commit
55e097ec88af ("spi: cadence: Remove cdns,is-dma DT property") replaced it
with a check of the compatible string. No Linux driver reads it. Remove
it.

Fixes: 99adc5299f7a ("arm64: versal-net: Add description for b2197-00 revA board")
Signed-off-by: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
---
 arch/arm64/boot/dts/xilinx/versal-net.dtsi | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/xilinx/versal-net.dtsi b/arch/arm64/boot/dts/xilinx/versal-net.dtsi
index 21bb917bcba1..1a6b415bb72b 100644
--- a/arch/arm64/boot/dts/xilinx/versal-net.dtsi
+++ b/arch/arm64/boot/dts/xilinx/versal-net.dtsi
@@ -946,7 +946,6 @@
 			interrupts = <0 182 4>;
 			cdns,fifo-depth = <256>;
 			cdns,fifo-width = <4>;
-			cdns,is-dma = <1>; /* u-boot specific */
 			cdns,trigger-address = <0xc0000000>;
 		};
 
-- 
2.44.4


