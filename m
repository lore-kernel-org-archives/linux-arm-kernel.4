Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D540D606A69B
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 02:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jk3ub8d5;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=l3GPSKga
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0VhALQr6hD/QIhH8B/0SZ9mehpFeuFcOt02H6IbbQlI=; b=jk3ub8d5ORkW9op4MsO6+DEi5v
	YGTgi6+BCJd1Jcut72AfvApHKoEQJRhx9siaDGosmk7x6z0NBMEW3AROX1DVjmJ7PYvJVEYJdkr4t
	gR/DOm+q0ZF1JwrojCkqlkpsyGB08PcrZXs5npWuTa4BfIovdhlcNJTanRlZk+lRevL5gfECCpnue
	jfYHdTILRvrNUEp+yx/KwYOxndnUQ2dn/UdTZt8uGGG+B0kIhbIa5ySuS18BSiLhwgzecxtr7X7nq
	uq26+PU4ygHl51cmZngThEfA916lX28y+ldzpX0ePYZUfy62R2frbK1PhZ4yRjtEXmRqK9h1sF80l
	T7QiDElw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNK5-00000000zqo-0TwY;
	Fri, 18 Dec 2026 02:03:53 +0000
Received: from mail-koreacentralazon11023109.outbound.protection.outlook.com ([40.107.44.109] helo=SEYPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNK2-00000000zpv-1T1P
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 02:03:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pKOY9y/6cy1cKMUdKsTaoR+88Jl5hAHjGvb4Ljnhwy2vB1CQwVSMQqepyGylVpfMMUR33S9GqJYqbPgMexyFMjPArcF4+oVq0hw6HS9OWUzAwvR0iQ8x4oxM05uhy8dI7ocI7ACsV16Ww43POyUa+kQ+eUTc5S1pIOYoI6nAjYu1AJqz4i+3c2AUccbHokEXvQCdHSlUzVnNRenhaBBTyyJA6FjepMxN6nWIn0Odkm/FR2iRm3vNoEKhudUYfkciPKL3styvvYY7ussNahjZ69rXVwe/jUtUCS3qelC/sgWMLQUNaSDvrlynCqQ9sv7M4Yhv0ip8tb97lBgQqWhvZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0VhALQr6hD/QIhH8B/0SZ9mehpFeuFcOt02H6IbbQlI=;
 b=ghCf6OoTTtUBu9AehJr3YM6EFk4mw9fMlyjFYEJmUzLTfc1GCGBAfbmY7V1etd8uRoB1Hu4ehzap99lXrmQY20zadtXeUvriI3flQ9/mZDIVKf18jK6p11XVV7oncgjkRc09UNBLugC4dGoLJ7LLgwvm2ZGj4e9o55keEpy7RsdEENSb4Z9QXUdQP5TrCLEvGJj/29Zw/Kho+ZEXD76mq4na9RXi+33F0j+KlH99QXJvawFobOL+cET0jQNU3C5RZ5PX7mDvzkSd+eObajQ96JS6SzTqvFZ8jKhS/KKn1Qx9+l15KT4m/4cWnY8JVURTcZRHRIrm2C0k2Jqgddna+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0VhALQr6hD/QIhH8B/0SZ9mehpFeuFcOt02H6IbbQlI=;
 b=l3GPSKga5xvcRDP1HciZoiHrS0peIoy2bCtsxsJoLHwrIQFfLl2EbijNkTKU1eSSvYSWtyQp7pgNFQLkPdQ3d67BMWqcbwO7qqnrVMWuT46Ceo5C5sQ0m4zDCpw/gR+7X1Mj6GJxlzzQ2K+JB8X9UObKPTYt8WjZWwIP0VKoj4BM33BU2Luls7+Sd5JmXxk7w+WibrhKNXaNvxRb+vuhq15eWNzJ9qinxVa/qwe8CKLNM4Xr/SbZ1ku3fw1sOh8V7evk4RYT+OuM0RLkD+fULF7VMpHvr+k290K+4qxNu3g5diL0FcOkzeLgJOyK9/ZTsOf7466HhOPj+3S+R6MHZQ==
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com (2603:1096:405:24::8)
 by TYZPR06MB6216.apcprd06.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 02:03:41 +0000
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9]) by TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 02:03:40 +0000
From: Ryan Chen <ryan_chen@aspeedtech.com>
To: Mo Elbadry <elbadrym@google.com>, Cooper Huang
	<cooper_huang@aspeedtech.com>
