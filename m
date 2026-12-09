Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DC5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cHkPNAXv;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=ClVcYVU0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QIojTTCOEFjtRs5WMFu5QJqLExBnOrBGulAjuoUa5CY=; b=cHkPNAXvReGdCvlf9K6nytVvXE
	mIWzYM/nraMFRN1/EuC7qbrGBHibLTi8lyc4UD0MDkOcD213q4DXpWuYpaJDzv307KFVfs3xaLAe3
	g6mLt3VAs2i1u5X3UIFfH8yXakn6I/bGKyrIwtgl8HFbcTjXIIT45Fhb8gPPtKxb+tb/yRhQ+Bvdp
	nihCyiKKRI+N7CJzx5QSlrsE2juMl+bdL2aQjOEr7GAUD4XeyvwCXIdlqNxv1wGu4fnwTCrYjkzZi
	o3PSaD6F8YlB104vcf3awYid4hkiP/InCp2ngdLgJn+Xc/82YWvqRS78vtn7Gw4K9ekTHCoH8aIns
	EFzAoYjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCFA-0000000B6Z5-0GeO;
	Wed, 09 Dec 2026 07:37:40 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCC9-0000000B5TK-3CRJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:34:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ksdypqf8rBxpNKTiG/9ZdQVvGeehPUCBu8EWSgd4khFVA/AAi/OX4V7LoQvlChjD28fPD5YFuJdKNdpm2M5D2gzBAPpSgQTOUkhooKo3L7RSegnkoqkTpU/UHSHQiZ8oVbLrsuX5gNQJGIqBS0f2oHN59RQOa+Xv4cDkR533xH+oRjhvOONpSQYFm0pMHQaLxdOjatEHUKasElwwYUM3swHjRhkBRsabElS0JmsEQLvAM0NfZUWj4sU+EDTsAbPmuvdW677kUIxOfeWDmCim4FopguCA1CIL/ZslsKhh/XOMwD7JauNd7j+TIchannobDRNdT+TN3uHFMv2HNwdFIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QIojTTCOEFjtRs5WMFu5QJqLExBnOrBGulAjuoUa5CY=;
 b=nYuFbdBKoNcMh3zDwQocziKE0W/1QM5XLQ/9aU2nvXucqvErDGjLQzKBjFLqymkUtOkvyZ5O7oo0aMCFPTMioCqeQ7U9npKBkf4m2BrMo4rESMJBfUKity0W7YZTSGKlKcbu3Un0uivcVcMU3whLurWlfjzXofPab6Aytq5sThCeJokffVm/Cpv4xfxfgkT6p4vb/LLAoK7i+Wh4U9ocHVYXITziZ9+F35UwejML2aJvrTPjwvmROSF8OqAPsq/1rC7CXu06kGHPu2EmCfywcjd9bdEeRdEcdrmbnKjkpYfgGS/F0PGInYvv0RyXFent/s4Jn0KRhem1maX4EiLw7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QIojTTCOEFjtRs5WMFu5QJqLExBnOrBGulAjuoUa5CY=;
 b=ClVcYVU0jCjEUXulFg587ENZc96a00kVhLr5km0z+qZO4gbVpcIhEGrACLkaHjmhdNB9ouxPFKPUDAZrGcCgKiOQ7XTaN2ol4D83OhoocyUD9QaifTHHk+645pvDvVR2XLfjLmA8sdwv/KMYGcSPnIZWzIP6W0lfsHueRf9jBKg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DB9PR02MB6875.eurprd02.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 07:34:30 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 07:34:30 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Wed, 09 Dec 2026 08:33:12 +0100
