Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC462606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DCLA6cX9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IN7Vnc7U5EaZ3iE7u3yWtTvWekPo1s8n/NuWsf+IJzs=; b=DCLA6cX9PRAk9n3/AwFUiix1Sj
	chYuyrB1YyH4hPl/D63K81d96Uz/6gvYDqynwj4Ro7bjlM8GUp378HFRW3mcU+HyIO42UAqaD8gcl
	1TzLmk/7EWYZfiSf86ZrsI8aHt5dVXjiXZHYLaQp1UP0y2ANALUzQ2jgTKXML0f/FU+DUZU70CsjB
	nrV7+iTQHev1PB1UcxesdDZj/WiqBCBmw4ZdDdKGwvWa6tGNthnZbceRu5iAR0nN4g/+iHH9uJUJ+
	A8j1qj/nylhQPdi8FQnyBZvEldNBawthZYErccmmRDuOn+bI3shxwNHhjWp2P4PzV7aWbxoRwsGMn
	B3X6xXog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrSB-000000031mp-11Jj;
	Mon, 30 Nov 2026 02:49:19 +0000
Received: from mail-japanwestazon11022110.outbound.protection.outlook.com ([40.107.75.110] helo=OS8PR02CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrS8-000000031mK-12KQ;
	Mon, 30 Nov 2026 02:49:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BOBmqKRdStpd2R7a3pVLkcESGxSWJsZPodwlJQOuR8Zh9zsoe87//wzkhbCKlGJyJUbaX8d75JUlCEAuWiPh4XfeD47uKTFvRzJsSHYKthrQuZx+ozObYar3ILNm7VOBls2wGqQP9s7nUjS+C9MiSM3l4dtX7O9S21fCrwlVTb5kibEm75bPfVfCnQsW5/ungzFnXMHgQQGOM7Bdn2CLsxiS5yrikaBC0nuTpwNYtNhaXEu5ZrBRCu+yuiwzT67HdVMdDAUPRerm17uj4E3VXDQ5TrjhIXZo95m4QeLsmehGeA18pBhepC7VH8e9EACHyJa1P/pK/9laobuhiv64GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IN7Vnc7U5EaZ3iE7u3yWtTvWekPo1s8n/NuWsf+IJzs=;
 b=Dzajr7VE7JkQHwNXNH+ELzA+3cb3ZFIiMArcvPqcymlxSHdKr3UpWP4qLou6LJaRBK7FY7Yd3c1AlnLBJWW278Fa39IVZDC30XgriLAm4UCxOfgN82XQRQa52NInaA8Hunfv12f1kWigAAOvCV54VSdVGEm59Clj97xJvzTO6XwyOCCnlISjIp/vMeRoXBtndYv1wJfHMLIGgNqjHqjhRpGCXpWXHI3e74Xsky2qfcoNHiARW4C7lUegr7iUtyV40ZPIsPoM2giiZMJ9elbfP5p1MjEd9Jkr9AcXs67p59pyhC4s5kBhV4QAQWHgtVw/eCmP+A4mUdzlMpsHThxJBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from PUVP216CA0044.KORP216.PROD.OUTLOOK.COM (2603:1096:301:210::17)
 by TYSPR06MB7008.apcprd06.prod.outlook.com (2603:1096:400:469::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 30 Nov
 2026 02:49:09 +0000
Received: from TY2PEPF0000AB88.apcprd03.prod.outlook.com
 (2603:1096:301:210:cafe::d) by PUVP216CA0044.outlook.office365.com
 (2603:1096:301:210::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 02:49:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 TY2PEPF0000AB88.mail.protection.outlook.com (10.167.253.11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 02:49:08 +0000
Received: from hongliang-System-Product-Name (unknown [172.20.64.180])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 73F5A427EFC7;
	Mon, 30 Nov 2026 10:49:07 +0800 (CST)
From: Hongliang Yang <hongliang.yang@cixtech.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Gary Yang <Gary.Yang@cixtech.com>,
	Fugang Duan <fugang.duan@cixtech.com>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	Hongliang Yang <hongliang.yang@cixtech.com>
Subject: Re: [PATCH v8 1/2] dt-bindings: phy: Add CIX Sky1 USB3 PHY
Date: Mon, 30 Nov 2026 10:49:06 +0800
Message-ID: <20261130024907.2984611-1-hongliang.yang@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <49581990-7e96-4026-8215-5b3e3e608b60@kernel.org>
References: <20261117022858.2210212-1-hongliang.yang@cixtech.com> <20261117022858.2210212-2-hongliang.yang@cixtech.com> <20261121-friendly-slim-jackal-fecccb@quoll> <20261122033600.25806-1-hongliang.yang@cixtech.com> <20261122034004.27137-1-hongliang.yang@cixtech.com> <20261130013215.2967912-1-hongliang.yang@cixtech.com> <49581990-7e96-4026-8215-5b3e3e608b60@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF0000AB88:EE_|TYSPR06MB7008:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: af99cdea-a39a-4cac-3a53-08df4e8c81c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|1800799024|7416014|376014|23010399003|82310400026|10067099003|56012099006|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|22082099003|18002099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: 29k/YsKOv7e53PNL+nAlcfowZs6blZpleabTCN7i+U0H+0Vff57TtPA48uBalIcUAoL3WBg0VXChEPnXu7EKnL5FE42DrXawSUaZZZzJn7k2c0oA4t44N3DGpyP6WDnoMtWh+HM5RAVzLWhtUg77052YE7eyFRRUhO8UaYxwl92cTwxLQotfKjzEzayKqxsRtJRtfnYAj8AihBc/jZkwyY8D/7mQwSszycT1gzQkM2NlKDS4pGg/3OFza1/f0e/bPuqoQz8NASB6nx6YfUxwznb4b5RPVSV7CRjz9RCtcKklbPkf23DMSQu8CNbFlg4bgg9PT8CNewaNyfy5GOIEOdY/LSRokynSpiv/Uwcm4L2QCu6Du7R+OCMXzQOi5vqzuwCwRaVhu6+bIAxgjpBkVrnRqJnQVNjcQO/oYj12FoO6jF4FPj3uyeVNXj627pKl4EaN+bHAIZ04QAlWcskV0uayPB4FS1wq45MwwaMc5ZB7sTNPf+2hL+4uP1pkWTE4uXTfEEfnDeywQncyU3Q2nf2EeHSadF6IaSDhAmq+dBoOhMcIW/9iyUXRvVKsxRfBFyzN6+t3i1aPFsYI5yseulxeGwGPWM2YONe06WkwqRCRBgJsU0KzeKhuy5Mft2qeZcppaWyqIdj8lcRexl0VgGVmdAamUpumlt+MLEHCRg7BsY6D2luK6bBQdVQz17ChQXEmq9z4W478ydNKSLxAmg==
X-Forefront-Antispam-Report: CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Zg1/fB3n+mN57ja/5qiDb9VVGjyy6sbbh7z59RMWlMxegkfxDnYtkxis2Qo1JukDYw8xxyvx5DcMq6bBwBu7TfagCPw0HJKGdqCQHaw7Rwj5mkwyYYqGU8XdLUlnr5Uu6HcBInV/loMvqM9oG5U69QwxRDddkYkRxT9Dvy5dGx57N+H+81ZFMCkdEK0E6hAapX8dwk20HVNeD8vSfNj5i2rjL21CRiaVK8AD08NUc5/w28KjNoh02EZg+vO7eeeO+qlQd3xrl3IcDCTmyisuqjdsXYsLPp+Pzu0ngbI/RVwm/wLxPgWS633aMvyL9uhtTfS50ooegN65W+Vc09n4gW+yyf8zs4QawW1ENFIARGDdYpu97zNxBd3/DLfzVFem2Mu2ZFsljWLak+UZYBpno1MrmFYRGvvy2G3BLGu+WYR4vw1dCRn7P/jFDxiwTt76
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 02:49:08.6826
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: af99cdea-a39a-4cac-3a53-08df4e8c81c2
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF0000AB88.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR06MB7008
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_184916_293911_C2CDD10E 
X-CRM114-Status: GOOD (  11.50  )
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NORMAL_HTTP_TO_IP,NUMERIC_HTTP_ADDR,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

You asked what the point of my last message was. It was not a good one: I
announced v9 while your question was still open, and the argument I
repeated was the clocks and resets, which you had already told me are not
the point. Sorry.

What is common between the two lanes, concretely:

  0x0000 - 0x01ff   bias, background/IB/TX/RX calibration, PLL0/PLL1,
                    signal detect calibration
  0xc000            PLL and PIPE configuration
  0x4000 - 0x41ff   lane 0 TX/control PMA
  0x8000 - 0x81ff   lane 0 RX PMA
  0x4200 - 0x43ff   lane 1 TX/control PMA
  0x8200 - 0x83ff   lane 1 RX PMA

The PLLs and the calibration engines live in the common block and there is
one set of them: the driver programs one set of CMN_PLL* and CMN_*CAL
registers for the whole PHY, not one set per lane. The calibration is
started from the common block (CMN_SD_CAL_PLLCNT_START); the per-lane RX
windows only hold the timing values for it. The SoC exposes one APB clock,
one reference clock and one reset pair for the whole block, and the
initialization sequence the vendor supplies writes the common block and
both lane PMAs in one pass - it cannot be split so that one lane comes up
on its own.

So the per-lane windows are the analog slices of the two lanes, the TX and
RX PMA, which is why they have registers at all; they do not give a lane
its own PLL, calibration, clock, reset or power. Both lanes are either up
or down together, and there is one instance to power, reset and calibrate.

That is why the binding keeps one provider. If you would still want the
devicetree to show the two lanes separately, I will do it the way
phy-cadence-sierra does - parent node plus phy@0/phy@1 - but it would be
two handles to a block that cannot be brought up lane by lane. Tell me
which one you want and I will follow it; I will not send another version
until this is settled.

Thanks,
Hongliang

