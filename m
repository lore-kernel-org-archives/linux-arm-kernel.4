Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856C8606A699
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 08:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ruw5cdgj;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=Ay81tsZ0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=42lcm3FhWEN3et10KkQDPhOaSF6ID3q+rtsHa2UkEIo=; b=Ruw5cdgjYe4avL4D3FRAjuTmjQ
	fuvD+m+9HWB2ii5Nv3Cenmt33Czz5lmfptSrgQTJwBJ3Y1xV9IAmco8+a72IrNJWSsGoXjrST2zrD
	NsDdEE38oPkeQxFWdktRlU87PUFQH7ne2i1ZCJASDVaMg4dF3VKjHny+64DAq7fCe+qRtrUhoGbp9
	X0gTVTdlvvXuPHAznIk+n3IlLg7DqT6uRoeBnKf0uQ8RBnPaSw6Xb7uimae1zOK8blgRSN0Be/gvL
	9CtUd8M8yT0yq9eWbp2oaB1Em5JH21Jia8VT3PyqDIe4G0kgbMj0vNzakPEIZ5iB8tyGJ/8Kjhpc4
	1jWsWP1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqgR-00000008WWe-4Bw0;
	Tue, 08 Dec 2026 08:36:24 +0000
Received: from mail-koreacentralazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c40f::1] helo=SLXP216CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaqgL-00000008WVE-3SJg;
	Tue, 08 Dec 2026 08:36:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kPfE5EQSRTa7Vbs0KTSBGo/tdWvL41V9npjNOOQQxr0O8DFTMGG3jgL/UZxVqz/KIgAYW6A/6q2B9OD06i4W51Y0MBGJYBRVrtbr0I3NM9Jc+G2fzdCbvn01Obslf6VHKI3IBLye/43Eip6K84WQZgOT3F/yhR2/HvcZBnRdgiwMs5bmm6eUbUOfu/56ljIU3GM6MqQDf0TiqcOMmuC/Hb/ifjZxNbsAdolIzSu95nm0fdFCzcPBV+f157PhZGeYN1ayM63tPAuGReTNW66g3NLSkrHMwIewtqqG+2aNDOd65K+6qeO/35Xjz691ijQOv1j+nZCDEWRNf9q/0w4anw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=42lcm3FhWEN3et10KkQDPhOaSF6ID3q+rtsHa2UkEIo=;
 b=HUsySpWPRDQp/RYoh/lSUVogZfCduCZxHYSd3IHyxjwH0bG5EVtnxjBUps8DwevKjwZHc45jfZBaN5qQaokFaPl27L3nOU7sfSLuJgWudl7ucqpWV/DsbpmXhpeTeLOv1y87+/8syUs1jy1ot3k5/xBn03CflOOmBC/SMMhBdkOY8XaM1ehZAQI9U7VIDnNobD0ZZipY0jk2YmBoP0VUpVxdvw0IkipZ9vPSp3ZLW2rgNakMOTAEBSz7uQNPVIhpgYIjfd8DPVo4PYCnrtAoELR2I7199S9CijPwst5APYiYPWqwVXE+qxv89B8qsRVWaKxpJ56LJqcHoR/ddzHdrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=42lcm3FhWEN3et10KkQDPhOaSF6ID3q+rtsHa2UkEIo=;
 b=Ay81tsZ0hLO/PJ3J5pSH/EXccmOcuSniuwq2SajeP12gPhCICbqF7PHoTlQx6rToNt+rGeA00KWM5/u8XND0R1ZFp7LubNrltEZZbbAj/2Xq9/ZSQw0vaJGmue/tzdSFTG2EhmMpuumD1Hpzx+pBgyG4ZCwJVTMDeHFZzWAtxnt+DMpTrO0cAOpa3hjoup/0pWYHX7aOJwIsemIJ9N6cVYE9BjHT5DOOX5hwYUTFLK1nwLCfnZb2nKeDVwEqdXdBUht5fkkp+um6x/IB3Dyi4hjgAkYnvzdVMuQGSi+xwDNpgdRGvofIXvWhp2Nj4x7u3Wqxd25ep1oz6zuYuLeY+w==
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM (2603:1096:101:1b9::8)
 by SE2P216MB2207.KORP216.PROD.OUTLOOK.COM (2603:1096:101:121::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 08:36:04 +0000
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232]) by SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:36:04 +0000
From: Nas Chung <nas.chung@chipsnmedia.com>
To: Detlev Casanova <detlev.casanova@collabora.com>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
	"kernel@collabora.com" <kernel@collabora.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, Christopher Healy
	<healych@amazon.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Nicolas
 Dufresne <nicolas.dufresne@collabora.com>, Benjamin Gaignard
	<benjamin.gaignard@collabora.com>, Philipp Zabel <p.zabel@pengutronix.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, Heiko Stuebner
	<heiko@sntech.de>
