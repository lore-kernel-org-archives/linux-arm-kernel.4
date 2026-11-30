Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E807F606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r84aJmCw;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=IGOuXmfq;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=O5oM2LVC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Py1EaNreB2V3R9ljReg2G6iSHe19D0wLiOoZkOf58vo=; b=r84aJmCwcC6HAddhJtu05FPAwH
	7DmA4B8UwYik51P8AEuakPukor4A6Q9EgEzNtJCIbRRHyE7ucP/NEYd3Wddja9B9BqvgJJVRpYlgp
	YyxRcfZaKAyZNbxuuRt010WztYln+8BQdbrCaEZQfCPbWgM/Kypp6LHWMGH64RZ0iEDgj6FqFaLdt
	0Oj6ljNni+Um5z+5HX/Gqzpm5DCHhdPbzwwxmfZxmifQcsXWggshUcOGcjPYyyQeUzlnJepT0HFD6
	7x4+Pj/gcmX/Isocxl3lr/tQ2aiLkHU4OUrSyY2nqjRR88oED+mCY1mQVUSE21ZK479hh2/SSlNBs
	EH5/Oz1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuep-00000003NQz-0ePl;
	Mon, 30 Nov 2026 06:14:35 +0000
Received: from mx0b-0002e601.pphosted.com ([148.163.154.28])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuee-00000003NLr-2HlL
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:14:28 +0000
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HdqV1132845;
	Mon, 30 Nov 2026 00:14:08 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Py1EaNreB2V3R9ljReg2G6iSHe19D0wLiOoZkOf58
	vo=; b=IGOuXmfqybCf0uVpJjnOydODjbaahY5ot65lqodxlmAKSNASzt2DoNpvm
	LczxIfkpR0afkgbJV/xbtJSfg9xoVvrVSYOYJE5QawEz/8GBCibPEXsN9somzH58
	8UkguIPWOByEaxFTxfyR53kyaxdcDU87AhWLo4o7bW8HW1IMSftizvo09ExQX05u
	hUXA+fMHxn5TV6xMEYY+aOSDnt7L5Eo/9tW7ZaEc0l1dQYA6dlNmmUhZyhQ2iMbf
	di9fbT+CLeEgeEiQM47mggPNHm8/1xGvzntISbK6cY0v0deaFkpMxPDbJOykVuFf
	fT8AKSZACmekR0Q8OSTyqnc6TwlbQ==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013040.outbound.protection.outlook.com [40.93.201.40])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8f78bwfc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 00:14:08 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GHH/AGrjdOWoWIJvWDJ4FV9ZF6G/Se1zn8VykBSAybx90oXLe5eB9WV7nVNEHLzLWcXzfzq6wHHwEnhGkB8I39OlgmryIKolBQjnURK8oIKOczRYmYhI/BFRkbPFRwFZThZp+eJn81Zfsd+NA/elAskCVaqLVLmEwF8urSSI0LlDGqOF4Ncx0hxScbdwF2/c78uR93BVMMTAU3sh09KHFNoHF1Ml2jHMGVjKDSXIemFdSVcgeI3mFrl6JcOQiZuxagn++4ciATXlNGuKE23zimond4viaTOAgtvlJTduUSH8eZaRXqgZJP8RVGEPCUOVxb+NOYHskhu05s0Ks+GHGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Py1EaNreB2V3R9ljReg2G6iSHe19D0wLiOoZkOf58vo=;
 b=S+gUcM4XaV+ew7TMY2wElyIJO5xQNjZPETcvSz+lWOKV64TurxCJ4ZaUgoO+eJXgVgdu5IqYkTBgVYZhGSddkHtis25bTHkA53Vi8EBJmPWVthPHWs6awXtes/WjN/34eN78g1+9pRZl1O8KVgbdcQ8tmC3Z6vXpJ26bDNlxRuNOnmD72aoId+E5GXCjFkkkAgJ4L1yVCZQyss9QSu0+I99CUgB02KGiMQLUZJ3bmCz6i22CF+CJZjEBIgzXGeayrvJebr4KK0qIbMhv1ZnkNLdil4VGcNQNBiIfmjtFIX8QsUwsMM3WZGJXRJ0CU5KJEBuCuJDDuKndeuK2Hc/jwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Py1EaNreB2V3R9ljReg2G6iSHe19D0wLiOoZkOf58vo=;
 b=O5oM2LVC0f7DfEu9UMgNN2fyBNcp+EOaqASGq8e4AIPjtm7UEEUt0JOyWOBqzEgTHVZvjc7XSEBg2crduWvShRWBlxzwBpOLy9Gbnki6caVBcAyu+USVrKs1useKVUIsWRyjKZCtf3T2V4Fr4MxtZCoVzffINwvoTt+BgxCryXU=
