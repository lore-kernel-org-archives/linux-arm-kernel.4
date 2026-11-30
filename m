Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F434606A6A0
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vd3tqvPh;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=P0/ex9Sc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3FLTWF6eR50zNSMwkKYkqDClNHLv07HdvdjPX6gtmwg=; b=Vd3tqvPhH5pAoAw/Pj2GbQ+NNI
	C7C+QaP3lLZBiF401tswgNj84mZs+l9MvL31HePJ/XPNkFhRo6uHj8fzeEnOikXtvD3fmBcsvbnxE
	dlzt1PbbCS0DrDBkRP1+8V56gyTrlHIyzwvT4YVvGVnTcESmeey5SbNdiDrjAqdiUiXBB4VKNmtt7
	R933ztiEos/EFtfAINEK+xRca9VqOByWNsrKbEMPtJ/aotS0f8ylK3uVlMTIegiSA9ywu57covaD5
	X52cZ/6whdPyBAEeHLAysO7HT+vdRns4vu/UUv1qpLRdM5c/KBESPrHq1Bo8xN18p2JAxlVPcg/ck
	5JQO15sQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvXj-00000003WAm-2Zdf;
	Mon, 30 Nov 2026 07:11:19 +0000
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXvXR-00000003W5N-1xLu
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:11:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HxmvNGWGr1ssEjxlufKgoGe78f08R3B2Zf0Zsq4slnCGPjfzQOd2DAqdkCnDOsER5krr6eseZRktD1MO+s7HmtFGZ7pRZx8bJZ22LIIjmPFQZK+vmHEp6sQ1v9fYwk0iGltX+fuuUp8QT/gcQ/dwqQwuSSxNztBzBGO5e12TPqRbEGKsGb1gFJPrQZiRl/0tRpvIkBhgotNeuXIlfdoW/tUh/IidIVowZPz/WgVKGlZ6mEL0n3caDWBS0THNRzMKRpZZkatd/qpUtt3jzgoJwM3eAq9AkS5XHodO0+THwT+TVfQvQ3YcBsR0+HhG6g4EUKLw6uLoyn2W9cedQO588Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3FLTWF6eR50zNSMwkKYkqDClNHLv07HdvdjPX6gtmwg=;
 b=PsBq/De0VxMYGILo+eyJ7fK1Rjl92ezUzQuezPMO2gm/Gf6uQrg6fFQQ3M7mMLyifHRn9vR8bagEiMt3rJgdHMPuciKFfnEmoQdtwi74hxUGSF6n2GgvBuVLd3JgwHLXQpFZnHNkjACVCGRi5ZbFfg2CLljS/NPMLdYgGVUXmK5w+TBoov+m4RK43c+4trfseLIVv9hGJ45rQwF0KZrTrn5sflJBIqVpqMaQqBtlezUWokycdqxCfZkH7L2Hj8+lL6MdNJ+oNpjhHL7Q2xHbsQAzZJHB6dyQbP/4ONKss3RTR7MRMpD2/qRoQGepgyP3tbo6C1djua04bqpQRqZxqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3FLTWF6eR50zNSMwkKYkqDClNHLv07HdvdjPX6gtmwg=;
 b=P0/ex9ScJ7iK0akruR1V7Zg+x3DVDEqIl5OBz41WULSUMJOC7NghPYHYJOr8i2SAoiSU0ac2Zv3Y678Ju1SgqNbggxkdkFopJ+LQaOsD2GA3DBz4G4raborWe55Wr1bA/hkBy1sQ3ElT5JXhMQiQrL80OMw1rGdl2hMrvefrEKM=
