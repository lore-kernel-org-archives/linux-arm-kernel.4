Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A93606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 15:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GFTZjiG8;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=SD+1a8gG;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=Hktz92wD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=E48r38vGXCYEgE4gFR19t/IVxtKdbsdXYzX0aLhX26A=; b=GFTZjiG86ADJYz
	+oZkzDokYoxxh3eaGZ6/cpVJcyaVkOmNYpVCLDiclyjwtrOMIGFnSJmk+ghPIyEbeAq3uY4rJts0l
	2YmJDnJx2RPXN+QtB8t0fnN36OGc5WrYH/cP1Dmc7X7nfNAN4pep+spxaNDaw8Nr21pttBYLsC2gz
	bmcyG/k2M3QoVh0NUdOFtIMVqQ1M+4hm/bMKQpvfGp5QMuH83j9eEb4H9izMW9ycWEXd6zqeCKbFT
	oyJYl8yhy5Kdd4hwp2qRIXnkOPHg/5XyhrrdJ1OS3GcuISeMXkyzT0CJwvygqCUP0b/cA9A0IZ2AD
	WwLcGRjpfvydqa1/U69g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlYm-0000000BmtB-0Ccb;
	Wed, 02 Dec 2026 14:43:52 +0000
Received: from mx0b-0002e601.pphosted.com ([148.163.154.28])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlYj-0000000BmsB-1JwP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:43:50 +0000
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ESICP2930671;
	Wed, 2 Dec 2026 08:43:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=E48r38vGXCYEgE4gFR19t/IVxtKdbsdXYzX0aLhX2
	6A=; b=SD+1a8gG7pgICCs5V8pEwmahpkvfKkzZBFe+kP3Em3mZcINUflGan+dNQ
	6+oHOgGj+A6lzE9SIfk9FF3m0MlM2RDwLBRgn0m2UIFEoacDkl71C2j5bvHdjN03
	M8V9nSNHaR3jiUQwG6d6qoVo2vviyT0xXrCW0CLpTenKH0P5j+x1oVTQ8NLhrniD
	49ry6Vx9O5FeLJ9GAjGQHfgKh+dcdO2NxLiNEfpsY8DcKMbnsjAnnAOguz1hsoBk
	FOokCDQwftvLwPlY6qGRz2qV7aEK0lsUIE8SN3G/OJxD4Ttb/T+6U3JRcuB4wq0R
	QpB2+xtWD5wDOpNYZ/GoJ9MrjwGgg==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011035.outbound.protection.outlook.com [52.101.57.35])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jamr4rar2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 08:43:35 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f2l7egyT9L01OSSH3M0HMtLu1fZWHfFZAe0cQyGLxHXZKZKWkHtRttyT7OcgZTRN9Xz0sUVKWGUCgbJSPyKN65eoPB/W/bTJSjePbpdcXxZMwm4Tn2iexu12KnLwg6afT4aRK4aTGoarofuLOZVXYxUvSVH9bTHyppWEibXD0ahu7qaf4CDxuCkhYSL4AhimqeYbsFeIjYDz6mFtuFGzDqed8XIIIOCu2C45kOyqP1wCfW6fT5JZXhipXB6318JEyY4rxzc2L1ivSR/qPVvqqyRxk37iiU5xFSDJwrAaa6D02ZbPRdnvVedI26lM2XMjKXxxXfRRKFOo9Wur9b0VOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E48r38vGXCYEgE4gFR19t/IVxtKdbsdXYzX0aLhX26A=;
 b=vXzg+F1ufNdueD3hYMzpP9nuDPJouTx6huXXeKaYXv99EzQR57rYJ8H+0OkW+ddnPRwirH0GzCGyfBta+jLUqEOqTSVqr5tUF5qorY2NSQnp9KK87t3j8pOAeIb9K9wg6zlS/cxUzDx3UzF41XMqd2fE/ekamETd4BCedJaSFoQUoP9/X4XuWRTgl2PrWCcK8wVeFXEYOhqHiV0fCMflKcXJj3RIteK5plEPs6SPjeh8l8lqMLp9W29304MK7h2KnAqsKs4wRuJ14j5fUSSjb6YeoLxdJsAabIfwtwEJ/QKUJH+NjBrk7bJ2ppmilnBDkc6H8GDHbDS9p5B6cQF7Iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E48r38vGXCYEgE4gFR19t/IVxtKdbsdXYzX0aLhX26A=;
 b=Hktz92wDVSZn2loDX7FO73Nw7h062U7ShNBiKWuPSTWdhtqt7qTycGa4QZLZNee1zhlizwLj8XuWkeu4auiNKLWIeYx+ti55sEWBskYIKH96aexZs42jk8Tky1RGxGz89BXgJGV7N/T9DcsYlTw122a3A8SEbXYvBzQJO0MlP6Q=
