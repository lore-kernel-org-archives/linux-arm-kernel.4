Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E918606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 15:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0LiVQg7P;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=o+ey/7cM;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=HsuQkVmO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FhBLtAvrBN6hVUluJwixC3LI1np4rhbeWfTXk4qoj/s=; b=0LiVQg7PmhE9+8
	PdsJ1gJ25RUyrspfKZYVRZ4db4/HJatvzamczWxwPWqVD94NyFZCIHB1onsvw7E+bK2cflCKnQuyo
	hpCWxf0LGIiNUEIktMCuB6UE48zAeo+IezJlHWBphjLS1YNieXIB8KNqn6ulqsllv+M8Z7gFaygxb
	urXOM8Yz+nMXeChEYZa7Yg85FjMGQhREK+VVJ62PxoEy/QYE4X9qyXy1zPnbcMuOp1vURrh12FCqM
	uTUCTw3JLkQeHWLmWupNz2/cGJG/MaSEvbCUiemBpdYM/lpIKJCR7gPZMU90pLh7O0LDjLmr8Ludm
	KWV0FTgQazGROdSJRojA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmLf-0000000Bz5J-2rp0;
	Wed, 02 Dec 2026 15:34:23 +0000
Received: from mx0a-0002e601.pphosted.com ([148.163.150.75])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmLc-0000000Bz4N-3Goh
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 15:34:22 +0000
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2FEeg82935452;
	Wed, 2 Dec 2026 09:34:01 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=FhBLtAvrBN6hVUluJwixC3LI1np4rhbeWfTXk4qoj
	/s=; b=o+ey/7cM4WRpIwDAt3q6VbrlTn882XkJDAiS8XxaRhIxigQpqCMDdbneg
	C/ir9K/SA1/cV2Q8opNtz7tWby/McjveZwhdM44E52bM+1ot8n0brin6nwaL/L5p
	dj5Wo5QD+aqocHYDx67kEaRBVsxD6Kj8zs4cMDv72ne60V2X3db21aucMAdeurpc
	Wy05k5upM/kt+PCsxVip9MMfNpvIoLVyG0bBadSKekeeX3Lwt9qnXIC6k0QG+xww
	lKDzigZU4eiZTcZ0qNXmjWuTtju1BGCMW3SmMtvuaGaIwKzo+7bEJ5JyHmSBvHDq
	kmKSv3RDT1mPD3Ascv/ai0PNwyZig==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11011048.outbound.protection.outlook.com [40.93.194.48])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jant703rj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 09:34:01 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HSI01DU6iFRp7PuRuuwEy4EzTne/oFOW0PwNF3t6jFadRYnlRIca1BMHFTKHljENZ2reEOqvrRPl9GB6gTpGWBvN6NdIJ9M4nXMWfh1KdLuBPWJD1tlf8odSZ2nnL4ibWYH/u9fNiLRC6g6aIZ9SVpcYLGK/os9XyhwMFMsu+KbtKxRRttid7U8bxs7nVl84rhKsQuM1zjgzW8iodGuLlLRVaFEJNirk52hs6lAGsPvnQEMDcvg3NzOapMVmD7bTrJfRSpRTicaHcs9tbqXoDJI9yYjH7msgBTyd1oBK99hDZxCsFL9EqBw3UxRkif+2srjq7O/Oql2ghm5UzjHZZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FhBLtAvrBN6hVUluJwixC3LI1np4rhbeWfTXk4qoj/s=;
 b=I3Vr0gDEo0+VDYO0wLTWZfNXVbIDwME1cRe1SN+HpwbRC6DuB2GJdub+7IjylnaqcqJv87APVCSFWTGn3p2zZJaF7YnphJY0cZlF8GZ8mADLnYVXyGYA9tQG+/z5VAt+qz9vKeclazUP8r4pMvofldrvTEE8JrbzGO9yfxylUz0B+p9cJfXGl1GIwGX1q7uFK097KPTSyaztxdhUGz4EcYWMQbCVLKvfMvvVEpZZOawdQFE8Z7jNUh+1U4OLtros41MWyJLcfnVrQzQviY3N+t9ThT2t+16NN+oIM2bPAeAjsO9uATe0K27TreJWuimvCWaHOXijVLNR/NOrHMnqEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FhBLtAvrBN6hVUluJwixC3LI1np4rhbeWfTXk4qoj/s=;
 b=HsuQkVmOywn+84O01nlzj1L/i8pDcDRgdTf3kk2AnFYzx+oFyg26R/pTNrSSuu/fkEs0sCFKnIQTcGYtsxFt3nww1oGK+jl/LKaFMR+5yXTx5jEDrVqmauzT3RBcsKJGkFiQdciFr/qXCWsKM1u11iDftDxepgB8qEoWyYUk5Wg=