Received: from MW4PR03CA0146.namprd03.prod.outlook.com (2603:10b6:303:8c::31)
 by MN2PR12MB4485.namprd12.prod.outlook.com (2603:10b6:208:269::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 07:10:55 +0000
Received: from MWH0EPF000C6189.namprd02.prod.outlook.com
 (2603:10b6:303:8c:cafe::94) by MW4PR03CA0146.outlook.office365.com
 (2603:10b6:303:8c::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 07:10:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000C6189.mail.protection.outlook.com (10.167.249.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 07:10:55 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:10:50 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 01:10:50 -0600
Received: from xhdrdevl202.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 01:10:46 -0600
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
Subject: [PATCH v2 4/6] ASoC: xlnx: formatter: get the stream and audio clocks
Date: Mon, 30 Nov 2026 12:40:18 +0530
Message-ID: <20261130071020.2144873-5-katta.dhanunjanrao@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6189:EE_|MN2PR12MB4485:EE_
X-MS-Office365-Filtering-Correlation-Id: 4550f6f7-3c56-4f99-55e9-08df4eb1138a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|7416014|376014|23010399003|36860700016|6133799003|18002099003|22082099003|4143699003|56012099006|11063799006|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: WlfBjqmRp6t58dcDCdGAiYSMHogy6hZTw0JzePucDIjE3r4JPCw/rY6PagDkQAmU52t8hvk6cgRSLo/fRTZ/qnSc6mSDxngvE2uaMw0EgG70cBs2AgrQX/YHRUDnOWjvwm6O8JYH5jy07NS2Bf65M5fpbljKjcAG5A10IWBdmES/5CvonmRZI8j4bjlvIXv9EZmM+m5XT3blrePVyZTqLfMwsf6Qq4YxzZluZn9sJvfendLnPERJezOKLkpF89yFpvMrEv7G7RaMn6m8rM5jrwBu268aol/RjK2UvKRiM+hqrCWqe8uGmljEPst+eDizjCzHAXepIyJK9VWdBPign0u8h6gp7KEzpflm6ngBWK5+MKNQyEFWwg4g/jpJqjhZ0NLYW+r7gJsdL4vaDvNapmp97UuDJOIrQ6efyKyjCfbix9myO9xiceGnpGF9tVfxg3XkOS1SxJotCq7QkcRiOaelsxH/U+US/TpRE8ivMbUuR66o6gSEYgauruJWOha4BKaN7oNhmj/8mek1Ywf8Q04BHtdNd2kVkDMj8yhAljRBrtwR+n7hoacP8zqsCmzKSJv0MzozKysg6nEQgCtw+fz8dccoUqgAJf7nI4ERIdcmfFe7g4rasi7wHnmOBfVAKtRRn6NcopiGCKHxv519/hcXJbkqKDJN1itGhCsfvxbl7Qo1iFvphIhnDW9MRkPNgk1I/6d3VZw+AhZv9gEhkg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(7416014)(376014)(23010399003)(36860700016)(6133799003)(18002099003)(22082099003)(4143699003)(56012099006)(11063799006)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: NnNBiIkaNa24oBgKrg0PZlKp1GbMq40CF9cIn2e4qVwmfO2LBu7osUXXVdBNNNEtgzrazyz5RFwMFE7KCmCd9d3HoJKW9qiZ4FqNzVWcVBQ98h06y2/+wSUx+0oKD9J8/PFjZnU/AYcVU2dSaKPT5gB1JAlYZRjei0lOgzoJUygZgbox+khJYoBvtRPgDXOg8w/HUkqJXqRTfSpumSAEyNmtMvM/BVoxQ3tD3yy7nGJVDe8V1sl5rEmBgPBOCjRFCYzCJUjOgEFAMm9Jq7F0wrhpAIA/6u9Z4ufDDQtrifLOnTLkyX2A+diwc2T4g7kWIQTcXXBywepCkAzl4Hy/YFIHl/MpH6iuZ+x498mu9pZYMsTHwi5AoEp6oi7WhJBTB8DvTUZk+2fbvl2t3HOqXk/yLLyD7sPOkKggju4rh1fb/XLG7+nUb43Dajga0wxm
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:10:55.1532
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4550f6f7-3c56-4f99-55e9-08df4eb1138a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: MWH0EPF000C6189.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4485
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_231106_052214_EC12C9D4 
X-CRM114-Status: GOOD (  17.98  )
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

The driver only requests s_axi_lite_aclk. The audio master clock and
the AXI4-Stream clock of each data mover are used but never claimed,
so the formatter works only for as long as something else in the
design keeps them running.

Request them through the common clock framework. The stream clock is
taken in the branch that already checks the core configuration
register for its data mover, so a playback only or capture only design
is not asked for a clock it does not have.

All three are optional. The binding lets a device tree name
s_axi_lite_aclk alone and those device trees have to keep working.

Signed-off-by: Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
---
 sound/soc/xilinx/xlnx_formatter_pcm.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/sound/soc/xilinx/xlnx_formatter_pcm.c b/sound/soc/xilinx/xlnx_formatter_pcm.c
index 2699bef216b1..fa7419439ec7 100644
--- a/sound/soc/xilinx/xlnx_formatter_pcm.c
+++ b/sound/soc/xilinx/xlnx_formatter_pcm.c
@@ -596,12 +596,17 @@ static int xlnx_formatter_pcm_probe(struct platform_device *pdev)
 	u32 val;
 	struct xlnx_pcm_drv_data *aud_drv_data;
 	struct device *dev = &pdev->dev;
-	struct clk *axi_clk;
+	struct clk *axi_clk, *aud_mclk, *axis_clk;
 
 	axi_clk = devm_clk_get_enabled(dev, "s_axi_lite_aclk");
 	if (IS_ERR(axi_clk))
 		return dev_err_probe(dev, PTR_ERR(axi_clk), "failed to get s_axi_lite_aclk");
 
+	aud_mclk = devm_clk_get_optional_enabled(dev, "aud_mclk");
+	if (IS_ERR(aud_mclk))
+		return dev_err_probe(dev, PTR_ERR(aud_mclk),
+				     "failed to get aud_mclk\n");
+
 	aud_drv_data = devm_kzalloc_obj(dev, *aud_drv_data);
 	if (!aud_drv_data)
 		return -ENOMEM;
@@ -612,6 +617,12 @@ static int xlnx_formatter_pcm_probe(struct platform_device *pdev)
 
 	val = readl(aud_drv_data->mmio + XLNX_AUD_CORE_CONFIG);
 	if (val & AUD_CFG_MM2S_MASK) {
+		axis_clk = devm_clk_get_optional_enabled(dev,
+							 "m_axis_mm2s_aclk");
+		if (IS_ERR(axis_clk))
+			return dev_err_probe(dev, PTR_ERR(axis_clk),
+					     "failed to get m_axis_mm2s_aclk\n");
+
 		aud_drv_data->mm2s_presence = true;
 		ret = xlnx_formatter_pcm_reset(aud_drv_data->mmio +
 					       XLNX_MM2S_OFFSET);
@@ -633,6 +644,12 @@ static int xlnx_formatter_pcm_probe(struct platform_device *pdev)
 			return ret;
 	}
 	if (val & AUD_CFG_S2MM_MASK) {
+		axis_clk = devm_clk_get_optional_enabled(dev,
+							 "s_axis_s2mm_aclk");
+		if (IS_ERR(axis_clk))
+			return dev_err_probe(dev, PTR_ERR(axis_clk),
+					     "failed to get s_axis_s2mm_aclk\n");
+
 		aud_drv_data->s2mm_presence = true;
 		ret = xlnx_formatter_pcm_reset(aud_drv_data->mmio +
 					       XLNX_S2MM_OFFSET);
-- 
2.34.1


