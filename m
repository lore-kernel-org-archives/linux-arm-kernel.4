Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5273C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:24:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ilNlsvq1;
	dkim=pass (2048-bit key, unprotected) header.d=bshg.com header.i=@bshg.com header.a=rsa-sha256 header.s=selector2 header.b=H4G3Nqj4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2CvU3qvt5WfJzOTmbPeLRGqlk0IL0C1ikPlL4ZsXYcI=; b=ilNlsvq1pWI01KOofIpzJoUoih
	uy/j5WErNteyPmfanmAuq6/5BVBhjYSq/R5a/f8YmnE1qr2uoXtKSgyZatRlSA36XeA3pfcXgPi6H
	0ud/sABhKySrfKGEbA4rpx2j81l1GylpC8iI+GG+dXdWvHX0/ETqXuzsIIOofqrfy+ROfhyj+ycpv
	cLOIL26/CpvcxCm2gVzCIl8eZF1KTWvuXTaOAKWrL1NDOBXuvWkp3UarNYYQ1vbJEDIfhJhq1MdYT
	aUNHtYYGhc4dS+JnN0Y1c9bMVgYkpqQjHNo4OFbz9gmrMtXkfKjZlo03gVQYsM514/NqU+sbVvJoE
	D9lELo9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYhc-00000005nM6-1NLf;
	Mon, 07 Dec 2026 13:24:24 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYhZ-00000005nKk-3vuZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:24:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rdJv049dQmjjICIuAR5xz5C1k/YZn6upp6ftw/Fwm19f4bPJOxG1/KIE8cwLqbEMMYBsN6gr6VO/zVxniSjxp+Rzl1vfv+eS5kivyaTnlXTFa0cwMb399mWTxk2l904gh6ybevl+742n14K47aWrOXjrPEzUEtbj5wd+g4t/jUE5sWe3oQ70vzIJ5KEhbVOReUaonOep9m6PegwnzCcKiXsTsr2Vvkcg+l2rswdXZFklyxPKqv72NugS1kQ3VC8lq48aNNpn+gQeF5yfV97Ytla05w4VKR9Bg5WSbWSevEmRokvLeVdAxp3oz7ajMFF3bLSBnlyKEI2K2esG4hgqKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2CvU3qvt5WfJzOTmbPeLRGqlk0IL0C1ikPlL4ZsXYcI=;
 b=xURiPPo12z95vywBMBJlbvh4a5fcJ3fwsEiVBURajECJqYlVcLk+C+pFOGtcZgFYPbqjHl8djYGCMX4EMNxuMMBSxWtHZAS5tP+8v8K9WCe5WrDeMLsgXd6xZ/h2ydIppzNGwGOTMyth1EB86V8kfNySKPnkLiqjhFeMK1yL07yGaWdqIwKs9KZFY54XtJSj5oCZl8ilaRjaJkWLemqy/Aan0YJ0TKlpPHAqWiHCpStXqf9IB89dawFYVhT/+2U6oiWSDD/T606AwaNrbw4jQ/SucGZjsvrrhGv6+ZHylUMxc+xTPjwb8BAmiHoJ2aB2X1/0rUUZF0Jr8KHKTD1omQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.205) smtp.rcpttodomain=kernel.org smtp.mailfrom=bshg.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=bshg.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bshg.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2CvU3qvt5WfJzOTmbPeLRGqlk0IL0C1ikPlL4ZsXYcI=;
 b=H4G3Nqj4Jt9sZaSLgm6YQYNiJSS+K4rfvzNzXGoQTYIKtne5bKNYLKGp6a5OyZ3N8Z2s08bSdB8bbtxE9Ty5SBTIRu5B0K4CDfE3zgB1R6zAvi5n1urFq2xI3eNePFRxBWwsZrbOK/1xjd5MA5eTjr7Dk5beVomqS4cwFmCfiKTNJI1Kd3aNXjMPNocOMVlxvIUQnuuNiY2pLb3ArIPTawWUVpsBkuNiKSWDveIVRUPUUV+P6S/vaB3TMteWZE05ims5XqOuwjUC6nJ3QaSDp1hw+uhX3C1aIYUXVXI7TzWKWiP2cf2r0VL93kWxyxA5eDgztWA5hvkbYqYa2tQjyQ==
Received: from AS4P190CA0069.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:656::15)
 by DB9PR10MB7148.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:451::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:24:13 +0000
Received: from AMS1EPF0000008D.eurprd05.prod.outlook.com
 (2603:10a6:20b:656:cafe::4b) by AS4P190CA0069.outlook.office365.com
 (2603:10a6:20b:656::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:24:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.205) smtp.mailfrom=bshg.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=bshg.com;
