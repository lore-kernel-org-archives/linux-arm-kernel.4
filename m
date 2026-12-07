Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFFD6606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AoPuPxAz;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=doTT638I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	Content-Transfer-Encoding:Content-Type:Message-Id:Date:Subject:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iQejMy3Gxhw7vwLn6LhpGhIHLaSPTcmZTCAil5Med7w=; b=AoPuPxAzbuXQoWyFcTNyh/GS0A
	H09jIHQyY29qHzigBrsKNt/V2jOOli8n+gYyBCNZUJ5sWDEba+rGt13m34h83Y2+eYYEmRoV2tBtl
	ytcvKH4telPZATtw8BwEfGjerRgAMo1kBFXWo4A9lDQMSv/n5ZqxuwdK4oly48huAAv1GxoFUCoCx
	GoVussjC9cyMZoaeqIHLnBChruLUCMh9WxBISpY36R9PIbe+tJPwXg3f1MbKqb9GeYAg8QhNkVK78
	cHN7nsXxWe9Y4D90fLJ1oqQI0RmQIHSG/ynfRGNZmOhoqfwlqzQSm3YoH5dQ65m6bHrzOgL7TDQQS
	WJGo7TLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUES-00000004wU3-2kYa;
	Mon, 07 Dec 2026 08:38:00 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUEL-00000004wQ3-2puv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:37:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T3LqHql/rji/AOe6q5H3ZOMNDFpDbH34lx3NRAdRJiGAndSKtD0u0xlMV2hNwC3mh8gXSRegugWv+b6Z0tpN02iAo94ANirzMLPpIaBSuEx9zECve07kNTnp5GNO2YSZHOS3RidmBU34G5h0WKwGaAUG0jpr2usXK7jj5LCEYcfixKyeY5Ahf4m8Boa/8z+ePfIPKimSh27LU3ApJ0rl4XJoV2ucpBg+m4Wtd6OofdD9nvITAXMp57i5WcFFj6v+HJoMBjdC4o31jlZPmHlu7aJBjNhWoZ+PiaMbOULoC3s+sQNRygLWsI0JZ+X3BWcKOZ8JtDfsMFka+M83Kk9Qug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iQejMy3Gxhw7vwLn6LhpGhIHLaSPTcmZTCAil5Med7w=;
 b=dRBHJBpfiC2WIRv5n03GgJn156l22iySVIHv67UzEqGSzHE3m3evuPqG7pgjKyGnoo//1gx8j0yxLxxIAqtl6BeGrcxIrfhURxdyMMAiimO+1Qw+6J46gTxm7fadLsOeN63629QKmTL4hAQ1G3WhDUFyG8Wvy605VEssFl9ucSKPYpC66y25Uz71XDa+alhHWLdJ8O1VbalDRz60FvlNh6KxUoWUIzo5WY99w9uxWkPxXYKuzkHBkoFwp8UtHgAHmGVXWUjtWovQdBYWtkYC1Kf7twKf//0OHWQOA6orsvg0RU/RwEnMKYTMvGa5NH//77ObkfBkr9O4wTJPsdh/nA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iQejMy3Gxhw7vwLn6LhpGhIHLaSPTcmZTCAil5Med7w=;
 b=doTT638IBPxq88upPgA0PlJBFNcbJ6gOAhHtWzOZOQR5Kc2xDmVPHm4YacmIRSL1vvPK57wnw+D08dyI1NLUy+Q3K8UrAa99SIdX7X3ZGtGp+UpeiCsYKNqxOqTn53AS2ukM/6UDbX2MGoWUotsDCVvpykA9RMXtDN1gXNhV3g4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by GVUPR02MB11855.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 08:37:44 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:37:44 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Subject: [PATCH 00/22] ARM: dts: samsung: exynos3250: cleanup dtses with
 dt-check-style
Date: Mon, 07 Dec 2026 09:36:13 +0100
Message-Id: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAP1vFmsC/yXMSw6DMAwA0asgr2spMYJ+rlKxCMFtjWhAMSAQ4
 u4NZfkWMxsoR2GFR7ZB5FlU+pBgLxn4jwtvRmmSgQyV1por8rKGXtHFL/qOXZgGQrrdyeR1UZQ
 2h1QOkV+y/K/P6rROdct+PFaw7z9A6/CVdwAAAA==
