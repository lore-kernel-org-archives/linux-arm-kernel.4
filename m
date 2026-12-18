Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A90A606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 05:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3E0cFg8A;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=ZO5ouoP/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7gMsl3aDGmsr14fHLw6GHzGUCJy7IkeErZsJhWSLFK4=; b=3E0cFg8Air5yY1A+bX9U+N4gGU
	gdUIByPd+Z5qHfYnolIGorwE1ct4jqQk6urStSZfoMGSDrkEQh454BFadwQsHLulRWIoXoN+qpVL0
	mrRrrOuVfY1OfRcvfuPaMGkcvcLij2qHItlKnbkzm6L3no26ldbn11XDydEwAQgVUvdP/Pj2TCtvM
	vHzM4nshs6a+dvL495eAcb7AAnb0hdxQYUeQKNrAI9wsGoeJIL476HBQojZBjXmp2IagIO+0c3Icr
	3N20GplzX1EfRqBsi7+uxP0Xqi0tzJgddbZYHu3+MiVvvtB2JvODzFluRvCCoiL/MzxL/7jmYde4Q
	vKLYVcFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQVR-00000001EC5-0ivE;
	Fri, 18 Dec 2026 05:27:49 +0000
Received: from mail-westus3azlp170100009.outbound.protection.outlook.com ([2a01:111:f403:c107::9] helo=PH7PR06CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQVN-00000001EBc-3Gp7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 05:27:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YzUgksvMqeurgcuoqgBR1DRUIFfctyvwupWy4Yc+uBowYTCI3I21BdboTfdwSX1TIZfQDasLJjcJplG8TbDtn7hDKqX0/aobm9vziyBtxav+fPE9wxfGExnInnnnXXIJi7E1R3rxz2jcraR81pUeUSdFJHn3N4za7PiIPv1RhRWcjhPI9a4XrwL0vrbbEsqd8eLkJpO4ooQwKTwOfjtDk88ipGnQYrKJxysYiBCkUcI+YaSUzSP0VOFrB7zCgUQijLhunfgBjwAaQfQtbFiTrpxhpE25I0BOh2D6byyyML+3K5+CrH90r1OHd0K9Y1xOS7aRPp1Y6WAQdbzg79KWEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7gMsl3aDGmsr14fHLw6GHzGUCJy7IkeErZsJhWSLFK4=;
 b=cG3mNdVCBQRcN0LDjUcoZ72E6VVXqdg7NiGqZqKFwA5LVtgRcBOEeL81fUJg+8gcIAqo5PGRRR5nQEPtCAtF0HsI1C9xdRygjSFX7eR+xnkz7rxajElQRrU/lIh5DRVI8u5JMOFWHtfaKiBpHYh3hVyihiv89u1+irqUAAg19V6UZWB9b94ONt6qOj5bToNugJN/nLBf9l6ucfZH1UD2sNfGqwVIL39OSYGOQJSjkUEvHCnr2x+4CL2lZyv0RWszdwOjbt/v9yRd/QJ0aEYwxxhkDcG+282hZJ6SXpr6VGAVyQSbG009BW2U+a33lEdUI4b/wLldbUIQK05IZHXYLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=arndb.de smtp.mailfrom=axiado.com;
 dmarc=none action=none header.from=axiado.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7gMsl3aDGmsr14fHLw6GHzGUCJy7IkeErZsJhWSLFK4=;
 b=ZO5ouoP/WmWVOMEkerHA5WQwd9OhSf+LNUqOlkDCSECAON//Sz+gBDxH/v1Nmw9YyVlsGi58BntidUcUXUk84pU0sdBeylZ3u2iQsjQVotPwqXPfEkm24x6kCmrXgT60FYXrmFS08PsdMdf77muNXWQF3YpcB/a5JAtb1vzCHYhCBdxsckwnvGo4xlqW7aD79fthAVqlv8lEK5xxuEGWIdFZ7sNGCz4HakeN493T9Dl7Tllm6QyVS98NItdJf5a1nFMDItSB4TWlEy6NE5k320m7EJm3nIBCqzfLoRFwd86qM0BUNh+2JDcRh6HXisCQI+srZT8raGRaPxKGpTv5Mw==
Received: from BY5PR17CA0020.namprd17.prod.outlook.com (2603:10b6:a03:167::44)
 by DS2PR18MB927640.namprd18.prod.outlook.com (2603:10b6:8:32b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 18 Dec
 2026 05:27:38 +0000
Received: from CO1PEPF00018868.namprd03.prod.outlook.com
 (2603:10b6:a03:167:cafe::66) by BY5PR17CA0020.outlook.office365.com
 (2603:10b6:a03:167::44) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 05:27:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 CO1PEPF00018868.mail.protection.outlook.com (10.167.249.153) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 05:27:37 +0000
Received: from http://axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTPS id 9A6844186B51;
	Thu, 17 Dec 2026 21:27:36 -0800 (PST)
From: Tzu-Hao Wei <twei@axiado.com>
To: soc@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	broonie@kernel.org
Subject: [GIT PULL] Axiado SoC DT updates for v7.5
Date: Thu, 17 Dec 2026 21:27:31 -0800
Message-Id: <20261218052731.514971-1-twei@axiado.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018868:EE_|DS2PR18MB927640:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 6c58c350-d731-4613-a79c-08df5cc7a0a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|34020700016|376014|42112799006|82310400026|1800799024|18002099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|10067099003|261102123227099003|261022105027099003|261009223027099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info: ysqUQ11DiAwWmOpVlWxavsmrrZStebHkvTXpiL2xGTz8bL5EoRGfXvydtmD55rNEmK1gxWHpj8035+M5GJ+i8v/AAHO2EC8+4NA2N6lcQtBfZKkHjTUiFYLeCZNovsh7i/fKra/CM6pfFa+AhB6LRPSvqgvmBKC/rsUXr5w2OH84BWAPvQwpyG8utHEGppytYFWS2xSCj7TBrg8GfH58skEAXCd3o+7UwPHg6mhOykaenMpkPsgPVDuBlmtB7l93hGuM4UOj1x9Reg0u/Y7rHTUTB+ENcakhnx1DMUE9GI/qDkRUYkyNugzqoSLgP0g2ib8/h9LkUa9wKj8YLsHbUagjcu+1V+qAanH3Mj88f992jx8c/UW27V9WPcXmqg+o30j3nWvZDK5jjLPAGVK4BzNgYc0RF+PORM9GKvPr9+xv25h/O1zQxbkvsTbQwV1Sh+AfDkGEofoK4Qz77KIU2LKg6UBXZlxHZKMOAqbVmuhOlUv8DWed6TDeWJLThuf9/RfvEFbTtzbDen/cxX9zyVpFMOGrIRw/ASIFz5Y/vkiDrDj04Noqc/CB4u8Y+mZZ4YvaIriyr2Pau5irM3/ahXxYnTjaoShOYmVF4UygQldipLczhz2LwG0msbe17m9RVNn7Dv7zYHMIlPa8/mQofA==
X-Forefront-Antispam-Report: CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(34020700016)(376014)(42112799006)(82310400026)(1800799024)(18002099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(10067099003)(261102123227099003)(261022105027099003)(261009223027099003)(56012099006)(13003099007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9dIOpqmcubroQfBVoqQ8vrsGbL177mbNKIR5lzhFvc8RSG6gxpENpmAZxCB8vqRTMCza/fkapirZKrCLSOZH69Yp0DYb96wTGZWr+CWgU9hmGJEyTpbC0t8Sf4kUDwNdFdutOrywK8LNzS70c4uNgsepN+jLCAxbMrfl0CzOC3GhHeiyXh8e5TWtUMPtTBT/Wzc9uooTtOxL+QskW7yfJXMKo1tWciNwr/pKncWhvZiGOGUH9KAfcSrqaY6a5s5tqV+nPAdEdtS8cF6U8ifqBew7V0se60HQ5xqOJcCpTvdCb79v5EfwC/pLD8EPaVbagZA62B0PZXpOcM7zVzN5ffY4yMy/jzI3TrUcZ2O0ctdm+lnXHbp1HdTTtbEJb+n60I+5qkRC0iCdNSvbSLI3m8BU3bHj/MOGItxgGcqkpf4ceRBu3oHNgb7+KHDZ+ybt
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 05:27:37.2542
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c58c350-d731-4613-a79c-08df5cc7a0a6
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00018868.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR18MB927640
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_212745_837293_BBC6E853 
X-CRM114-Status: GOOD (  10.81  )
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
X-Spam-Status: No, score=-25.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SoC maintainers,

Please pull the following Axiado Devicetree updates for v7.5.

As suggested by Arnd in the previous discussion [1], I have rebased
the changes originally submitted for v7.4 onto v7.4-rc1.

This pull request includes:
  - Initial Devicetree support for the AX3005 SoC and evaluation board.
  - AX3005 EVK compatible string in the Axiado board binding.
  - Minor hexadecimal formatting cleanup in the AX3000 Devicetree.

[1] https://lore.kernel.org/soc/20261028193648.73841-1-twei@axiado.com/

Best regards,
TH

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/axiado/linux-axiado-dev.git tags/axiado-soc-for-7.5

for you to fetch changes up to 8ab3bcd1ac6b470752d985b8dfae61430c151835:

  arm64: dts: axiado: Add initial support for AX3005 SoC and eval board (2026-12-17 18:44:51 -0800)

----------------------------------------------------------------
Add initial Devicetree support for the Axiado AX3005 SoC and AX3005 evaluation board.

The changes include:
Add AX3005 EVK board compatible to the DT bindings.
Add AX3005 SoC and EVK Devicetree files.
Correct hexadecimal formatting in AX3000 Devicetree.

----------------------------------------------------------------
Krzysztof Kozlowski (1):
      arm64: dts: axiado: Use lowercase hex

Swark Yang (2):
      dt-bindings: arm: axiado: add AX3005 EVK
      arm64: dts: axiado: Add initial support for AX3005 SoC and eval board

 Documentation/devicetree/bindings/arm/axiado.yaml |   6 +
 arch/arm64/boot/dts/axiado/Makefile               |   1 +
 arch/arm64/boot/dts/axiado/ax3000.dtsi            |   2 +-
 arch/arm64/boot/dts/axiado/ax3005-evk.dts         | 327 +++++++++
 arch/arm64/boot/dts/axiado/ax3005.dtsi            | 844 ++++++++++++++++++++++
 5 files changed, 1179 insertions(+), 1 deletion(-)
 create mode 100644 arch/arm64/boot/dts/axiado/ax3005-evk.dts
 create mode 100644 arch/arm64/boot/dts/axiado/ax3005.dtsi

