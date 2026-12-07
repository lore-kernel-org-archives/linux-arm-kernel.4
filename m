Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0288A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q6GTGq+w;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=MvBd9K6B;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=C2Fxb+fM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=C4Jwk2rdEr9nS0c5jBwEoZado+r73TapCvn+2zUQpAI=; b=q6GTGq+wUAKwSF
	Wl8tHsNrTeFPK6iw0740NGvulZ7Jr+DbLZ09TVrVTSea6HiH4CQxgSf1+t6j5TagpwUFsZh19dBID
	L511JulAJs8JX9AexGKn4F/zvWv7ISjEyXkQ1gqlt+iCT7zv3tMepmyQUvQ6K3XP6nBOx+94dBKlu
	koylwYPcoXoL85zwGYtukI3AQnWy16yNAcUVpp0TC9u/I7d9LwK6Si7GFnii/mZwGeLDFJkVglgHE
	vgOj2c2TV7w0+Lh1Oi/A1aSg577mNo11GfxlanuHu4YAksPSUig3Q9k7eX3CiNJNgVIZN9agB61N8
	2cUY2JGZHO/pt2KIeraA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahwL-00000007ihZ-2MA8;
	Mon, 07 Dec 2026 23:16:13 +0000
Received: from mx0a-0002e601.pphosted.com ([148.163.150.75])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahwH-00000007ihA-3las
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 23:16:12 +0000
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B7KMmSI4190080;
	Mon, 7 Dec 2026 17:15:58 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=C4Jwk2rdEr9nS0c5jBwEoZado+r73TapCvn+2zUQp
	AI=; b=MvBd9K6B4BOzoe/vRJ1OtDQRLgPIyn3wHI9g4PfE2C0ehzWSLF+vFBNbV
	vEijOZSsLCcxIGeyn5aPIaI+UbheDH2ScubrkhptQIgYjsdE5fcrPa6V86FYOCo4
	OLfkLg5jx5nddSMy7CdJ5/LXaYI6Ym7Gl23takKtt6ubXIByTgYZTRjSLwcMBXuX
	j2HNbfx7eHr8GTqpzw7nCsnVL1kSRKFh+sID0O9L9dKHYwO9Ht2z5wiqopcK7MoQ
	uuk9E4sPilKCLSsoIdyFm5Gh2+h21bxGLgx2cZTn3PgBQGp1V1h75FxkOd5IqoC7
	VWFFoZMdDuYDzXALXrG4MzdgJ+ZHg==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012030.outbound.protection.outlook.com [40.93.195.30])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jdnqxwrrf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 17:15:58 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p8qOPP3kLaj6N2lAxvjrlPwrDWs/p2cFXuzTrxHKRIBN1r8yzlBuXsv0yL/SkjxiWaGhtZ2jAD7TOeYiVUqT2s1Ht6J8S1O+81ACfBKOBjtx2labuOGGSWw0Ox+h2PFzI4hB8RLYBOoo+dJtIOeZTFGjNl8CXCkPbHQVVmTfjX2XUP/wb4wZHR3zQK+KIpXmelcgRvtVuBAb7l2E3C78WH/DLYEwOaZDra+jBLPatlY8QFnwKCj/tURPxUo/w+vuL9uIR6JqWxWKnpIWXBWrQzFttwayOodVE/A0ZitQZ6m6D13UBeG3nSXbDhox2FuU3NjfNHBHW3RF+iT4fsJH8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C4Jwk2rdEr9nS0c5jBwEoZado+r73TapCvn+2zUQpAI=;
 b=J5yy8v7Ksyi6NfuUy+rPnhwWQlvIHNhNcmqwUIE+d8pQRxu8Zx35jQh14biEwYFGsUrxn+FwGK5h4yQIU88A/Y/9vr4Qg2CuIlkZc5zA0wZYmtJq5MdqIYXX5OXS2pZ0C6K3r6KbJjXSUMUDDyINPLjXN/u5PM7BIeovVR4eKGRRAqiUn8Z/WhhsnGaCNw44PIcguApL6m+Cu9ZX+2E5cbA8mxz4LZm6sF2K40U8VjaTcgH3NdowAP46DqLgWf85IrXZGy6QExTEKLViC0zQpahikNZul06oIMbLQYDh1M1KPTpodtggJLrPDNm0GDKKaNsILOYelQJLrDpC1/1+JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=agner.ch smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C4Jwk2rdEr9nS0c5jBwEoZado+r73TapCvn+2zUQpAI=;
 b=C2Fxb+fM1VQoixjLteq78/tOOa61Koe4cpTFzcnU/J6ntej+xO/RflAx6alEz/dH2ozl0enyJZJptz3AiFHoLVkB0JxNJhCupZKfsqGH7+GkdtLtGSgk/PR9CLtf65n43D0Yw2Zu9188hCY2KBU+L/QhwS3Iewb8oCoV6gMmsrQ=
