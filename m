Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED690606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DY911YGm;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KlpQYyDF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VHOksZGvPrqVVdL8nl50//WAl9S/+mkPEEx/6QWwFU4=; b=DY911YGmVEEYpJLPGR+/HFLt3Y
	dSYCxdSJYD1izfKU49xDG6hqU0s8IGGP07GPmSBk9zv9FiwcL72+on2kqD/k568vZbL26TJcPqWFF
	FYZnecG2ss1NRMXLsxbz9UDRzjQr00PRli66+M1aUrgPeLEHJmx1GfoNLnXywo0F5MRp33J6LXq2p
	ejlLoxCYAYDuJJ13K73uepacIx90smzsMi+FoLIa44hZwYXLV5G7KwMojwgkUV006Q38WU7xI/sDQ
	QQr8SjtSqThFCYVjZlhELlhobprUznb4dEvEs+rTWdxSsldRuCT3fekVv4J9dlZBhL33EXWBRLMpW
	dKQc32vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvXP-00000003W4e-3jU4;
	Mon, 30 Nov 2026 07:10:59 +0000
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvXK-00000003W3M-45ZI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:10:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qa+QIHEAnO6/p5ArfjpAXxSJjPVAzQ6xl62qVV6dzb5hAu27VqaMuI3xxHNcuYh4A3ZRZtpZ9Sc5JRkH60TosLkrdJ0m6DLzwoh/57l4g9eKfyXCDW5nfEvvpGNOLDK/K/jhFGzTtVIjJWRBZUXPiCZRAF4jQVEVhb4JPYIMPFix3jcCHAY5BO4Q3669Ph/b9hNERjpivzqSdUGtR1BL7Rz7YO1LA0iChqJiRx6rxeqQ4K0TZv5b14TZT8XL4/9JAAihxWJgCtxVNyLnoucq+LYYmwG3BIjrN7DHKlyjns+pEjfvmQYQ/SZ9j9P77UEYbdbTgnRUn0Ci/28ZLL/BZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VHOksZGvPrqVVdL8nl50//WAl9S/+mkPEEx/6QWwFU4=;
 b=w7Hw5ldsu9Iv0xgge4aDVxHiKVLcTNHDltQuPsJXQNGzllBVzEY3w4RYEeF7XGwS7Sy8qWWMlWqXpovytDPTSsrrSuYouNyXBRkzJ4ghds/VOlxiWgks1mxEK8Tx4yOTEdCNuCxjPArO3ADTD1a1xqubb8sZQDk3/KNuPI2nQCvdMjMn303IMuM5KSQi8BGCap2llsyGsMFP0eoWK4CtxK8wB0b0dlnL+4tY5TdxXUx3W63ntftQl83Y8Xhdv7gtq2+VCfK2caUltKtxor7q+y3ZorCXyACtVaTjTeO4nKYepnB+5V4qwUR0uD2SUoERNyDfsPu7qJzFX/b4M2ANow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VHOksZGvPrqVVdL8nl50//WAl9S/+mkPEEx/6QWwFU4=;
 b=KlpQYyDFt/RfD6FC81KiUWXMO+QcbBnb4hoSiI0Tf1YPy+sHk/7ofpIYeOwYYbYd+cwHFYbnODGzxIORBDRPyljDaAI4wMGW3EGyJevL/x8K40icisScYbHnGRjJzfmbtD5HhdJlT4Hu430xWCB0v9OOFKlaNN/brOaoD3CUc3I=