Subject: RE: [PATCH v5 0/6] media: Add fdinfo support for v4l2 drivers
Thread-Topic: [PATCH v5 0/6] media: Add fdinfo support for v4l2 drivers
Thread-Index: AQHdhmEF3lkSE2JDBky1p774ZFDzsrdSzj1g
Date: Tue, 8 Dec 2026 08:36:04 +0000
Message-ID: <SL2P216MB2441B767BC9FD3B5AB36BEC8FB562@SL2P216MB2441.KORP216.PROD.OUTLOOK.COM>
References: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
In-Reply-To: <20261207-v4l2-add-fdinfo-v5-0-635dab3d0e5b@collabora.com>
Accept-Language: en-US, ko-KR
Content-Language: ko-KR
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SL2P216MB2441:EE_|SE2P216MB2207:EE_
x-ms-office365-filtering-correlation-id: 14e27262-c52a-45d2-b55c-08df55064bdb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|38070700021|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261021121427099003|261021135927099003|261009223027099003|22082099003|18002099003;
x-microsoft-antispam-message-info: 2lU4ep4W27TiFaHHh6I5Glm2DyEP/fGQNXYkeG9ylLNnClpfq2DV7UjN77E4CK9wmjjS5pykZ4bOMLDTXLH/m3Bak37OAg2s7njauqvHGBuLms+0t89/5SD8UbjMER5L3Oo2H6o1NQIzfJ8d6fqP/bFH8h4EculYZk20eAP8xcGf8wJWCnAlIGJHnCvl6HWN+fbhp1hWwY2YscpyuHyGsotwCuxx3W56HRjSAIJ96q39S+6M5McKhs2PuP0iQAGodAErmamVZkwzd5H7BSF1PchlPrOSmx01d6k//k6wHJmFAwQQipVFC6T1UHEPbDFajgkr34xLYHycIdZNfhRrq8aSHByN4D7rEl5msIYK1u4ksh2SjrkXHaj7QHpxWjQ8t8/XKAG0Lv8o6iFOxzQ4MaFjO8G9jUBjNmsfCb/hAZKBINZSaaFFRxH4tMMI+3qaHmgsLyT3utFf/NNB2S68TSnO/qD44rlnQ3JrbeKMlzmHjwy8gX9R3iuSN5jnK7W25dkZRt8DgGT6Y/Ib90PFh4OHS9kxgz3ooVOdHbTw/cSK1MSbSlNNo+8l8fBx+lBA4eNeghjJZjRIMtWdXvmIB6rUt4I0fzOZ4ScXnCGl6zYVLXhjQweYlYDjAJ1iLHL2OsxI1m/yi3bjMVcxbSxh9VC4HJb1SJocWk0hkJ6rYquJzSGCkeQleqVCdgmC6fxygJzJGPwkC2SLhHiiORIUz8pD0AEujyj4bqwcTEvBtbw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SL2P216MB2441.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(38070700021)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021121427099003)(261021135927099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?F0DcEk/Mh03hr9ruq1R8tE2CUt7h958i1erJaFSSG89zXDsbPPekT98Kjg94?=
 =?us-ascii?Q?LCz+fvYd3od51eSO2qEdVoWqqSVT2h+DayvuUtLzfdNR1mKJEDpBY2A5gbgC?=
 =?us-ascii?Q?CvXks3jSdwvwlYBUDwf4kqBC5Fjl2+WeB57/GXOI6TrfdCHCV0Nm/IxzjRDC?=
 =?us-ascii?Q?0JHfZBxG0LmY9p0arcQUps/DzW0USNCmRVEnyK5PRbypOQ6whVELE+IvSrjP?=
 =?us-ascii?Q?CcGmUKliViqjRxGvXXgEQCNiHdfXjH6oJzn+fgd4ChRKsO8Tye1kBqesbHE/?=
 =?us-ascii?Q?JlDZn/EWQ1kiQ6BMaIEtlNS9pTNG4+iAvIQHy9m3CnTu8gYRr4AAbDuIlf4B?=
 =?us-ascii?Q?ar92eIfb7R39uAFlKaDbcA2CxfmK4N81aAY5f5cwtgaf4juxSKXlAK+t/BiG?=
 =?us-ascii?Q?y1Wslu2vVYQXyB4AsnLcJSIUB7B9TJ3nwO7jR2TWD6tU9MverAAWHvTStuWe?=
 =?us-ascii?Q?P3/ChNZ494KxjhHe+xB0gT2/7js9RggTvLJ4vuI1QcgL6XIGU7dSHNH1TyUu?=
 =?us-ascii?Q?53tn8BWGe6tJjMWzXWNhB+mSH7eU+iGSuSmiTlfMXXlz7amp0ypveo/Mz9j1?=
 =?us-ascii?Q?bkuHg1q4Y9iox5dyWOtPG7BaqI2hMGcokHVBQJl5GyRc3upSaFaF1nxcAVJJ?=
 =?us-ascii?Q?smuocVuCyH4dBli84U50BhPPh1EdZ/4KNffKENy/G5pU7vP8XTn7MMidAOoj?=
 =?us-ascii?Q?eC/xt8RtnDbC2K+NeevK36S5hn8xt4vHBJ0ehOCw19Gz32IVeGAF4LAyB3ZB?=
 =?us-ascii?Q?qAgH0K+ALYlOSSmayhpnVbZ3b0SdY90LpvjcZPQbnfNNJ3h0yKvyJ/FnTKPM?=
 =?us-ascii?Q?zc2bT55gYGVsM+h+Wp0aoZoElnB5fhF6yVG1A5iOksyhEfvoQidgTm/0oL5G?=
 =?us-ascii?Q?pSLIwOwosRseUtIoZBzg6fg9hhhIIDF9WksK9xj0xbi+507zax2DiIihwNOy?=
 =?us-ascii?Q?dyDA0HiLUJGMBf0UFZfwZBbt2+wF1S+x/krGdqjzlYHvVj8UyU0m3514XR+W?=
 =?us-ascii?Q?LxETJvokT+Ia5CMpqirp0NgM8eRs/qNFqHA1Qy+lewOKuYbeZ2LTifBOnq2X?=
 =?us-ascii?Q?J4anxJiUKvisuIsYy4ZGTSWRaT1HCmZO1op9wtrynKjjAQqNhagySCK7vL7l?=
 =?us-ascii?Q?VFMERBrfk63YPqjTKhAJBPzP3m/PFvngOk8PnVpmL+SqARIHtn8j1XakYbRs?=
 =?us-ascii?Q?UWzJIZXrToF1SxjdHVUuQ1hKhEwFpFWnE2UWN74OGSBD9QzY75pf+l1sdUIo?=
 =?us-ascii?Q?5qGpYzymLYaRO0tfzuyYlpiXjzum0a6xCQA5jNVH8BkvDYhZHpNzPnnQ+s0R?=
 =?us-ascii?Q?YfnY0V+mySl5IH2XaAT+f1WVfH1AnmX1fjCMirK6UOTiQTwU+MJWZ5MEBZWc?=
 =?us-ascii?Q?QVfZgb3be4YBPXBUnYjCcIqpVOjm2hWUCf2JV1kh9kd+a8RcvxoW5hl/JmBp?=
 =?us-ascii?Q?dTgdDY0dDKxIS7NkHse0C+QH6B5iU4Kvl+G6TqVtzgUKiifZoKBjTTbkXe/7?=
 =?us-ascii?Q?r4bkm7efDYpBqROGGKS54rdQfo2+Whl2ieJT63qKm5lmhSdETLyKrQeKoEnM?=
 =?us-ascii?Q?mppSDkhyqyVippA2BTlZRtvhoFUrHNsjfXUnzKvwviDX2qpJkm/uAX/5TVSA?=
 =?us-ascii?Q?V9D4T8+eYnQ5gc7IK1Outpl6YrgGuy04tU7ayiHNdy00t5d7NDvD7HLZ2BJN?=
 =?us-ascii?Q?u/Ps9K07y/3XhsC87p6DSLe9qMyj966y+dpcghsK1I4VK8ANCg1Bbmd2ZyaM?=
 =?us-ascii?Q?3sLJUuSiCw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 14e27262-c52a-45d2-b55c-08df55064bdb
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 08:36:04.0248
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: f+sQ8eL6xzv/qH4rSGLzPIbM1c/3wcsMoFdkO2c/OF8mRQ5GG+jPaVUo3iXTZn4bxMsKXUwBXnLaDCbFdXnT/lu1E9F0dzdSt+2MxrEKU0I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE2P216MB2207
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_003620_677099_CC8D3278 
X-CRM114-Status: UNSURE (   7.45  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Detlev.

>-----Original Message-----
>From: Detlev Casanova <detlev.casanova@collabora.com>
>Sent: Tuesday, December 8, 2026 12:38 AM
>To: Mauro Carvalho Chehab <mchehab@kernel.org>; Nicolas Dufresne
><nicolas.dufresne@collabora.com>; Benjamin Gaignard
><benjamin.gaignard@collabora.com>; Philipp Zabel <p.zabel@pengutronix.de>;
>Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>; Heiko Stuebner
><heiko@sntech.de>
>Cc: linux-media@vger.kernel.org; linux-kernel@vger.kernel.org; linux-
>rockchip@lists.infradead.org; kernel@collabora.com; Detlev Casanova
><detlev.casanova@collabora.com>; linux-arm-kernel@lists.infradead.org;
>Christopher Healy <healych@amazon.com>
>Subject: [PATCH v5 0/6] media: Add fdinfo support for v4l2 drivers
>
>fdinfo is useful to poll information from the driver.

I ported the wave6 stateful codec driver to this interface after
adding V4L2_DRIVER_TYPE_STATEFUL_DECODER and
V4L2_DRIVER_TYPE_STATEFUL_ENCODER, and it works as expected.
Tested on an i.MX95 EVK.

For what it's worth:

Tested-by: Nas Chung <nas.chung@chipsnmedia.com>

Thanks.
Nas.

