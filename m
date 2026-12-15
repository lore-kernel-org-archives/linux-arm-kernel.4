Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085AD606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 02:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X4f7EXMP;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=sCVJZ/3r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OTEstRQsFokgwLZRfg9+F7wvTlNTuzAwdl10q+h1AzE=; b=X4f7EXMPzWvwffXt38VCIy0WS3
	9CiiIADVQUiTMsZ4IVLNRifv0c2RSWzoypTbMACX+pLFj3dVbj7iI/PptN1S1d+hSaqMf8jD2Xeu8
	BEcfbfVmJD0HOGwYVtAJ9NNOttk9MWUPcWY9sWyRPMwU9ThyOX4PAcAX2QC/c4kC5YyYooqsfduAS
	bKqZhJtTODVK/aEPfs9CVBeYW/Rmaj3taDIHL3zSW1HkYsI6vHx8dz18XpyG/7cgd6NNli5le6125
	qfxuzTpKxnJaj1NirRGfaueVzTfdFHCfVCbtoBiHQgphY0CYX3VTNk4aSVUn+c7F22sJJGrZihudD
	tBKuirrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIaj-00000009Tqi-3vaF;
	Tue, 15 Dec 2026 02:48:37 +0000
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIah-00000009Tq5-1xYX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 02:48:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hZZz4ZuKMHsB2ZstF2cfdF7OP2Zjqh8iJYw5vHWNniO14hrTCH8v/7bU7DuGPMU9g7zic6quFAoM8Bl76uvpgTF+3modZ7lZEQWXNHuNE1DvAQORfwLIMYCJQ01xxLzQBymCgL93IhwJIX8Z24SgCFOTM3ZS2cdxmFvsmzNNYA7n0JXPVuZ+0cFYXji9BRliYhCssUyHOE/BRwmh170CpQNX0AnO5phdpGqlwcAgw9+OFxbcpGzDk260MteRMlJnqkrlqM+fh0gf6eZuR9oYl4YRUqCqU3Fztr/uIsU8uDw8V1rPC7IXM283NNfmQPEWsgxiV75QJBW5RA9rJAlSdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OTEstRQsFokgwLZRfg9+F7wvTlNTuzAwdl10q+h1AzE=;
 b=LgdGwxYzEQz5tQIK5+rGGCmwO5VOKB271zcQlOhoAzyjDKgx8VyKymQdEXU+eXeZpicy9vuMowr5Px+MgeBsH1X47gHJh0e99fATRc7ZXPVXF0FCFemdrxdCNo7E0WZQhSk9kMWztoWcCnkwPntOHejmZbUIkuEcPYtBRKu+GnxznETCjeGfuHDEzwrg7cB4lmGh4gjH1Tg6qJeDHfh0yNalqiTRJ1bRPPTSjavJ1jyAeDP/+yn7DfxTkB4O/UjsxyczbHboyq6Lp693CT0bHiFt7xSapAt4r9weH+KnQZ1bJSO8WUgNU1DwsChMt2EEeFjuB7XdJg/wvrrygbPTJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OTEstRQsFokgwLZRfg9+F7wvTlNTuzAwdl10q+h1AzE=;
 b=sCVJZ/3roA/c24N7V/MExZet3B1FlRMrWmCoVD1tstIIuXc5cCmqLICjpDxwsy2Ax36D3IuEaSSdNB6MbzkMqHD3lXFbaCRUlp0lqcwU6z3bQqB3PUj0ZC52hszukUjTgu+b/YLH3blmwL6rV7mue0naHhU39sKBk0do1YuQj6NEYh8m5hKDd0H5W6c/XuiCJnJvN0yxg1K4Dk8fDkLgn+kRkV17H/y/8s+euSXtpEFRJLm4q7zuVBioEzUY7wUMzbUiXjl7Ge8sqWsnDrxTBqNMu7nVgs54DM5Po8RYyelbAvGCbJlek0b8ORZBp0h6z4eGe6WLWiufLDOJGGxYnA==
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com (2603:1096:405:24::8)
 by TYZPR06MB5004.apcprd06.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 02:48:21 +0000
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9]) by TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9%5]) with mapi id 15.21.0731.004; Tue, 15 Dec 2026
 02:48:19 +0000
