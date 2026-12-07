Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91698606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y2F5Imtr;
	dkim=pass (2048-bit key, unprotected) header.d=bshg.com header.i=@bshg.com header.a=rsa-sha256 header.s=selector2 header.b=r5cnzNWV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jnqcqQwF1cIS4YReUBNKgWSEU0tlhn+y9huun14kDRE=; b=y2F5ImtrG2swB4UnDXHP9uc59b
	UwFnkU6cKSRIxzXSE+oFIBLLTGISaF6AQIA9fKc0kzxqVEJKTaEuj+fR+9+3CnY+Aw8dwHvjfCxvV
	5dh3skQMR+fs30sy40zpLNDaBHyxbil+qM6oKLmWpW4xz6IRabjHjTYLBZPP78Abp/KXfOyTzXDL5
	ClJ16ms2aT1dbu9q+N7SYzp5t1U+KPWrz77xt3MJan+msdbmTRlrBHw8Ope1m/8vNYYuQtH3EuCDF
	qVQc7g+ObaGERtORcY98TaTSVTsaebFcYjCaVfdHvy1a9fh/ctL8dM7WFEHDMnFXSnvb6h+1ehBqr
	IhQFDD4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYa5-00000005m6k-1vxp;
	Mon, 07 Dec 2026 13:16:37 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYa2-00000005m5M-282b
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:16:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sZ3pkcxAtchiIzP3xxvuqneq0hxEXQ1/7fyLY2pcH5bnYhkcgRmvngdkIrYH7+JbHHIuf2JjAg3EA9gQMkVxv87nr4NrfpWr3r4V8zkFgufX2/Oj2EHYnZ8n8N1jGt7lXKVJwQ58fjQIENt3bxuAa4k2lI5hl/IXydd2NoZIkDdsYHxMNwPrehIzkBpTALfByGdOzP+HJsudD2nhVSK2MbKySUpX4hpmY9dX0cO1p/rcv0bfXXjOGNJG7l++HJFwFL9JqXtbzaU6tPgiZudgtd5SQOjGh5lzNcuC1rXrpXPKknzznX0DFAH95KSwLFJ7gqZvL/fpS0tk/mFzcdTUew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jnqcqQwF1cIS4YReUBNKgWSEU0tlhn+y9huun14kDRE=;
 b=gwtNTF1QC2KP3dhbRnu7SWAS9ODtoECRt/jSKpCEiTrr78tAngKrV7RcoF6SEUzE/Bs100B5vzY9AG6CKkX8AkfPtRMdXWaVrCRzQE9tsOqzpby7Kbnd7b2VfRGeDU4QgQv8Eq9DQsv5/IGugZ/ix/di86xK+DsK5a28IWPI6vslsMcPhsPIk7oRs19OE0ByDSy/e56n2kCbRdHwa/M9eyA6A2D86HVSqarYfi4YU0PyJEdLUhM6BeHz/dHDdqSF0La6dSXedzv91pdwv6iXMG0Sb+MWOxjJ7CjMbCwI80Bhr+V0S/l2YuD1kxp6CDynpOr3jiomZ6pcOG7dhFZHdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.205) smtp.rcpttodomain=nxp.com smtp.mailfrom=bshg.com; dmarc=pass
 (p=reject sp=none pct=100) action=none header.from=bshg.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bshg.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jnqcqQwF1cIS4YReUBNKgWSEU0tlhn+y9huun14kDRE=;
 b=r5cnzNWV3d1c9v3Ax5SlSgsuF3EZsjvlUJylFYbOYSrBOHNXmuZ+Vrv67PFvESoLYV/0Fy24aPmgL+XQF8Dp5yLlVoxnH2unC5Sv/wGNsHH+Kv4eIcf7S0jBeJvtaSgHiug9hRt4rq5ZHg56qkGKKammzpHx+zMVCPZixnUJtoAVEGXiWA27gZBaOwaolj+1iwqMQcCRIN+5G1YSBQO1DfZZKitr0/+1uAl1cBkQ+DxtleNg1/YgFuA89WoFrSZr/bv9L1yqs4T0A2ECZd6LemIMAz+riFKex7r+ZqJOOGl/SCsoxZTuIm7qZmeeofE9bRkVdxAsbP6HBoCAQfrUhw==
Received: from AM6P192CA0057.EURP192.PROD.OUTLOOK.COM (2603:10a6:209:8d::21)
 by AS5PR10MB8080.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:652::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 13:16:15 +0000
Received: from AMS1EPF00000099.eurprd02.prod.outlook.com
 (2603:10a6:209:8d:cafe::6f) by AM6P192CA0057.outlook.office365.com
 (2603:10a6:209:8d::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 13:16:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.205) smtp.mailfrom=bshg.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=bshg.com;
Received-SPF: Pass (protection.outlook.com: domain of bshg.com designates
 139.15.153.205 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.205; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.205) by
 AMS1EPF00000099.mail.protection.outlook.com (10.167.242.70) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 13:16:15 +0000
Received: from RNGMBX3003.de.bosch.com (10.124.11.208) by eop.bosch-org.com
 (139.15.153.205) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 14:15:56 +0100
Received: from TRTWCN12235.de.bosch.com (10.44.106.233) by smtp.app.bosch.com
 (10.124.11.208) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 7 Dec
 2026 14:15:55 +0100