X-Change-ID: 20261107-exynos-arm-cleanup2-289203b55613
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2941; i=henrik@grimler.se;
 h=from:subject:message-id; bh=TJA9k3QHhIRjOpPEwX5zSQ6J4HYm2g815oDPukr9Rac=;
 b=kA0DAAoBsAduSQtxYWsByyZiAGsWcBCh6N6DrgcENc9EnhGJsGYqAhZtrFIRkJeNXPPyI8Hyp
 okBMwQAAQoAHRYhBCx/Ka6XiR9kGanizbAHbkkLcWFrBQJrFnAQAAoJELAHbkkLcWFrns0IAJWd
 QGuoBC4nKLiqM9Sl+hjWdlCEzowuF0FGgAIEp5mLUDOK+RjLuRdDEErhEEBcnkJFtuwZJKP8UHT
 wwqpzvXQOAUsHEwtXOZZBh3bMvkMdHruB/Uy/gNVCNTrFZuq7HI9bFG1JMj3iTaSYx5lhfneGOr
 bZlaV5kMS2kZR8KLZ90vU9okccp9cUo/YFKZ7AKWNeQ3UqzLfieOkKAlh+pBZbZYTjohPVVfaye
 lEJPKJPFOPYCG7CkobauopciyJ9zNDJVE7jCPVgb/Ut/FAQByJz/Jc74+fnVmgS95v2bcMPC19i
 S1pdW79DNedRIaXKbz1rI6Q1hc27Gh/Lygpu408=
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0040.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:b::11) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|GVUPR02MB11855:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7975c556-3435-44e3-98c8-389c4d91627a
request-id: 013f136b-1a7a-4069-83ba-08df543d5d24
X-MS-Office365-Filtering-Correlation-Id: 013f136b-1a7a-4069-83ba-08df543d5d24
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|10067099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: ZlHpuFaayJB9mWvlm3JoEkLHVMT9E0R7+67h2Gi93wbPoNKT2JYyPInkAnbBurIri/RYbZovU63GJjFeDQ5htWMY1pc1e9cgdH1K4LdNPfQ0GLc+EX6K4ygBTr+RYOL3hAAw3FrD2FR0G1XXkIcOKt0dDm1p8PUKAj8Hu+YNRRO995n4AIZf/kHN5kwYolAE5tOliii899XpDCyqtWxStWa7wAxelT4UZU9gCBR1tt7mv+g6KP+8iw+gCouXW0vUCMjub8Ot/W33Z90YOjPjOTdzPYR+X5YZsNwkf5XikgqanK3ROo/oKh6eCT8md0OS3f4UWBSiNfRc1RdqUqjscJHRsyCJ1M5vPykWHSAUA0Hn5TyQLCaxuxbekSTWeFqxBd1x+YbkQJS+/q2OUOB+e/VdO1bHqeEucc9SIV530TfnnzOW06G+8Q0z4dhjerK/IRPQZrJxbTDUnnu1Qaj6mPSMFP7NtgI7oh5czG417eStcnmwyWI0PKaRrbq9k9h2sdypoPN8e7y4GglXiMWngrkOgNYsjEz3KXiu/12jG/HTyEbYnQZaMqrOf4x/PHJsrVDxwvBhQuG20HSBpG3Vd5vUMZ2bPwjIFxnnfpLCAWpAvBXwE8oGJ9QeGuTNUuCEYFRj4+ZbF9031tfOdoEySeHnYJGhB/wTcnoxf5072io=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N2RGdkRZaWRMZUFkYkx5NmVPUW52eFk3eHhveGVmMzRQM0pkTmorWGl6M3pW?=
 =?utf-8?B?NzdvUkRpbFBMQlRwcWpVU1RBdkUzY3JmTldKRlcvQndnTEtjRXlFVjNFMitK?=
 =?utf-8?B?M2JENzJZdTRpQndzT0FWT2FYWTZEeDYzNnJud1Y1eXpOMm8ybjJSbmhOQ2tk?=
 =?utf-8?B?bEZtdCt6VEUyWEl4dnA4ek9ueDFyNWllUDVIaSs5ZW5lMjlYU28rMDVTaXUw?=
 =?utf-8?B?WE1hVkVUWW5STXlDMmxDYlFtMnRWaVlObUtEamdSa3RrS0RMZnNBa0k0YkFJ?=
 =?utf-8?B?QUl4SHAraDh4YmtydjZJT0pVRm05dFczN2poQm83Y1Bkekg1QXNVaWJDZjZl?=
 =?utf-8?B?aHlnUkxDYjZzcVdNcGRIdklRT1VBbzM5M2RmU2hNQXNEb2dzdDFLUGxsR2h5?=
 =?utf-8?B?Q3JsbGxqV2d2cVllS3ZGVENpNDF6blFQSWdTbFo0RzBxek9mRFBMZnlHa0hx?=
 =?utf-8?B?aW10QThwODNCd2tjTGxFbk9rWDZ0d0NWOE9qZ1pZcGsvTU1kK0ZESkc1RjI0?=
 =?utf-8?B?YTF3TUFjajF5eVRDS1h2L0RKaXdTeWYyNGZMV050cVlMbjZNbU5MTVFlZzJM?=
 =?utf-8?B?SmNiN0kzbk5zV3lGRXVNKzIyMzhiZFBpMnFRMXl1VkQ0U3liTGwvTE5tL1dR?=
 =?utf-8?B?UGZnWWhBNDBUenZQaXNPbWhKZ1NMb05tVVpTVDdsWWkxVlplMFhpWHprZDVW?=
 =?utf-8?B?aHhrMFNzK1ZMNi9Jb1NCamRkZWE4Sjc5NDNXWU5jVFBHVHMxRGF1WnlKRnhq?=
 =?utf-8?B?RjQ1dVMrdkFtVDIrcEttOGl5cVEvcE1zZXh1RlFEbnFkc0JJUE10dkhtdld0?=
 =?utf-8?B?V1NROGt6OFlKVG1mc3cveFFMdXN2Y0VXZ3BXUW5BaElyeU81eEc3TDVlNFMz?=
 =?utf-8?B?R3dvUzFmWFpjeVZjNUV1SzYzY2MxK2crOVJ3emh4TWptNC9ocG1uVDFiWW5T?=
 =?utf-8?B?L09NK2NQRGdpWjZPQ1BmOFU4UFBGRzJWR1cweXRtajhnTjBMbm03VkEvb2RH?=
 =?utf-8?B?VDFqdkw1UlNrUGJGZFp3bFJIbjgwdGxkWGNrazVLL2lLSVF3MDBackRXdHBO?=
 =?utf-8?B?bFAyTUdKY0kxTDBabmp0UGYwUTNzWkdiMEN2VkdZWjkrd2pvWFFUblVVWjdP?=
 =?utf-8?B?NjVTVTV2K080eXN6dllYUy9vN090eEFQb3cydFh3R2VPSDNJWEtlU1JZcy92?=
 =?utf-8?B?dDNRZitBRGZOdVRJVm5ianpITVl4L3BMMm5JR3I1UlAweDFHeCtGUmJTMWpj?=
 =?utf-8?B?bUdkdXREK2k3dG9WZ1hkblhaQzlWczNlRzEvT3pvNUNyb0ltUE9PU3ZJRERq?=
 =?utf-8?B?NmpZQnlkYmVaWVlNd2NDdkwvWHU3M3puWlVUOGVIcEtIYXd1T05yaWU2Mjhk?=
 =?utf-8?B?QkhFUlNScVVXWnVCSVdNeGhWZEFrUVBleUptSzdRK3ZsNnpYYklWS3dZWkFF?=
 =?utf-8?B?SGlTSDlnNkdURlVYTnhCZkliRDlzbDBnamlyU05ta0o5M0UxMkJFZEdVWGJE?=
 =?utf-8?B?NDFtQUk3Z3NZV0pRdHhUMlVEclNhcFpxVHJWMnh0R3ZxNmhBZUpMcHV0enpI?=
 =?utf-8?B?VzltNkx0OFBCdmdmQUFOZEtuczE4VitYdUUwOHlZb1VrZzlqWkhVajVjaStV?=
 =?utf-8?B?MTRrbGxSL1U4UTB2WlVPZVU3cWRqbUlqZFJIR2R2RWFZNEFMTFNia0h3MW9C?=
 =?utf-8?B?eTUyb1dVQWVQRFpvd1puNDJJYlpxSDAweThPMDZNL3hvV1VuMVcrOXpLUFkv?=
 =?utf-8?B?eDRJbGNCM2cwdis4R0pSNnYvMHgya3BBMFJSbGs1RUZEVThnZytwUjRqOHIw?=
 =?utf-8?B?MFUzN0taQUxCSWRKQTErK0ZjT0pzR3pjZnJoazgyOGRFbVZFMTlPd3ZqQVEr?=
 =?utf-8?B?ZERUM25zb3R2SlhYbHFhZmJqVTZqUy9iTGRiSk9ybEZHYWFFSmRaMm5FSmtP?=
 =?utf-8?B?UmNlRjJSaVNmMWhHVDZZVmk2czhSNzdBUmZIL1BuekJLTXd4ZWZGUW5JRmcy?=
 =?utf-8?B?MjhkNFEvSHd1RU5nNHhPREhlWG1XT2RFVnRLdG1aTXQybVlDY1hQVmNoNENt?=
 =?utf-8?B?RlRQS1hhN2FsbUM0MEtZOGtCWDA5ZGZJQlZjei9ZN3drTGtGWGlxM2RMRmV6?=
 =?utf-8?B?b1dnR1MvVFhvQUw3NUxCRmY3M29TVUdnYmx6WjAwZnlWZGhNOU5JRlpscjk4?=
 =?utf-8?B?ejU4ODF1WU1jUElwdWFBVHdUZkUrWkV6bFlhOWQ1eTRyMXZ3dkdQTFZZS1VZ?=
 =?utf-8?B?L3BWdUlHTWRmYjIrWGxnamZIckhmc1BZUVFzSktRUk5oSEN3TlBET3lyWVlH?=
 =?utf-8?B?NW9McGtKclB4TDlzaTFMaG1WWVJXQytRdVQvTmNXRVE1cWlQUHJjdz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 013f136b-1a7a-4069-83ba-08df543d5d24
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:37:44.6485
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tKGyutLJArIN7+xmS8EDyOSpscMpiSoP+8J52bPtid4jiJCKYbyG/gxPZBULAtUUq1s0uCuhJzy24iLIIwv+0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVUPR02MB11855
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_003753_723273_778DCA69 
X-CRM114-Status: UNSURE (   6.28  )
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