Received: from CH5PR02CA0016.namprd02.prod.outlook.com (2603:10b6:610:1ed::13)
 by CH3PR12MB9315.namprd12.prod.outlook.com (2603:10b6:610:1cf::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 07:10:47 +0000
Received: from DS8PEPF000000E1.namprd05.prod.outlook.com
 (2603:10b6:610:1ed:cafe::29) by CH5PR02CA0016.outlook.office365.com
 (2603:10b6:610:1ed::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 07:10:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS8PEPF000000E1.mail.protection.outlook.com (10.167.23.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 07:10:47 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:10:41 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:10:41 -0600
Received: from xhdrdevl202.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 01:10:37 -0600
From: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Michal Simek
	<michal.simek@amd.com>
CC: <linux-sound@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<naveen.gaddipati@amd.com>, <git@amd.com>, Dhanunjanrao Katta
	<katta.dhanunjanrao@amd.com>
Subject: [PATCH v2 2/6] ASoC: dt-bindings: xlnx,audio-formatter: add the AXI4-Stream clocks
Date: Mon, 30 Nov 2026 12:40:16 +0530
Message-ID: <20261130071020.2144873-3-katta.dhanunjanrao@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
References: <20261125114839.3642735-1-katta.dhanunjanrao@amd.com>
 <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E1:EE_|CH3PR12MB9315:EE_
X-MS-Office365-Filtering-Correlation-Id: 46c42453-a87a-4444-941a-08df4eb10ea2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: ArYTrlnTNzli/SomQqqM6yTwT7xRrK6hocfx4/nEH+c8UHCClxMVotJaoGQMbh/GdfmnbQlcKYVl1bBm2lPXEnYcF2hrdBFeXtl7cgRqDucfkKaTu/OM7a3rrEkKUfENL255f3I+1CP72QzrjwJCPPQ0t0VKmbNEuS+rQgfyXZkC2kspUOS3bTpUmjEY3PppIPLbVa8Br4f0wAKEtLyEWVH2Fiph3sYpZ8SgI3sZ9AbL9oqxdM7Icf7Q+ScECuw1aNmz+9KdoQ6Xcpg1d2XG0AuW7rJErv23yeIwga3JnA/61ebCTUF2ahbIvJjeNic/lZSukoV5aarQpgoTPltrvOtzPySPWY/KccbtnsCTThjFAgaNkmXAkbNOTDcnGOUzvnSy2ipDBJ8RGK1HzV33wnxIxt2LDaUYWgy4vMNLlWU2tMIh+mohQxJ9orhTV01fH6FF2hhjyXxKdvgIY6kEDM0KYX0fR0g8lVJ8n2eqK5pZ88jmys8Ydr2W7EunJjzLMAmqVRZMJDPlubbm1PJykPfgLpoE+phE2Wyx0sSHAGqJqbVKcjZqUJEmzWqemdHlhfox8LlBjxq8I1SyvdWum3l2Hli6PyV2MxVnnhN8vi2UHQi1/f3Lb0CxjPY3jBbepbJ5FYFim4v9O7DbeNFAbWNr6m97P1pcZKM2b5Fcv+lHaIt0LoAq4XBHYIvjlej6UbRd5UQnko5RWvQqxQK45Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ksmXZHAeb4iQcnJOD9VwLV/W/39C8dwo4fJ+ayCRbgb/b0xfFm9jj6i+iAi7RhoB16/pGawInSE1dZdcRit04dTj+sya4u2usOyzXXl92otmqLE6k02UMB7NAqg9k6egL/ptlL86nl2NN/CPdTdZCIRq170pCK8Y4/Hp+fDJz1rxBwuF/GYR/fSAEk2vQ7FEWbAw/4OZNcm8Qfam6juloXgoct5kHDjPgQ81H3Bm9+9gZsebXHyGBmahcUpthXBBIlL/z71ehYWOr3h7MdSCDC19RX2cRfAQwXKUsk5O5kQ2ZchuT3lX8CblRVU2MyccYmeZlzyc3DypF6j/nXmXv23PcDRLiP/v9ZMkm2H8tgZ4OrSdhXwaEWysQGA/wDDjua1odw13/haxifsWozZ7/Slp3tMmI98dEuYfRZrRqhFcihhxUpC1n9RBvt4R0lrk
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:10:47.0862
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 46c42453-a87a-4444-941a-08df4eb10ea2
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: DS8PEPF000000E1.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9315
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_231055_012855_A1A7FB9F 
X-CRM114-Status: GOOD (  15.07  )
X-Spam-Score: -2.1 (--)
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

The formatter has four clock inputs. Besides the AXI4-Lite control
clock and the audio master clock, each of the two data movers has its
own AXI4-Stream clock. Only the first two are described, so a device
tree that lists a stream clock fails validation.

Describe all four in the order the IP presents them, and keep the list
open at the end so that a design built without the S2MM mover does not
have to name its clock.

The descriptions of the two existing clocks are wrong as well.
s_axi_lite_aclk is the control interface clock and not a clock for the
data stream, and aud_mclk is the audio master clock.

Signed-off-by: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
---
 .../bindings/sound/xlnx,audio-formatter.yaml        | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml b/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
index ca78ba7a5338..4e9ded5c12ef 100644
--- a/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
+++ b/Documentation/devicetree/bindings/sound/xlnx,audio-formatter.yaml
@@ -38,12 +38,16 @@ properties:
     items:
       - const: s_axi_lite_aclk
       - const: aud_mclk
+      - const: m_axis_mm2s_aclk
+      - const: s_axis_s2mm_aclk
 
   clocks:
     minItems: 1
     items:
-      - description: clock for the axi data stream
-      - description: clock for the MEMS microphone data stream
+      - description: AXI4-Lite control interface clock
+      - description: audio master clock
+      - description: AXI4-Stream clock of the MM2S data mover
+      - description: AXI4-Stream clock of the S2MM data mover
 
 required:
   - compatible
@@ -66,7 +70,8 @@ examples:
       interrupt-names = "irq_mm2s", "irq_s2mm";
       interrupt-parent = <&gic>;
       interrupts = <0 104 4>, <0 105 4>;
-      clock-names = "s_axi_lite_aclk", "aud_mclk";
-      clocks = <&clk 71>, <&clk_wiz_1 0>;
+      clock-names = "s_axi_lite_aclk", "aud_mclk",
+                    "m_axis_mm2s_aclk", "s_axis_s2mm_aclk";
+      clocks = <&clk 71>, <&clk_wiz_1 0>, <&clk 72>, <&clk 73>;
     };
 ...
-- 
2.34.1