From: Ryan Chen <ryan_chen@aspeedtech.com>
To: Borislav Petkov <bp@alien8.de>
CC: Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Tony Luck <tony.luck@intel.com>, Billy Tsai
	<billy_tsai@aspeedtech.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-edac@vger.kernel.org"
	<linux-edac@vger.kernel.org>
Subject: RE: [PATCH v10] EDAC/aspeed: Add AST2700 support
Thread-Topic: [PATCH v10] EDAC/aspeed: Add AST2700 support
Thread-Index: AQHdjDmY3/Smk2+eHk2jOsLiNwirFLddY7CAgAABB1A=
Date: Tue, 15 Dec 2026 02:48:19 +0000
Message-ID: <TYZPR06MB7920C8162D14DC7BE67471F7F25F2@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <20261215-edac-v10-1-6cc6b1ed3f41@aspeedtech.com>
 <20261215024331.GCayCpUwda97K2WjVz@fat_crate.local>
In-Reply-To: <20261215024331.GCayCpUwda97K2WjVz@fat_crate.local>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: TYZPR06MB7920:EE_|TYZPR06MB5004:EE_
x-ms-publictraffictype: Email
client-request-id: ed82ef8f-6c51-423d-a355-d1f113e3281b
request-id: e051084d-4daa-4c3f-69b7-08df5a55e04c
x-ms-office365-filtering-correlation-id: e051084d-4daa-4c3f-69b7-08df5a55e04c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|261021121427099003|261022075727099003|261026121527099003|3023799007|38070700021|18002099003|22082099003|56012099006|261009223027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: Tj12dy3Ej0YYCrUZkdNRQyhnAtgZqrjzDdzlJCu1HAQmPUG+QTZ6JMNFgNsFnU9WneEI5KhPi5B0pJjL2FknRKhqb0U6D5kBQcc2wnbAUFj22cqwCiEQJmX3ob16X4JFLDl9RbZoHyY8KQu0BJw4QdwzUDNVK2tL9hC3emYzgdlHSqORS+hmCr5ERlIJ5uucmu1+93l3caLzkSehGMM/MU11lWf43cOQjz2p9Y+3vBt0ODqQ2v71wdzJAkSNf6ULZAKI0fNUktXuCcfezzBKn3906SCpK/+wjgMnf3m7eQu4O+ZOQxw50UBih+jF5Kj1PMSG1wZgH+kfWm6fRQ6nLL+PKbdGeLYM0/6PhvQePgrjYWnUkHr+Q1pcOVxOTiU7C4XfGwamfYoIGUeNeDq50gFMkb0W6hQH2iCicwWxZbp5j/CXLqL3FJS5b4wMgUZYtjlUs3spUqDindcsix/yFzwpP7GKH7XvEyHUZ4YfU+pvDqdU9jhAlGHPxjkwdF45w08HEymdZ4cdmMrTF6P9cJOQiwsCBumd4vUYTxC8v9c2Q/z6fMsncktJ03RyzsDMVu4ghOB5XFabSS65n5td+E2dNO8BjYMB2DLzxHQ2qwA0Fq5BjUro/WPsdKmtf8u9FW4ZDyZYqEThwAa8hhf64rFzjaaS/8irndnk3K3mlwG+GOaR5hgFlMdPCxNZ5cmZ
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(261021121427099003)(261022075727099003)(261026121527099003)(3023799007)(38070700021)(18002099003)(22082099003)(56012099006)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?b1dmVGdTcmoxUWp1dlh2Q3JtNWlBMkE5cGZIeW1GaTgzckFNSHNNTkFQQk5s?=
 =?utf-8?B?K3VEemgyWi91aDlqQmdlQTJ5dUxvQnpLS0doaW9KZEFQbTQxSFd5NHo3ZTVh?=
 =?utf-8?B?dG5Kb2g3SWVoVUljTU9xTEw5a3p2dW5GMVl1eXBGQ2t5bGFKcFh2b2Nmd21Y?=
 =?utf-8?B?K2dOL2cvYkd3MGlza210ME1Hb2sxUmFDOWRUeWJXNHd1WmkxV1NZQU9Kem5P?=
 =?utf-8?B?a0tOdnJ1N0VpUU5RZXF2Y3FXNU4yR1l3NVRiazRWS3Q4WjRwNFBJSEdwejVK?=
 =?utf-8?B?Ti9TZVhTOXlWNU1OcmxRUko4a2EyYStseFFFWlhaYWJ5LzBRL0xaNFF2NGlZ?=
 =?utf-8?B?TTNkdkdBQVNJWmlXamZWOGgveFBGWTZiZWwvQmxNbnZna05mSDJUdWdaMG5r?=
 =?utf-8?B?NFQ1czk5bUs1SkhiRHo0QnRUTFcxdVpuc0JOM1VzdlhKNUs0MVNpbkpoSkNo?=
 =?utf-8?B?cm5LQXV1cldJVUFXc1ZKNXRrUVMvRnFjWWFXd3ZwM0ZlTjNnV0ZqNmcxTE50?=
 =?utf-8?B?ZmFUcExCcHhHVlZNM3dpYytHSTVzMWVITEVpYlRROUN2YmVCRGRybFFGcTlE?=
 =?utf-8?B?b1VyaExhd2hTUmVxV0krRit4OTlZZTJReG5QemFsTm9IZ3Q5cE5QRmd5ZFAr?=
 =?utf-8?B?VGVraFAxUFNmaGkzZDRQYlNVc0JJNHdrNlp4MnRVTnVrOEVPeGdFVVRVcXBt?=
 =?utf-8?B?ektVcDRGanVzQjVKU1A2WlhjK0VZbkMramxMRXo5WE8xNXQyd3JyRWpOTUJj?=
 =?utf-8?B?Nmx6dWpzZmlQUGZGRnlnZ2RtamVVUXZ3TmRKbk1QZFVVRDBzUU5KZ2xZbDkv?=
 =?utf-8?B?dENadzBXeFVvZzNjT2VpOG9EdlhiLzF1bTgrakdFODJNUjIwK2hrU1ZhUmNn?=
 =?utf-8?B?dEh4a1VHc3lRa2M4M3ExYXVnMnpmQUxzVlh6L3dsV1dHblpWTDIyTmZhV3Zt?=
 =?utf-8?B?S0lJeUx6bEFkb3NJMHFMeEYydG1TdzF4elJNWFJQbUVrNXM4VXdLWlZTNFR0?=
 =?utf-8?B?THpUaW5JVExsanlicXBsN2dXZGpKN2tUOFlzMnZhUlpzekQ5MFU2MFFZOGhq?=
 =?utf-8?B?RHJGTWNBTGgzSGNwZHM2bUdubHFrc3J1ZHkwVC93Q1UrSUpjQXQxem9YUWsr?=
 =?utf-8?B?dURjQ0VSRlR3RUhvREVIMGR2WkVYbm9kK2Z4MGdaU0pqRTRZekovYUdKNlds?=
 =?utf-8?B?T3c3Qi94anJzKytqei90ZUorOER1aHBrLzlWZEVVclNWT0Vvd0l2OWt2MXY4?=
 =?utf-8?B?eERnMnByTzRYWHZUbUpMYVRBM0Nhd055MW1HeTFhczNSYjJHT0U0bjU2ZVVR?=
 =?utf-8?B?MUZTM1IzM056VUp3dlFZT3dkR2xXb0UrdmJOTExsKzRPandVb3R1TGZEbGtB?=
 =?utf-8?B?bExxOGo4VmR1NWhNMS9TRFI4cGVoT1QyT2t6VnFpQmE1U2RKVnYzc3l3NTE0?=
 =?utf-8?B?ZXJrMTlxMDg5cGtQTHo5QVUxenhtTFlUR09uQmZUN3NZTzZDb3ZQeG1vM1R0?=
 =?utf-8?B?cWZYZGZ3dlUzZjBmRmcveHkvTkxoWjVXOXA2UkxnRHhLRHBMTmdSM21yMk1T?=
 =?utf-8?B?eWd2Z1lPMDBLa3B4TzlVWkhYYklMLzR3ZGFUUGV6a2ZCQ21QTUUwbUhOb0h1?=
 =?utf-8?B?NEFocGw5VGZKSzF5MVVVdVRsKzBBNTBFZjBqSGxSZWErczg3MzNmZEYvSTVp?=
 =?utf-8?B?OFlZeENFQ3h1MlJQaE5OTmpxcnlmNnExSkZPdThqRFluSVdtVGFmWDFiSDdn?=
 =?utf-8?B?cmZvTFh2VzIwTThhbGt1NnBibEljZjJnaTFub2xUL28xYjArQ01UZjNOeUtN?=
 =?utf-8?B?QXcxWUgxeU5BVWZqMWFMc0UxbkJZa0VXaUNRdjQ3SGlOSVRpRU5vNXpIcW5N?=
 =?utf-8?B?eitab0J2aUEzc1l5Qkd2VEMrbityVC9CNElFWFhWcmd6UFE3TnVSbUZsSHdu?=
 =?utf-8?B?clBGcm5wWFoyOERDdk5qTXQzVEZ0Q25YT0xKMXdIb1F4S1RibGNrU2NuVHpr?=
 =?utf-8?B?U0JhY3UwVkVob2M3T2ZrZllJenFybnFzdUIwcXE1c3Y5ZHQ2RlF0eGREald6?=
 =?utf-8?B?MGJRZ0ZLTzVyREdCZWZCN2J0WjE1UTZVWFFsVGU2VnBuSFRlOCtLRUs3WHdZ?=
 =?utf-8?B?cGJtbUFiNjJQLy9waU83cWl5QytxSTJmaVRaL3EzMGoxQTlJOWdRSm9GMEcw?=
 =?utf-8?B?RG9GMFAvU2d1eC9oc2NiMnMrbWhhZDdQTDJIenZlQlBMdlNEZG54ZVN6UkVV?=
 =?utf-8?B?NFF3R0lHY05Xc05WM2NkS2xscEdMQ0ZKNmk3a2R2WGFIUDJWUlkwRHI3Vi9Q?=
 =?utf-8?B?eTVzMzhRTkpIZXNGeHR5SkdxdGdaYVVNTWdxUkhXR0lsSCtpZUNPdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYZPR06MB7920.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e051084d-4daa-4c3f-69b7-08df5a55e04c
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 02:48:19.0996
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e8BVvV5FhPjW8+BVfXLlGlcnQlwtuYezYz9ThLZH0tjTYJjQ0V7YJAMucU84xDXTgGUKmfnt2YA7hQZnhNuYhXsg69BWBVp245AfMtupnwo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR06MB5004
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_184835_708502_51D3190B 
X-CRM114-Status: GOOD (  13.77  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBTdWJqZWN0OiBSZTogW1BBVENIIHYxMF0gRURBQy9hc3BlZWQ6IEFkZCBBU1QyNzAwIHN1cHBv
cnQNCj4gDQo+IE9uIFR1ZSwgRGVjIDE1LCAyMDI2IGF0IDEwOjExOjIxQU0gKzA4MDAsIFJ5YW4g
Q2hlbiB3cm90ZToNCj4gPiBBZGQgc3VwcG9ydCBmb3IgdGhlIG1lbW9yeSBjb250cm9sbGVyIGlu
IHRoZSBBc3BlZWQgQVNUMjcwMC4NCj4gPg0KPiA+IFVubWFzayBvbmx5IHRoZSBFQ0MgaW50ZXJy
dXB0cyBhbmQgbWFzayBldmVyeXRoaW5nIGVsc2UsIHJhdGhlciB0aGFuDQo+ID4gdHJ1c3Qgd2hh
dGV2ZXIgbWFzayB3YXMgbGVmdCBzZXQsIHNpbmNlIHRoZSBkcml2ZXIgZG9lc24ndCBoYW5kbGUg
dGhlDQo+ID4gb3RoZXIgZXZlbnRzIG9uIHRoYXQgbGluZS4NCj4gPg0KPiA+IFNpZ25lZC1vZmYt
Ynk6IFJ5YW4gQ2hlbiA8cnlhbl9jaGVuQGFzcGVlZHRlY2guY29tPg0KPiANCj4gT2ssIGFwcGxp
ZWQsIGl0IGxvb2tzIGxpa2Ugd2UncmUgYWxsIHNldC4NCj4gDQo+IFRoeC4NCj4gDQpUaGFua3Mg
YSBsb3QuIA0KQXBwcmVjaWF0ZSB5b3VyIGFsbCBoZWxwZnVsIGluc3RydWN0aW9uLj4gLS0NCg0K
PiBSZWdhcmRzL0dydXNzLA0KPiAgICAgQm9yaXMuDQo+IA0KPiBodHRwczovL3Blb3BsZS5rZXJu
ZWwub3JnL3RnbHgvbm90ZXMtYWJvdXQtbmV0aXF1ZXR0ZQ0K

