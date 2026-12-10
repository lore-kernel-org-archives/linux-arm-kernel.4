Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0378606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 04:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3X8K0jLe;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=O1uw/nKL;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=RWrMZhAE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-ID:Subject:References:In-Reply-To:CC:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v6TRptAWbEqVhgIsxR7FMchu+24CB1d8aNDp+JSNETM=; b=3X8K0jLeTEllSO
	xbXzN0Y1fXmFJZGdUQ2s0AoyI7EH3tjX87BgwOgjI4LKBkjvu87vRQZvzYdkEkBOdkSjwJP4mGRx/
	TrrDkXYE/1LUI2bPbnxNZ2+8dCXWZBC74UzBlumquunm3PwKnKWTgILjX5V9xsDx33UNEwlBd4Mpg
	B5CFgbxFuF8l/74kNfWG4o18ukt2LUSGdNDrfGHajjHqTH43w7j0OtHh7PZ4pbO66lcJyXDf/39o6
	86vmuykeK1DZT447c30DfC1FpZYMnE/MJG6TIU+suYBqIaHjwKBo8FNYKIbpGgZkR3+kI2q5Z0Y9S
	VJEA16DrjTMpe/ER/LVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWCv-0000000DsiC-35p3;
	Thu, 10 Dec 2026 04:56:42 +0000
Received: from mx0a-0002e601.pphosted.com ([148.163.150.75])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWCq-0000000Dshm-1ygf
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 04:56:39 +0000
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BA3ChX31401552;
	Wed, 9 Dec 2026 22:56:32 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=v6TRptAWbEqVhgIsxR7FMchu+24CB1d8aNDp+JSNE
	TM=; b=O1uw/nKLMBX1EzlRZUkcKn29hYXOA7N9fFTe41NpczSVGNsqvcWRZN+UK
	TCh8dPYFBnWs4ntmyxPrqDoEbUImQQef42vgWE/zPaM3W+MPoGtYKMIdvqQYA7b0
	VtDXLRWJFo2CNLEOWxchtHFoowlDWZoikmgNSt1OS0h+ZHS5cK3N/yA4xQ3tAtwH
	VRFOBWf3YATjsyyJJvDOk0wnzYLamhofQUD+U0iClrfxjIdYQqeGgW8PG2L/4Nhh
	ZdcZSpdjX7Vfv//G08d8EUy0fdPLMmr6m4DgMdnDoGW+YUlU3DHpjaL2rIp7y9Ms
	v6yFIaZndEoTR/IWRqvuvkDVmQg4Q==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013011.outbound.protection.outlook.com [40.93.196.11])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jfagmks86-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 22:56:31 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BqbNkMh8sqJIvIkpNqT8PiuiP/GzEYR35HnJk1e4uAZ5SKIsTyiITq4OyTEMcUhYsuDK2HDHlnZDNO+JeZEHW1b21KOYZRnarsHXwc62hKaoEtQfL4Xmxeu/TYKxBU9OUYkQ868xRR0N5oYiL/ymHMIUiEBPUhm/jgr+CD2ZCiumvJlSXlxx7q82mpe3J0l1lXvdDyiUMGuKnMuJh1ZJ/IGzewK11OGEyoPQuDy4quzVoJpqVI7nHaWm2LetnPd0Ny/9jiJLElaZk0VhD0SmumLLhyE+2jUAmQi5Nw7vWJ7bQVNzzQqkGch6X5reE0cCGw1tSf/OQqkFqOSLEzA7Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v6TRptAWbEqVhgIsxR7FMchu+24CB1d8aNDp+JSNETM=;
 b=DkwsOxXisxG0msFSETsYD0QcheVzLCeo87ziwj6A1VPNq5/OiF5SLe+Z4WoGaBoVXC2rlfosKaWjv4TcyPeu/vPHNBNPaUEOtUaIK9YqNYbKEezvs/q9BZMkk6X6JTXNB51x+0eXzO8I+m6ZnYlQWvbnXTvDg6HOjWN5WJUZZQZXbbQhDJHuPWCIWYarQA/wDVhSUwDvFnJBi7CUkE7kfTsWfVj/E2WnalsyxDwNnORjnDP7hQeejvGhG4qGSArUDnSPGwgIvPUm1+7oVELN7E5G4MuUjcx6XDGk2lU7kKEJd75szKkPQeLBlaAnBO++dL556qKxnqC5EArwOn9CSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v6TRptAWbEqVhgIsxR7FMchu+24CB1d8aNDp+JSNETM=;
 b=RWrMZhAE7ZKSyF9ntCCat+Gx5vSjdfyqZTy1t5ZXW8A8QoAWgDeZXX/7AtZwVIrLQqydUaSPBkYtfxtJCAbKcGGHu1dNJEZ4QA+eZDdhrfm4dU3uHeBht14f6Cy+W4bDJQW1NhvnWJn5WQwtkJCaJrCbNEO2Xi4uCF7jM1MK0rw=
