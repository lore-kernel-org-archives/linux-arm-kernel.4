Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5CC606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4x9QJbsi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=I09zDndD;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=a6F5TTcs;
	dkim=neutral header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=EqzhMreK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rn0Hztl+1Rxpaz6VSOqxY7axwG6J8hfa6rJC9Bm/LeU=; b=4x9QJbsiriRKTqk3AyX9uhAc0E
	UHAEnR7AMfJ+aSu2d8b30q61DQCC4bT7qa9ZkZZBmr0Z0lUf2dqoM1a7nrxd1ZbOlWJyCKp8WrQlX
	O71StNYUSQAhDQu1HQPbHbjjEpvOAnInjxF1y0Xu56y5bqQtPccr9HOB5MKuC1CGUxBXZ9bTNlVSV
	ikwdxWaakUtU6rqM8OxSxSdHTk4mNnipNXmKW2/plgzRFL3klS3KHZ45eWN+qD7JThva0vOPjE6aI
	A17Klxe64ovybdhFrGByrWFP1IV0nf6UtEsYlfIK9apByWkX38ZU0SYe7Q1wHMBWcAh2rq6s5bzbn
	GmM6VlKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuhu-00000003Oeq-1XVo;
	Mon, 30 Nov 2026 06:17:46 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXugp-00000003OTq-05VP
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 30 Nov 2026 06:16:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=Rn0Hztl+1Rxpaz6VSOqxY7axwG6J8hfa6rJC9Bm/LeU=; b=I09zDndDTAglS/KwKUCpEQeoWt
	LloMWeg4xhdRtkUY20RSReTwEqIHb9OwHySmv2DDcjmEW9QImZ2XKmbg6Gmme165vB5yXZGBQ34zT
	nRw8oxCyOlbput/ON6s80yuAKe2OrS/PEk31wI1NWt9KMjzsu43cZryAHDKcmzA6FE1HTLlx1xqRA
	4dQ6iwAJjoXMXXRoN5L2bbJsPAFlqJ1T+QoLu6Qi4VAvXchYMhW+Rc79ebOoAbCNJRC/wkprrECMc
	GFv1tjMotYnaMCzl56CLEVjRwatVIStMtvLlciYTWS50QFvoOKXQEcwxgdlpCtLn0dqkamZLg3vZk
	m5x/SHtA==;
Received: from mx0a-0002e601.pphosted.com ([148.163.150.75])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXugj-00000005kwL-28gJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:16:37 +0000
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6AU5vf2k551213;
	Mon, 30 Nov 2026 00:15:49 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Rn0Hztl+1Rxpaz6VSOqxY7axwG6J8hfa6rJC9Bm/L
	eU=; b=a6F5TTcsx1vA7cMsU+dvfwHJ3e0sKOlDXB2LtYDIJf1meuK2pB3TmByP2
	HShGWY7X4szx29QFetyeNtrRidg0TTXW3vKwHYWUHAReyz9YYVPW0gmBXvrNup33
	O+CpNmsnfVMXN4tIgKtT2KE0KHmBlG5WVcPdSy6Qcr4LAmOsUXytryE27ENfSFcv
	Kfl8RQ0kN9tWQQTBtll1VWkZrrzSKeDdXHWxZuJLufCufB6BiEkB5XZbfa4Tvett
	M6G3FhxeHTNtZz538aPtrt2ZlUjMVSIHGh4ycE+tZZREeJDCQfigigVVC05EANlU
	NrpZoxIBFdktMyKuiryG7q5zwEXzw==
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012030.outbound.protection.outlook.com [52.101.48.30])
	by m0384305.ppops.net (PPS) with ESMTPS id 4j93exg34b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:15:49 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ILv3xSXya935G/cZhia0yBVl1DyIFPlP63vzjXU56SbSnqyGXzXXqpJG2Pp3/KOPGq+ig/dRpbnN9+5Lfxc55hnz9q7DNhfUwDXqhBxah9Ol36TZuZLe3e1SoO/C7arltXW8FHFe/uUKZcaUDkrOVRvsYOMr/ItBsoToyY7YagRXedGhtTV4QPjnpyy9j5uOQcSzuGTRoP3mQvxZJzgFkunWzdASpSOL93XDF2u2FEBARYZG0SvT1CdIknvnryjfzhdWOMVZNwLpzAMN9wyDVpUUWg/dfJT2YOOGZXpzIddAyDFm+WnrKczpGqR+LOWXrRg+A2AjRHsNAcFYeRa3Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rn0Hztl+1Rxpaz6VSOqxY7axwG6J8hfa6rJC9Bm/LeU=;
 b=i8+lG4fXpI/t6OTCMlV91TsGRtCmT45b/rIBYRab1vLQkvLuPzKfuCqcYMh7dZvGF4nQy/Kaly6qvZt2tbCjt8cXKCFhIofcF09Ip8/NnGRv7xq4XZwJLDM416+CBzgNYNpK0CmFAlwtAxhbL2WC2CeImpsgl6xMbiSYEloc0aC3NKEFkKp4K1bDZDpCE2UTezSS5qyqxr0V8HAM6JXQcL1nXDLveOiu/nqwl5mK07Xktn2beeA5Q1TK4TGgzP9oEU/TkRahdQFtgewpITZ31HACcQwBuaMeI1BuqK0dUj91GAnAgn0wc4hf8SFfCWQ4Ns6+sz+wV0IZoqwQ/2vNPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rn0Hztl+1Rxpaz6VSOqxY7axwG6J8hfa6rJC9Bm/LeU=;
 b=EqzhMreKNyJQC7K0EO+hF0c3XAVBCT3PBOf7FS3XE/FKhro3IhxB+ROn08PMPCgCqedA6Al3O6y7bOTjMVBS39gN5IA1eluIbGKa9BR/M/BcFg5g1jiQZO6V1HdQ5CO3KVNK7lOHRSlL2G4DFEgyO4wd2JAUPRDngailMhlMPHs=
