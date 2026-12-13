Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB37E606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 16:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qu3K79SN;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EFcWiDjM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6lpDo5Dr+eJxeLFIu+TW7PL7XKhYdIxMAgmf7KSpT14=; b=Qu3K79SNQt5jChuPEkcnYOX9VV
	T9VGI+6+28JzYfxJLiDB5VmVgQDKsiHaGUbaA8zYVwOl9odZ6GtMfTj2DvjMhbVNS5zTYVcF0abMg
	9uXiX/f0kDlcGpriv4z5cQy9JjEbeElD9aHREO3YiUvAoZ2tR2M1lNJK3UyGJeaaBSj73bw3kLtTT
	Rgc4UMt2qiROyStqzVAcIFK5ZwLhVLAG+C05EWRKS56VU//9uCnQcWstnN2boPpk7wTVUZSKXCc00
	QG9JEvR3iIStW4VcE9WoSlr3Af5YuP2a9pyRFyu5tNnCVEDdsIT5v1PsCUSkrc+SIu8Hk5CxchzwR
	53SWa51Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcm5F-00000005HPH-3IZy;
	Sun, 13 Dec 2026 16:05:57 +0000
Received: from mail-centralusazlp170100005.outbound.protection.outlook.com ([2a01:111:f403:c111::5] helo=DM1PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcm59-00000005HMm-0WiF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 16:05:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bi1Otkg1QhuzdFYm2+NQqy475DNu4rwIRpWfz5+F1qsBtgO5w6/g6pKijy/DE0JprO0TIt79LoiLMvgEIsFFuyoF2RJkj7YNHBQl4bjcuXv1eoLLvH/tqMXs4eKAoboRnL3WWr/JUcdoMKMZ960xOarjRPclbkCXlUZaFnKgP6ZBea1qphVRGU3s1hprgBiJ6Au+zslMU5NYjjOuQDgR9NRbK6Y+JwwHAulbSipvvMrmLVrXsG+GqA3F/CaWQqernMLCAF0s0oGwWHuba2LFNtYn4WMvPgWO4o9Qr/hNlLXUv7/ocsdmawmjAotTDuWdn6gHDeR7oyWUOoEXfe7twQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6lpDo5Dr+eJxeLFIu+TW7PL7XKhYdIxMAgmf7KSpT14=;
 b=AoKD+2JIvSfafKGeOp5ztxRWGzP+rXs82mDGyAGvIY76RPExmnRQLc4fWptlRLzP++GEse+SaLaWtlFa8tVysUNfsHaCNZmP2WacDnkP70SbzE30V9MXgAWZha3pZEQuxcpRXi8SkwAAgrx8TJCk2bloMD+wWm8m8EWuuwAzs1rF2oTv8+K6DEp/MsCbYkMyg2SQ4YAefx1Wqp/nrQLY77iW4bm44m7mKzvQ7mhwZOyghY3FiQ9Pi0jCIoOOAzymOK2/WI3ljAYViww1B9T6+61VOfK6NFfWLnKvpZuDjOhuQwtpyDMyJG3EES0qv7C+PNhACOXmS3jLlxDBP8lP8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=codeconstruct.com.au
 smtp.mailfrom=nvidia.com; dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nvidia.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6lpDo5Dr+eJxeLFIu+TW7PL7XKhYdIxMAgmf7KSpT14=;
 b=EFcWiDjMnoruFHX2xqtVNG/9zJal+hqnRvvCMF7+uaHYjnC3bCeK0YbmK36dJb+2c4cULfvpSS9Lwb1iTyAra4S6eFKXhggb3CmGDuGmeAfNefwE4058TRdmp8hNv9ky9lyBY0Bq3xoEvV8vXndnJEV6p+V5ZQkx+Z62h9lltMqHUvjWjdpEK5OnIDQB1H0RHHRYp/Voji8giFCuiTFLNGrLV6pGvWEFnaGomVm9dwzvNRlp+dJu/QTuU213AM53rJgbusJ66jlOGjPtoBlZGS/JHfL8vEp5A5abaqXbO6JhfyAoPR1/xUaxWz9ch7cehPWbAENd2Q0P4/6gm7khkw==
Received: from DM6P244CA0015.NAMP244.PROD.OUTLOOK.COM (2603:10b6:5:174::24) by
 SA3PR12MB7784.namprd12.prod.outlook.com (2603:10b6:806:317::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.18; Sun, 13 Dec
 2026 16:05:41 +0000
Received: from DS2PEPF00007109.namprd05.prod.outlook.com
 (2603:10b6:5:174:cafe::8a) by DM6P244CA0015.outlook.office365.com
 (2603:10b6:5:174::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.4 via Frontend Transport; Sun, 13
 Dec 2026 16:05:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 DS2PEPF00007109.mail.protection.outlook.com (10.167.23.72) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Sun, 13 Dec 2026 16:05:40 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 08:05:27 -0800
Received: from nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Sun, 13 Dec
 2026 08:05:25 -0800
From: Jacky Huang <jackyhuang@nvidia.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>, Joel Stanley
	<joel@jms.id.au>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andrew Lunn
	<andrew@lunn.ch>
CC: Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>, Tan Siewert <tan.siewert@9elements.com>,
	<devicetree@vger.kernel.org>, <linux-aspeed@lists.ozlabs.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<openbmc@lists.ozlabs.org>, <jackyhuang@nvidia.com>
Subject: [PATCH v5 1/2] dt-bindings: arm: aspeed: Add NVIDIA VR-NVL BMC
Date: Mon, 14 Dec 2026 01:05:04 +0900
Message-ID: <20261213160505.441064-2-jackyhuang@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213160505.441064-1-jackyhuang@nvidia.com>
References: <20261213160505.441064-1-jackyhuang@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail203.nvidia.com (10.129.68.9) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007109:EE_|SA3PR12MB7784:EE_
X-MS-Office365-Filtering-Correlation-Id: 5966c60f-3f8c-488b-5705-08df5932ef42
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|22082099003|18002099003|10067099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: F3g/LDjpklwNJKThJfwuafKz8KEq1AjO9vxddTEQqdBqiqeftK5L0LOi+9hUyDH3H8AO/3CnzUX/oUxu2Oz2nteleF94ThfyNWVCpO8I/B9MaktabsJvD2Mg/D3+fRV6IobI5dUie3JkhWfnm/M9TZpJ6yIOM/drIGwx0pQ8MG02dkcOxZTd7gLNFZxkGdfdNpUJCUt1ZNpnFtyhpyswxN08U8tPiX0KjEGoqeh6pEDBe5cYx/BqS7xNA2pdwQrZmyw5C24PHQidjDxHwLtS3adBrKAwB9O9sdxjSficgpxfJJ3GiYR9Sui/ke3og4qkCVb3yFhUQpXu1NQ1Vo2k7mdO5NPOvi5L7V18N3Q/SliwFy0TUQgdWe0NRujWi2Yw8y5I9C2wG6rFSA7dh2uLfPA8Mt59jXzB4+y93jhbk1I4XfqNs6LB/pXeiSEbNSvufssCC5wo/kk7aqGUYlCVYKd0uStuadqJJHHBmCW606W79b1D6LAU9Vq6PLa1YpqYL+XmFWJBa/i4/k/Bx2Eppb8pWRo2Ht9oGSWQJ6VwicaAB6GZ0uJiOFJ+bysyLCHiVmSJiehwkgoHoEUWZqfTiFDxvyMljJvubYdUsGzYesqn8jyFFRdJwKD3X3O5sij8zl2AOoJkTjqzzTvInrwHFAJ1aJmCvZSelTQ/PQ1vZefJr8V+33aVIYl9QaLSCeHaO2CYcTp70x5eFmnnMEXwCw==
X-Forefront-Antispam-Report: CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(22082099003)(18002099003)(10067099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 78sTh0AZAYkx7JAH1BmkIHoDaOgoECQ4ORkGyS3Ld4cDh/5V+tevmbJPczynV/2WejQ9sGubwsrDDxdiqrvRfkXJvkvths3XuQtlF2qHpPOJOPEkn1PCoyzWrVhZDe0RQk/wPCCBUEuh3r6bkKgPnPZ1MkhPyoUUnwIoFpChuYJfcp1pwbkdw7cfc5QUzhY93Kqxd+oG6c+wJLygAjoekqDbA+RwJ9Hm8LpbmzvUUOJ/mYnf4wwMOXztFiVsMK887A6+V+mEj+SDYNS+BiK/ikkrwxOSjAED7fqvQwBMRww29k1p0mggwsiLMEjR9F2E7hYUkAslZEZZPVrU5JstfkrAczbUKIub8U5xUIq6vGBCxrs+Afa5BHd4ZoRno0gICVi//st+xFCAglXGlISOhf8fyCcPOdV0RK9HvxQwLm2dBW4Z6hG8CIXRVCURRubc
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 16:05:40.5814
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5966c60f-3f8c-488b-5705-08df5932ef42
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00007109.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7784
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_080551_188779_9C4C4030 
X-CRM114-Status: UNSURE (   8.02  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add NVIDIA's VR-NVL BMC board compatible.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jacky Huang <jackyhuang@nvidia.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index 0c53ed2bf420e..ed0d5fd5053de 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -120,6 +120,7 @@ properties:
               - nvidia,gb200nvl-bmc
               - nvidia,msx4-bmc
               - nvidia,vr-c2-bmc
+              - nvidia,vr-nvl-bmc
               - qcom,dc-scm-v1-bmc
               - quanta,s6q-bmc
               - ufispace,ncplite-bmc
-- 
2.43.0


