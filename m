Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C1D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 05:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x79IUlhL;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=gzqk2iHc;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=XKJsE9/x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=p485xVLQ/yZdjuoVqPOP9NrL49tdoatNMdcoIIYBf3E=; b=x79IUlhL4lPo2B
	rrcQ8wAXWCC9+aFmvzliWuOdCKspiXZWI1c5AyMOmyb4gaaBAZ3Qef/gOWgXD0oIp0Yg3jJWZ8YfA
	edBJXr/ZXx84cc8wN9tCXpUUHFJQOz4NEFPm6pLFLGYWlyJrt+mHr22gVn3y2QKMjgFrFKeVfp/if
	OPGQ/pbLilWlFTYCJdE0WA/AOFuP2dCjryP/uEqu5bJVpsF0VG7VOm+XWRUboEvKOaICsg/vtlhJD
	Y004ZT2V7ZI9UUk4a7i9ntWgmNb9mBom5z3zdR5X0hAMk1r9RK1tUlR+LStL6eeitnE/fyNZBzau6
	1zXLEBGt/67CjASe6wBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanKh-00000008CKM-43pN;
	Tue, 08 Dec 2026 05:01:43 +0000
Received: from mx0a-0002e601.pphosted.com ([148.163.150.75])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xanKf-00000008CK0-2rlt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 05:01:43 +0000
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B81awTE604507;
	Mon, 7 Dec 2026 23:01:37 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=p485xVLQ/yZdjuoVqPOP9NrL49tdoatNMdcoIIYBf
	3E=; b=gzqk2iHcH6XXbNHE+7Kxyzp1d1Gv/ohL8JG4HeMpRZyPgsVgkdecETW2D
	pNai7P2dQSgexMFgflpqVcYQZKi14CxizPNV7TBCtX5ssUxW7+76n0NS279vPiNF
	jxjcv7/rfr/QaMZkHrwothlv9X6r8p1wKHp76JjP4sC32XU2Sz9jerlpJ6xl79ha
	vLF2ddSgsGOB85AjFVA+tJLa7+g4DqrOoL9yMNreJajQ0AZyshqtuAZMoW/b7c3J
	F0lbVaoo1exGUuN8lfsntcMcJ9S3jviOHv5vUs04e41njhSQRThyc6581uATSrLR
	BtvDrlaWCxCVshXCW2YNzYvnWdNAA==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11012046.outbound.protection.outlook.com [52.101.53.46])
	by m0384305.ppops.net (PPS) with ESMTPS id 4je8cw8ss6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 23:01:37 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VEmRTLQ253cZDX9A89UoC4/AB+LXwPpgsBTvGH8E1nnl2nwxDUfAFkyVpRa6YJOVNUPfuHKkoN4hkb8i7C/IzrrC6k3Togmbocwckqvazc0Lw/Ix2/zKOPUWsTlmjfG9TGVz1e+/VG+Q6YRs/JrbDFKHKEWINDuy+9oWcHxHPC6J6MD5Odn3s7gVIKyhilbCOfaZbc994ZzepTDkSWkOcDseruH6WHYp0IkjQdVHUAimv285T5HOMJrVu5Be+YusvrMpuZIJvK5SjnB0UkUd7nNrawe1v/K7kEEvSK4TEOfRqSVj73bG65GLIjlzT30zmqF1Y02MH5B2vHJssbhGbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p485xVLQ/yZdjuoVqPOP9NrL49tdoatNMdcoIIYBf3E=;
 b=bnO7RWoxoTvmTiTYEuC4UPw86DBZElbrmLHeHnaxS0JLw4cVItaRVQFjL7AFOE8uKMLsxJrxz94ypzdlFnJC3TjTrpTRjkw5jTDQQiS+i9vdlzelhDbd4mulASMdCv8GOMdixlOztQTrPBtVPTxNnmbg4H+/2ptRRbPVXSc7ylK4jYN6hEBkANg3sTsfn/2TMKuwBFbG1QCaIA7yCPni3FYF9rkdUjZ0AFobAd/cMLn36bCLEOawcIZ0zfkJXm/JH7FyU/ZlBU8OnjbjzWrp94NmL9JH5nD5aVgryX8bqT6N8ldsWMzh2STaHk2q/Ue0aDC3QgpgmVpZSz3hUmxyig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p485xVLQ/yZdjuoVqPOP9NrL49tdoatNMdcoIIYBf3E=;
 b=XKJsE9/xaaYsPoqfDKL4sEQyw857rPOiavL1XvzW4+Gn8oxhqOBXkjNM4naNa66sFkfwJTvPihj0/UkiPvrAxPD1gSizqCqO/1WoRCVCsG3MbGMNJqhqM51w7EyOuycWvDfrbXbuKD+CdOu3xoyIX0Z/GYhQHRYinul8uVzZgvA=
