Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11338606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mJzlnCRL;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wKwsZnuj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kwlVJ4HeGMB29ngyHz2oVYn+2A2LxCChyPBIEbrdDLg=; b=mJzlnCRLuFvEW9qhQc7gpYLsRl
	3+eCt5LZko1YB1Gl4ezgiDsyqt4+Aavw0uRMHDKerwK9z8f+hMHaktUZIWHzBEt/3168ncgoZ43Rp
	O92uz9cR5PGXHKfAqanB7+7fP7tyJFjkQGBmT9q/DGb++wzceqOke84T8Os8LvGMTLs0+cgtmaeO/
	thcNuTdswxvFoDdTysvmfvHPCwjU2YM36OBP2FPTEB7A64aJtfnaMTvaKxdMmNpfFqwL5HsQYVJZC
	Smpe2jBCOzVh/BS1nX0FcJi1aY0mnnZoYSwzPywpaEx+3lHwVjKdbzt9mYhk+JnW7sBWHSxH6T7U9
	HxhIQiRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLkc-0000000CtV1-0CQd;
	Wed, 09 Dec 2026 17:46:46 +0000
Received: from mail-westus2azlp170100005.outbound.protection.outlook.com ([2a01:111:f403:c005::5] helo=CO1PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLkZ-0000000CtTI-1HXy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 17:46:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=adMAHsrtS3sibZ9n4YkWApVWzDI89+3gktnkaGpxqhTHE6uqnHpEUAmstcrmzAshrFqOEa+nOOv2wL2rlUo51+3f2fmkMegjzZABQzDy6h2T3jdHdt1jam0NXzJK56y6BoSHLlV7CGXiBvft4erHeMmStablSLBcQsq+Zwp226sIMkB/aIA3A+Ti1W1zt872hIaW37iF9nS4cH4BQF3MEi/M/t5L3p2u++5BOxeUU1TvgHOYee4NZLGSVZ86iebF7WwWYug4Wybch9xVh4Wt0b5ilBWoXK+JZHA6V01HKJpj19pWDDojkgNuvN84A2rm/v0Ftv9s0kC4XFbA/4/5uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kwlVJ4HeGMB29ngyHz2oVYn+2A2LxCChyPBIEbrdDLg=;
 b=JsQl+2psWjTg1LP+3GARkXGzLrcUoatFvBJN42fHh1NO57ijcCNBTy7jGTsjS7kL4kVChgKwmuhfz1aN8Aqeu0MR1pV49ugkDEdggthNoZyI/SzLG7WSXuKCEFBp4tGbhTjgouMdrsJBtNYKGgi4qdbCOe4l+9cjiGJXq1wGDLQV6h/3fG/i5KOGV127rR6e2BXpRmHBTmlzIIQt6H4JN3YrBXjsFi9G21ObPSkhjL/gJzI6QcVIcEdCVVoi6ASF72acDQX3S/9fEzkPtTJUTjvoOnl2wzGzH17dKIRer3BaKFUSS1NORlRAHeKtUQk1G/lvrfSqxqUo6CrjucAJnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kwlVJ4HeGMB29ngyHz2oVYn+2A2LxCChyPBIEbrdDLg=;
 b=wKwsZnujenWCu+RPdCdDB30jR/bTiDGbA1W3PIay5vAKhUmCkRx/HKN5XmUTLybfpS5K7izu1nZrr6miRIUFXnZkS81nXOMutXZ1hlKtqNv+bZ814u+OfGW+Fpz1myYooaCkPJK88zCxVFz+Dt9KG2zDc+0aBjmLBSsI3EQqa4o=
Received: from MW4PR03CA0193.namprd03.prod.outlook.com (2603:10b6:303:b8::18)
 by SJ0PR12MB6965.namprd12.prod.outlook.com (2603:10b6:a03:448::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 17:46:34 +0000
Received: from SJ5PEPF000001D0.namprd05.prod.outlook.com
 (2603:10b6:303:b8:cafe::60) by MW4PR03CA0193.outlook.office365.com
 (2603:10b6:303:b8::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 17:46:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001D0.mail.protection.outlook.com (10.167.242.52) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 17:46:31 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 11:46:02 -0600
Received: from xhdsuragupt40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 9 Dec 2026 11:45:59 -0600
From: Suraj Gupta <suraj.gupta2@amd.com>
To: <netdev@vger.kernel.org>, <kuba@kernel.org>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <pabeni@redhat.com>, <andrew+netdev@lunn.ch>,
	<radhey.shyam.pandey@amd.com>
CC: <michal.simek@amd.com>, <linux@armlinux.org.uk>,
	<linux-arm-kernel@lists.infradead.org>, <shubhrajyoti.datta@amd.com>,
	<daniel@iogearbox.net>, <andybnac@gmail.com>, <git@amd.com>
Subject: [PATCH net 1/4] net: xilinx: axienet: Fix NULL deref on remove after MDIO setup failure
Date: Wed, 9 Dec 2026 23:15:51 +0530
Message-ID: <20261209174554.547951-2-suraj.gupta2@amd.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209174554.547951-1-suraj.gupta2@amd.com>
References: <20261209174554.547951-1-suraj.gupta2@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D0:EE_|SJ0PR12MB6965:EE_
X-MS-Office365-Filtering-Correlation-Id: 486b9e6b-78cd-4153-de8b-08df561c5c52
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261026121527099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: CkAUnE9vbGkMrsVG7fcupHwMeO2mtiXaRppVcBWQvkqM7BmfVI2A55VIhJvLYCxf3MAMoRIbgMI6qGAjaQEkIdRkJGndNPp5eZlakgwBzBl7QS8ZxcjxakMFIV7gKyGk4/jt/NtQ8TEHyf5/+SiMk+HigOivwPh/CSMIWJh12LwoROHde4XA9q736KLKFYgxgMtTQcojs/XfwbCDMGseh4A1NE+P3yW1M8k6bTpDYtooKqky3USpbyKuR+B+n9xD0wW0xGCVstLwePuDvtqMQby60PaF60zRFv601Pde8IvrHYSAzhZ29QyDASlz1KeSE1K3gsMt+jfvcYHxuaPyTEtydwGcZJ9W7WDSTJ+yxfZfxGwrlaNSxtkUKAPg3LrVMhfjbM52nrwDypG8wv0bC0gAlwCaEfe0s7iscF8hwv+BRWy3LrdbybFGVLZ1IdOvN5HG+5rpz93ol7i0wrwo8l3MgST33sThDsdT+W1FU1Z3zVH6apQaytTbB3GSyhxmqTzfcfP6C4jodh8MQOs4xAAqkzSGKU57Hi3nursxUloRqqpZNXm1mm8Rt2LljWRivPoor5XZL39OWa+lF422ic1F5WnSnwVH3LZBa0V81VDkaPbq3fOpEpiCo1AuBkjoEiPFpTjHEOEGe7H8tIA8TWveFOB9icpryzQ8QmqQs6Y8Y3GeNjhqeM/tPYBe9BW6TMamWgYDvrSE4zuibwKKrg==
X-Forefront-Antispam-Report: CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: esEgSFGCOwcEXftGqDmMNnot4VpMGvMEWmSS9/sILUcNwUG2tF9/Ob2eSHlGX1l2ViLm5EDpQzWXim/azhDbslzH+spqlmS1xdwaLHu1dc9msQMs/hiBSJT+WM5exSF1kZwNmOu/e1ine1mv81pnv8BpyBAP8KoZI53WxotwSjQl+w0I0aK8mpbHE94ieQPxcmUByU1iZonD7mai4rVMPPOmo5ydfcyB0bQ5xQECv1jU2gc9wzyxmtyacrYcZk95Gny8X8UldescuMKXo1Nj1Jwm90JlGaO4ZQPUUDo3wyk4GGSsIWB0hsxedKy2PZIQuk08s1yFPENxZcRH58uUcYkeLs0QesfM2QzuQK04dDEiE6icusvc3Gs5IfG0Wlooo6n6G5PJvvV2zyRruHO6Qg+QM/L9QKmn5sOWagiznhU+uNJNxAOyPhNnMxZwh7B2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:46:31.6831
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 486b9e6b-78cd-4153-de8b-08df561c5c52
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ5PEPF000001D0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6965
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_094643_368664_61FCA3E3 
X-CRM114-Status: GOOD (  12.76  )
X-Spam-Score: -2.9 (--)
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