Received: from BL1PR13CA0107.namprd13.prod.outlook.com (2603:10b6:208:2b9::22)
 by PH0PR10MB4696.namprd10.prod.outlook.com (2603:10b6:510:3d::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:43:31 +0000
Received: from IA0PEPF00000038.namprd03.prod.outlook.com
 (2603:10b6:208:2b9:cafe::67) by BL1PR13CA0107.outlook.office365.com
 (2603:10b6:208:2b9::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Wed, 2
 Dec 2026 14:43:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 IA0PEPF00000038.mail.protection.outlook.com (10.167.249.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:43:29 +0000
Received: from DLEE202.ent.ti.com (157.170.170.77) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 08:43:01 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE202.ent.ti.com
 (157.170.170.77) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 2 Dec
 2026 08:43:01 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 2 Dec 2026 08:43:01 -0600
Received: from [10.24.50.209] (uda0490799.dhcp.ti.com [10.24.50.209])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B2EgwxM654551;
	Wed, 2 Dec 2026 08:42:59 -0600
Message-ID: <8336078a-4214-44a5-b576-7ee274afe87d@ti.com>
Date: Wed, 2 Dec 2026 20:12:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 21/22] firmware: ti: ti_sci_rm: Move rm ops into its
 own file
To: Beleswar Padhi <b-padhi@ti.com>, <nm@ti.com>, <kristo@kernel.org>,
        <ssantosh@kernel.org>, <afd@ti.com>, <vigneshr@ti.com>,
        <u-kumar1@ti.com>
CC: <linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
        Praneeth Bajjuri <praneeth@ti.com>
References: <20261029181147.266771-1-b-padhi@ti.com>
 <20261029181147.266771-22-b-padhi@ti.com>
Content-Language: en-US
From: Sebin Francis <sebin.francis@ti.com>
In-Reply-To: <20261029181147.266771-22-b-padhi@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000038:EE_|PH0PR10MB4696:EE_
X-MS-Office365-Filtering-Correlation-Id: a271982e-07cb-4e11-d3a3-08df5082a1c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|4143699003|18002099003|6133799003|261009223027099003|3023799007|13003099007|22082099003|56012099006|10067099003|261021123027099003|261026121527099003|261102123227099003|261021121427099003|261028144727099003|261022113327099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: W8OjrVZ1OUfmTcSwKL+0JPm6Vl3NREYNxt1KRrMHys7EsQtsq7oI1V5xT1fHD+jEgf5HO/qon/3yxKSiXvau6Zrf7Gn52bNJbxzAMluKsp8jzNYnvdjBNBkN8BFgj06qPI4UnhjZrKckq3QEvKvZh7FSu5WWwdIoYniMix7HeoYaIX83IylILeTqf026TZhSLm2pUrVDmJYaomSTBHF/Pzo+3VTxeivminjPrIeUvk6jZFp/CGY/tUojEOqnHWmLAvONmCPmNkj4dSuAu/81Ud9BPdJKKvfohMwmkb6I7+lNsRB4QjvWOea8ZvTTmm++YgQjHTooiN3oSBlHzUpKYqUuxn2g90NblW766WGPIOo05os7BGM57eUmk3ItWus+UoyAyz+ty7dMeisKpQsXAwL5cW2MPzKUKFPcH/gj1dxMS07OfAoeC98TnLuR1uAOQu6MAMS7DfciCb60yKEUUWbVKi0FAwZotRidrT7nZrtJ/7iI1mm7wu+j9j9NiU6JwDqp8A1ao36FxTP7IzgLuXr1tpESBMDMt3io5ADz5ziPPQBOdFVrlYn1hVxkzJ4opOuJFrABUNWih9AuehFpuVQiAzZaNnCv2jMAH1P0TRUhUt1TbC79YydxTB3wb2CBkzyADAAsHqZRU44E5D9n1RLAmJ33S8Ll57+MMBAHvYU=
X-Forefront-Antispam-Report: CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(4143699003)(18002099003)(6133799003)(261009223027099003)(3023799007)(13003099007)(22082099003)(56012099006)(10067099003)(261021123027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: XMqVP6/BoynNlAievT2taNFqn6DkZ+H+PRbxxyjpVbQUVPVcgfOfpzKEfqvRDwPB/zfzU7VPqgjjOv5WVRX9Yda/3zqdNCcmMtzdJGO6nLACo5y5Ah3LNneePVZa7yBtdWbB1/MGSTzmcdPPRa0yaDeaAAtZRWMYeeEm9tmRjwfApci8RKQt2LlRji5BTCimuHbkQ+cMrL4hUR/GB3djJjLFMu/eADobbSB7sTV50RElkAAQiLDiDbawp2sITwo1NzJ7gxRz8KESvFFPiWFWmviX5X5nz0j7ChnToe0nRRDFDnPfIadZZ5oO+hJYPp4NUPkFEqN3xQXP+9aXZwPHDm7He+BizkPw+0V4H2iII/zgtTbuWtqAjKZuh6k2xrw+Zn7CfkMWvkhrjFwV60fHtGyF9KTDxo+CCZuDDB3Xxv2Crs/yOgY7HBgHag64icXi
X-Exchange-RoutingPolicyChecked: i0d7t6rikqSrFHrlM8S5ZCFpwyh1sh1CirLdCFxW1TjbnIDhST5hS72E1eacNv/JjpJmWQv8B8bWNWitCV8qVD1rlCDhyQqdjgLbk9s4ZSuStp2HqJlyGTBBe3XafZsNrW+750Rv3krzthbjyoJaWNwIxpjbmxjxhk8BzqqzDi/e+2B3x4tEMnOjMtgTONGp8xoRVbBWxOaeTZKb9OEURTmpJcYcsDzE5dFZ+S1fzFrlBcJK5yvHlyxbMFLIkDcfFDjx+UIhBGXP1AZB9CKtD9QtdRS9PPDdZVOGdjlByAXnPakin6xk7KGwuAkC7I0kt9N2pu1O2GYvsigop2eEfw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:43:29.8821
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a271982e-07cb-4e11-d3a3-08df5082a1c7
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000038.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB4696
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b102e97 cx=c_pps
 a=MvJzBjTJNBx6A1eu3kpgJw==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=VwQbUJbxAAAA:8
 a=sozttTNsAAAA:8 a=PT4hp-opKmKVc2IOAUQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Srmpw1eWnhyO3v4_g96JGaw_cCSLuIHY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX1EcdZpOGthGM
 4La1jr6A+u+0c3WmnuXx2odSD71RhCUr+WRmQOIOxKmqYwMbbA6GVe3MXytwU9+pdl5m015tTle
 eeeYk+Y+shFgYNr6XGZkDL2M6I7RKRE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX4rcWwLE8rdwB
 kDnsct6EnEQNRXy7AdRRtA2t2bIcGTlns7u5Wfax2U7KSVN4veheRAF/R3eGbfr3HBJDoGF7mjz
 HUPLapIv0kBXN0kbhu4Tk8hzvOIXSlZHmXIhjpsUyALKWbPlIGJ1F6amV48OkLvdqdN/cvZHO0m
 BOumzjN6RyFQItFkdVIuPuRMy9BtGzVgfTUR6avSZspKb/jdR5bSeaf2V/rOGxTIDgGmYfe+Gos
 jMtafZyI0iA3Ibv5cO16oeJDddl0dBS3K7Inlnh0aXVi1jrbD9ouz3qttl6q18bKfKGhnXe3DMM
 PSw7SuwrkSA3YU/qNuE5eRwJJZlD3y9NYvnQD6jGaAc04moqg070nHvGVz8LY8/gTeg2zFguSeB
 23CTHlmKjLcGa2ihPPVUkEzNxRQK8W1QWF4/GTbmWfRXXnNdzN9Hd31g0UE137aks3AtWOEU2dN
 ORgvXRi/ai5FI09WsEw==
X-Proofpoint-GUID: Srmpw1eWnhyO3v4_g96JGaw_cCSLuIHY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 adultscore=0 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_064349_474643_4D12DD7C 
X-CRM114-Status: GOOD (  18.13  )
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


Hi Beleshwar,

On 29/10/26 23:41, Beleswar Padhi wrote:
> From: Andrew Davis <afd@ti.com>
> 
> Extract the resource management operations related functions and
> services from ti_sci_core.c into its own file. This breaks down the
> single large file into smaller logical files for better readability
> and maintenance.
> 
> Signed-off-by: Andrew Davis <afd@ti.com>
> Co-developed-by: Beleswar Padhi <b-padhi@ti.com>
> Signed-off-by: Beleswar Padhi <b-padhi@ti.com>
> ---
> v3: Changelog:
> 1. None to this patch.
> 
> Link to v2:
> https://lore.kernel.org/all/20260930160607.2674980-22-b-padhi@ti.com/
> 
> v2: Changelog:
> 1. Include headers: <linux/bitmap.h>, <linux/of.h> and <linux/slab.h> to
> be able to build ti_sci_rm.c standalone for arm32 platforms like
> keystone.
> 
> Link to v1:
> https://lore.kernel.org/all/20260929201746.4078803-22-b-padhi@ti.com/
> 
>   drivers/firmware/ti/Makefile      |   1 +
>   drivers/firmware/ti/ti_sci.h      |  20 +
>   drivers/firmware/ti/ti_sci_core.c | 875 +---------------------------
>   drivers/firmware/ti/ti_sci_rm.c   | 910 ++++++++++++++++++++++++++++++
>   4 files changed, 936 insertions(+), 870 deletions(-)
>   create mode 100644 drivers/firmware/ti/ti_sci_rm.c
> 
> diff --git a/drivers/firmware/ti/Makefile b/drivers/firmware/ti/Makefile
> index bbfe73587a3c7..7d9c2a73bf5a6 100644
> --- a/drivers/firmware/ti/Makefile
> +++ b/drivers/firmware/ti/Makefile
> @@ -4,4 +4,5 @@ ti_sci-y			:= ti_sci_core.o
>   ti_sci-y			+= ti_sci_clock.o
>   ti_sci-y			+= ti_sci_device.o
>   ti_sci-y			+= ti_sci_pm.o
> +ti_sci-y			+= ti_sci_rm.o
>   obj-$(CONFIG_TI_SCI_PROTOCOL)	+= ti_sci.o
> diff --git a/drivers/firmware/ti/ti_sci.h b/drivers/firmware/ti/ti_sci.h
> index 7a707c632276e..e8d6589eec0e9 100644
> --- a/drivers/firmware/ti/ti_sci.h
> +++ b/drivers/firmware/ti/ti_sci.h
> @@ -112,6 +112,7 @@ struct ti_sci_info {
>   	int users;
>   };
>   
> +#define cl_to_ti_sci_info(c)	container_of(c, struct ti_sci_info, cl)

This is not used outside ti_sci_core.c so should we move there?

Sebin
>   #define handle_to_ti_sci_info(h) container_of(h, struct ti_sci_info, handle)
>   
>   /* Generic Messages */
> @@ -906,6 +907,16 @@ struct ti_sci_msg_req_manage_irq {
>   	u8 secondary_host;
>   } __packed;
>   
> +/**
> + * struct ti_sci_irq - Description of allocated irqs
> + * @node: Link to hash table
> + * @desc: Description of the irq
---