Received-SPF: Pass (protection.outlook.com: domain of bshg.com designates
 139.15.153.205 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.205; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.205) by
 AMS1EPF0000008D.mail.protection.outlook.com (10.167.242.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:24:11 +0000
Received: from RNGMBX3003.de.bosch.com (10.124.11.208) by eop.bosch-org.com
 (139.15.153.205) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 14:23:51 +0100
Received: from TRTWCN12235.de.bosch.com (10.44.106.233) by smtp.app.bosch.com
 (10.124.11.208) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 14:23:50 +0100
From: Waldemar Rymarkiewicz <external.Waldemar.Rymarkiewicz@bshg.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer
	<s.hauer@pengutronix.de>
CC: Shawn Guo <shawnguo@kernel.org>, Waldemar Rymarkiewicz
	<waldemar.rymarkiewicz@gmail.com>, <devicetree@vger.kernel.org>,
	<imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>, "Waldemar
 Rymarkiewicz" <external.Waldemar.Rymarkiewicz@bshg.com>
Subject: [PATCH v2 0/2] arm64: dts: imx8mn-bsh-smm-s2/pro: improve SDIO Wi-Fi power management
Date: Mon, 7 Dec 2026 14:23:08 +0100
Message-ID: <20261207132310.120964-1-external.Waldemar.Rymarkiewicz@bshg.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000008D:EE_|DB9PR10MB7148:EE_
X-MS-Office365-Filtering-Correlation-Id: 05f0eca8-97f0-47ef-9956-08df546561d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|376014|7416014|23010399003|19092799006|82310400026|18002099003|10067099003|56012099006|261022075727099003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: uk9Fr9kQlG4t4q0hmpx1lDxwoxJjDwsvS8IeQ6o4Q1ZJIovt2E5rTi26M4qxh2RSa829G+8wUIh0o54U6YRPARB34sEVUg9DgfzlOhig7IeQN5PUQOo9BpVgPQ4U6l0U1mT5DyQAqi16IXyi2yrLNZiVtk8ZFQFas6jkz0ZlslJMgqO8Ofr8nN7vfk6+7CBvtxnYGFY6aXSvcgTYLSM4NmuK7qAEMRaiRlygEsEs0woafhFUPVoYHM6QTl/F/lk2VrfcUWWcwknlRUr7naxU7V+cAODqSHb5zlriKKVAq6DFzHlxOiOxoDbjJFxwHxuxJ2fuBcfW08eCGswKa6JSc01csulikcoCcLWzqjne/nMB4Gan2LpM25v24WDFJCeErXHesAzkWymbetXitUI+pEc3LCjtQToVz2fprlGpc5XQ1cEaRJl9Gg9P8xjnxG0era8JC/YMRA2W8vEYc46zyS8705/8py2n4VIDl6gV8eeFrGzwZT6VHsrNRePm40AOz9ORSJPyzCEpEYcQZNY5+qzTMeac66gvmVhBvumXT0VSb7pyj7KrOiauI9NXDQ2Rpd4xNXThXJMR64P3GUDEJIeea44Dd9g2uKW4ceykmMBRZixnjLoFY8w81j/TRS9GFGNiXmAPZmMznx89naL+/YFVZwrUWv4y/6LXwyrVBic=
X-Forefront-Antispam-Report: CIP:139.15.153.205;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(7416014)(23010399003)(19092799006)(82310400026)(18002099003)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Tq/CjRpn8EihMrI0iFo9mQN2gqpMYm7FQvzvrRcC2fxpxrM5kURFcOe9/Z2n8TLLRwTLhRFRzoI08+T5Kpd4YqKCL1sV1Bphxfe4SJvbT3boFixUrlRIvN8AJ8x0oTNmIPEwMmX3LihUpmDX/N6D3UBcRLG5WbA8knDsNtJPK0/39RtnWgbNY1kDkgwy4VKKZqeLMFBf8BxjrCN0jEWvO5GvpIgY3vaIu4FLd4WHBLotfXxPAWIjJ+L09KGqof0uAY3kh3dNJPjijm/tw4un0yRKi+Zq/QSEruAzmtvBolAwkcJzjDH2y1pxQWvUfQQIVkMdfvk6JISrhwn/zrgOCzURoO9xsJ28JmVjLLmu+uv2YOh3omVKaITBku6PNmgtfc0Y0BG1wsZbeAUnv+vktbDJS0tzPfjEyFHQqZWnMXHwBcpFIibO2BhTTs0oJ9c1
X-OriginatorOrg: bshg.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:24:11.8893
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 05f0eca8-97f0-47ef-9956-08df546561d4
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.205];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF0000008D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB7148
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_052421_979988_63FCC3F8 
X-CRM114-Status: GOOD (  11.97  )
X-Spam-Score: 0.4 (/)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Configure the usdhc2 SDIO controller on imx8mn-bsh-smm-s2/pro boards so
the onboard Broadcom Wi-Fi module can be properly power-cycled, while
still allowing the function driver to keep it powered across system
suspend when needed (e.g. for WoWLAN).

Patch 1 adds cap-power-off-card. The MMC core uses it for SDIO runtime
PM, allowing the card to be powered down via mmc-pwrseq when no
function driver holds a reference (e.g. on unbind). brcmfmac also uses
it as a hint that the board can really cut power to the chip, so on
system suspend without WoWLAN it removes the device and re-probes it
on resume.

Patch 2 adds keep-power-in-suspend, which advertises MMC_PM_KEEP_POWER
in the host pm_caps. It does not force power to be kept; the SDIO
function driver requests it per suspend via sdio_set_host_pm_flags().
brcmfmac does so when WoWLAN is enabled, which requires the host to
advertise this capability.

With both properties set, the Wi-Fi chip is powered off during system
suspend unless WoWLAN is enabled, in which case it stays powered and
keeps its firmware state.

Changes in v2:
- Reword patch 2 commit message: keep-power-in-suspend only allows the
  driver to request power retention, it does not retain power by
  itself
- Clarify in the cover letter how both properties interact

Link to v1: https://lore.kernel.org/all/20261125094825.3873696-1-external.Waldemar.Rymarkiewicz@bshg.com/

Kaiwen Zhang (1):
  arm64: dts: imx8mn-bsh-smm-s2/pro: allow powering off SDIO Wi-Fi card

Michael Trimarchi (1):
  arm64: dts: imx8mn-bsh-smm-s2/pro: allow keeping SDIO Wi-Fi powered
    during suspend

 arch/arm64/boot/dts/freescale/imx8mn-bsh-smm-s2-common.dtsi | 2 ++
 1 file changed, 2 insertions(+)

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.43.0