CC: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai
	<billy_tsai@aspeedtech.com>, Yongbing Chen <yongbingchen@google.com>,
	"linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock
 gate parents
Thread-Topic: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock
 gate parents
Thread-Index: AQHdjOUSbb/dhH1JXkuTfhca0nlcsbdexG0AgALG0ACAAII3MA==
Date: Fri, 18 Dec 2026 02:03:40 +0000
Message-ID: <TYZPR06MB7920ADE4779965B0002E3095F25C2@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
 <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
 <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
 <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
In-Reply-To: <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: TYZPR06MB7920:EE_|TYZPR06MB6216:EE_
x-ms-publictraffictype: Email
client-request-id: 9f7f418d-bf39-40a6-80ca-fb0eb0cdb885
request-id: a452989b-9d83-4a13-9092-08df5cab2318
x-ms-office365-filtering-correlation-id: a452989b-9d83-4a13-9092-08df5cab2318
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|1800799024|366016|18002099003|22082099003|38070700021|10067099003|4143699003|56012099006;
x-microsoft-antispam-message-info: WMN5Y9VNxdlD858s9Gkzf/+ZYU0kTmqDVTsYXRQTpwxCeb8ELJ+h5SaunqYrCw96RHI1di8VFJpary8vaGO3lHkk65WZbyNrfbRtkZwhOm3zfgA29eWq71ScXlrFv6vpIZC8AE7BoUY7u8GquLC+jImLxCCz/dg77PFj7RoY+ey7KgGLkry+9P6xu0VP7mCE/DBtQCiRuNfHvQ40dfuWrZhx+cKT3oboqNRrasJLUv0YhCT+aaslprsePwAAHhpezpGYtXe1taJIeczMo7w4hNOKWWJbPk4i7pMhJtGO1nE3BXRkObW3DwiKKtqLHBpaZ2y2B09kp1gKb/ANC6ZsyokVh9KPQsftiXn6cbce1F5N1CeJCt6+8BBgYT0qZI3c5R5xI3G/3w7iR9HnWFLolZIgClob5ACaW4LYDce1ktBE2LTg6D64ig9S8zhkRzl/6pta/466NHq67bvibF6rn2sDsu8l0ZO5XGylJexXF1s9jFjbmU41W1pBWFQOjXi/eMp9utIy2OF/kBcXFOwqkaZvoURdLZfFCSqRrS+CBRDR5gHysEffKdI22Ex0u3tqBkWs8n7CumIhqRIfI0fZMtKP1+nRnLhik2o6I75JFJ+Vxih6iK89iGYY+oEUemfF/Tmyo+ivIjTDdghfNwmNvO0vbIHktYtZTz0+wQU4hip326AXLI7FFDvhq0AetUP2xFaYby5tU+qEUHMQVIltBtkrTezZS9yYvWjjRN9vL3w=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dUpYSHorQ2FPcG1tZW5YMFh1MEIxOTZvd0ZpallnekFxRWFpd3RXQ3Nlc0pm?=
 =?utf-8?B?aUhTbWdTVnRaWTFoWTNraHVEOUlmcFVNMVdtQXB0dUliaDFWWFArVmo0dTdQ?=
 =?utf-8?B?dkR5WE00N0QvYitWYWVmdHdrUmQxc2dGUkVMcVlJZkJaRksvcEdLRkhmSmtu?=
 =?utf-8?B?RlNUeDVYQUV1d0VHb0ROMWt5MFNaaFNXOGJWem9temlIZXJ1T1BRN2IycXB1?=
 =?utf-8?B?UTFjUVpQWC9Qd3RwQUJRRFBLV3dyQ3dNT3Y4THFTUkF2RU4xelBnVmRabmo2?=
 =?utf-8?B?OCt3Q0ZvdWVldC9zWlMybUJQZ2NEUS9MNTZ5cnFwOUM0Qy9hY3BSaVhjV3Bp?=
 =?utf-8?B?a2NQL0l5U0VyR2RlMWRsSTBhMWtXc09GNmc3WkJLdEpzUnJhTkZRUC9HNGNk?=
 =?utf-8?B?dkZ6ckFmQ1ozaHN4b0RSazAyTTFZMUg5YUVSOUQzWURnTldHVlJSemxQZUt3?=
 =?utf-8?B?dEJoN1RCd1VXRm5LZWZldWVwR09tM1lFTnFPdFBWVlJoZndld2xYaDlKcWlt?=
 =?utf-8?B?T20xVkJETG94eG4vYmhjOFZPWGFGc3gzKzUrYTFtV0ppTUx5WlUxTnEzcDZm?=
 =?utf-8?B?TFQxNWtIU3VPWGx0aE1ORzBEYU94VDdNYll3NTlDMlFOeU9ERURXR29Ha2Mw?=
 =?utf-8?B?aVpNN0tYbDZyQXlqcmVSdm1td3VIWkFYeU5paUJZRFpHbjlqSFBjK0RSNjdw?=
 =?utf-8?B?WDVsbDRYaDdDaWRreDJMcUJ1UXNtdTAxcXFrWGxSZ0FJa1ovUldhbDRZanla?=
 =?utf-8?B?bUtBSWIwT3lNL3NpUEZJUkJNTE9rbVNTOUxBbHdtT0RjY2lhNCtZSThqN2lW?=
 =?utf-8?B?ZTZ1bDFQeWcySWZGekkyek5tWjdjekNLL3B3U0FVMGpsNklPMno0MXZaR3I4?=
 =?utf-8?B?bEhqQXlKRlhzVm5jbm1VNGh1a3VLK0dGMCswQXlkMFNBWDg5dTM2SVJiNmtB?=
 =?utf-8?B?N1FIdVJMdkFTVlpmakFvTFhBSmd5cnJFblp1K0pxL2lYeEpub1RmZGpjd0t6?=
 =?utf-8?B?cEdEQzloM3hVUjY2MFg0Y3VFaUZ1a2xWTjBUa3plbXg0S0hkY0RGdFpQTkJG?=
 =?utf-8?B?dkMyMHZiYjdaVDluMEVKSSsxOEkxakg5b25WSDBjVHg5Ymt4YmgxZzNTbndX?=
 =?utf-8?B?TFdKWnRNM1JPREVSTWpXNHIwRTdIMzVGbmNZNk9ZazV4enRxLzBIZkwxSjhm?=
 =?utf-8?B?eXhyaTRLSGFldTJvVEFQYVVBc3dzT0xEblE3Q0hsbTUxN1luTXB1UVN4UFpV?=
 =?utf-8?B?SkNocG5jc0tXUFpIK2FoSVBRK3N3dUhxcHJLTUthSXA0NHo0K2pTK1Y5OWcv?=
 =?utf-8?B?VHc0WjBOZ0FaVThKVzhoMmZoZWFvMi9nQ0dyc1grTnE0YWhpQUhmK3NLdXF6?=
 =?utf-8?B?NVBHbFp1M2ZRTWJQWWVRNWZIWFhHTTJDVndTaHJ1Sml4azRmQkhDVVBTNko0?=
 =?utf-8?B?TnZwTVUwQm9xRmRjYTlYT3prZWVBb05jeURPL0RHWk1GY1c4ZW5FK2JIbHpQ?=
 =?utf-8?B?ZWcwclVVNU9hbDRnbmE1OElSUHFwNkpZb0tKWjA0b3FIUWRsbjhxREpkVDN4?=
 =?utf-8?B?V003TkluYm5NVWZac21ocXVrUElTNGl2cENYUURKNUU3RU5DVU45NVIwTVpk?=
 =?utf-8?B?RDltOXBma3dqeE9KWGJITXR5Y2FZMHQ0NC9zT01OUldRK0dIU0hsd1JvYWpK?=
 =?utf-8?B?TFNVS0FUaXBuK2tGaGpweThzWVUxUXlEcUpvV09neDFyWnpUcnlBZm1wMzBx?=
 =?utf-8?B?dWFMN2tPaUJTQUw1VGxGZm1XaDR1bzVNd0w5YU1yaEhXWDdodkFpdUkycy9q?=
 =?utf-8?B?SnBzeXVndkprSThlSkN2OXQybmFYaEhacnVocTR4Mm8wVHhJYzd5K2RYWjNv?=
 =?utf-8?B?RC83a2RSNUQ1bDhocWJZSmQxaTVzWHhVVTBLYWJ0cDlmRElQU3N1VWlYM2JQ?=
 =?utf-8?B?ekUzczhRQVdIZHY0MXhYUVdZWEw3Wm5vV1Y5NThIT2JRenpkWmFiekF0RU9P?=
 =?utf-8?B?cGtCU29TVXVTNElHWlQ4dEZjZzVlMmRzTkc1VGs0Q3JUKzRxTGxlVi8wTDB2?=
 =?utf-8?B?cWJOcU94Sm11bk5GS1BpbGh5Z1ExcVN3NWlLYmN6RzdOMXFxSEZqK29iQ3FI?=
 =?utf-8?B?OGFtd1lpKzlhT0hSUzdvRmhieGV5T0NjajV1RlRsRTBFMGNsdUpzODlHUEZK?=
 =?utf-8?B?TFU1TGVGd0swWUsvTnNNZ2xiQTBubENlQktzVGZaVmJGVmZ1STNJY0UyNlVL?=
 =?utf-8?B?M2NGRlVKdnp3MWJIS2NkSmp6MWtnTTJpR2J0MlVTb1hqMS9oeS80UTJUR0xJ?=
 =?utf-8?B?RW1NbVUvSUpSWHQ2ZzdTd0ZYMFZPN0RoWDgzNkErMnpJZmg4VUVwQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYZPR06MB7920.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a452989b-9d83-4a13-9092-08df5cab2318
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 02:03:40.7314
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rUGdz7GSGjy+aO8nNVPILX627/JKa7lsBfB3CeMjveIlu4FQ5ugMsOf0HZDAaOcD5siAelRY+vqaeB4sUQK5hhIfhQ2RY7+qVId3uRj/yWc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR06MB6216
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_180350_730106_23B7DEC2 
X-CRM114-Status: UNSURE (   8.87  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBTdWJqZWN0OiBSZTogW1BBVENIIHYyXSBjbGs6IGFzcGVlZDogYXN0MjcwMDogRml4IG9ycGhh
bmVkIEJDTEsgYW5kIE1BQw0KPiBjbG9jayBnYXRlIHBhcmVudHMNCj4gDQo+IEhpIENvb3Blciwg
UnlhbiwNCj4gDQo+IEZvbGxvd2luZyB1cCBicmllZmx5IHNpbmNlIHdlIHNhdyBDb29wZXIgb24g
dGhlIHNwaTogYXNwZWVkIHRocmVhZDoNCj4gY291bGQgeW91IGNvbmZpcm0gd2hldGhlciBTQ1Uw
X0NMS19TRUwxWzIyOjIwXSAoMHgyODApIHNlbGVjdHMgTVBMTCAvICgoZGl2DQo+ICsgMSkgKiA0
KSAoZGl2aXNvcnMgNC4uMzIpIGZvciBiY2xrLWdhdGUgDQoNClllcy4gU0NVMCAweDI4MFsyMjoy
MF0gaXMgdGhlIFAtQnVzIEJDTEsgZGl2aWRlciwNCg0KDQphbmQgU0NVMV9DTEtfU1RPUFsxMDo4
XSBnYXRlDQo+IFNDVTFfQ0xLX01BQ0hDTEsgZm9yIE1BQzAvMS8yIG9uIEFTVDI3MDA/DQoNClll
cywgY29uZmlybWVkLiBTQ1UxX0NMS19TVE9QWzEwOjhdIGdhdGUgTUhDTEsgKFNDVTEgMHgyODBb
MzE6MjldLA0KIm1hY2hjbGsiIGluIHRoZSBkcml2ZXIpIGZvciBNQUMwLzEvMi4NCg0KPiBXZSBo
YXZlIGEgY2xlYW4gdjMgcmViYXNlZCBvbiBjbGstbmV4dCByZWFkeSB3aGVuZXZlciB5b3UnZCBs
aWtlIGl0IHBvc3RlZC4NCg0KWWVzLCBCb3RoIHN0YXJ0ZW1lbnQgaXMgDQo+IA0KPiBUaGFua3Ms
DQo+IE1vDQo=

