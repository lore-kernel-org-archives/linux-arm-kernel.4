Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B1B606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 07:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=37nPv+lD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=O1AN54V7huZbHMQ0BdAMoBoFhAPukpa9B3zzHWTLrpg=; b=37nPv+lDT/Z3mu6TuOWXp8dOo1
	VctousVhljf/kz/c84j3snxypcfptcRoiMzgUg6pnyw2INiZxvNlsgwLznQI76xQ2Ppd+keIclJk5
	6G2JbTRigKrXwMrgG6HRZvkUyBM7bdvIha9oylLQo0nAsCTVKb1y+kav5jc89AEaH+LwHG+d22S4g
	fujDXZlz+H8aLhj+ZhYeREEPKkuW5n42AFHrV/hbhn6+OBIEY7EbpaA34QdhD/lVKXa+s736CcYg6
	4zQXeg80v1DUe7CrmGYfIVBgvrcf0Xwv8yQjrtyeDKia29mObrr6tbc1zsHHSz7VTqta7Blx2g7sW
	aTeLPFUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNxa-0000000H06F-48GW;
	Fri, 04 Dec 2026 07:44:03 +0000
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZNwR-0000000GzmC-1JKd
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 07:43:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fvnnx8t77NtVQgukr+URAXynkC6PmMlPGwUiO/Q+eG32YMJ4zgvdHr6FMZ9pz14JsxYOlkVTJTA0m0la5V07FNDp3zkvXdEM93SJWlfe+BVoJevpWHzFTE828xNv7wxuJ8USSnyuogIfZ3lkzOF4Szo/8Vg24clES6aJUSnEIY6CG/4Z4sQNke6p7Ve9Ug+W94/VsV5Sh+I5UOpZess2qxD4ldolMSkQhKdBy1MNzAusUYikt5HVca73+rY/YFf8xHAh7LCvTexvehOFeVg7mtg1vaEgDaqNsENpGSnjwsZxA+/SL0QAnK2fJejQ1rIpmgpCMzuSUhd4I+SYp4qGaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O1AN54V7huZbHMQ0BdAMoBoFhAPukpa9B3zzHWTLrpg=;
 b=xJ+Vp0qya9qDSZELEiTCiYuIX2FnvZ04PjhPB8TEtDNdERx4Wlg7xfscHM6LIVgQJquDIxg1Ybyjn5qsM8JG+moo0/nGutPjogedzWKtD1xt3JxefOqOic6l69wPCkxdfjopao8/jz1UgFMeLEHyOATZjk0U99dIjO33UupTyWeVigHB2RjomNPRIOu+07WitQaei2z+xFJ44HyiC4q7all/3rtxPWRvaif/fd699TYgx+f0RKyquT+LNPqtwnTKnb/909UJ5uFJmDGqBbuf/0J9dNpnPO5BzGtgrHNV9EGbdSdFzIl0PbgkOrv5ZyJyrVdT6Ki2L0kLXwPICYIUSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from SG2PR06CA0232.apcprd06.prod.outlook.com (2603:1096:4:c8::8) by
 PUZPR06MB6067.apcprd06.prod.outlook.com (2603:1096:301:115::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 07:42:43 +0000
Received: from SG1PEPF000082E3.apcprd02.prod.outlook.com
 (2603:1096:4:c8:cafe::7b) by SG2PR06CA0232.outlook.office365.com
 (2603:1096:4:c8::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 07:42:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 SG1PEPF000082E3.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 07:42:42 +0000
Received: from gary-System-Product-Name (unknown [172.16.66.27])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 658B340920E8;
	Fri,  4 Dec 2026 15:42:42 +0800 (CST)
Date: Fri, 4 Dec 2026 15:42:42 +0800
From: Gary Yang <gary.yang@cixtech.com>
To: soc@kernel.org, arm@kernel.org, soc@lists.linux.dev
Cc: Fugang Duan <fugang.duan@cixtech.com>,
	linux-arm-kernel@lists.infradead.org,
	cix-kernel-upstream@cixtech.com
Subject: [GIT PULL] CIX dts changes for v7.5-rc1
Message-ID: <20261204074242.GA512659@gary-System-Product-Name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SG1PEPF000082E3:EE_|PUZPR06MB6067:EE_
X-MS-Office365-Filtering-Correlation-Id: a9ea00e8-5e23-4b05-b023-08df51da2e45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: tuFxsu+1qT6Km+ZtPVolPaBoE9OoPL+ivUO6rwlBz9IpCBwIVp9yeojYVx6XWZSvDWdvQDDGsKci91nHv6Fgd/dbEXJE19es/KEmPot00KuIWyRXzgoq8NYx0243CVttQepdemHzRqmfaEsBk1nQjCq7mZn790enfAjMKIFW4d2Qu8hGw6qzSgc5Y9jcSLgLb2LaUe1nwnF3GF4R/0Y1nuxyz3gki2Nr6m9pgZdnikPRk8/bBLBwfZLONr9pPXYR5FMdTohzivl4c5v8ynGYPFXTz4OqHo5revV4GcI+qKhtyHZsJ8oqZc6wWBhgEP34EnxEvuHLsV1U/2nmIF4NGYZHQ6kjtFQXq9XgD+jAmrLxkCF3SwsvkUzgRAjxszHnMuzG2XHPe3IVbkwjqPOOkOKs7YpLUCEsQLFpd8/8BXX38CoB6EuYZdbxOSO1wZhs72DRtHk6UG9wxLdKkGOtP/fNJJh2SBzTtIjyRW0ilA2u6eRefPB3KDqFB+IBUfQbPuSbOMkBtT6+qnUhrYt2nkktbMXhvR31BVD4CYB2Fbf1zYVnYa/y+ZAcFnBT3sbTCoK+hk95nSnA3cOu6oR1no9qUoZQ1evQY1ADt3/szZHcBaSRfXynk9vO+N02d5/wisGY/4nq2TFdD3Tg8GpIWJrGTQnkswU/dBZ4FVmEYNbM7iu+5TDgrhDxGqxNafHB90Ml7ixofGP0wW0JRorXFQ==
X-Forefront-Antispam-Report: CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: N8HL+A+LIP8Rhcuw7MMB9twgv8ImkqW6iTMKiiVvDeA6r4/MAdQkVeHVLE5s61lsgRlB0vHPqXvNpSejqOeK8ZsTACxtdOyYfp2xo1xYBpfGyEuU7viklfGpOhnPAOuWt0ndaNZb9DVUcdj1Shp/toMVLx4VAdNYcwg6FfkPQGxK6ES2hM7EHjZQ47ZvL5iIRcHCgxdEn0xSG5yv4ngW/giU49NLPvb0uyDdGP105aE/FV5Xz97jQHugBET2nxPBxYWF3K3s7wpM5wye78pe2UHcvH3mMwSAUj7QqeyePYm+Nqmvs1j+mOHOMGtfGWp785q8WxJLrS/CaxyeKw5lbSa2DoJnw+IhKYXutoQWDt04MSQd0YXAh+aP8Ixj05I7vPpjblIIHVeYuFRifDsWi3GoFQENfHA5PJksDdsWxTr+vXgFG3OgNvtbz6Nzp+S+
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 07:42:42.9245
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a9ea00e8-5e23-4b05-b023-08df51da2e45
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: SG1PEPF000082E3.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PUZPR06MB6067
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_234257_607607_3895D45E 
X-CRM114-Status: UNSURE (   6.44  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/cixtech/linux-mainline.git tags/cix-dt-v7.5-rc1

for you to fetch changes up to 2e0b451c1659139f5daf7780beabc1d7748696f8:

  arm64: dts: cix: Add Sky1 DP PHY node (2026-11-20 16:21:09 +0800)

----------------------------------------------------------------
dt: add DP PHY node and fix PCIe RCSU addresses

----------------------------------------------------------------
Jianfeng Liu (1):
      arm64: dts: cix: sky1: fix RCSU strap/status reg of pcie_x2_rc node

Luo Liu (1):
      arm64: dts: cix: Add Sky1 DP PHY node

 arch/arm64/boot/dts/cix/sky1-orion-o6.dts |  4 ++++
 arch/arm64/boot/dts/cix/sky1.dtsi         | 14 ++++++++++++--
 2 files changed, 16 insertions(+), 2 deletions(-)