Received: from SJ0PR05CA0066.namprd05.prod.outlook.com (2603:10b6:a03:332::11)
 by DS0PR10MB7397.namprd10.prod.outlook.com (2603:10b6:8:130::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 7 Dec
 2026 23:15:54 +0000
Received: from SJ1PEPF00002315.namprd03.prod.outlook.com
 (2603:10b6:a03:332:cafe::57) by SJ0PR05CA0066.outlook.office365.com
 (2603:10b6:a03:332::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.0 via Frontend Transport; Mon, 7
 Dec 2026 23:15:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 SJ1PEPF00002315.mail.protection.outlook.com (10.167.242.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 23:15:50 +0000
Received: from DFLE213.ent.ti.com (10.64.6.71) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 17:15:05 -0600
Received: from DFLE203.ent.ti.com (10.64.6.61) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 17:15:05 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 17:15:05 -0600
Received: from [10.250.65.135] ([10.250.65.135])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B7NF3WS4073401;
	Mon, 7 Dec 2026 17:15:03 -0600
Message-ID: <d30306d9-97f6-4db9-8ec4-02a76a9bbd39@ti.com>
Date: Tue, 8 Dec 2026 04:45:02 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ARM: mm: update fixmap PMD in LPAE physical address
 switch code
To: Marek Szyprowski <m.szyprowski@samsung.com>,
        <linux-arm-kernel@lists.infradead.org>
CC: Russell King <linux@armlinux.org.uk>, Rob Herring <robh@kernel.org>,
        Stefan Agner <stefan@agner.ch>
References: <CGME20261204230139eucas1p1550c4b3854578554f5378c46fb69aee5@eucas1p1.samsung.com>
 <20261204230127.2818813-1-m.szyprowski@samsung.com>
Content-Language: en-US
From: "Padhi, Beleswar" <b-padhi@ti.com>
In-Reply-To: <20261204230127.2818813-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002315:EE_|DS0PR10MB7397:EE_
X-MS-Office365-Filtering-Correlation-Id: e4a9ea70-069e-48c9-c871-08df54b8089d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|30052699003|376014|82310400026|22082099003|18002099003|261021123027099003|10067099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261009223027099003|5023799004|4143699003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: sa46vLgd+vOjnElLSY1FrcmC+ibOCEExRx3EqJ2R+zdLlgN4P8xOFqO4r2X4zuSG8V7J1QK5hrh/+0Y+zDccMm73n1YgBCsnwfd37COTuFLlvZHyFPXRdyZu98Yza9nV8ou98kTihWSGuUS76tYda7XDDDvZgJiHYbd59GjlCzg61so+NeceVzQtz1tTy48+sCzDt2gpl6QzC7pDiacFfBKwTD2db196iTklWDsNbXK4oQG/Q84Wx4Pp/uAIi5z2rycveT00RtwXeWCk06IhA/GRSWJ7fhyBivdYdHQJkeKt9ykparvl0HSGc2NbpGaCDdrU2m9QAZC7rX7P2Fy+jVRVXOQdeuu0U1JOLBXILWiGlJzCMl17ueJ1R0DdbqCLgWaBS5+9FJQZ2eu5iqdbgdJ8gjM3viZAXCEfC6xhX/DvVscdPLqPSQcMUz4Nhi/nBuTkqdBI5v/PS5VI/adFChD7D1KwCf738+nKLjIvNuLsyxeBAyEx2huBcoer5uEi4/KSyDvc58BsorOCbGyNGIhz/VzgLXXg58CWzLoTHFxCrTHSwSkj8LwGznvIQpTgT6nj1vYJNr22gpFWfwA23MWhM7c2b18Ejun9u5dq7D0nPPNLxoyZVxOEBtbZRo0XbC83RRSfyLqkRE0LZwZVTGyFYvpGa9Rmecweb3J6gGU=
X-Forefront-Antispam-Report: CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(30052699003)(376014)(82310400026)(22082099003)(18002099003)(261021123027099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261009223027099003)(5023799004)(4143699003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: ij6NH8RVn5QRXmToAhqd3l/+zhyUTRAGM0NG6mEQChRVhvdjNthU5FbryQVJk2vVMirqT36ly/eETufQG1WLwlPNwrLJjGwCu06rtDcfw7UB7GCKQEXCIVvhKorPiYn//xizKHfzrpJBgHz1Qao9AR/scE0ZRU0P26tJhvbNxjh+v7BNxnc3fhj2Qqd13p4j+R6NIlO90EHHWSjTNBByF2yRa1/xkqXSHoG0pZtpkfKrqQ5xE2IyVBXyGdcBwII80qAW5ElRmkN3e0QgazTJifN4Cqefzja/kL3JrTuNWnv1ROrl0Zrmk4BTZKPmNaf9QZi+zWVChCPV1Gt0mmQXbFA+WWZUnGxQlH1wAinMyKDW0orHHNJ7RJhU3NE62dUnvxKOzFPSHJVDTSCtUyIaU8yCVpuDrypCqNBTS3OaQTLDCYD3BKIAcPTBEnn1jNVL
X-Exchange-RoutingPolicyChecked: bF4H72/6Reqwgrwmz3uPDHDPLwr6RGRynSuJPTqUYlmCHeH1BaCJCMACYoJnfO5rlH7Zo0VwgtByf7ud2koSFxh3Vy+NH4A+OldWbELXF5TjPVxHXFch4bLVOxSnJ+jmPU3rfzH5HWWWqZ5hK7V2G8GmlrXn8y1669vd+aL0Qd34/HPKIhGYeLFbhza7d8nFlDYw3S3gDxi8F/+57E11w4kRUrmV35YDEsf0uS6gohAh3cHNIU0wBvMIXJnO4o8ZPJX0U3sqWwesyZ4zcGtVS50gxKAGjvcIV5fw0dpZlTZLwQBxsgKGjkDSXvVAftpxUKDjAtNdH4V18LRKvYVqqw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 23:15:50.3802
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e4a9ea70-069e-48c9-c871-08df54b8089d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: SJ1PEPF00002315.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB7397
X-Authority-Analysis: v=2.4 cv=a7GlZkSF c=1 sm=1 tr=0 ts=6b173e2e cx=c_pps
 a=3pdFJ6cSxbCDruMc3dgxYA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=hD80L64hAAAA:8
 a=68UPgHBAE54HC3QGFc4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MiBTYWx0ZWRfX34g6E8Xlcz+H
 mzAmS3TYYDbxqDralQn8E4WcWYOmJOZAT1iN6J5pv/FHNwn32va7a4e62NOQwF2xpQi/WATZv7b
 XDN6AJDJc01Ypfoqi2EKm2pKGcIt5kQ=
X-Proofpoint-ORIG-GUID: wkbD-mOFdegTAqF2XRXBl8xdCvl85LoH
X-Proofpoint-GUID: wkbD-mOFdegTAqF2XRXBl8xdCvl85LoH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MiBTYWx0ZWRfXyX3w5TF69k4a
 7Zb3IAiCsOp41S76N7kUoedWK54IYNDVAbFsr5gh92NeUiIHidHK9rDH1SIdICwKVDA+hvtwkWS
 nbA5C7CdAzMuaDbc5nzdiNGbVFBrXBE3Ai6m7bJBI9PcgOSgvg2FAWYYtPsU8LTc2E8D0UW635Q
 G14eHZzmCsaNQjvsLB2mO7569P/f6sKr7WeMog63NfcekpszYvPZfLUgbm58EjLxG18CnJ5LshJ
 NAQhHC4/tazd7agifsCjOaupjOAPPW9z4gTVASbsjMrMuP+KYG1PQlpQIS+BGdr/qT0JyHCuXpf
 5LrwHg6bk19B0QT0HjR8qF2CK+1EN0ce+/HpUZcLDwglsIm0ej5Kw01RXPrzPMuEJ9Uzw0MkjZm
 afad2w1mc1RigNjipvdMKwePy3mpJ9kuDVXbROT8JymeZkOtMUtHjXZkOCf8TVqUO0gve838wz+
 q/bpje5Q6QsPYOlQfTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 suspectscore=0 adultscore=0 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070082
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_151610_143243_DB58956B 
X-CRM114-Status: GOOD (  23.00  )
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marek,

On 12/5/2026 4:31 AM, Marek Szyprowski wrote:
> early_fixmap_init() populates the fixmap PMD entry with the physical
> address of bm_pte. On platforms using early_paging_init() to switch to
> a different physical address space (like Keystone 2), the remap code
> doesn't update that entry, so after the switch it points to the old,
> no longer valid physical address. Any early_ioremap()/early_memremap()
> use after early_mm_init() then hangs the boot.
>
> This went unnoticed because nothing used the early fixmap after the
> switch. Commit aa05faf81583 ("of: reserved_mem: allocate and map the
> reserved_mem array early") started using early_memremap() from
> arm_memblock_init() and exposed it, breaking boot on TI K2G.
>
> Fix this by adding the physical address offset to the fixmap PMD entry
> in lpae_pgtables_remap_asm, together with the other page table entries.
> To make it possible, make asm/fixmap.h usable from assembly code.
>
> Reported-by: Padhi, Beleswar <b-padhi@ti.com>
> Closes: https://lore.kernel.org/all/b6c27681-f4c5-491a-82c0-7475e256f881@ti.com/
> Fixes: d8dc7fbd53ee ("ARM: re-implement physical address space switching")
> Fixes: a5f4c561b3b1 ("ARM: 8415/1: early fixmap support for earlycon")
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>


This fixes the boot on TI K2G platforms.

Tested-by: Beleswar Padhi <b-padhi@ti.com>

Thanks,
Beleswar

Logs on TI K2G-EVM:

```
[    0.000000] Booting Linux on physical CPU 0x0
[    0.000000] Linux version 7.4.0-rc5-next-20261204-00001-g5304eae17de9 
(arm-none-linux-gnueabihf-gcc (Arm GNU Toolchain 15.3.Rel2 (Build 
arm-15.181)) 15.3.1 20260627, GNU ld (Arm GNU Toolchain 15.3.Rel2 (Build 
arm-15.181)) 2.45.1.20260126) #1 SMP PREEMPT Mon Dec  7 13:40:54 IST 2026
[    0.000000] CPU: ARMv7 Processor [412fc0f4] revision 4 (ARMv7), 
cr=30c5387d
[    0.000000] CPU: div instructions available: patching division code
[    0.000000] CPU: PIPT / VIPT nonaliasing data cache, PIPT instruction 
cache
[    0.000000] OF: fdt: Machine model: Texas Instruments K2G General 
Purpose EVM
[    0.000000] Memory policy: Data cache writealloc
[    0.000000] Switching physical address space to 0x800000000
[    0.000000] Reserved memory: created CMA memory pool at 
0x000000081f800000, size 8 MiB
[    0.000000] OF: reserved mem: initialized node 
dsp-common-memory@81f800000, compatible id shared-dma-pool
[    0.000000] OF: reserved mem: 0x000000081f800000..0x000000081fffffff 
(8192 KiB) map reusable dsp-common-memory@81f800000
[    0.000000] cma: Reserved 16 MiB at 0x0000000801800000
[    0.000000] Zone ranges:
[    0.000000]   DMA      em 0x0000000800000000-0x000000082fffffff]
[    0.000000]   Normal   empty
[    0.000000]   HighMem  em 0x0000000830000000-0x000000087fffffff]
[    0.000000] Movable zone start for each node
[    0.000000] Early memory node ranges
[    0.000000]   node   0: em 0x0000000800000000-0x000000087fffffff]
[    0.000000] Initmem setup node 0 em 
0x0000000800000000-0x000000087fffffff]
[    0.000000] percpu: Embedded 16 pages/cpu s34636 r8192 d22708 u65536
```

> ---
> This patch has been developed with the help of an LLM-based coding
> assistant under author's supervision.
>
> Best regards
> Marek Szyprowski
>
>
> Changelog:
> v2:
> - replaced __ASSEMBLY__ with __ASSEMBLER__ as required since commit
>   625b37748a14 ("treewide: Stop defining __ASSEMBLY__ for assembler files")
>   as pointed by sashiko.dev
>
> v1: https://lore.kernel.org/all/20261204223725.2775648-1-m.szyprowski@samsung.com/
> ---
>   arch/arm/include/asm/fixmap.h | 10 ++++++++--
>   arch/arm/mm/pv-fixup-asm.S    | 10 ++++++++++
>   2 files changed, 18 insertions(+), 2 deletions(-)
>
> diff --git a/arch/arm/include/asm/fixmap.h b/arch/arm/include/asm/fixmap.h
> index 707068f852c2..27ff10ff4d2e 100644
> --- a/arch/arm/include/asm/fixmap.h
> +++ b/arch/arm/include/asm/fixmap.h
> @@ -2,10 +2,14 @@
>   #ifndef _ASM_FIXMAP_H
>   #define _ASM_FIXMAP_H
>   
> -#define FIXADDR_START		0xffc80000UL
> -#define FIXADDR_END		0xfff00000UL
> +#include <linux/const.h>
> +
> +#define FIXADDR_START		UL(0xffc80000)
> +#define FIXADDR_END		UL(0xfff00000)
>   #define FIXADDR_TOP		(FIXADDR_END - PAGE_SIZE)
>   
> +#ifndef __ASSEMBLER__
> +
>   #include <linux/pgtable.h>
>   #include <asm/kmap_size.h>
>   
> @@ -63,4 +67,6 @@ void __init early_fixmap_init(void);
>   static inline void early_fixmap_init(void) { }
>   
>   #endif
> +
> +#endif /* !__ASSEMBLER__ */
>   #endif
> diff --git a/arch/arm/mm/pv-fixup-asm.S b/arch/arm/mm/pv-fixup-asm.S
> index 1d9f52c71ad0..4894dff3a0fe 100644
> --- a/arch/arm/mm/pv-fixup-asm.S
> +++ b/arch/arm/mm/pv-fixup-asm.S
> @@ -9,6 +9,7 @@
>   #include <linux/pgtable.h>
>   #include <asm/asm-offsets.h>
>   #include <asm/cp15.h>
> +#include <asm/fixmap.h>
>   #include <asm/page.h>
>   
>   	.section ".idmap.text", "ax"
> @@ -50,6 +51,15 @@ ENTRY(lpae_pgtables_remap_asm)
>   	adc	r5, r5, r1
>   	strd	r4, r5, [r7]
>   
> +	/* Update level 2 entry for the early fixmap (points to bm_pte) */
> +	add	r7, r2, #0x1000
> +	movw	r3, #((FIXADDR_TOP >> SECTION_SHIFT) << L2_ORDER)
> +	add	r7, r7, r3
> +	ldrd	r4, r5, [r7]
> +	adds	r4, r4, r0
> +	adc	r5, r5, r1
> +	strd	r4, r5, [r7]
> +
>   	/* Update level 1 entries */
>   	mov	r6, #4
>   	mov	r7, r2