From: Waldemar Rymarkiewicz <external.Waldemar.Rymarkiewicz@bshg.com>
To: Frank Li <Frank.Li@nxp.com>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>, Waldemar Rymarkiewicz
	<waldemar.rymarkiewicz@gmail.com>, <devicetree@vger.kernel.org>,
	<imx@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 2/2] arm64: dts: imx8mn-bsh-smm-s2/pro: keep SDIO Wi-Fi powered during suspend
Date: Mon, 7 Dec 2026 14:15:15 +0100
Message-ID: <20261207131515.117875-1-external.Waldemar.Rymarkiewicz@bshg.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axCbhSlXJ04DENvP@lizhi-Precision-Tower-5810>
References: <axCbhSlXJ04DENvP@lizhi-Precision-Tower-5810>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000099:EE_|AS5PR10MB8080:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a4562d9-6996-45a2-7060-08df546445e4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|36860700016|23010399003|1800799024|82310400026|19092799006|10067099003|56012099006|261026121527099003|261022075727099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: jxWSGjlgL+bFm7Cnk/Bo4OdNk3TJXcdR19DtLIoLXnK5QesLwjpPN+kTfE0Sk/+sWisa8egAvUQU6uKfs3OqdTVANNsAVelerB+qTdeGqLqmKmytxQmM5rQvpY1Di78QP45RZvcrixa56rMjiBl+1dkNMfSXg/UTEA4GzFbyGELcLNWCR07FlHLSO2Fs8ccjhV5983+Jt07gHkXB8IfARvrA30BM6iCWK/NDV2Ho/axerSs/4DSquSlPDjJoKyxTei9rNox/S0IFdygEtugmCkMTK8Q+dJ5sYzA6GD2B+MnBI7AP9w+NTV9DwQPQyFeq0qtOdax2gwPwhm4KkKM02v/LFd5Ioa7jtxAjVa2o4edX+au6ClWUklyj7TKKp8ztVhfv8nWSNb28tA1dfEaPIN+/nK35PypKCzAniMGZwnZXFzkbwaY2yRo7kE5G0gBCJ8L1Ozy//YZKTjn460y65czsWBbPAENNlIdXwSBrZwsm0dJQ4ro3BJhZn/8AMwSeqx3dXDwCmC+hlmApWUH4et2KntuyjmUIIo9x7WrX/m6xyrIZKFMLpvrTioK1LzdIKu9JfcJsQwRt5XNnpNxCkrisQG/cYtyc4lnfNmftTd4bfFhHlz8l4z9uW5jtwlZsw6ftkSl9DufJajn0HNWwleMEbZyEaipH72bu56bh5E18H+Mnz9fhB21nFnz/CXEQp3tZ4F0YejSqevIlRp8jPg==
X-Forefront-Antispam-Report: CIP:139.15.153.205;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(19092799006)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dZDwFRVthwqAqlp0kGM64xwFdISoXi5ecWmlo1d6hXww5CNEkWGb2YG8LRURP+Q05yQIDeHWpSHh8STafbbsTqzDARrgAfo4Tl8XQVcwf935ssQcLRR5IItYS24CAt1Jp6lzVfh5o5BeNhdm1zoW1Pm+sU9ScxuJ7+mDkLq85LAvAnbxflrMHGwRNNNcpp5FMMl4W25wHXOfNjrRNzCm/Db7GBTWexWZJjIpYdKNCuViIM8akybe4KPi6ubvwNaPMbnKGrfdaHJ1n1hwtP4uvtCIFfy4GHVtNfMAPzuNm85v/K3rt0RTBjdXwfesaoV+THcIM5u8/kA6L2HJjy8JEL9XRjuLeMfJW5yliDhQu+axl/lBPhDPAYrSw0wrzymtxauQuI8FpG52hlwKov58oivUyfMNo6NnrQUmy67lu0YpmqcDfM0KccACJ3mpkx13
X-OriginatorOrg: bshg.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:16:15.5229
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a4562d9-6996-45a2-7060-08df546445e4
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.205];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF00000099.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR10MB8080
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_051634_557367_5DB27647 
X-CRM114-Status: GOOD (  11.99  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026, Frank Li wrote:
> Does it conflict with previous patch to add cap-power-off-card, which
> allow power during runtime suspend. You set keep-power-in-suspend to keep
> power.

Hi Frank,

They don't conflict, they cover different things.

cap-power-off-card (MMC_CAP_POWER_OFF_CARD) is used by the MMC core
for runtime PM: the card may be powered off when no function driver
holds a reference. brcmfmac also uses it as a hint that the board
can really cut power to the chip, so on system suspend it removes
the device and re-probes on resume.

keep-power-in-suspend only sets MMC_PM_KEEP_POWER in host->pm_caps,
i.e. it advertises that the host can keep the card powered across
system suspend. It doesn't force anything; the SDIO function driver
has to request it via sdio_set_host_pm_flags() on each suspend.
brcmfmac does that when WoWLAN is enabled, which requires the host
to advertise MMC_PM_KEEP_POWER.

So with both set: without WoWLAN the chip is powered off and
re-probed, with WoWLAN it stays powered and can wake the system.

The commit message is indeed a bit misleading, I'll reword it in v2.

Thanks,
Waldemar