Received: from MW4PR03CA0207.namprd03.prod.outlook.com (2603:10b6:303:b8::32)
 by CY8PR10MB6635.namprd10.prod.outlook.com (2603:10b6:930:55::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 06:15:45 +0000
Received: from CO1PEPF00012E66.namprd05.prod.outlook.com
 (2603:10b6:303:b8:cafe::24) by MW4PR03CA0207.outlook.office365.com
 (2603:10b6:303:b8::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 06:15:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CO1PEPF00012E66.mail.protection.outlook.com (10.167.249.75) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:15:43 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:15:07 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:15:07 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:15:07 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjU83698465;
	Mon, 30 Nov 2026 00:15:00 -0600
From: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
To: <nm@ti.com>, <vigneshr@ti.com>, <kristo@kernel.org>, <robh@kernel.org>,
        <krzk+dt@kernel.org>, <conor+dt@kernel.org>
CC: <Frank.Li@nxp.com>, <s.hauer@pengutronix.de>, <kernel@pengutronix.de>,
        <festevam@gmail.com>, <andersson@kernel.org>, <geert@linux-m68k.org>,
        <dmitry.baryshkov@oss.qualcomm.com>, <arnd@arndb.de>,
        <ebiggers@kernel.org>, <luca.weiss@fairphone.com>,
        <michal.simek@amd.com>, <sven@kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <imx@lists.linux.dev>,
        <r-donadkar@ti.com>, <devarsht@ti.com>, <u-kumar1@ti.com>
Subject: [PATCH v4 17/18] arm64: dts: ti: k3-v3link: Add overlay for IMX219+UB953 serializer
Date: Mon, 30 Nov 2026 11:42:25 +0530
Message-ID: <20261130061226.830617-18-y-abhilashchandra@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130061226.830617-1-y-abhilashchandra@ti.com>
References: <20261130061226.830617-1-y-abhilashchandra@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00012E66:EE_|CY8PR10MB6635:EE_
X-MS-Office365-Filtering-Correlation-Id: 0343abf8-a957-4ba8-0b49-08df4ea95dcc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|36860700016|23010399003|1800799024|82310400026|10067099003|56012099006|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: sWkb9xZbOZHwcNOkn+BgRIrkG0GUThhgWVn7phf+xodt4wisb6e1JP83C9eX9ze0SNA25y5jFqoFdj83cVjv9nyiTWd+PCdJdX3X8wkp0IXIfzzZ0WvgL9XxQpSOUcb4y3TAMQ0z7YZgqUZJi3Vpcj4MYVaI5j5E/YW2F71Frot1N+Ed4rB7FgWzraj7ORdx4EBB2R2seOvKZp1WLgTvVrIm+AeEzjRueL65qRk0jBoEJGYRVwh1DRKsneO3sh1ZLXcRZixG3WWkNDh/Nua3FTHon6nlR8AumgKi3MmhjKcugORBpfblxy3rnJK8re3MXjCpq/qncgb8y1VwKRqriowwmgR505N+lr7n0GFdZhTifbJzsFrdu2QpTeFh/FD2EKHaDEvNDIDsSCKCj8lpkgeKuinOi15ciTMJw0e4Sh1URhmXXT6gulmgxW1hQHJvJUz7CpR+pJyLE42vPdxPhv4mKodBpVeIkAAFVyUAJjLc78zSpbeJQLMV40ANbAeMJS1mBf//gtdMWZk3TPnVFcCCXiZ+tOIqtQp7OZPY6T12deq1JSXEVyPhwMg7NlJndXBDGKwFOlsBgdxtLvNkbUM6UlIhuBE0u5SIJh68Msvb8g2tU054aabHDBPF7jWzESyX6KPR5FnhNVu6mHctfw==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(7416014)(376014)(36860700016)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 3p3KG3z3gJDV2HkLAHZJi2M5awkb/SAF+kr9jdXnzrVz+PNL+THu7S4KXh25w9W1PBgfEcTtm/7kwaWZXVbDaQ1GpawP9iI67vZ1rwJJ0kGg1owwcBcbexGUPWC8es+vTCaBQ6C7HXhJWrbxIUep5LTByt73B76KjFtTZ0hPgACZbSU3A5eJ/JSbcB/+91ZH2fj1LWuH8pQspRydtdSzwoKDhB9A5p+Tj9Y1xKJ8xlUle+FGeWklHWQpg7iOUDPEtVIiUF3AJNcpsKKguNz/rq40sFYhZ1BlNU8csxTjrSYpq7lOTVqhg42Y8UPUJ2FqScBPqhNkujXbft9xm8PEoDtU+SEE+5O3zXwFV+nXBDPMO1tYPF69F0HJLHixpzg70VXM2Pq4Xgv6eBvOdAs3QNlmS5OGbidsPjZ4aAP0XvvWHDlBUvjt4CwOFbecX2Ia
X-Exchange-RoutingPolicyChecked: e2Dm8788d4UZqg5yx7VGxwKqM8BQ3kKndVPWAxx6TZmxOUgLeFo7Gmgjwe7l6FuqsUYQ+pW8VDu5RVYjKMyXo2mAKFSM/8RxeziWcmYaVXiW2IQojiuSeZpfULWLZj/CbbOoDdvVe5cRhUkheC4Vqv2UhcGtr7eXpleBSBVOTA/Lj+7B/s00tcVtfAfDgZT9vzDCE9WErGqpJwbmonQwGiIcVzoACb3vMXN+z2dnV/GWdv6dkiiBZorXo5zRIYgtKnxzjiDxg/EKbfgczMZXvcA3JeoMB35GW5YfxcJYhK0zivZMTZCr86lplLBvCuGkHVXghhKOc9M9Qrij713neA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:15:43.8716
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0343abf8-a957-4ba8-0b49-08df4ea95dcc
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00012E66.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6635
X-Authority-Analysis: v=2.4 cv=NuRE4MdJ c=1 sm=1 tr=0 ts=6b0d1495 cx=c_pps
 a=mSR3SZoAu6sfRwd3OpsTIw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22
 a=KtRVGM7OAAAA:8 a=sozttTNsAAAA:8 a=zOxIcUUqBP0-Tl0XkjcA:9
 a=fO9at-cOa0qPyS5aOM0m:22
X-Proofpoint-GUID: Mi6UWZBQHF8YZZbLccQdXVggL8D0kT5o
X-Proofpoint-ORIG-GUID: Mi6UWZBQHF8YZZbLccQdXVggL8D0kT5o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX67SkJPNq2qZo
 beB/yrdT2vYI+OnUSvOV69iL3VSXIFDZ8PxSeBx5OsLzVVjMkSsn7MJ6Gva5G+j4/T415kn/qMn
 xLpEEAq255Jg6q64w2oV22Y+i7vlW/U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX768UPKCqDAAZ
 qNdWQzJSrpyXiOzVQc3CRnu2PeptSy7XxYqUtlnS58+hyIbRVwJhUk/koHQ1Sc1PbjYWHTF4OgS
 kkttOITiln41gFh9xbYe/Pr4akmgbNwfpfJWer/Kz86DhZoITcbJy7ldO9uL7Sh9bZXs2pArQs/
 4zcEhSNKPBlndKqVmPApNqWaMnOL3LqOZT1nRdWtrZaA1Lyq3KX4EdHUWLY9ZdALWdyMuLlo7Wh
 HOqe7wRTiB+TPAHaYjoNalXZYNsegFGHMwgyRRH+ws34T9/14cpUbN1pGtTP+Rojl80LCLlnN/t
 Bk6bcO+rBU59cBKhJdvQ8PrJ1nCQwA5+qWtRuZFs2wJ2Z04XFhnLNIwDvqXK5KJDHzyv+A6PSDC
 CQXOxedorBH9k9CAYc60wLUb9auuzBAl7dAVcB20oYfO2RgFnMpJKns86cJ1UguoWQZTEJNM4Ak
 TLC8dNLhzIDpY0qrpGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 bulkscore=0 clxscore=1015 malwarescore=0
 spamscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_061633_927200_31135A9E 
X-CRM114-Status: GOOD (  10.79  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jianzhong Xu <xuj@ti.com>

Arducam V3Link camera solution is shipped with an UB953 serializer
and an IMX219 sensor [1]. Add an overlay for interfacing the UB953
serializer and IMX219 sensor with the RX0 port on the UB960 deserializer.

This overlay can be used to interface an IMX219 sensor on any platform
that supports the V3Link fusion board.

[1]: https://docs.arducam.com/V3Link-Camera-Solution/V3Link-Camera-Solution-on-TI-Platform/Introduction/

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Reviewed-by: Udit Kumar <u-kumar1@ti.com>
Signed-off-by: Jianzhong Xu <xuj@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/Makefile               |  19 +++
 .../boot/dts/ti/k3-v3link-imx219-0-0.dtso     | 128 ++++++++++++++++++
 2 files changed, 147 insertions(+)
 create mode 100644 arch/arm64/boot/dts/ti/k3-v3link-imx219-0-0.dtso

diff --git a/arch/arm64/boot/dts/ti/Makefile b/arch/arm64/boot/dts/ti/Makefile
index 156a9e1ff51e..3e742dfcd8b2 100644
--- a/arch/arm64/boot/dts/ti/Makefile
+++ b/arch/arm64/boot/dts/ti/Makefile
@@ -253,6 +253,9 @@ dtb-$(CONFIG_ARCH_K3) += k3-j784s4-j742s2-evm-usb0-type-a.dtbo
 # Boards with J742S2 SoC
 dtb-$(CONFIG_ARCH_K3) += k3-j742s2-evm.dtb
 
+# IMX219 FPDLink Sensors
+dtb-$(CONFIG_ARCH_K3) += k3-v3link-imx219-0-0.dtbo
+
 # Build time test only, enabled by CONFIG_OF_ALL_DTBS
 k3-am625-beagleplay-csi2-ov5640-dtbs := k3-am625-beagleplay.dtb \
 	k3-am625-beagleplay-csi2-ov5640.dtbo
@@ -388,6 +391,9 @@ k3-am68-sk-fpdlink-fusion-dtbs := k3-am68-sk-base-board.dtb \
 	k3-j721e-sk-fpdlink-fusion.dtbo
 k3-am68-sk-v3link-fusion-dtbs := k3-am68-sk-base-board.dtb \
 	k3-am68-sk-v3link-fusion.dtbo
+k3-am68-sk-v3link-fusion-imx219-dtbs := k3-am68-sk-base-board.dtb \
+	k3-am68-sk-v3link-fusion.dtbo \
+	k3-v3link-imx219-0-0.dtbo
 k3-am69-aquila-clover-panel-cap-touch-7inch-dsi-dtbs := \
 	k3-am69-aquila-clover.dtb \
 	k3-am69-aquila-panel-cap-touch-7inch-dsi.dtbo
@@ -419,6 +425,9 @@ k3-am69-sk-pcie0-ep-dtbs := k3-am69-sk.dtb \
 	k3-am69-sk-pcie0-ep.dtbo
 k3-am69-sk-v3link-fusion-dtbs := k3-am69-sk.dtb \
 	k3-am68-sk-v3link-fusion.dtbo
+k3-am69-sk-v3link-fusion-imx219-dtbs := k3-am69-sk.dtb \
+	k3-am68-sk-v3link-fusion.dtbo \
+	k3-v3link-imx219-0-0.dtbo
 k3-j7200-evm-pcie1-ep-dtbs := k3-j7200-common-proc-board.dtb \
 	k3-j7200-evm-pcie1-ep.dtbo
 k3-j721e-common-proc-board-infotainment-dtbs := k3-j721e-common-proc-board.dtb \
@@ -437,6 +446,9 @@ k3-j721e-sk-fpdlink-fusion-dtbs := k3-j721e-sk.dtb \
 	k3-j721e-sk-fpdlink-fusion.dtbo
 k3-j721e-sk-v3link-fusion-dtbs := k3-j721e-sk.dtb \
 	k3-am68-sk-v3link-fusion.dtbo
+k3-j721e-sk-v3link-fusion-imx219-dtbs := k3-j721e-sk.dtb \
+	k3-am68-sk-v3link-fusion.dtbo \
+	k3-v3link-imx219-0-0.dtbo
 k3-j721s2-evm-audio-dtbs := k3-j721s2-common-proc-board.dtb \
 	k3-j721s2-evm-audio.dtbo
 k3-j721s2-evm-fpdlink-fusion-dtbs := k3-j721s2-common-proc-board.dtb \
@@ -457,6 +469,9 @@ k3-j722s-evm-fpdlink-iv-fusion-dtbs := k3-j722s-evm.dtb \
 	k3-j722s-evm-fpdlink-iv-fusion.dtbo
 k3-j722s-evm-v3link-fusion-dtbs := k3-j722s-evm.dtb \
 	k3-j722s-evm-v3link-fusion.dtbo
+k3-j722s-evm-v3link-fusion-imx219-dtbs := k3-j722s-evm.dtb \
+	k3-j722s-evm-v3link-fusion.dtbo \
+	k3-v3link-imx219-0-0.dtbo
 k3-j742s2-evm-fpdlink-fusion-dtbs := k3-j742s2-evm.dtb \
 	k3-j721s2-evm-fusion.dtbo
 k3-j742s2-evm-ub954-dtbs := k3-j742s2-evm.dtb \
@@ -543,6 +558,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-am68-sk-base-board-pcie1-ep.dtb \
 	k3-am68-sk-fpdlink-fusion.dtb \
 	k3-am68-sk-v3link-fusion.dtb \
+	k3-am68-sk-v3link-fusion-imx219.dtb \
 	k3-am69-aquila-clover-panel-cap-touch-7inch-dsi.dtb \
 	k3-am69-aquila-dev-adapter-panel-cap-touch-10inch-dsi.dtb \
 	k3-am69-aquila-dev-adapter-panel-cap-touch-7inch-dsi.dtb \
@@ -554,6 +570,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-am69-sk-fpdlink-fusion.dtb \
 	k3-am69-sk-pcie0-ep.dtb \
 	k3-am69-sk-v3link-fusion.dtb \
+	k3-am69-sk-v3link-fusion-imx219.dtb \
 	k3-j7200-evm-pcie1-ep.dtb \
 	k3-j721e-common-proc-board-infotainment.dtb \
 	k3-j721e-evm-fpdlink-fusion.dtb \
@@ -563,6 +580,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-j721e-sk-csi2-dual-imx219.dtb \
 	k3-j721e-sk-fpdlink-fusion.dtb \
 	k3-j721e-sk-v3link-fusion.dtb \
+	k3-j721e-sk-v3link-fusion-imx219.dtb \
 	k3-j721s2-evm-audio.dtb \
 	k3-j721s2-evm-fpdlink-fusion.dtb \
 	k3-j721s2-evm-pcie1-ep.dtb \
@@ -573,6 +591,7 @@ dtb- += k3-am625-beagleplay-csi2-ov5640.dtb \
 	k3-j722s-evm-fpdlink-fusion.dtb \
 	k3-j722s-evm-fpdlink-iv-fusion.dtb \
 	k3-j722s-evm-v3link-fusion.dtb \
+	k3-j722s-evm-v3link-fusion-imx219.dtb \
 	k3-j742s2-evm-fpdlink-fusion.dtb \
 	k3-j742s2-evm-ub954.dtb \
 	k3-j742s2-evm-usb0-type-a.dtb \
diff --git a/arch/arm64/boot/dts/ti/k3-v3link-imx219-0-0.dtso b/arch/arm64/boot/dts/ti/k3-v3link-imx219-0-0.dtso
new file mode 100644
index 000000000000..3ec24d5ff2b6
--- /dev/null
+++ b/arch/arm64/boot/dts/ti/k3-v3link-imx219-0-0.dtso
@@ -0,0 +1,128 @@
+// SPDX-License-Identifier: GPL-2.0-only OR MIT
+/*
+ * IMX219 Camera Module for V3-Link d-ch Adapter Board
+ * https://docs.arducam.com/V3Link-Camera-Solution/V3Link-Camera-Solution-on-TI-Platform/Introduction/
+ *
+ * Copyright (c) 2026 Texas Instruments Incorporated - http://www.ti.com/
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+
+&{/} {
+	clk_imx219_24mhz: clock-24000000 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <24000000>;
+	};
+
+	reg_1p2v_00: regulator-1p2v {
+		compatible = "regulator-fixed";
+		regulator-name = "1P2V";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+		regulator-always-on;
+	};
+
+	reg_1p8v_00: regulator-1p8v {
+		compatible = "regulator-fixed";
+		regulator-name = "1P8V";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		regulator-always-on;
+	};
+
+	reg_2p8v_00: regulator-2p8v {
+		compatible = "regulator-fixed";
+		regulator-name = "2P8V";
+		regulator-min-microvolt = <2800000>;
+		regulator-max-microvolt = <2800000>;
+		regulator-always-on;
+	};
+};
+
+&deserializer_0_ports {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	/* FPDLink RX 0 */
+	port@0 {
+		reg = <0>;
+		status = "okay";
+
+		ub960_fpd3_1_in: endpoint {
+			remote-endpoint = <&ub953_1_out>;
+		};
+	};
+};
+
+&deserializer_0_links {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	link@0 {
+		reg = <0>;
+		i2c-alias = <0x44>;
+
+		ti,rx-mode = <3>;
+
+		serializer: serializer {
+			compatible = "ti,ds90ub953-q1";
+			gpio-controller;
+			#gpio-cells = <2>;
+
+			#clock-cells = <0>;
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				port@0 {
+					reg = <0>;
+					ub953_1_in: endpoint {
+						clock-lanes = <0>;
+						data-lanes = <1 2>;
+						remote-endpoint = <&sensor_1_out>;
+					};
+				};
+
+				port@1 {
+					reg = <1>;
+
+					ub953_1_out: endpoint {
+						remote-endpoint = <&ub960_fpd3_1_in>;
+					};
+				};
+			};
+
+			i2c {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				sensor@10 {
+					compatible = "sony,imx219";
+					reg = <0x10>;
+
+					clocks = <&clk_imx219_24mhz>;
+
+					VANA-supply = <&reg_2p8v_00>;
+					VDIG-supply = <&reg_1p8v_00>;
+					VDDL-supply = <&reg_1p2v_00>;
+
+					reset-gpios = <&serializer 1 GPIO_ACTIVE_HIGH>;
+
+					port {
+						sensor_1_out: endpoint {
+							remote-endpoint = <&ub953_1_in>;
+							link-frequencies = /bits/ 64 <456000000>;
+							clock-lanes = <0>;
+							data-lanes = <1 2>;
+						};
+					};
+				};
+			};
+		};
+	};
+};
-- 
2.34.1


