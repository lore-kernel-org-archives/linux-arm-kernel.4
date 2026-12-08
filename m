Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0BD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 10:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lQ4Kh6Ef;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=aXmBYinE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BKJ8z1zUfThRblK3waSeKvMnL0TKP9WRLlBLH8/B6xE=; b=lQ4Kh6Ef9eHFB7r0leI2V9M6fg
	6NFpYxZj8CPicv9wYXSnHLhDvRVeK0SvjkIMY4H+dmU94+lpkj+5LwYuB7Ivux9BrmivCkHwn1wGr
	upXaB+H92E+taaAHvaGWBobcqu2AZLcoNYVvSysVPXEca9FqOBf3hanOejmJ+rThnNGS7fY2fibak
	HSrL3l7G13Et1PhVT/RS1eza3wYA8Guz8eiGFdvDtMyRJlJFEIxRL9TzxQG0MbyTjC3LOFwOWUHwv
	w3ItJXsHtQL0/WW+jp2BIcJONQfnWquROSnEsQ5VAHmBQ7WGq9DR5WRPEruSLUTooCqmOFI/GMchl
	F2Yl6k3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasCL-00000008jR0-2RR1;
	Tue, 08 Dec 2026 10:13:25 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xasCJ-00000008jQf-1EQh
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 10:13:25 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g2w3uRZUew5MTGCt/mKa8YfVGdS8yh//1Z11SZDiJfns3kck4F8iWA48cBpqgESBKm5hMhjAPrkR/0VQRlggWs8VnGijNmnM5TGjj2NTfZZ2pjRiICEYxIwM3VO3kvjPkRSmigEAOz9/mIB1Q3234gFpobxtMkPh8lDbx6dlsV/SiIpd8S8qeIS1o2/IeB5iyIzXWkUQ6RySGNrqkXCaL98N1nz+PxWjMte2h7/S14tjNFh8m0FEJcaoQ+yrq3Vnbq2dtnT8JCI9ABRaPvG736/ey4RvifulfVJ2Q5V+by+cXRU1ZpUjQ0Sr6NcTJ1RwnVyJreqgpTSJMPJrtg6iVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BKJ8z1zUfThRblK3waSeKvMnL0TKP9WRLlBLH8/B6xE=;
 b=B4Zk0TaKRB+QONqd5h/ZftKbtP8ZA+LUWZvWexqEvF3AmXhX2ETAHSmNFYjG2QYG7DbgxzSOBT6tekF1c2n1Oys5YIXpuPVxU7jHtDC1UxW7O5oST6pLdaoQMmQcJKMVTa4/pwv0kCPSKN1rFPaKe0aRgYJ8qDS9Dd+bDjcDmrjXcUUdQGnzhYujJ1jqmZUpcQaP52jOsKummKV00kxyybQndVUq/AizECpNwIS5oOm+RzVXcx/g1qzCmb0mnTavz+nma5BVpX2Gt/zIgcamYEUkC9HtJrBH+N4RiKcoYqfsmGsRYsjjueM8NEmFtdOtDtdlmuExpf2FbUEHU6HhPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BKJ8z1zUfThRblK3waSeKvMnL0TKP9WRLlBLH8/B6xE=;
 b=aXmBYinE/zq+Mp4OeHDYjrnIVFvN/CdZhczm9GIPBYWvHGnauB8qdGREbJ9KP7eh5WJKGxA8ZF5b4DMy1Bn2cFStFsDGe4D1tdUNT2KMgTld6N92pSnC/pWrEn93+yLPZ01x6aw87IshGz1f/GattvaB3FtJB6n3Yka70gZZ5XtObg92NbqD+WT7HnhutCGe3GOnY7YUUHfiRzURvpOqzlNsnTCKi7uXAo06RO23t+gX38vJZzIsv+2ZljaT5ZBk05K38nIScqxjbcTgDWeiakE4k8w8vjbD6rL5Fv7WGUOmD2XQ3h9gSsNqxI58DIo6WND8WGdDFra9vFkkWxSUNg==
Received: from AS4P190CA0047.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:656::11)
 by DU0PR10MB5386.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:328::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 10:13:16 +0000
