Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF97606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 12:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vn1zRcT2;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uujtIE00
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kwlVJ4HeGMB29ngyHz2oVYn+2A2LxCChyPBIEbrdDLg=; b=Vn1zRcT2Ie3bZ+8a7d+ALFTOF1
	zZMUNUDP4QtzjQICMzaaBLacBszwMEmQKYEmm7i0gST+zVWo1r/E0YOLcR98dATytgDZmpr58EKbr
	61CGJXfhE0MPbtk7yFRw9DS3/rTg0sOnE7D35kvW54FUJB0d5ayrfp/JrnxTRG4xXHE2ZYEO6ZF2W
	EDNs+C6IA2rJ2FEIcp3Qo2mGuz6mXM/X4MjxnwoN/60Gb2mookG1AYzJ+9dX1+AAD584/ssg4IX3V
	uaCkF3uCrG/p+UyPBerCEa+v2vyfuX/AsZ6JdXPqNuoK2BwQ40G4xmRKNFPsf48FuqPlkaf7tGilJ
	v2p13PMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAa3-0000000Gi9b-1Ix8;
	Thu, 17 Dec 2026 12:27:31 +0000
Received: from mail-northcentralusazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c105::5] helo=CH5PR02CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAZu-0000000Gi79-32LU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 12:27:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ippiqdr71A/LMj1WnBb1V5B2sCLEe4FrQyPLb8VfGEMXCi1kVAK+AkcymXwuUh6G5aTpYvMVeHpkLrfQbIL6NAiBPI0HTzB2waJgNlM0+YMS7srLjTrra/BVKKmBiqj+pPlfKoUzf1frmhSusg8OhlGwmVEVJwmfvARqYC+7X1qnU6qirmLLPSyDySGAALoWCUuxNBbFCWijB9EBjKqxzMD/iFvRmyyy8IpZfBclNtVPsZupYG7UH6fAKSKH37OKX+oCB5jCZJf533XshILrgckCIWuaMPzhHLjsiNdzvsAgwC4jmc2qU18RcZQjrJrwvzZ8E/hDQO9feN8E3Vc36g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kwlVJ4HeGMB29ngyHz2oVYn+2A2LxCChyPBIEbrdDLg=;
 b=ioDbwjYtS8dE0s3CKgchWL5E5pfKL+PD7A/gnaIT+WUo25LOPvFys4e2pYF7l/Xo9FW1t1ZoqLuYxu5LuxjH9WchB3p4PoCbFHUKrmpzmpYGQHosrMfeK1Dz1lnd6iRx/3Vysfm4+EZPEoaVpDcO4oYGCvKa57maEbyb2JmfMazNfFGuOItGdG8xWYjwkldbrgcNqo0YiRkF9oNbWG1ZWdsoxknazTkqslgTYsQsRgPsWQirHF5uHEDVgoDalijTTzD0aaOxQJPI4DjHwjCLEdn6wAj+CQVnXoWxvpYKCHjyi1n6ElkX2bICh7drcEN+8vD0lKM3a27lom9xyGJbnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lunn.ch smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kwlVJ4HeGMB29ngyHz2oVYn+2A2LxCChyPBIEbrdDLg=;
 b=uujtIE00KDh85Swal9csfafuoIzz3it+B5nxEEf4oxKlniy9t1ocwJHOL2dZ2wqqYgqD8gRIqlhdNh6WEPbuoEVAK7MJqGJRB3hStRwLo+SV+GIspXisltq9XXKtaGnKsxDhBa0DHl1sJ6vo0uWee7q3WeK2UL/ObS7pavPTV7s=