Sort properties, nodes, and make sure multiline properties are
aligned, to make the devicetrees easier to follow. Only remaining
warnings for the exynos3250* files when running dt-check-style in
strict mode are the ones about node names using discouraged style,
like:

  samsung/exynos3250-rinato.dts:101: [node-name] node name "LDO2" is using discouraged style
  samsung/exynos3250-rinato.dts:107: [node-name] node name "SAFEOUT" is using discouraged style
  samsung/exynos3250-rinato.dts:238: [property-name] property name "vusb_d-supply" is using discouraged style

Series has been (sanity-)tested on exynos3250-rinato. I cannot see any
new issues in dmesg after applying the series.

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
Henrik Grimler (22):
      ARM: dts: samsung: exynos3250: use operating-points-v2
      ARM: dts: samsung: exynos3250: fix alignment of multiline properties
      ARM: dts: samsung: exynos3250: add blank lines to nodes
      ARM: dts: samsung: exynos3250: sort all properties
      ARM: dts: samsung: exynos3250: sort all nodes
      ARM: dts: samsung: exynos3250-pinctrl: align multiline properties
      ARM: dts: samsung: exynos3250-pinctrl: sort all nodes alphabetically
      ARM: dts: samsung: exynos3250-rinato: add newlines where applicable
      ARM: dts: samsung: exynos3250-rinato: sort all properties
      ARM: dts: samsung: exynos3250-rinato: align multiline properties
      ARM: dts: samsung: exynos3250-rinato: sort all nodes
      ARM: dts: samsung: exynos3250-artik5: add blank lines where applicable
      ARM: dts: samsung: exynos3250-artik5: sort all properties
      ARM: dts: samsung: exynos3250-artik5: fix multiline and comment spacing
      ARM: dts: samsung: exynos3250-artik5: sort all nodes
      ARM: dts: samsung: exynos3250-artik5-eval: align multiline property
      ARM: dts: samsung: exynos3250-artik5-eval: add blank line before status
      ARM: dts: samsung: exynos3250-artik5-eval: sort all properties
      ARM: dts: samsung: exynos3250-monk: align multiline properties
      ARM: dts: samsung: exynos3250-monk: add blank lines where applicable
      ARM: dts: samsung: exynos3250-monk: sort all properties
      ARM: dts: samsung: exynos3250-monk: sort all nodes

 .../boot/dts/samsung/exynos3250-artik5-eval.dts    |  12 +-
 arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi   | 141 ++++---
 arch/arm/boot/dts/samsung/exynos3250-monk.dts      | 161 ++++----
 arch/arm/boot/dts/samsung/exynos3250-pinctrl.dtsi  | 270 ++++++------
 arch/arm/boot/dts/samsung/exynos3250-rinato.dts    | 216 +++++-----
 arch/arm/boot/dts/samsung/exynos3250.dtsi          | 459 +++++++++++++--------
 6 files changed, 699 insertions(+), 560 deletions(-)
---
base-commit: 601999d004ea467bac8f29196df8af296b08564a
change-id: 20261107-exynos-arm-cleanup2-289203b55613

Best regards,
--  
Henrik Grimler <henrik@grimler.se>


