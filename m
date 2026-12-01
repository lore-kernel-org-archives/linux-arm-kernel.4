Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27026606E615
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K30oU+Ue;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=NLgEpRgM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iB/8f3UKizQdnuS9b3t3YsecAYk1mfrRtS2b8lIbyMA=; b=K30oU+Ue3sMBBJ
	FCqdPZYjPN8n3+HeDyAJF3fAmbC9AQUoKMiWTVol59G2H3H0apOz0pVD8PcHWHF0bb1/Sj/EVVYT+
	/j08Q6L4ZMPWNzkYtEyRbwxsatAonR6SnMQ9jF+dgZFvb5UYL7bqGvTcSZfQM1+Sexw128V/ZMOkx
	20hmnS7G27F1T6gLej0oV9RiIvQhYTBW5u9OZbXhqg7mbbYs7aM/P+EMwHzxc13kqk7jHRNNeLZpK
	vx+97srbPLvj1xC/uBzr9HxpckosEapuEh/fNs/sNU2s6SN2wOcgzjxYKAhB0U5rf/MCrylVAOIRz
	MNs5cF6ZL6+wCXqY5ruw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQaX-00000008hoG-2g9g;
	Tue, 01 Dec 2026 16:20:17 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQaP-00000008heg-28GG
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 16:20:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jTzKaP6AVND3d7r4MDmTTrJKuj6l5rj92O3nGXDSxz8JdrxTHqaqlYyI0DKq/EBR42IIiztZTTq9Bt0pubxWHcYDOU597EpD36EjuJERCYe4LAbvJw1txl9jQ8bhidi683X7aFrplL724EAPioPz5zLqLfjVbskIrG2Z2JqryWOiK/uFt5YOuxr2NWPjZD6WtEx94dLnt6jsaoPK4qjfuPv4zDulazyE6w8sJBqbZNcQOlKULDcLDPW8bW4BiMZdNrbbDJ4g7+g8x7Vd0Q/VtIZ8KZrWQKfem2Y3CXVWx5vYPeW+aKvNYgoKQSZKX0kNW5J88lZDB2FIAEDJorh9QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iB/8f3UKizQdnuS9b3t3YsecAYk1mfrRtS2b8lIbyMA=;
 b=X7OTXy9L1elO9J6N8HTD0BackY7/dLyQnoNidyJdN6mBaAjjvt+UNqZuMT146KyJG9QDhKlfP1eUS8RNGdagSyoqNPerBEc1GmJZ8PAMMfwUs6G/ITPYjCHc3aBZpcHeVUu+J0WDVAopQK++6K8ZSnwegJmZ48RubUzhdiHhMoIBKTQYZZ6AjM3ES1mY+cMabVvqeKbnlR8TXqSwvF7kp2gP1Q1Ls9Ai/nFg8oNnTvoxoch2dXAfoqjibYXl4j/F5FUnLomnFCF8eYEo6CdIwnbdAk7pDDnROrpc2lCbJ5F0TItgz80FgUb4hqQy42tsX1oPfBw33fVIfIf/j0FaDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iB/8f3UKizQdnuS9b3t3YsecAYk1mfrRtS2b8lIbyMA=;
 b=NLgEpRgMjkkcEEM5jujCpzKRjJyI6zS9xg0MkAOCKWhLzutVH3wsKsmpwt5QbA4QFGWmQ/n1CfPaIbNw9O1lKpOf5W69D3Rt28iwUafDC9VQp8AwqePOfzyicXdFU0T6QrtPny1AbOv9WRSieXOYVm3ao6wsxmqyTjyXuU/QBzzIzBVMSikyJKV+D6/dqvHK3Z/8VApbsbPatCJnqv70wrzWk7Cu23gXiCrAc4bmQvitR/n9px4nEa8ao4YIKyUIXiXoa4ply21jpu9hilAMXriP7tG7DYENuP9nsphLQ1tjCjyAgyu8i5DKNAco11JV6E3BqtwuIE6TU4fHJepTKA==