Received: from PH7PR10CA0020.namprd10.prod.outlook.com (2603:10b6:510:23d::18)
 by SA2PR10MB4540.namprd10.prod.outlook.com (2603:10b6:806:110::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 05:01:34 +0000
Received: from PH1PEPF00062F28.namprd02.prod.outlook.com
 (2603:10b6:510:23d:cafe::99) by PH7PR10CA0020.outlook.office365.com
 (2603:10b6:510:23d::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 05:01:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH1PEPF00062F28.mail.protection.outlook.com (10.167.243.57) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 05:01:34 +0000
Received: from DLEE205.ent.ti.com (157.170.170.85) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:01:13 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 23:01:12 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 23:01:12 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B8519rC3690494;
	Mon, 7 Dec 2026 23:01:10 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: Nishanth Menon <nm@ti.com>, Tero Kristo <kristo@kernel.org>,
        Rob Herring
	<robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
	<conor+dt@kernel.org>,
        Sai Sree Kartheek Adivi <s-adivi@ti.com>
CC: <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Sebin Francis <sebin.francis@ti.com>
In-Reply-To: <20261124-am62x-tpic2810-v2-1-91115ba8e2dd@ti.com>
References: <20261124-am62x-tpic2810-v2-1-91115ba8e2dd@ti.com>
Subject: Re: [PATCH v2] arm64: dts: ti: k3-am625-sk-common: Add TPIC2810
 LED expander support
Message-ID: <179670605555.717138.1921032533922898210.b4-ty@b4>
Date: Tue, 8 Dec 2026 10:30:55 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16-dev
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F28:EE_|SA2PR10MB4540:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cda1eba-29fb-462e-9e3b-08df54e85509
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|261009223027099003|13003099007|22082099003|18002099003|56012099006|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9665hHFgz5Lloe93gs7uwyt/gBgeMZkPlVmV7/LEHysYmpLiuEZ1rqiJRwYl1QyEDWaErAXxxlMd/lLK6acU9w3vt3iZaKaGLx3AL5+RSLA+xJd/Lcnbf1g8iaB1On24F8R6BiG83/Jnq0onj1RhnPN+L93yq0QwvXhbE3r7SkaEEX6t53Y8oyHQNbhQ86igSX1Zo91wXqKipeD6zluXO38x/rYxc2RBqZ7/jW2k0V4NrJlsABSUgo9g9LD+y2w5kMmcrwBTnlq74mUYlhsXIf637zKUMb1Qd4MfOn4hxa10KKEaviBpVvyn/puZgoaKn3HtzcuikWYILp0DH/SoZXLDxaaAQT7IvM7jWuZmm+rHjQeY8SiVEJsgZQAN9iFhYgOFqV86bKT8UV/2mFJcopi2FdsiE+HftE5T7Pjf2SXcBtpN4Hk7g53izWyu+NR00YD62gd3mlMKX9Jd/JToTilxeoItR8RKKorGkLPn4If+RZV91O5u1gS23Ki96CdM5pyRRMCBinsDKc4KO2sEUhW5W36PXev4TtKykWA0qLc2Za0wjaU8aYt5vFdaedRqerHVhIcICfJpoKv3duEARt0zF4kGXzzLTRykHPvHZggAcdAp9gy7PIpqdEcqPKN8SAH373DPLc0bvxu7YEPHmRnyTG4smIUpqfCQCmcSpWE=
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(261009223027099003)(13003099007)(22082099003)(18002099003)(56012099006)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UkV3PteeQYFmjBSDNn37AnYiRrkUvIkUlVs/egOGq51Z9IUDanCs87RckXIIIzDH9l/EPDVDPkMGXs70S7akxzFt6mJ/Z0w5tfq3atsxQ5+vEJrR310BWkSfiFxfTZoZ1gmQJ5wysXSaAOyKWbaxcuCY3K17HBHzpR2dR+Afa5jNl1Ci0G9DEBbTTw45IgTVBqOsbrfI527a6InEsv0Yc0SRET1GC2JnAE+VCpID3NaPHk22wmY/P3qFnDLlH2UqQC2y7ICEh14OVpu4u39H1i3c3xshazYcXTjfZyxQxWpGHYB0WU6k5M6luxj/nLLK1I+t2zLMhN2/3v+Lqod+RAE6MedMo7Y8tLt5Xb8hqB12VRUIOOG7WyYkk/HMFeByYHanvmWUTbm2M57MUSCnG7VjB6AIPmXb4A3C7vUUufIO/9e1Gq7MWrAbrN3qCRTt
X-Exchange-RoutingPolicyChecked: amXZcoPXX4kZ0IISBizxGWKHKY62L37UZ19DZ14C/xTiU9bzfERYbdoM5vb/z81xjL6q+gc4fCOr5YaPPIadI81QflbrfVEBmuZr9koUlYzgvYBj15GEcPgCWE1uQgEetJRZdN0mEqElecPWv4HKqGkB4kzURxHk6B3I32fuYesMOupBwP5NC/+Y5T9Rer66dOot4POFNT2J8pkhdA81EXfhwKXFyDjLpNIOnVST8WJKhRU0n1xeY0uK97XyOAi4T9d0qqRDM9fYb7paJLT/ZNju7+MAZnyP2PJ3WkmSnXRCoh8TpEos2kwVVPeqfyi1rR7adrrhsBh3kT6FucIpzA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 05:01:34.4676
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cda1eba-29fb-462e-9e3b-08df54e85509
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH1PEPF00062F28.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR10MB4540
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfXxuhhgkP9gpeE
 wyu+Xg/oMkLcL38SuiEEB9K0sxNI3NJMJPzztmvtQsYua6h44fcSyZovLboOqCch19HNsKLZtJ0
 na0slh9qd5IDodM3BWF4QrUiWVQM4z0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOSBTYWx0ZWRfXxcdeUZX1UAzl
 ck4CjF9RRkh/sf0xmyPFByJvRGfTnDZGKlqaFgVZbhPuqGR2JsCzsiriMdVEOGWXkPGF/nZmHrC
 yMfABb79noAnbLXbPW+tUW5x6MP1gm4JkcVe9z6M/KNJTOuHGoqMBMJsvfTiSeGtUa2UYftx5JA
 zaE6PQ1R+AWlOm8ZVr5T2BiwXE6vkw4u3Fs9HN/aK/4oDZwK1rK4GxcMXan7GtFeK4GKsVQgiIN
 MyD2FjdB64t25BEeA7/ICryggeI3JzlwMWxnosMEcYPw1Z0RSGPagcb1mFrb3ifqr1WWerXmnXA
 pBURsugsg1boepJDdFmzsOcjieEB6p2gp69FQmE6pIfouo1lk7K7+uKVM8UyUDD57pFbz+ROrpT
 V291F5G4aEv9hOrkMyzUtweynhUXX0qoZ3e9w2Usj8kLjkoDhlhmJWiUucTXt1tfPFhfYQK8GP8
 UtdYH01sHr3e68jN4Bg==
X-Proofpoint-ORIG-GUID: LxQFn0uk1SLTGb1VxphfB0AlvLreHzGz
X-Authority-Analysis: v=2.4 cv=AZIkjHXG c=1 sm=1 tr=0 ts=6b178f31 cx=c_pps
 a=H8Bh8Ha9hE1t7kEFpXBZew==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8
 a=o1kACPpZKAZCWsj7fAYA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: LxQFn0uk1SLTGb1VxphfB0AlvLreHzGz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080019
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_210141_739149_07E5F6F7 
X-CRM114-Status: GOOD (  10.21  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sai Sree Kartheek Adivi,

On Tue, 24 Nov 2026 22:52:40 +0530, Sai Sree Kartheek Adivi wrote:
> arm64: dts: ti: k3-am625-sk-common: Add TPIC2810 LED expander support

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[1/1] arm64: dts: ti: k3-am625-sk-common: Add TPIC2810 LED expander support
      commit: ced08f6f4fb86707b7a6d737065164ed412046e6

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent up the chain during
the next merge window (or sooner if it is a relevant bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/ti/linux.git
--
Vignesh