Received: from BY1P220CA0050.NAMP220.PROD.OUTLOOK.COM (2603:10b6:a03:59e::12)
 by IA4PR10MB974421.namprd10.prod.outlook.com (2603:10b6:207:141::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 04:56:29 +0000
Received: from PH4PEPF0000B60A.namprd21.prod.outlook.com
 (2603:10b6:a03:59e:cafe::2a) by BY1P220CA0050.outlook.office365.com
 (2603:10b6:a03:59e::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 04:56:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 PH4PEPF0000B60A.mail.protection.outlook.com (10.167.243.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Thu, 10 Dec 2026 04:56:26 +0000
Received: from DFLE210.ent.ti.com (10.64.6.68) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 22:55:59 -0600
Received: from DFLE203.ent.ti.com (10.64.6.61) by DFLE210.ent.ti.com
 (10.64.6.68) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 22:55:58 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 9 Dec 2026 22:55:58 -0600
Received: from [127.0.1.1] (uda0132425.dhcp.ti.com [10.24.50.130])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BA4ttoI3704051;
	Wed, 9 Dec 2026 22:55:56 -0600
From: Vignesh Raghavendra <vigneshr@ti.com>
To: Nishanth Menon <nm@ti.com>, Rob Herring <robh@kernel.org>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Frank
 Obergfell" <frank.obergfell@bytesatwork.ch>
CC: <linux-arm-kernel@lists.infradead.org>, <devicetree@vger.kernel.org>,
        Alexander Forsch <alexander.forsch@bytesatwork.ch>
In-Reply-To: <20261204090536.347095-1-frank.obergfell@bytesatwork.ch>
References: <20261204090536.347095-1-frank.obergfell@bytesatwork.ch>
Subject: Re: [PATCH v2] arm64: dts: ti: k3-am62l-main: Fix sdhci0 clock
 parent and HS200 capability
Message-ID: <179687855249.1558484.9852462133660155184.b4-ty@b4>
Date: Thu, 10 Dec 2026 10:25:52 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16-dev
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60A:EE_|IA4PR10MB974421:EE_
X-MS-Office365-Filtering-Correlation-Id: d7acbb1f-8965-4e8e-0523-08df5679f272
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|13003099007;
X-Microsoft-Antispam-Message-Info: iCrkF1am54oL3+ZruKoZPFRh4JYp0ZhA9n74GgNY0oHjiG5P/Pz3im5xWc3M7Nxb7JttU59UriMbJPVr7RxGaByHLfMcW+cSm4oNHLsufHWJ4NSP6iOX07bSccL+VP6OGw7lGjGrt9tFC0WYbvhs82RGHERK8hFI+vO8auhn6LXWseEci2xaVOhO55ntcGgEzezUSDpu+VL9aUpEvLpyR54rg2qXrIyxRYJP3h6WVui57+EOrHk1ieJBUcrOl3P3wOKu8U3AXBUE54f+xN0T/VWvm8HvuxTbl8HCPBbpfVAY7FHbY8gCNnTZgwaH0FBO175TuzUlcVTM1J45NmmNs4cOxbqSHfZhmsTH7h0SP6NMSTJeW99czOxu0vmS0erFOCG/W0VgESnGshwAPMmRgAtTzr/Cd5cYcHlG8njJRDoa9W4yK9UTaJQUCqEYMNajV50Up6dO8+RuELNlE2z4IsBbi3p2mC953LhzZSRQnzCiGSgRoC4bqAmJL11ll8UUNBhoW9P+yttRvB44NdMgIfZm6HiHeTU074hg5Hds8BXmZhFSwfhhvUHpslbnaSxTaROcjmZjiNJwKsYebNv3rB/ZVn/KxuFoEouzzBuGSxQqXUFc/N6wYRfXD5408dQ3Z1gfD8dJZmtrqsOuNm+pbQ==
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kuFzMTJYe7HXr7C4CgHU89H2arXG2YvUefzktO1JSxB8sKyO2oSW1hef2aacgT/lA8VudRIwxhwsOnqDLNg5Zr2BffmE1E8DXbKH+Mdj+6ghN2Beh+0Rw6xYckS3Ahg0oQ/1Hxoa7IvkWs+hn6q5563QKqWwUySgXoh4gGiMAmUfcpl6KUUZwcX6HCLW6S8m9zErtCbeuBFAYt4cY5okVmZTN2opL2TODstOFHQvenh0F+pUXfY8PquRjhJ07CHClgvxNzQ1KC+ghPsWlSjxrHSLkcxTSfEPpW5QEz4X3E0OSBCSNmNh9l4sAmZ9DBloolAX9NT9egwznLQw8Svke5XOcYoZLJYq3A0qhspGamrc3/1gah1bhZEQTFUhDd45E6Ud4gjozxpqk23iuW8KwijrUyDwlcVpB/CCaaTro9Jza7hR6UpPlTVNyXYMKIaH
X-Exchange-RoutingPolicyChecked: CGCDWM3j47u8p2TgOiyyuC26ujSjaS1oFC/3MwEgKw4cOLa8HzrU8RnQSY/MaWxSIDj7xVMo+d2FoJWmQ0AH6GnbbbeHeuCHjEDUarX5n558ANHPAoz6Y+Rv5NAtFXvgsyy0Cd6CErgTXN1ygyoeZvfNg77/KVT7EyqguWpKJNKQ8jasI9T6HvPeqdj7gfVBmF6l3qUH4iuBXjQy9qK5kZ9hjx3ZTSwb5qXOLX+NqJj6MgYPZJ1IyKH3Ldcn14eozSiSqo/ml9GsSkEX12LvaPOcv1PP1dHHq+BMxRTClKh6pW2cdMyzTN+i6gotvSuMkJU9/RZxBi3hSvNAg1Yj1Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 04:56:26.7533
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d7acbb1f-8965-4e8e-0523-08df5679f272
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH4PEPF0000B60A.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR10MB974421
X-Authority-Analysis: v=2.4 cv=fYg4WEQF c=1 sm=1 tr=0 ts=6b1a30ff cx=c_pps
 a=+o5UappCifC5MfkOrb/nTg==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8 a=o1kACPpZKAZCWsj7fAYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxOSBTYWx0ZWRfX4Wq8wKKFaCy4
 GvqQDpTgNOpSju6XNyPgw5KowlYJa6RUAM41mI9/uyyRN2VbchRUSp585502AQKpAY5Nb4bnaAU
 F/rtjEUSz0d8hXSw6UBjtJGIs3ggRUk=
X-Proofpoint-ORIG-GUID: Y_Rzc5XXfuPo6x_FqhSjA2qdYekkrYpl
X-Proofpoint-GUID: Y_Rzc5XXfuPo6x_FqhSjA2qdYekkrYpl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxOSBTYWx0ZWRfX9lp6f8JbDveS
 UA5MKYLFO0naCh1TFNNR1yXDmQcK/sWE6gkzcLtE5JI+G/8WbIjM6a7uw5SEdMPbkheeqSAtxKZ
 ZyABWfELXrgqHBV6y5d79wrMTGk5lX9vQwJNP471fF6Qyl1PZeadaYiE6C/GH54ceVSMgmxuqFM
 U1x30Zpgsd14MCkMIG9n3Xm3t4+XEGe515+q85Iw1K6os2Ki43EFNoVh2PYraOuDQp6TwKEOmuG
 jSaGbdKEfkuNbTiY8Ne+B8Q1irMpA8+Lpule7goQaZ2ITBrCPG3ltfRa8i0pJbV3zW6Y2CbrQuL
 cnPbK68lVve3N28IrxJaEzkqMuZC75IzSgTh2zo2+2ZoQzFnh8rF+Ad3YvW0VwVkjHXkFDGkbrh
 kIXvGN3nADq0VwEwEatHERP5ue0GbGEdGXx+cpbmuXrjwrX0gF5GWB0/mK5PjgzBzNHag+KE02v
 KbeZk/K9S4dVDV2JMgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 bulkscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1011 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100019
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_205636_681170_203960D5 
X-CRM114-Status: GOOD (  10.20  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank Obergfell,

On Fri, 04 Dec 2026 10:05:36 +0100, Frank Obergfell wrote:
> arm64: dts: ti: k3-am62l-main: Fix sdhci0 clock parent and HS200 capability

I have applied the following to branch ti-k3-dts-next on [1].
Thank you!

[1/1] arm64: dts: ti: k3-am62l-main: Fix sdhci0 clock parent and HS200 capability
      commit: 083d4881194fd4d2358040b25d1bee3acb3fc7a1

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