Received: from DUZPR01CA0188.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::27) by MIWPR10MB781578.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:290:d8::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:20:04 +0000
Received: from DB1PEPF000509FB.eurprd03.prod.outlook.com
 (2603:10a6:10:4b6:cafe::4) by DUZPR01CA0188.outlook.office365.com
 (2603:10a6:10:4b6::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 16:20:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509FB.mail.protection.outlook.com (10.167.242.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 16:20:04 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:21:22 +0100
Received: from localhost (10.48.86.101) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 17:20:03 +0100
From: Christophe Kerello <christophe.kerello@foss.st.com>
Date: Tue, 1 Dec 2026 17:18:40 +0100
Subject: [PATCH 1/6] dt-bindings: mmc: arm,pl18x: Relax the reg size when
 the periphid is set
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261201-stm32mp21-sdmmc-remap-v1-1-950e0f9abb43@foss.st.com>
References: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com>
In-Reply-To: <20261201-stm32mp21-sdmmc-remap-v1-0-950e0f9abb43@foss.st.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Linus
 Walleij" <linusw@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Russell King
	<linux@armlinux.org.uk>
CC: <linux-mmc@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
	Christophe Kerello <christophe.kerello@foss.st.com>
X-Mailer: b4 0.17-dev-79e7b
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509FB:EE_|MIWPR10MB781578:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ba8b9c9-856f-4b14-35c4-08df4fc6f504
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|7416014|56012099006|261026121527099003|10067099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: A+iYDnxlhJ0a43xmhg8ZcFBfD7dGhgkkVzeRFGOzO7WkqNiXuoQ6VqgTYrqsbEskWut0OpH2M2imUcy7NP1Cbh7VjleJ+3IemDCGDxFxy0TuPIb/RDLLPnqT7omawrlqCTkBXC0WSQccrFAqys7n4EO+B29JgXmpmPHf+mVKidvJVkxgJdIwYuyb5UyfPanU2DdokoRO5VmBU7N0JYIJxmquw/Iqca4qLJLFGzUI7luA60IgrA+Q1aA/tNO8PUJ0VMeprEfZ9JhlMSG1YyCwlvnqUk3SoSsOMcfp9HpFMRE8rNKedsNsM+J48LqsssQHy5SKRv3tlUYweN5y6ODE4acchmg/+G4OhNRM0IoJncWeV6DgHZePQSS8locWvnZxjRpYiByQAFox0SXMNSSauqSS87hVScWaNutUyhupnThsuwB52BKYv5wYAyUDSjxP1wcZHTVXONThgAAiiUDTCbiF2Q1d7YqTscyOoiWMwqSNSFy1pQpl2rYf2I9W2xz5Nn94slYroycpXOfvjXZcES1b8aQ9uLrxq8zQKOALy5yEiFaM9CNbuSEvCZe1v+o5HGeY9UBnHcIYBJ11uSEv95oHlKoptj90Lj1xevq+uhsEihyv9AIPauaQ/PIYQzWnrWLFFmmrMbKSBuRsKlb1EDcWwAZKnjOIvP2MsBpQbSaLRPWFoCZTm7wclnUULHP24RCfcIXTibUKr5du7TR6kg==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(7416014)(56012099006)(261026121527099003)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: RmnAqCfMOrvYU0JmoO2qPcCPHFrJ01Q2fKCVC2/y9NWxrdGhxJX53tfpEBrPpR99D7k44UIdBoXht/BljT38M35YgHgRtP+XZ3JYYnUw1ddKcFjliu4U12xWCPdDNFAlJOZPfnTzniLe7stx8MNd+lKVC5mX/+Lxhkt6eTli/zwdtBNsBP5KXe6F9O+nnt4sTKtS5fYAFhH51AlcEuOLnVtBkwRCY50RaVgAHxhgdD7/Eo3Yav5/ZodksCtDP+EPF7mD3YnfKdIaTXmseuxe15k4TUVDQSGgWFoopCIXQkj6STu7hZXlD6RlB0ubbly4FeW5XU2UwcEuQ9rf/4nJ3TQ2rr2GhBlzsWMKRmTAXxUNMKNbNzYNvPyvdq4h56J+hA+BczRHE/+IhaO2kMuvUGI3wDBl5y9Ny5anQZp2vqfsF1KhBOsfdlHZfMWpCENe
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:20:04.1506
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ba8b9c9-856f-4b14-35c4-08df4fc6f504
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509FB.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIWPR10MB781578
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_082009_572786_A1A3137E 
X-CRM114-Status: GOOD (  11.00  )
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

The 4KB size of the MMIO memory window is only required for the PrimeCell
ID registers to be read, so that the device can be discovered. When the
arm,primecell-periphid property is set, these registers are not read, and
the window can be smaller, as on STM32MP2 SoCs whose SDMMC window is 0x400
bytes long.

Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
---
 Documentation/devicetree/bindings/mmc/arm,pl18x.yaml | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
index 8d62be4355a0..8f2db8f0d3e4 100644
--- a/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
+++ b/Documentation/devicetree/bindings/mmc/arm,pl18x.yaml
@@ -89,10 +89,11 @@ properties:
     maxItems: 1
 
   reg:
-    description: the MMIO memory window must be exactly 4KB (0x1000) and the
-      layout should provide the PrimeCell ID registers so that the device can
-      be discovered. On ST Micro variants, a second register window may be
-      defined if a delay block is present and used for tuning.
+    description: the MMIO memory window. Unless arm,primecell-periphid is
+      set, it must be exactly 4KB (0x1000) and provide the PrimeCell ID
+      registers so that the device can be discovered. On ST Micro variants, a
+      second register window may be defined if a delay block is present and
+      used for tuning.
 
   interrupts:
     description: The first interrupt is the command interrupt and corresponds

-- 
2.43.0