Received: from DB3PEPF0000885B.eurprd02.prod.outlook.com
 (2603:10a6:20b:656:cafe::9b) by AS4P190CA0047.outlook.office365.com
 (2603:10a6:20b:656::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 10:13:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB3PEPF0000885B.mail.protection.outlook.com (10.167.242.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 10:13:15 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 11:14:37 +0100
Received: from localhost (10.252.23.33) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 11:13:14 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Subject: [PATCH 0/2] ASoC: stm32: spdifrx: Fix control capture error
 handling
Date: Tue, 8 Dec 2026 11:13:03 +0100
Message-ID: <20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADDYF2sC/yXMQQqDMBBA0avIrBvQgNr2KqWEOJnUKdSGmSiCe
 Hdju3yL/zdQEiaFe7WB0MLK36mguVSAo59eZDgUg61t19j6auakWch/nKbAUVaXfMaR1Nzi0Pf
 YYhdshJInocjrb/14/q3z8CbM5w/2/QA3bneHfAAAAA==
X-Change-ID: 20261208-upstream_spdifrx_patches-9fb77c5c6d2f
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Liam Girdwood
	<lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela
	<perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>, <phucduc.bui@gmail.com>
CC: olivier moysan <olivier.moysan@st.com>, <linux-sound@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, Olivier Moysan
	<olivier.moysan@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885B:EE_|DU0PR10MB5386:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c0c06fa-c119-485e-c9f6-08df5513dfaf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|261028144727099003|10067099003|56012099006|261022105027099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261021121427099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: aPVdSTkPasvK6ax9JNxmkA+/RpGeRNsrJ7wYxzduZwXEUwrUNq2IV1WjQ3TTo2AaE5WzpSl/zgdMjJ26zgvzgsWaTsdj8VEknTsmIyb3/KMDZqJKw378toQ7w6TgrHxyJSabeAW/65x9NmwdEi0LweWWFz36AMQ2A9V8hXTqy4mhnNaquI3BEbehJ+TvODuVSpcLBvCLvWZBY0B4vSPnNPhyigKgW2LeyockifxA9W2OBEEZGnwBMIUoo/06IaJgc0DKNmeb7l/X/e7UNajfx2cr/gFNAndjrQUi1pwhD22IhO+9/kO8azwdMX7Y9cDMXtOd+XnDU2Cw3gkEu+dbX+mgpGJhaghqxD+41PLm7F0t+jTGm1cF5bty/U2slLnH/6dUJe3Cb4njHJNrPN2k+qK11dWHJpvLy8ZMtMalE8F2uSlfDqt9M8BMVEtL2ESH9sJQIQyvOmXO7mgnWZ/FL0AsswozHlsisIHO+Ve5W1oe5Y+7mVHE+WlF/vfLqTiJ/qrDFcikA2egalQwWfRbPaUYTTT3M7gVQj7x05H1MV86Yb2aOVuawDTZuIaAmu8vjsag8eSwdP5Lklou79QKk1bCTsXgZTHhFywagaAzybXsQkhD9qa/2n7CxQQr2mh83XxXbVrJot65+au4dQSspAGtesjtuNEMZM/4e6wD1w70Ssh3iekA54x93iLMFjaORzo2aIKd99H3dGyqxSV0rg==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(261028144727099003)(10067099003)(56012099006)(261022105027099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261021121427099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2y/3r55v45cmZtgBsPxIPCtn9ttQeDEhQqjn3V00yeyB4gw+YjT4hDX2mHBPpXxZBiYN+RUi3rN+UmCwbTMBebl56kHZcdkOBqJAJFNClt9FbUq89Z9JjSlkrp09lIgjoclhxlXrQMo5K5dR2kfq9UgU8LOZClexZWbpzWZjEEmyW5UGZmTl8J+3gX86e2gQOCCJl0l2NMb04pKEMoSBV1IEnLQsfcluGZC3pqwDDuxDcpKNpy5XTC/roTeHOcM8Hp8Acb6V2MwktdzxvhEaMQYkE24AiLebRcHP4Jh1rxn1fJXLOzC9TWRhyJi9f3mfwfEMfkFtwjUXtqv/7wTx9eOOkPfqD0i9BnzXUpoM5DBodB3+Ir6SWCsKqGlA3DiZc3V6tTRyiE7cRTEzNAMak9RcG/gg7p5Qv2EGbaF4hJcsw7Rf43iAb9782ASEVb1O
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:13:15.4349
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c0c06fa-c119-485e-c9f6-08df5513dfaf
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF0000885B.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5386
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_021323_594645_9E24BE67 
X-CRM114-Status: UNSURE (   6.34  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two error paths in STM32 SPDIFRX control capture.

The first patch stops the control DMA transfer when setup fails after
it has been started.

The second balances the synchronization refcount when enabling sync
interrupts fails: take the reference before enabling interrupts and
release it through stm32_spdifrx_stop() on the error path.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
Olivier Moysan (2):
      ASoC: stm32: spdifrx: Stop control DMA on setup errors
      ASoC: stm32: spdifrx: Balance refcount on control sync failure

 sound/soc/stm/stm32_spdifrx.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)
---
base-commit: 55e3cceb79dd408d2ea5966541038485c0bd0137
change-id: 20261208-upstream_spdifrx_patches-9fb77c5c6d2f

Best regards,
--  
Olivier Moysan <olivier.moysan@foss.st.com>