Received: from MW4PR03CA0110.namprd03.prod.outlook.com (2603:10b6:303:b7::25)
 by DSVPR10MB798099.namprd10.prod.outlook.com (2603:10b6:8:381::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 15:33:59 +0000
Received: from CO1PEPF00018863.namprd03.prod.outlook.com
 (2603:10b6:303:b7:cafe::2b) by MW4PR03CA0110.outlook.office365.com
 (2603:10b6:303:b7::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 15:33:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CO1PEPF00018863.mail.protection.outlook.com (10.167.249.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 15:33:59 +0000
Received: from DLEE204.ent.ti.com (157.170.170.84) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 09:33:42 -0600
Received: from DLEE204.ent.ti.com (157.170.170.84) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 09:33:42 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE204.ent.ti.com
 (157.170.170.84) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 09:33:42 -0600
Received: from [10.249.36.63] ([10.249.36.63])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2FXfOs1679176;
	Wed, 2 Dec 2026 09:33:41 -0600
Message-ID: <93d4444a-7240-4923-952e-20d834cd8962@ti.com>
Date: Wed, 2 Dec 2026 09:33:41 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 19/22] firmware: ti: ti_sci_clock: Move clock ops into
 its own file
To: Sebin Francis <sebin.francis@ti.com>, Beleswar Padhi <b-padhi@ti.com>,
        <nm@ti.com>, <kristo@kernel.org>, <ssantosh@kernel.org>,
        <vigneshr@ti.com>, <u-kumar1@ti.com>
CC: <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <20261029181147.266771-1-b-padhi@ti.com>
 <20261029181147.266771-20-b-padhi@ti.com>
 <1befc3bf-352c-4ef9-bb35-ef7087760297@ti.com>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <1befc3bf-352c-4ef9-bb35-ef7087760297@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018863:EE_|DSVPR10MB798099:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c9ed342-9979-4297-2e7d-08df5089af67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|4143699003|6133799003|18002099003|261009223027099003|3023799007|22082099003|10067099003|261026121527099003|261021135927099003|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261026140227099003|261022105027099003|261022113327099003|56012099006;
X-Microsoft-Antispam-Message-Info: SzBwExXrWusH4te+hmvyY0Uq/MA+yGz/4swq4DOVVAHW0kdaYjvzt1aC5jEPFreDAO6L2+O5oTwU+PdoSkFvqKe8iHD/AfoSimhqDCj6HRm+EZ3Dy1Poq2AGgiQPpQaCGcfkU3v1X1t29SnLPP+6KzwklTKQGCT1iTAc1Wn3ehr5tCFsrGwMtEIJ/KsSLD/3PrrgItve6qXTKQ8F0BROEFlA18GBIC1n6PcwGmaD4K8+dKWfaNz4Skqal87vK4OWPBrQodlQNdQAAPsoZexzAY3QZ9O2xEWwpQBmABKqxIxGuEFyOJIjoalN9OdgxpDuRe4u7ruGCPbEJ/iezzBfHIX5YIq67obwC0N4B0/abE9RbCGBW84UqOWj+VKE3e4YmbJAdCZhuvopqPorIMwamZESlfmBLqmIkKCQr1EZyvlo0TmVMPeSauYU0Wic/G6HwKZzRswnbEiEZNQdvltH1jczyyLzEsQVRGWNPSiIn2MCwedCF3gXz+LfA2NLd4w5BzZkPqmbOC6eaYOLyVbc4nxY3RW6ALNO7BmYlQYL6KuHbnkwiKB3gQjrysADZ6ZIOnpwrZzrCUH5oiRgPvHuzY8DP/3CVaYIUvpKue1HutFKlVhdeK2+yRD1uH+8QDOop4BkYv0Shnerd6uysShI5A==
X-Forefront-Antispam-Report: CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(4143699003)(6133799003)(18002099003)(261009223027099003)(3023799007)(22082099003)(10067099003)(261026121527099003)(261021135927099003)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022113327099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: WsLd8ednc3iU78ZGTG4z9tI0wsrMilw6zcUm/aTxTENaZGlj014hHtVokvDw7V9LKjfK4ggg+dMV5kBsGlsTDSC6AKrNwGBAHFnd0XDNyYrerRR+qSFNwlG5rezbzQv2lLvQRtEif6PfHhQhUtyvg+h/ajeESA6vKMMF46YSvu9Dnx/wVamo/T7A8tKhxD8Xr20EWftaG9K0wOXDA9r9826QayalrEgABJJYFr2bKHY0s3lMll1JSdGXXrhEqf3lIsXjo9cUn30SVGtkgBp21qbr6JAd+P4CKQUM+vWrNTIn2xwXii+6VLQgBx2Oeo9lvuaOUatRGeM4DAPagkx28VsKfBK8Y40FgjoEyrupZbH/6/bSHjc75HQjFOwgfbK0vDj3b1T7eUSnldF1Ok7HZvHfTc5NGxb5BQUgDJ+pGkHOuEa+Z/7aS/M2wJKAEpdv
X-Exchange-RoutingPolicyChecked: bsgXwj5osbQoThhEdeFHKC65Fz/nmrWyvlnFAyLpN93bTdnH7HWkiarBbBquHeD9iBGgxge7cMNcBoi8Pg0/m8A+wffAadJ6dvKR7CXQ3gOrSPvFxXDK9ItWZiOLKI5/875eReh2+bvHa9EN+2GZIzqTZFDbgBlm+4/QJDwiWw3wVuW0Lh70T9KKAnLcoegwsSBwNMdngZmJVwmn7x/JitXyklE2kNYkClNJ+dd1bN4vtWOSUavm93tWJjf+Llw6DaV8spAf+Xl40d9ZwOWtFa3of7laxjyuVyi59htaoUTBXUWjNXbcNwFfNVOpaX9elqNGZM/L388M+jNyIRZO+A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:33:59.2115
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c9ed342-9979-4297-2e7d-08df5089af67
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF00018863.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR10MB798099
X-Proofpoint-GUID: rMNWsJV0prRuvRiDtftpSy3WzZ6Ke2Ku
X-Authority-Analysis: v=2.4 cv=YJIKWhGx c=1 sm=1 tr=0 ts=6b103a69 cx=c_pps
 a=56tib/hgGBcemyuyLZC9AQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=u82GLRuMqb_wkB0zNeEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfXzycrwpMXDVIR
 vtOY/qzO5MF567xbrkoj9Fs93HHEf0MkJwaD9/8xIgU4PCyn9Arqqs8g0qmYmYhA0J5vVkPryIF
 FK/H3rBo00nK9251ZNRsggaHjZCN9Kg=
X-Proofpoint-ORIG-GUID: rMNWsJV0prRuvRiDtftpSy3WzZ6Ke2Ku
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX/jbmasKP0WIT
 Fz6AyQkpfwK0cdRnfyOOcpBHTN2L95ZDXbxnNKHPRH7OXIL5GDw9JBWN/c8gLbEaoUL55j64yR1
 b1PPYWsgfcKtDCl09rVJAUEBXXPVi3DyztbjMakfKiuqFRLYPMBR9FO1akOxirIuuT6I4n/JUvh
 qsEQm9S0PLoCHnVvgnXOvdNJs0ZXVU0oBSCxUs6Ec7OySmbWciCJxwF+WQF4xReatyS/5MdRPXQ
 YMAKG1moKmMyy+jZ9j5x76/66kR7Tibq5WvE1P8L8I5p3XASyhD4Fv4a2ZWbMpyGBPErOkxGJpB
 Z+X4uM2qoXrggoCnoLQgw8tojLQQyINWvvHqE4QYRaqEMqhVXCAJt3l6C+oANti9wwazRyOwCzt
 VPsl/5kd9qSTdfgiUwyX2Se4ghbDhkMLqOXxajCxOwURPkku/CxITAEquTDjb6ZxTAgH67qHkXv
 /QC4YaEVltqkPJZFf7A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 spamscore=0 suspectscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_073421_068189_84E09E9B 
X-CRM114-Status: GOOD (  17.46  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 8:40 AM, Sebin Francis wrote:
> Hi Beleswar
> 
> On 29/10/26 23:41, Beleswar Padhi wrote:
>> From: Andrew Davis <afd@ti.com>
>>
>> Extract the clock operations related functions and services from
>> ti_sci_core.c into its own file. This breaks down the single large
>> file into smaller logical files for better readability and maintenance.
>>
>> Signed-off-by: Andrew Davis <afd@ti.com>
>> Signed-off-by: Beleswar Padhi <b-padhi@ti.com>
>> ---
>> v3: Changelog:
>> 1. None to this patch.
>>
>> Link to v2:
>> https://lore.kernel.org/all/20260930160607.2674980-20-b-padhi@ti.com/
>>
>> v2: Changelog:
>> 1. None to this patch.
>>
>> Link to v1:
>> https://lore.kernel.org/all/20260929201746.4078803-20-b-padhi@ti.com/
>>
>>   drivers/firmware/ti/Makefile       |   1 +
>>   drivers/firmware/ti/ti_sci.h       |   1 +
>>   drivers/firmware/ti/ti_sci_clock.c | 553 +++++++++++++++++++++++++++++
>>   drivers/firmware/ti/ti_sci_core.c  | 535 +---------------------------
>>   4 files changed, 556 insertions(+), 534 deletions(-)
>>   create mode 100644 drivers/firmware/ti/ti_sci_clock.c
>>
>> diff --git a/drivers/firmware/ti/Makefile b/drivers/firmware/ti/Makefile
>> index a3a056eedd9a5..c4233542ad57d 100644
>> --- a/drivers/firmware/ti/Makefile
>> +++ b/drivers/firmware/ti/Makefile
>> @@ -1,5 +1,6 @@
>>   # SPDX-License-Identifier: GPL-2.0-only
>>   ti_sci-y            := ti_sci_core.o
>> +ti_sci-y            += ti_sci_clock.o
>>   ti_sci-y            += ti_sci_device.o
>>   obj-$(CONFIG_TI_SCI_PROTOCOL)    += ti_sci.o
>> diff --git a/drivers/firmware/ti/ti_sci.h b/drivers/firmware/ti/ti_sci.h
>> index 79f56699faf29..cce59cac35ed6 100644
>> --- a/drivers/firmware/ti/ti_sci.h
>> +++ b/drivers/firmware/ti/ti_sci.h
>> @@ -1566,5 +1566,6 @@ int ti_sci_do_xfer(const struct ti_sci_handle *handle,
>>              void *rx_message, size_t rx_message_size);
>>   void ti_sci_setup_device_ops(struct ti_sci_dev_ops *dops);
>> +void ti_sci_setup_clock_ops(struct ti_sci_clk_ops *cops);
>>   #endif /* __TI_SCI_H */
>> diff --git a/drivers/firmware/ti/ti_sci_clock.c b/drivers/firmware/ti/ti_sci_clock.c
>> new file mode 100644
>> index 0000000000000..f266522fb7d08
>> --- /dev/null
>> +++ b/drivers/firmware/ti/ti_sci_clock.c
>> @@ -0,0 +1,553 @@
>> +// SPDX-License-Identifier: GPL-2.0
>> +/*
>> + * Texas Instruments System Control Interface Protocol Driver
>> + *
>> + * Copyright (C) 2015-2026 Texas Instruments Incorporated - https://www.ti.com/
>> + *    Nishanth Menon
>> + */
>> +
>> +#include <linux/errno.h>
> 
> is this required as the ti_sci_protocol.h includes linux/err.h?
>> +#include <linux/soc/ti/ti_sci_protocol.h>
> 
> Also is this required? because ti_sci.h includes this
> 


Probably not technically required, but it is always better to
include what you use, and not depend on transitive inclusions.

Andrew


> Sebin
> 
>> +
>> +#include "ti_sci.h"
>> +
>> +/**


