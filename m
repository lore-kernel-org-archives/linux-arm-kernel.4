Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D46606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 01:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s5USfjzk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Old09JI9/mraVu3QgKvb4Oj95HL+0Oe8OxJcChNjNmY=; b=s5USfjzkDKNGS26s2cs8qxmXGE
	3+WYWb0OBIAGC9529zC2ji7zkqKFNGdHVfXOtsj/VJHm2xbrp5vRWl82BSBbTA8l48ZeYJk54l2cR
	Z1veV49hf/Dnpi/RkDBUpws1mUfUIJQslHx4tU2uS1lpvkfrPvNP7RotsVu09nEJY6S83ct1PpsGf
	vK6+qLsV9d2+SnO8zm2+06ixktPN+w+sjvMw6TRVdK1/Zd8/P95c4ST6eWPCn/rMmTI7YCC5joonQ
	f+CY8fzdLJ99cPIyW2A2BMCRovdfebuZgTvivuPzJkXbDZ+FN41e/bHfBPPB6K63rgtapeAoMeQmk
	pLgZzHEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqFq-00000002qWM-3D1k;
	Mon, 30 Nov 2026 01:32:31 +0000
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqFa-00000002qOI-1MAw;
	Mon, 30 Nov 2026 01:32:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OFHul4u8r5tJde/IvdYM3DU1KHLYVWs7aXFGUDdB31x+CjI0o5ZnjLsugW3NCAKb8zfvt/8PTQg0wFohl8J3990Ho0zNvai8nbzgzLJF5CaVkaVJOfx9KDo/21NjletJjWSUzmOXZEx0hBi+r+dJSpAzdlNH8onQ+9SprKtz2LaSo4X3lycgclbcNPrxXkFSLC8WetefJacYood7oogcFJdO/8oEu6VTTlXkU1h9y2b7HujaVD8pbKyE8vPLThqkne3Kozkq8hHK7RrdcSH9RXBIExMbriHZAWM0sWjhRafmvYkSCt2bAJsWemXn7bzCMY91r7Fp/9FrRnaL58hBOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Old09JI9/mraVu3QgKvb4Oj95HL+0Oe8OxJcChNjNmY=;
 b=m/ufrn1heYMIq8KyDDrsnF6eIZg2a5GBbelQUG+zuwtsX7DLV93PJF9T1AwNUEwOPgkqRp3y94guY5BoB+H/IanrXa76MMLsZ/cFBcMO7rqFImF1F3j7vhEJiMjaUgYFHmNwGFtO6BELEdIbExTq3TbrzUmrpDfpRCKHoeH/W/sHabRGjmvt13c7ehJ06AnWMb1XVZi9ye6IfE+b8UCKyrjj8eTFAAATgDtSpe+4kh0u8hJ+w53oR+WzGHpxSNXSaCYhfpuy6W0h025tDWu8G3LME7mPQUdfscKT9OCUguf+FRQZXbFuVdjvBGdd7yCmwiA7cjOT/uJmkg2jKQ9tPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from TY4P301CA0081.JPNP301.PROD.OUTLOOK.COM (2603:1096:405:36f::15)
 by SEZPR06MB5787.apcprd06.prod.outlook.com (2603:1096:101:ab::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Mon, 30 Nov
 2026 01:31:59 +0000
Received: from TY2PEPF0000AB87.apcprd03.prod.outlook.com
 (2603:1096:405:36f:cafe::98) by TY4P301CA0081.outlook.office365.com
 (2603:1096:405:36f::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 01:31:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 TY2PEPF0000AB87.mail.protection.outlook.com (10.167.253.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 01:31:58 +0000
Received: from hongliang-System-Product-Name (unknown [172.20.64.180])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id 8EA83427EFC0;
	Mon, 30 Nov 2026 09:31:57 +0800 (CST)
From: Hongliang Yang <hongliang.yang@cixtech.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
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
Subject: Re: [PATCH v8 2/2] phy: cix: Add CIX Sky1 USB3 PHY driver
Date: Mon, 30 Nov 2026 09:31:57 +0800
Message-ID: <20261130013157.2967756-1-hongliang.yang@cixtech.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179579295051.13164.2928946553647011501.b4-reply@b4>
References: <20261117022858.2210212-1-hongliang.yang@cixtech.com> <20261117022858.2210212-3-hongliang.yang@cixtech.com> <179579295051.13164.2928946553647011501.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF0000AB87:EE_|SEZPR06MB5787:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 738c1745-46c9-4848-8bc5-08df4e81ba0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|23010399003|36860700016|376014|7416014|6133799003|22082099003|18002099003|4143699003|5023799004|56012099006|261021135927099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261022115727099003|261026121527099003|261026130827099003|261026140227099003|261021130227099003|261021123027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: K4LclV/PROsXgEBQrbo2beS72HVw92S5tYQ6zu/O4Hm9SkL1ByiHzCAlYqMK7uqtSrl+px8bVl01eiCwU9o+pGSvPsl/IUpLpygKP4S6HPOmKbexdNKaPHl3np9OYywInOkdH4r3lSGjQpGPI9X3lhxxGj4JFrn2ze+5jNUlG+8m7cXbRF0BPCcXqvkQH3lyZ/7vUKKGVPlm0M9dIiUeQzSCMPZCUkDodYKOIT4yTUD7EnVckrUb8NygE8wAKlDauStxGnGBEXyoFdglQfObEE1/hleBD6pjPR0K81q1KbRpAek2FJJF+D8L2Jxq+pXQGh3vPV61k2KKXUmu0SFzfInPTWm3ZJQkmyLtKsu/3rj3zwKm/H1NlXKSxZQAwRDvI/d7NGmFh4wVQQUtV3zHzkqK261vOQIeyMPIuzqJnEjUcg5vH3F7zwqthP1b4ZOVos2/q7Kp10chgCSTDjNCSi8W6CcTCix6C+x2yJQtioihw4ZzHADNDLplPvoIHPw+yB+BO3tp8On2GfFhOt59Fn08KpaqmyCMmtrdNsae34sPytd9AeaeIIBsD1vhY8GF5ephwlgHmZGoEAJvyMZ7UsjzPHfHZ2bAR/JE5PA9xTDi2d14hkTYae+x60GZtjsrirqWZE2hpWGc5eJeTM2IkLr7LkJUHJHJlgIjDBiTcor+8KGnTuJFaPirqAGng+2f6uVU83OffU8499Fid6wxRQ==
X-Forefront-Antispam-Report: CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(23010399003)(36860700016)(376014)(7416014)(6133799003)(22082099003)(18002099003)(4143699003)(5023799004)(56012099006)(261021135927099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261022115727099003)(261026121527099003)(261026130827099003)(261026140227099003)(261021130227099003)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Q/VTW9T53627sktCyh4jZg++rosDKfiEb3AgiKQP3qGCkRfiCxaTgzeW49H+xnVWaKAX8efw6w0dN9c9BoyWmX3YZrKOGs7e0HFx7aq8QAtDY/CcMhczw6HIqDobS//DefSrcodUJyeLSDBxzTHUgL+NPtlEcPqw0DNu4OHT1d84IRy0yCb5NyigCmJEmGppt4tVBVIanqC4k9PvXYEkp80KJyA0gCNbkMK7kge7+ln2T2c4IxAuG4pAaDCclWPkxzz1jjsbFZIvwD5eq7v8I4TFNuvWqHq16cGK7x/pQQ4ob48877uo24epgqLAN5tOPbaumKXucDyV22BNiMcF09CkmFPQKPxT5jMntBTei2C3miN3ejyVwXNIPgWrPZeIs5sMYqzofeoiykv/vBuY4uvbqwTU6sB2H5GGb317QhnOEh6wG12wR+ODB2xGjnEp
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 01:31:58.6958
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 738c1745-46c9-4848-8bc5-08df4e81ba0d
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF0000AB87.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB5787
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_173214_362553_8310DB6C 
X-CRM114-Status: UNSURE (   9.17  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mani,

Thanks for the review.

> What is cdn_sd0803_t7g_typea?

That was the internal name of the PHY IP in our design database; it means
nothing outside the SoC team. v9 drops it and describes the block
instead: it is the Cadence SD0803 USB3 PHY, it provides the two
SuperSpeed lanes of the Type-A ports, and both lanes belong to one PHY
instance that shares the APB clock, the reference clock and the reset
pair.

> The driver always handles these clocks at the same time. So switch to bulk APIs
> for simplicity.
>
> Nit: Use devm_clk_bulk_get_all().

Done. The clocks are fetched with devm_clk_bulk_get_all() and enabled and
disabled together with the bulk helpers. That getter follows the clocks
property without checking the names, so probe also checks that the
expected two clocks are present; otherwise a node with a single clock
would silently program the PHY without the reference clock.

> Newline before 'return' statement here and everywhere.

Added.

> Use lower case for hex please.

Fixed, it was the only upper case literal left in the header.

The binding patch is unchanged apart from the version. v9 with these
changes will go out as a separate thread.

Thanks,
Hongliang