Received: from CH5P221CA0019.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:1f2::26)
 by MN0PR10MB5909.namprd10.prod.outlook.com (2603:10b6:208:3cf::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:14:05 +0000
Received: from DM3PEPF000265C6.namprd03.prod.outlook.com
 (2603:10b6:610:1f2:cafe::1f) by CH5P221CA0019.outlook.office365.com
 (2603:10b6:610:1f2::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 06:14:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 DM3PEPF000265C6.mail.protection.outlook.com (10.167.23.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 06:14:04 +0000
Received: from DFLE215.ent.ti.com (10.64.6.73) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:31 -0600
Received: from DFLE206.ent.ti.com (10.64.6.64) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 00:13:31 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE206.ent.ti.com
 (10.64.6.64) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 30 Nov 2026 00:13:31 -0600
Received: from abhilash-HP.dhcp.ti.com (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6AU6CjTu3698465;
	Mon, 30 Nov 2026 00:13:25 -0600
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
Subject: [PATCH v4 05/18] arm64: dts: ti: k3-am62p-j722s: Add multiple channels for CSI2RX DMA
Date: Mon, 30 Nov 2026 11:42:13 +0530
Message-ID: <20261130061226.830617-6-y-abhilashchandra@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130061226.830617-1-y-abhilashchandra@ti.com>
References: <20261130061226.830617-1-y-abhilashchandra@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C6:EE_|MN0PR10MB5909:EE_
X-MS-Office365-Filtering-Correlation-Id: 21ed3206-cdf8-4283-df79-08df4ea92240
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|1800799024|23010399003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: MD9eaYvZ+1x8X+byZMD4ekxTX6yMzkM7QMTx096T7L5mlKJZQNGkGMShz3Qn2OtREGSl6DDYKeEv8MrluWbq5pP1au45KjC8vKqZvXgMdmbfx5oMqYbpNUAuu4lP7FJZyOgRVjkxgS35zk1nraODrUfWFx6yRHO42PSmlqjoDSY7OyLVMCS7X9XiDbkkWmv9swfFs2BXICm0YFF9MvNBNPYSeDIAswwC7xmSpezzo3lhsCvkx+XQ6AN0rRD6Mw7QfSl7Ih6yJ3kfnicPNakTWahfro31yqPOVFkNaStmzy3OB3OCHqooLQg2SWX9YxaANPgH1sPBrlFdMqWWHeUCu1pwWaXJUxXKR2XkvMVPyncf2YF/cXl7yMg0oG3OXvuZkT2Sr9Sfcd/wg/tu4pV3j1fHtoqZnv97aEqmPghmJpJkBe3yyGcsEwCa6xHoHPRDv8cikXyRrgsWCcwt/HVmUgPyyd57/JntjNNZYm1Q53gj82rH5BGBiUOBrp3hOukKwMlig/0I1IIS6UEinXhZxC+TJO7uwo1a5WGkx3Eyk3nC0aGBsb67A8Mc5XGJAn0aO2v/2MnHRSmXInKrSbv+6Pi6rMTcwNo41fVFGofuSMs4m0zCrqqdM82O7wNn71wPMKYDD3Cqp/5wg4N/zKezD4HfxYl2EUv8psVk756tWJMZGHvhGBti9Wqi+v6eZYmsS+mL65GDZv0kmlM0UFMN1A==
X-Forefront-Antispam-Report: CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(1800799024)(23010399003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ipi0Sbxeq3H2xKnfjIysN6e+ZXOZxumB6sD2ePK25rEUjBliIQ0M0uCzydaak6zo13576rWw+GTgAGnPY94nP01n7wioRf7blOj6zomA4eaMv8p14cENbgNDRS9E6at/YzMJs/Z2wmNSL66MViUoTi/dPMQ43Fwh36DyhalgxaYP/bfVhFV9HZGh4iTCa7YZ7onJeW9bnsS2RNlH3eKQ9LxJxvrRzDZWr4Ko5d24BxNunLHYIFhNDEKkxWsQtN802KAtN/BCTrV3DbYDo91JWZe2w9ugUR+hDIpC4f03PuVbjRcXR9PjUPPpB9Mx7uncyA2gQP6hyWsRtKZCJWoYHBZuB//LcPWdA9T81r0GtQSsf/mtjh8vQeWphVP6Tds+KaDpQy+yay/85X9wth6yeB4Mc7v7/UO4Om+2OdhDkZIhWzepelAiZxDnZEBoZxa9
X-Exchange-RoutingPolicyChecked: ClZgHTouqinml26A0G+9a4MI1l27amKRibCcbZbMff1aK1kzC+IjbohSdkl/NUFhNK7bG6A/InAOxNfAOTiH32o3dCzXRFasGEDbgbJMvBObX84T5X4qHD2N6xwwQZ6qXdtENsFlMVNqq+pgfo1GS7gULHUraunOHCZJl9SOa7m0pg4IGNLRcxIorQIMmTBHsU88lmJuTL6j+L/qWHXSFYqtmBqJk2B2OVM37tqvBz/sZVHEF7j28yS8RzFJboAkZWerGlI5cBtEooSmP5SnS3tqmPzKOLsUBUVdXrLcZ7WLKPqhg0Zt7SSQ8dBwDbDrNuVCcXeg+Dg4HgnObiOitQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:14:04.0087
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 21ed3206-cdf8-4283-df79-08df4ea92240
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DM3PEPF000265C6.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR10MB5909
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXwSYOE0DvEIpJ
 v8J8LotoqA5vfxLilBEdWjrEFnL+wex2LIaMvtfda+2iRlw64iaAI3I6M7URpUlo6fyLr67lmiR
 YOZbcX8h1RC1V5VszzuVsbUIp7Op/A4=
X-Proofpoint-GUID: cyoff7BQDEoHtT5mlIDu0LRdOGcRfZXs
X-Proofpoint-ORIG-GUID: cyoff7BQDEoHtT5mlIDu0LRdOGcRfZXs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfXwmqbUv16HHYx
 deUN+wKuQOX/mp1wILTlpPVJFsjUFE1dea13KlARMyyGyl5rwrjl5bszRwc55zt/uR0cHcmAcXW
 a09SSuxy1m7znpMTxn1Fr3Kq/rsBTS4uiiRcaayGhABaFQvb2P0McPiULN325pgAwyRUA4xdzlE
 wLHZoiM3tUMzOnl+ymOt4DVlZWK99hxeNXKT0TSdVGAW/nKETF74pNsa4cC4sL8OdbCsy+Q3xih
 VylwwTcZMLuUfiKWsQaHP8wobzFEPnpOZFgh+ytvXdC9BKh3L/NfZ54y8IMPBbWF4bD3TXy+NYk
 R+Rv/PV2j8uFTFcQ2eYk2CVjU/jgcw4BsUGoTGrkcmO/BncwocNb4URGVOKytopkC4WCP4TeyPW
 qLqiwCrCHET/2XR0vyI14vNJ37tmeEeWn8O6A8+ycwtSGE1dOItMxi5BdeMp9eph7GsFFHtqzsp
 cibwccIMpoMyKL2eFXg==
X-Authority-Analysis: v=2.4 cv=DbGCOftW c=1 sm=1 tr=0 ts=6b0d1430 cx=c_pps
 a=5XLVA79qUcMA6Bnn+7FYtQ==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=fPAWb5peG099m5CrUpKH:22
 a=sozttTNsAAAA:8 a=E-roaWRQ3u-TegewmaQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 suspectscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_221427_098904_54BB6733 
X-CRM114-Status: GOOD (  10.29  )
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

From: Vaishnav Achath <vaishnav.a@ti.com>

J721E CSI2RX SHIM layer can support up to 32 DMA channel contexts.
Add additional DMA channels to enable multistream support for CSI2RX.

Reviewed-by: Rishikesh Donadkar <r-donadkar@ti.com>
Signed-off-by: Vaishnav Achath <vaishnav.a@ti.com>
Signed-off-by: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
---
 arch/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi b/arch/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi
index e93f4ddbb2dd..cec6f358d8a2 100644
--- a/arch/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi
+++ b/arch/arm64/boot/dts/ti/k3-am62p-j722s-common-main.dtsi
@@ -1053,8 +1053,10 @@ ti_csi2rx0: ticsi2rx@30102000 {
 		ranges;
 		#address-cells = <2>;
 		#size-cells = <2>;
-		dmas = <&main_bcdma_csi 0 0x5000 0>;
-		dma-names = "rx0";
+		dmas = <&main_bcdma_csi 0 0x5000 0>, <&main_bcdma_csi 0 0x5001 0>,
+		       <&main_bcdma_csi 0 0x5002 0>, <&main_bcdma_csi 0 0x5003 0>,
+		       <&main_bcdma_csi 0 0x5004 0>, <&main_bcdma_csi 0 0x5005 0>;
+		dma-names = "rx0", "rx1", "rx2", "rx3", "rx4", "rx5";
 		power-domains = <&k3_pds 182 TI_SCI_PD_EXCLUSIVE>;
 		status = "disabled";
 
-- 
2.34.1


