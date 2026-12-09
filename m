Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6FE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CrgUfltz;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=GgsAVR++
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+hKa8cqDOUiUFSqTRzSb+ibS8txidMRCpnIlYiDmcwo=; b=CrgUfltz4BqnJQW1LPy4IKpVVX
	9gvgKAf05xX70uTj6UZJxIhyUqWChWZu1n7EendELBYS/K+mS5KA5eVaiWBpYctdlN6POkHfg05zV
	uyr7y4iGkuNQ309AAgCPVYz3g7Mos+Xs5DTbb81fDKveJFwUe7iCXzOawqgBjWuz9SFVzCrCWcT7N
	31QXlGieBuxzaSEPoX/e32jBIIPB8Jo4uXQX2gvcn25jqUjS3jmQelusicOHccjZc2F6Di+MwqpFx
	j67UAutQRg3C3gDZTSxYIyvVMPIReq6L2zhrGXCbYkAKt+zOi7Mi+3Cgycsp1/I6f2HcXhjc+UMsQ
	y5eOGrDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCF9-0000000B6Xk-20jn;
	Wed, 09 Dec 2026 07:37:39 +0000
Received: from mail-swedencentralazon11013041.outbound.protection.outlook.com ([52.101.83.41] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCCQ-0000000B5g1-2p0C
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:35:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A9/18NV7m+mhzbS1uzzmdgOW9u+EPWyPXLDulSweemgfJZu/ahoSKJxlvoe/lBKLL3e+t39e+ts7mOQnAExGXQeyuUHC3figgP/Akmqk/HfKjFHYYJTFr+/pB9QGBZC+LuoeLZL3od7jjbycevn0CmH5fzc6sDaxn3OTH20BPLlFIGtMTUx0jg9vw6xfQyzokBVNixwUDLmHTMQ/KwlNP4lhiccrOwQNtjtp+kWaIu6W9+4y9tbf4jHxtR/2FhGuvIsMCTpm3gx9c0wP7iLMMbWAbwyhrS6dqqRPQ5rkVv92KxDJsuhtx5Oo94td1ArKn0Z97drkVQzMEABdGXyq2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+hKa8cqDOUiUFSqTRzSb+ibS8txidMRCpnIlYiDmcwo=;
 b=dvE5w38FAXzGF20WmljitOoaEDcAcSURHUKAsB81vqqYuXb09lJHNvxcRap8n8XNplMjp7JHwidob7YdS6VXuogInzbO0Rhky866bNcDMiFoboqgIeE+vuffngIobo4YCD39opR3E4/5tztE6XultWzB4MrbDjNykXlG1hv/W74H1R7NQh3Bu/OGKket+TamMz5/YYAV99ZWqjLIU5gqvlf8DMIzqoL4rxrAaDgUY0Td9DrWtE6uyx/hVxuFvQWrPkwz3Zq0NjaPfZsSA/o1DkZ+mD2F+nICZgAZZ0iVabgr8lLl/StGt3fNqJfOXq6DcKX7pA9Yv7DxzT335EVyXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+hKa8cqDOUiUFSqTRzSb+ibS8txidMRCpnIlYiDmcwo=;
 b=GgsAVR++6YiM1LcFHhRaSZSYzm543o9xWN7hdxjexi5V7w+ev6+Y6JEvdWMVkA1Rvcy7g4WsjQOud8wG3wJJTO0Adc/Bnk5Z0t2BTXaAlWjGn+8vUfrWZcJ+qH1fl0V2O+MGaf/iRkqZt/vJg5VyOcizdN/8nsC3jmWGmdr7UBs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AS4PR02MB8504.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:42 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:42 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:21 +0100
Subject: [PATCH v2 18/22] ARM: dts: samsung: exynos3250-artik5-eval: sort
 properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-18-7c2183eddaed@grimler.se>
References: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
In-Reply-To: <20261209-exynos-arm-cleanup2-v2-0-7c2183eddaed@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1443; i=henrik@grimler.se;
 h=from:subject:message-id; bh=luXMWS7gMr2DMZVuOVpiw3ph1uGeW1fwAJm5zPrD85s=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRvwbT4qdtaUR5vPB9WOdYyEd+2BZTrEqg3A
 QEF6pJ+V6OJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEbwAKCRCwB25JC3Fh
 a//bB/4sISD0tpw5tNo/oCDYl9jep+10FbYIE/bcYFnnRTMtsRnYSSyJmayfz6IdoaKkqEE8dZ+
 +bfG0qWkTGvrcy6kkNt4GxCYFDhH/bx2K+0qWwAsM3PTCkGv1B4Vrc5bdBqV0A+v76pAlxpOuyP
 hn51gEbCe1YpVL3QFJBtZpUXjpP4VPohS2mUL/ZDE2NGe5PT0KzbYiDNLKnltRKu2l2bDQ5s0wq
 eIgMvRIERVguniXOwd5LJiNItIeSpkDN0AI5q65NP0FroV3Uwx/ADhiKjrWQ4FdYjEMmvdGVexL
 GSoTriPGExL3dr9fBM5xOlu2aYt+PueETYINOBa6YEcM96ET
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0101.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:9::27) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AS4PR02MB8504:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4f2bb60b-85ad-4cdd-8d80-c3217cd9ece3
request-id: cb00b0f9-b269-4ee2-0581-08df55c6e393
X-MS-Office365-Filtering-Correlation-Id: cb00b0f9-b269-4ee2-0581-08df55c6e393
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261026121527099003|261021123027099003|261021135927099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: kd0qO5aJkPz9II/zAxYPphYOavpJEx1lOMpx1lzYd9951pzj3k7vgOsVrv47yqVQ2e2m/yunXFOhNB8bj0M+NSgN5UDxCt/nN/htJ6FeMPTeCVQnyFF2ILg/r28q8rprghNLFVKJvK4re2tFyRraxJPxA+5z68Cc2hCIO0DchcAU9KgH75CVYWlhl51Ptfmv1fwMBtrs+YfkIzmy/l/YVjmkmSZSfyfmfcI9UVykjZxubzAHRUW09Rfi07+2bPLiIJzvvVsemN2sRWkOYr8THzo6zVndwEEHo5enQi+BPbFZBmGtuAEIVxHXAULOyT/VfDzlVx01Wr28E2QAvVzaNOJ1QQMaszkqz7DqkbKM4YXAPafgel4QR7lc/JYWGlmVYvEcutWOwt168wte5/pXk3fc+P9ehseEk/GZvDwMiPbXiD/x6BBsV+RVCrzQTiWWPIUQnaQhRlGPl+YurgydH3upY9VFKCuyaqLIaNdVJqbijZGt3PZFYKFospKQFFsJKznjz/6JO2E3VafdwxU3PGipX+wNXdkgoMuZchx2ROVul1mQYdK+MmUe4ZfSNKt1Kc3BkNEkoefB4JE434/OwUI8R95lReQaHotG/Ub+6P+D7WOjczmiBOO1IsEjvZT0LMLOLC/R+DnrWKCnpaynJ3zZpXrfz6dZ1RbjoIbbr+g=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021135927099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bGVESWZsQVl0K3l4UXhBLzdkcXJnL0djVEI0WStWMVh6RUFYMkNIby81ZURM?=
 =?utf-8?B?bDB2M2pzRlZjZWt5cWd3VG9jSXFXdGRuSFd3MktQWERWRFRrMEN3VFNjREo1?=
 =?utf-8?B?d0FCS3ZsUmhwTjhMbEdTanFwaHZMb3BUNmM4VXJHK1BkRlNSSEIyVEUrQzF4?=
 =?utf-8?B?NG54cTJPWEcyWDZFb2psbFQreC82UjR4b3pPUzVxNzU5WW5yV3IyblB4dkJv?=
 =?utf-8?B?QlkrTWRlb3dMQWpOZC84Qm4rODBaYWJ0YUhBSzlXM0JTUXpXbFJ1YkNjclpa?=
 =?utf-8?B?Ymw1dm5pblVpNW81YkI0UTV0djNabGk0amxhV3pRNkZjS3pIUXpLSk14ODI1?=
 =?utf-8?B?dEZEMTBBU00zSnNCc1p3Skkxb3pCckt4VGNSOXNNWk94a01wcnlDa0FueTVk?=
 =?utf-8?B?T245OU9VUjRJemx6UXZGcXJ0Ym1pV0VpdGNkY3RndWFpRUVPbDRKdks2YkZQ?=
 =?utf-8?B?OHhXajFydkMxNGJFSzFRU21QbUVKMDlpOTFjS1FwNGJ0YXRWVEVSMDhTUzdm?=
 =?utf-8?B?dEhjRzFQc0o1RVVRbC9wTnFLRW54L09naVNBendzUDkySy9xTnQxbGJPdWxu?=
 =?utf-8?B?eE1tcjkvZWUwbmVyNnJpekUvU29ZMWNxYWVVVGJpTmlDWXBiWkh6QjFWZ1VY?=
 =?utf-8?B?VUoxQ1JLUHlWTnUxTmV4ZmdOc3FTQnBlL3d4ZDN1OGRjenNIYUpoWlJjNkN0?=
 =?utf-8?B?RHdVeGl6aUViSWZBVmk3RmhiYVFPL0NkUnAwMHpsN0s4QVNXZlltZnBNSXNa?=
 =?utf-8?B?MjFrWW95UGh4SWYzMXRjSndyTDRQSENuWVp2TXV1Q0RyZEdkbW1laDFvazJX?=
 =?utf-8?B?U0JYK2YwTGxhWW9Uc2dVei9EZVF6aDlZMHpjR3g2cVpERFJLQXY4L2RlRFVm?=
 =?utf-8?B?ZFJacVBWc0lncUNaL3RFUWFvK2JSNUJmazJ3M3dhamVWNVBUZ2liV2R6ZVBW?=
 =?utf-8?B?RXlhNGFOdm84TGEwUi9ULzNZSkJDLzN0V0sveXNZVDZGbmRMMGVMdkRnaEVt?=
 =?utf-8?B?Z3AzTHR6aEZ6Ni9EVnlRZ1JtdHpKRXFZVEF6VC9lek1WMXYrdEplV2NMaURM?=
 =?utf-8?B?Tmp0Zk1yYjM2R1B0em5LUXNyUTVaTmt3N2dCUFZzTGNDTUwzcmU4cDZXMEtD?=
 =?utf-8?B?YVBEaGZHZzhLK0tjR0VmVnZTbjNHMTBZdU9vYXJEdVdtK3VHN3crYVFXSW8w?=
 =?utf-8?B?NWZsa253cHBEVXhOaWJVOGtHZ3AzZTR5NUswcDVwMjhEeFErWndLNFMxaUUx?=
 =?utf-8?B?TkNmeEk2bkFNbHJiSXZ6V2ZjYklhK2ZIM1kzNkg2bFduQStRYlRUb2k3bUhH?=
 =?utf-8?B?OGpjZXFzcG43dlZELzU0cm41OWFMbVVJTk9SNURrMzhMNng4Wk1ka2JsSFpC?=
 =?utf-8?B?NDlHdW1zbndYTWdoRzA2NDE3dStEOXNwczlyM2UrdnAwODZKWHNHMGlmUGV3?=
 =?utf-8?B?RW1PWkhGblYrTkFKODVoVXMyalhLdXIrQ0UrWWZ6NWYrdTNvU3BvQnNWT1ZE?=
 =?utf-8?B?TmJWeXpYUTE1MEUwMFlVc2QrQUtDTGRHNEd6K3M0bTFkcGV0akoyS3djRlo0?=
 =?utf-8?B?blZuYUo1ZXVqUmRhcm9CRmJqaXIwUitveVhlTTdvYlNkVWczM3JNOWwzU2ZJ?=
 =?utf-8?B?UVBpUWU0S1kvL1hERlNVWnlBbWJEYm9wMUMzc0J6aVlFUkRQT1ArRkpkVkVr?=
 =?utf-8?B?aDExM0lxQ3hrNHpuSkhSVmordzBKckx2cEZUS3BXdmppZEtSdlQzVnIrbWVj?=
 =?utf-8?B?N3ZuS3hpREZSNzh2a3BYNStkLzV0c2pnRVhDeUVwVUtRSmRhdE9rclp0TFVh?=
 =?utf-8?B?ekR0L1pabmwyV3p4cTF5ZSswaFBSeFRZWlhvaUEvS0dPNHRoK3N1d0FJQ1lL?=
 =?utf-8?B?b3JESFNTT2RKdFVGZFhOV3FHc21VYlI2YlVkL2dKVHU4MzRtZHhPUHVzRmRm?=
 =?utf-8?B?ZFU2Q3d2UFIzaU1hYkQ4eDBmZ3J2ZTlUR01iOHhMSUNRUjAxOUlCTXNOeFk5?=
 =?utf-8?B?MWdYNTFHa0xnU0podzVaTDVIZnNEMFRZZEw4SzN0YUJwM0JXRGprU2hQYUdn?=
 =?utf-8?B?a1JROEl5VHRCNTlYRWQrdmNwdkhQaDh4dkdBUzhUczZnQ3RFK3BmUk9nUjBr?=
 =?utf-8?B?M1FKT2dtOEdpb3IzanhXUkdkQzQvcmZZSlRCeGRybTBIdlZjMXIwZEI2ODRh?=
 =?utf-8?B?ZGFPL1VxZ0N2QUZWWEVmOXZkWGV1NkcvbG1kWlRaeHBjTU02ZDMzcEFvWThJ?=
 =?utf-8?B?OG5wM1d0enJKN2tlcnB2VHAxN3dXdGczZ09xcFZsS29uR3VORGJ5ZkVqUitT?=
 =?utf-8?B?KzY5NVRZOEZEWHl3YmlVRDU5RENOcThHcThTRTZmT1dUZ1RGcXM0Zz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb00b0f9-b269-4ee2-0581-08df55c6e393
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:42.3256
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PBrLy5vr30nC1n/1F9Vi2Tuw9dBq9Htj3EYHrOEBnhIIW0RR0DZcdYcasDZPG9NsHTZ6kpcUcr7Dpt7N5l/Ckw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR02MB8504
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_233450_755271_DD7DC46B 
X-CRM114-Status: UNSURE (   8.78  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Vendor prefixed properties should be last, before the status property,
and the pinctrl-names properties should sort after pinctrl-0. Fixes
warnings from dt-check-style in strict mode like:

  samsung/exynos3250-artik5-eval.dts:35: [property-order] property 'pinctrl-names' must be placed after 'pinctrl-0'
  samsung/exynos3250-artik5-eval.dts:35: [property-order] property 'pinctrl-names' out of canonical order (should sort before 'samsung,dw-mshc-ddr-timing')

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
index 76b9f50ca4cd..44738fb60f9a 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5-eval.dts
@@ -29,12 +29,12 @@ &mshc_2 {
 	card-detect-delay = <200>;
 	clock-frequency = <100000000>;
 	max-frequency = <100000000>;
+	pinctrl-0 = <&sd2_cmd &sd2_clk &sd2_cd &sd2_bus1 &sd2_bus4>;
+	pinctrl-names = "default";
+	bus-width = <4>;
 	samsung,dw-mshc-ciu-div = <1>;
 	samsung,dw-mshc-sdr-timing = <0 1>;
 	samsung,dw-mshc-ddr-timing = <1 2>;
-	pinctrl-names = "default";
-	pinctrl-0 = <&sd2_cmd &sd2_clk &sd2_cd &sd2_bus1 &sd2_bus4>;
-	bus-width = <4>;
 
 	status = "okay";
 };

-- 
2.43.0