Subject: [PATCH v2 09/22] ARM: dts: samsung: exynos3250-rinato: sort
 properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-exynos-arm-cleanup2-v2-9-7c2183eddaed@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3417; i=henrik@grimler.se;
 h=from:subject:message-id; bh=MzpHKtyUBDEmFXmu+XjAs8lOn1uFZYqkn3WgUsWXTvY=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrGQRepguZtp12ZYZeyeE4eujgzIwDyBqbC3piL
 k4ZvjkZ1NGJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxkEXgAKCRCwB25JC3Fh
 awlwB/4iZrMV22r6PsdEsn0G9rUnWBWWzyY7tNgHU+rYinASZ/6RWxKmaYjaj+BEkSXnO0lqOr8
 uwTR1/QyiTNNupAFZzRfbndpX6YQ/jsAHiiPuN01LeG5HLQGzSXrouaTjwuVK2fwQ42GTUKJy8F
 nQRXNT2vAB8WXWccktifAXQA5vjLG0hwyObPRxBFP2cXNHdGiE3Y93LchQm63iD6UWNn5fvteXz
 zuqYSn6PHfwnuOhplLC/1nsKCTZCZ4wnI4FrhgB82/CoFe0MPwVmPzTZy3RlADf9le+5EHV7fMu
 CslpBqIRPQqMax+e7hffdyoZnDJ6TXfwR+nDbFn5W08qdxz9
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: MM0P280CA0012.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:a::31) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DB9PR02MB6875:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1d1c1faf-1b92-4ece-806a-092fb26c3930
request-id: c18e6e06-650e-43b7-57fb-08df55c6dc8d
X-MS-Office365-Filtering-Correlation-Id: c18e6e06-650e-43b7-57fb-08df55c6dc8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|7416014|23010399003|11063799006|261021123027099003|261021135927099003|261021121427099003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8IQ/Hw5OYPQGxr914XJAFRjwS6NLv+SPhnZSiZBLNoM3cErwLAKj+NxInowJq8nYXRO6D+w2L9v8kbEZxAGQQvyZ8YwW96dLtHYG0+rHrCxoxXvWwYLi5ovHn+tDAu2a8pOkMA/b6YquyGvwtPiSLCogTpPJuncQjGMp0BgE8N6gXpoUuGtXlDD5ADk/c+3QUT8gTCpn6pscw0k2nB/8OC2/SY6f6IsoQ8p7tlKXPrjbAkankR4fOPSP+0TvmUJd9z6KAHuAwvRK7LP+sGhWOGs5sl5tphFqiXtGIErO3jQPCDowBWgazjnBb4KZTs42Hk/wgB1+QYIyw7dqIfiG7FqGn6EysveX9IGgLAF5ayXishSaqflCgIj37+HscjhIamwWt39RfFzEOC2hbNOwFgFCC3x++ts5NpBkFVSMEYIMBTcQHm9t5QCp/I9qcrJIEdeQyhEN5EH8IyG4g1kUDFJXIzp+8dwy5Oa0TKlq4T8GYK4wqzsl4jbI8sY2VZKT0iEQSbqVE0djATUufp3ba7gQh3y3OCr60DmvDAzcGjkD+hW9QbibP1yuvgKmogTjX3rJ5XrxwNJev0sGwNk/cR9g44JpK2quP5VPMn9lLjH+0GriGQOdpSYH06XE3j8JJ1HbzCm/8qxAUuDnkfAkHNtM9ASyc2v4HtIFr/raQzo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(7416014)(23010399003)(11063799006)(261021123027099003)(261021135927099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OW8vYVFhL1JmbW1QeEI4NVc1MURDd2M1c3c2YVQ1NWROTlEzS01laEhTR0tx?=
 =?utf-8?B?OVJpMFBEeWphVWxBSzRjc01Kc2tqeGlDWlRjOU0vc01LamhjVXI0a1hYL3Iy?=
 =?utf-8?B?a1UvKzJ2RDI1eURNenZMUmVnNWY4eWVsdlA0SzE0UnBxQUZORmswNkJLM005?=
 =?utf-8?B?ZzJqV29rTnl3cGliaC90L1RRM2tEK1VJek9DNFJmSGlqemwzM3hyQk9ZNFYx?=
 =?utf-8?B?VklidDVtaEhWTHZ6aXdhaERZeVA0WTM3c1E1M0FFS0NtdytHWnlGMGhpUHZ6?=
 =?utf-8?B?czh4RVJRTTFpRk9xMlJUam13MHd6OG1RQ3hjOWlqejUwYVIvOUZqTHQ1MnYw?=
 =?utf-8?B?ckRZdk1QODhvNFZncWNCd3liM1FZbnJZWGRqRFRFMjY0QVpxTUpBdURTNlZP?=
 =?utf-8?B?WXY0VXFUT25rMTV6Q3ZkUTBHS3pXcHA4dVNoam9rV1dxZ2hzUXlZNTRtWjls?=
 =?utf-8?B?ODVEUHhwbHducE50VWxHSkFsMVljVnBWQ2l4U1lBOG1ZU2gzQ0UwUCtDTE9F?=
 =?utf-8?B?NXh1K3l6SHMrcThMUVVjT0dJYitMQ1VkTWhTc3ExMUtaY3BwaUUyVFE4c1hh?=
 =?utf-8?B?ZlFoSWdjaDliVytob29UOTZuN1JiMEF0MWw3aTROUjFmWVAvcGxLakZMOVIx?=
 =?utf-8?B?cUZ4VGRiYkFPSE96R0tvYW9tMzJ0WVNNQ3Q4dmQvR1k0cENvZ29UekdmQ2lP?=
 =?utf-8?B?Qk1pU1ArL0RoRDFqZWMzVVNpOUlQN3ZyN1JMeWVtdjBUbFdjT081UGhnRTI4?=
 =?utf-8?B?cEJjV21PQTB1ZWxqWDRIb3hiSFBqaEZoZU13eUREenlnb2o3QjdKenBQU0tI?=
 =?utf-8?B?Q3ZQaWlFV2dsM3BCSFVDM0NrR3JmTVppY2N1Y3R2RGN5Wmg1Z0R5Tk1sTHdK?=
 =?utf-8?B?ZG5RYmZVczBVTXMxbTFiM1JjYnpwWEJPWHR1S3Qzc0ZENUZmRHpMdHBxellP?=
 =?utf-8?B?THI5SG9kRWZTSzkrUlBlL0t2WGZsenRlUUlqVHE1VVc4YnF5ZE0zZ3lyL0Zr?=
 =?utf-8?B?b29yYjVOM1dEQUhoOGIvTC8zLzFHeWlUWE9JaFExVzRWUVpWTHQ1Z1BLUEZ5?=
 =?utf-8?B?anU1QzlFRkJ4MEFickExd0ZEdFVuWDg2dW1obTNWNWg2SWRYQU9WSnRmMTRl?=
 =?utf-8?B?b041dGZnSFkwTG1idEcrSUpVNlVzWUhSZlNCaHJQVG9oTHhVRVUxbUIydjlt?=
 =?utf-8?B?L2kvbVBqcVY0WlVmTzA5Umk0UDIvdk8vM3VieXd1NVR1UG1UUTV3TkVhSTc1?=
 =?utf-8?B?c2pseWdlWGxaaGkyUUFyQ1JXdTZJbWNEUDhxNnFVRXdPVUplWWtRU0xWUEsy?=
 =?utf-8?B?U09kRHBUR0MrR2ZCVm1PZTUrUTBOWFlTaWJ1VEJPWEdDOGgwOWVCWGlZYkVZ?=
 =?utf-8?B?M2VubHIrZGVkNnIxN1NqODJoT3RNOW9QOXJKa1lWZVEwM204VC9GT24yQVlO?=
 =?utf-8?B?RFl2azhJOUdwMGk2RFVoM0ZJeFJpUDh0VjRJOTE0dndWUWczN1hjZVZWSVZY?=
 =?utf-8?B?N0k3NDZ1SFVVU2FWeUc3MWVva1l2aXQ1OXpRZHh3cTIraHlVWjkwWFZaUDNF?=
 =?utf-8?B?TFZicEdMV2ZaQnVCOVFLLzFJVkZLZGdiZ2NEdk1NaUN4bWFjeGhWLytZV0FQ?=
 =?utf-8?B?NitPaHFuMFhGajdYeUpBL2s4bHJ3KzVqcWQxVFJJc3Q4QmpZdElXUkZ6SG9k?=
 =?utf-8?B?Z2tnUGJjTXErNkZsMStoNDdsTlprK3JwbHE1L1pVVElxZ2gyQXB5RFlBV0s3?=
 =?utf-8?B?ZmphZTZDeGhhSitZRkRJWDdORkoySTV3ZDFRMHhyMmVHTFpnTU1VWlJlWFZ4?=
 =?utf-8?B?QmNGbUpMUHVsRU00bUZPNWEwRHlmYWRmaUVKL0VnYlhvUFZ5T3pheklMMGxp?=
 =?utf-8?B?c1pLM2xPTFBVVXFURWxNQk9iRmVEUkh5c0o5aGZ2enRla3JMYm5FNGtmL0xG?=
 =?utf-8?B?bzY1dVk2dWNUZFQyY0tLWWJEZk9peXE5OHNORjBDc1YzcVU5UmM1ZGJ1bjU4?=
 =?utf-8?B?MWFRSkRYQWxlUElGMy84RVVibDZ1SHp1bHA4Z3J5M0NBZlBzVWFvTTJoaVlU?=
 =?utf-8?B?Y2JZMk1zT00vTHFCZHZLQTl5bVRMeDhjYytoV0JSV1lPT252b1E1MXF1ZXZI?=
 =?utf-8?B?N2dzOTd2SzVMYnVjdTVnaDU3RGp2K3pDbXlPUFdoTER1Q08yWXRQUGd6MElw?=
 =?utf-8?B?U2JFcXkvM3hJMWF2b0NTZ2tFeGl0ZnZ4ZFMvMzJ4MWdUTTVOMmhjeDhlTGVn?=
 =?utf-8?B?YUxoeWsyQ2NZSlB0YzZBLzV2LzNhbHBCNlQwMHVtaDRhQ3lSSlg3OUZXQ3Ez?=
 =?utf-8?B?azJjUWVFTEIzb0RwVGVzVUJMRHQ2SzJWQ2ZES0kwSWNHUnpjWnh4dz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c18e6e06-650e-43b7-57fb-08df55c6dc8d
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:34:30.4193
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VrGsf2NB6h263/0uBHe3zBDwc+Zfbm496XxWVVFaorhdGw9m61z/tQ5xR7wLCjI+57C1V1dW1s2kZcuLNpPcuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR02MB6875
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_233433_870530_35C8FF00 
X-CRM114-Status: UNSURE (   8.75  )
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

compatible and reg should be places first, the vendor prefixed
properties be placed last before status, and the *-names property be
placed after the properties they describe. Fix it up, to make the
nodes easier to follow, and to fix warnings from dt-check-style in
strict mode like:

  samsung/exynos3250-rinato.dts:50: [property-order] property 'label' out of canonical order (should sort before 'linux,code')
  samsung/exynos3250-rinato.dts:72: [property-order] property 'reg' out of canonical order (should sort before 'interrupts')

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-rinato.dts | 26 ++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
index a4983961f6ad..38740e771b1d 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-rinato.dts
@@ -46,10 +46,10 @@ gpio-keys {
 
 		power-key {
 			gpios = <&gpx2 7 GPIO_ACTIVE_LOW>;
-			linux,code = <KEY_POWER>;
 			label = "power key";
 			debounce-interval = <10>;
 			wakeup-source;
+			linux,code = <KEY_POWER>;
 		};
 	};
 
@@ -67,9 +67,9 @@ i2c_max77836: i2c-8 {
 
 		max77836: pmic@25 {
 			compatible = "maxim,max77836";
+			reg = <0x25>;
 			interrupt-parent = <&gpx1>;
 			interrupts = <5 IRQ_TYPE_NONE>;
-			reg = <0x25>;
 			wakeup-source;
 
 			extcon {
@@ -287,9 +287,9 @@ &i2c_0 {
 
 	pmic@66 {
 		compatible = "samsung,s2mps14-pmic";
+		reg = <0x66>;
 		interrupt-parent = <&gpx0>;
 		interrupts = <7 IRQ_TYPE_LEVEL_LOW>;
-		reg = <0x66>;
 		wakeup-source;
 
 		s2mps14_osc: clocks {
@@ -617,9 +617,9 @@ &i2c_1 {
 
 	fuelgauge@36 {
 		compatible = "maxim,max77836-battery";
+		reg = <0x36>;
 		interrupt-parent = <&gpx1>;
 		interrupts = <2 IRQ_TYPE_LEVEL_LOW>;
-		reg = <0x36>;
 	};
 };
 
@@ -641,12 +641,12 @@ &mshc_0 {
 	clock-frequency = <100000000>;
 	max-frequency = <100000000>;
 	mmc-ddr-1_8v;
+	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
+	pinctrl-names = "default";
+	bus-width = <8>;
 	samsung,dw-mshc-ciu-div = <1>;
 	samsung,dw-mshc-sdr-timing = <0 1>;
 	samsung,dw-mshc-ddr-timing = <1 2>;
-	pinctrl-names = "default";
-	pinctrl-0 = <&sd0_cmd &sd0_bus1 &sd0_bus4 &sd0_bus8>;
-	bus-width = <8>;
 
 	status = "okay";
 };
@@ -658,14 +658,14 @@ &mshc_1 {
 	cap-sd-highspeed;
 	cap-sdio-irq;
 	keep-power-in-suspend;
+	pinctrl-0 = <&sd1_clk &sd1_cmd &sd1_bus1 &sd1_bus4>;
+	pinctrl-names = "default";
+	bus-width = <4>;
+	mmc-pwrseq = <&wlan_pwrseq>;
 	samsung,dw-mshc-ciu-div = <1>;
 	samsung,dw-mshc-sdr-timing = <0 1>;
 	samsung,dw-mshc-ddr-timing = <1 2>;
-	pinctrl-names = "default";
-	pinctrl-0 = <&sd1_clk &sd1_cmd &sd1_bus1 &sd1_bus4>;
-	bus-width = <4>;
 
-	mmc-pwrseq = <&wlan_pwrseq>;
 	status = "okay";
 
 	brcmf: wifi@1 {
@@ -716,8 +716,8 @@ &xusbxti {
 };
 
 &pinctrl_0 {
-	pinctrl-names = "default";
 	pinctrl-0 = <&initial0 &sleep0>;
+	pinctrl-names = "default";
 
 	initial0: initial-state {
 		PIN_IN(gpa1-4, DOWN, LV1);
@@ -784,8 +784,8 @@ sleep0: sleep-state {
 };
 
 &pinctrl_1 {
-	pinctrl-names = "default";
 	pinctrl-0 = <&initial1 &sleep1>;
+	pinctrl-names = "default";
 
 	initial1: initial-state {
 		PIN_IN(gpe0-6, DOWN, LV1);

-- 
2.43.0