Received: from LV3P221CA0019.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:2c2::11)
 by PH7PR12MB6719.namprd12.prod.outlook.com (2603:10b6:510:1b2::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 12:27:15 +0000
Received: from BN7PEPF000000A2.namprd04.prod.outlook.com
 (2603:10b6:408:2c2:cafe::aa) by LV3P221CA0019.outlook.office365.com
 (2603:10b6:408:2c2::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 12:27:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 BN7PEPF000000A2.mail.protection.outlook.com (10.167.248.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 12:27:13 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 17 Dec
 2026 06:27:12 -0600
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Thu, 17 Dec 2026 06:27:09 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Michal Simek
	<michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>, "Shubhrajyoti
 Datta" <shubhrajyoti.datta@amd.com>, Daniel Borkmann <daniel@iogearbox.net>,
	<netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<git@amd.com>, <stable@vger.kernel.org>
Subject: [PATCH net v2 1/3] net: xilinx: axienet: Fix NULL deref on remove after MDIO setup failure
Date: Thu, 17 Dec 2026 17:57:02 +0530
Message-ID: <20261217122704.3807004-2-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217122704.3807004-1-suraj.gupta2@amd.com>
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A2:EE_|PH7PR12MB6719:EE_
X-MS-Office365-Filtering-Correlation-Id: 2184a9a3-84bb-4f5e-7180-08df5c3914b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|7416014|11063799006|56012099006|261009223027099003|18002099003|22082099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: Z6kp7uO0oufmlzueME8M8v/NFwsz5GI2edi0xeB+6RRylMlZc67VFKVidhorlSkixrR3D2NByzl7SqbtjXELhdCU03eXufRkdN3g/6dsdgvNIxM/jH3//+WwqsKWC9fXBmALF4nECO74l5oX5HSio9NSjolUX2EMBYhVbt/sMRdNNbaU7BssB1qJVTaPag6wE5c22ZGkXLeE5N5ZLgCgI/weeQc4yMfWibPJA6cjm8HGc8e+UHKgPgeMZmb0AxLAaPVTk0WCH16PhRB9MxUOOl52OcVgkMtSrgamp3SzCAeFsE/m/NjyrZfsVCcc6BiTr4OCvZvBI5xdGbmwoWAYm53Bq//ShLekSx3dgWxoiMnRH3a018Yq0YgyUWYkL/4QEYSnO+fO/Pha+Rbs469s2DDy3LLD4r6oe07jYXqsF9M/xkMBVO1JywLh3dhZYVnvQRpCUpSQkKnh4kB/tbrtaz/TXIuGefeV4A6Wj8e7RxK+qnXBHTFKYPgqE9moOCRiz31UTvBntFX8WMD+jtWs/WR8p28woj9qAWTzeOQNGuM8dC2jjbWEV8xF2XzjiH+B/0frtBKUsul3/XaWOoXlwyF5CpB8tSp/16bZFBT619fT0KMbYDlvRY3enpexKvw8Lf3KWR/GmvP11XBnSceG0Jwjgdwk3K5+cFKBWrJGhd0kWMk0DUza8/Jbn/RV2+PIgMoChqPTdRkYCLdKzS23+Q==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(7416014)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: apSC0a8HR3iNoVL8OAJTYi/hNoft0Ti3x3E5HdBlLb8zmkgCd372L1rtuvfT4lCOYYwYpVA7Cs7wL7+0nOviaYU2DxOxak07jTtsTlVcLtRHwc16cy4wKaeb2oi7oV1PcwR1Cum+LEocYsybuYtY4bbkHSob0UixgXx4n/QOCsAThLWOKwE9iKu7xbJlsd5zJGwCptkEtBuObfgeXFaE9vJMcU8z+QsT/n3BGRHK1j4F+Uq+FY3KjAcsvBgdFfASTu54519qbtA3UTxebcreeMvOMW3pnJYORtAHEYM0TAK3BWV1muHUohfhDelwM+frzbQ94fk5xKF4EuBya1wZJtwKonwiQn72LQE4SHE8JXLk/e0RjCQEJJ64Xz/aaMsTlumMmN0oqhdwtg67bKJqI2zj+EXjCDwkria+tZ68/Sot/5FERBQBFRLM8Pwzumx2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:27:13.9771
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2184a9a3-84bb-4f5e-7180-08df5c3914b4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: BN7PEPF000000A2.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6719
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_042722_766685_74F15C31 
X-CRM114-Status: GOOD (  12.54  )
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

axienet_probe() only warns when axienet_mdio_setup() fails and carries on
binding the device. Every failure path in axienet_mdio_setup() frees the
bus and sets lp->mii_bus to NULL: an MDIO clock divisor overflow, a
timeout waiting for the MDIO interface to become ready, and a failed
of_mdiobus_register().

axienet_remove() then calls axienet_mdio_teardown() unconditionally, which
passes the NULL bus to mdiobus_unregister(), and that dereferences it on
unbind or module removal.

Commit 03bc7cab7d72 ("net: axienet: Fix double deregister of mdio") made
the failure path clear lp->mii_bus to avoid unregistering the bus twice,
but left the teardown in the remove path unguarded. Only tear the bus
down in axienet_remove() when it was registered, as the probe error path
already does.

Fixes: 03bc7cab7d72 ("net: axienet: Fix double deregister of mdio")
Cc: stable@vger.kernel.org
Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
---
 drivers/net/ethernet/xilinx/xilinx_axienet_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
index 8a50cad1c104..9b0897954dca 100644
--- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
+++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
@@ -3237,7 +3237,8 @@ static void axienet_remove(struct platform_device *pdev)
 	if (lp->pcs_phy)
 		put_device(&lp->pcs_phy->dev);
 
-	axienet_mdio_teardown(lp);
+	if (lp->mii_bus)
+		axienet_mdio_teardown(lp);
 }
 
 static void axienet_shutdown(struct platform_device *pdev)
-- 
2.25.1


