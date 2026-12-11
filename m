Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC80606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VCMj6IF5;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=cVdNpYJC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2LYAOg9hp1AbJ9cTt2oZzNeS5cIlTlH3lDLglVbFX8I=; b=VCMj6IF5krZ5D7JAHu64tUyuWp
	O87HIUaS6QPoXma1Fv1iGRXqKHUGGj5XCTdPWPoZMCWBQXDKUNle6bI0MHytaC6Joar6EEMlvB/rt
	v/ufzeL3I1JQ+zxLa1GDPWs6XOY2E/qN7eD2YZMkLskDVrCIFD1DcFP2kerlyQq3sj3bkKHl+4rpe
	gWzaopSSnprmuMTp/UIRXAXCTuf6nSBCXCuWEW+FalyE/6ilFZYMba6uUoIular02utn4eq90YxgB
	Qb+F+09BJd4SfDS3ej0PvwzsEGK269bmwCbdzcRRZLIt57azumn+9jwqVJlS8OpYp1vB/loeMZ8ow
	1PXcTduQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbveX-000000001cW-1lZ3;
	Fri, 11 Dec 2026 08:06:53 +0000
Received: from mail-koreasouthazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c410::1] helo=PUWP216CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbveT-000000001aX-3CaK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:06:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Zp05t1BI0WVrfG5Dfp1H93EUJ4lAEo+RiqSFLzDaRleInWvW+4GVeKEewT4uAvVO+v82j+Omsm1/znaR1vmkcBHvIIFMS38PtarL1vA8ZQHVUOchpu0tsrsVc5y98zW2givmyjoGtPtggRTIJ1/GC4AwH1GH9SuvS8IfyR9ecXZi6giyaje9hAx8kk+/mLGv9caFjvYqM+FtTxx17KUdxB8Cnai7QeYJ4DDJniufAFa6CQo10I/YUahKCL6/bgB78rhEKrbeF9Q46J1ylFn9F6oR+Lvvc3s8blzPnbB8qaWPUEXxSD3MShgXRXywIICrgB7MZ3ZazgPuCBgIxx1+kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2LYAOg9hp1AbJ9cTt2oZzNeS5cIlTlH3lDLglVbFX8I=;
 b=EjCUiOAngJh3WjOKIGO5MXFLqcnVCd/OedUlM5AsIIaniJtPSEF/QjtMszaZin//sY1kSapLjsdABvkLBAtIQBAXQIR444lJS8tp30kfAivmmksjwcTG4X+n9n0bL0wqP61JQejFKC6MCAfWMrGyz/E2yOrhFSBh5NlVHYpQ7clOnY5VW1hUBCFy6NX+6oMqJE6iRusuW7gxxj/EdORpQ1lbu8SeIzY9ckha0ZS5ZDbEOpqTgW3IACWUDjW4P8zUFvwe1iA3AwtdIR1rq0H/2ZhkdA1wnJu+MgkKaAQDRG5B2OAmYDXN/W2+VtSKTBFhrpRuaqk+XG8I6MX92aCcwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2LYAOg9hp1AbJ9cTt2oZzNeS5cIlTlH3lDLglVbFX8I=;
 b=cVdNpYJCC/pYD9zCpVL0qEzMAifpbEh67UIaho4WL2+cIeqQXTsOVJz40dCDMNSLXsa/3sLqcU+F6EOnn588KfH4y9MY17EkXfZuOZ6kaEeWE8RV1/UzvUf04JfscvCxz6S4yWK4mDnq75LeJR3mEuLUVIH2lsUcSqYcfE6nlyBou7l3l3DD/vG/6fjcSRopDbj7GnX6CfNd0wdGVA8EnXhdG32dgBSoVXMOnctHMqeFKUIDRioLEv1HK8HYqcRKG0Js2URHeXcLI3VYSMn/DO41sU7WSIVQeyIIsihmnPkE555EOxbXNambVdZCS3abpBmTtpqH3JR4+2EMbduGGA==
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM (2603:1096:101:1b9::8)
 by PU4P216MB1238.KORP216.PROD.OUTLOOK.COM (2603:1096:301:aa::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 08:06:38 +0000
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232]) by SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232%2]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 08:06:37 +0000
From: Nas Chung <nas.chung@chipsnmedia.com>
To: Frank Li <Frank.li@oss.nxp.com>
CC: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil
	<hverkuil@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Frank Li
	<Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	"linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, Fabio Estevam <festevam@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, Ming Qian <ming.qian@oss.nxp.com>, Marek
 Vasut <marek.vasut@mailbox.org>, "jackson.lee" <jackson.lee@chipsnmedia.com>,
	"lafley.kim" <lafley.kim@chipsnmedia.com>
Subject: RE: [PATCH v9 03/11] media: chips-media: wave6: Add Wave6 core driver
Thread-Topic: [PATCH v9 03/11] media: chips-media: wave6: Add Wave6 core
 driver
Thread-Index: AQHdhq0tREdYpQaN6UO2uNA7a0ierLdTTbmAgAQw1cA=
Date: Fri, 11 Dec 2026 08:06:37 +0000
Message-ID: <SL2P216MB2441FE93FF9D948E1659F9D5FB532@SL2P216MB2441.KORP216.PROD.OUTLOOK.COM>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <444b6643ebb9e086be6a0d78ee3f22e614363aa5.1796632836.git.nas.chung@chipsnmedia.com>
 <axgqGxHgdHtqtTYW@SMW015318>
In-Reply-To: <axgqGxHgdHtqtTYW@SMW015318>
Accept-Language: en-US, ko-KR
Content-Language: ko-KR
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SL2P216MB2441:EE_|PU4P216MB1238:EE_
x-ms-office365-filtering-correlation-id: bc0cb841-9e07-4d36-e213-08df575dae40
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|56012099006|4143699003|18002099003|22082099003|261026121527099003|261022075727099003|261021135927099003|261102123227099003|261009223027099003|261021121427099003|10067099003|38070700021;
x-microsoft-antispam-message-info: BXLcZbwiuoJZfr1rxg6Cq536Q1Tvr25YZjI2WuQbaCDykBMb6LaOKVX8Z35idq0/D+r/2T6qdGff0Rg72MRQctK1PJ8vYriFp4zCmsn+5m4ELY6kxnGNDwWlSik7kn1cxmAVsscMSsVkARuisWYXtGcUTn5OnuPSBsFZf08L0ln0gdZED6+PX8fqSrry9CjX/Et0H5HoYRjiHDlIvoz6haoZ3v0vrhDnrzrw0evpA2US8fE9zUegW+n95YiTSaEqTMiHhfJePlLwNEcCUXGDCE1heIGHh7LfIpA+ECyyz3TKF08ao4A9ApgUra3SYFsGioMR2UZIj5TI0jQ0mB5FQj/vsCH+FlnJq8dm0NTzgWBpFED3louO6GXnbFws7FHGLezCmau+4g/+90szMG1maV4NiQzfN+hNB0sHRNMjHhqk51Tdl6/kZEiWFVVcFJgdlpu8PxT2U5PMkuxhXNc36eou7hIXsA42Jg/y6q1aBwQbMFLZBzwpbEYL+afqvVBXZnEE+nVSlFnSFlVkdG7qMRk/9SSE5uzRy6EIntrf+37YyeB1KdMgeIsF1b+dtwggnRv8nUtzjkl5Y1v9RZVL55DMlHlAikbQ5nAsvrlrb8JL6a8diumYKRXYXp/gUGhgMfDCIG+P6QGPkCZInihOCvKjYZgBBDFPTRmvsy6raWTko61eMwKN7qth/AeGFdD7K+OmGvDbzkV2zg3s+wsaQfmqEq0YKQ8vCoREh8jSc5U=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SL2P216MB2441.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(56012099006)(4143699003)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(261021135927099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?9Z3pW9OjsEm2hu1Xy+5KOuQ7zGvtJVQ/+dyvWM4KgAzBTwzifqAQjLqTw8lE?=
 =?us-ascii?Q?uYgzioISdA5eYhoWCzawHXIivRA9y4VmiVoEinMh2Jr9+lWjKMgjecjAeXNb?=
 =?us-ascii?Q?dX0YWM1XV/noTlevYZ9WOQD/U6jidm22fGoRzGOOVtxgeVvBCaLd1hODzBgj?=
 =?us-ascii?Q?UFaXgdPIN+sQJ4ydWSPXYC5+FmsG0D9+VTBw1bjmoZi9MrAgDvRfnOTD70yF?=
 =?us-ascii?Q?xzH76MHT38/YyLP0Kz14N3ugx7wQT5dE+LHdhXj+E6YFl3x4LkHNwYHr5/LO?=
 =?us-ascii?Q?38ymiOyIYaXFsQE7qziF6ow9FWt7LuO30Ghxy6tF1KgM86mv6hW+E6W92FvW?=
 =?us-ascii?Q?gds+mqr5mafPHZSwAVxIBFCOGi4+eH0D8yxtvGrbUsRw1RMPd/DYwGl/JMlp?=
 =?us-ascii?Q?vxj0JuiGCfDOA2HCAjyzPc2+EzQi/TDcjGIvLdfrqeXjLs4N5ZDZuGzCQ6Dm?=
 =?us-ascii?Q?XX+LTgSalYlFCNKRQfXkPZ9dIFR5jXuayO+Y56OlOFrgNqoRqCn48Okb0KVR?=
 =?us-ascii?Q?DfDvTzEorEHqQGqBKd704B81fJVm38Iz5ThAig7e2ItsBN42n3ruajKGfdD7?=
 =?us-ascii?Q?wDlrOT9L20XEfwwivTiKtlPC6sOf0gQGt4acXs6smxG0JHqjSZDWRxNNWcJK?=
 =?us-ascii?Q?hXUz2MjurWwzZcvQRHNav3pxAXXjoRDDUCy5fU89y2vB46H5/a8QyoWY4cVA?=
 =?us-ascii?Q?nZ1XnKf/8cT+pzehb15RYnBM54zLPBgKRojPsf31c9E5i7Oy+BOYcaM+t75Z?=
 =?us-ascii?Q?X2iqq146cVZaWHiE2YYRXQXwCM+k3I6VIuLAXV7ZLShy2BielT/hcIE7Ye1Z?=
 =?us-ascii?Q?yaSpaFj8y0f3My5hQcJfuva9h688IJFYPbI0Tr5eLtlhyPhXsZnbY9VHbA2S?=
 =?us-ascii?Q?IdErLd7YCWt2erm2zq9hK/12VMJXUIWTzghDUKUvxtXGCSgzrtxzKSZvqE3f?=
 =?us-ascii?Q?csiesZ73AIF/piVUmR3Dwwbpw1Cpd5mpYge/oWHhB45S6tpGt9WYkOZ1o5Df?=
 =?us-ascii?Q?o5fkaRig0wX5Flqjm1KUwFWh8QjjWvd+yK2qHOpsNP8tq8NsFHzoRbx+1KCe?=
 =?us-ascii?Q?qSJqDq5O4aDCKEwkMiujuEE07DGVLxowOGdKxwdscUOLGI4mSxYTwfY3m8dH?=
 =?us-ascii?Q?IpuyaN5rLHBjO/JBi1VRQZa/snbpvo+xcFILviTkXwe6yGhh3o4A8qxaw+2a?=
 =?us-ascii?Q?EgHor8LZ89uhmLHTxwbk2jJpPxY+fTMdF+lqwtIBU/gNZIXhu+tGZ2gXAv5h?=
 =?us-ascii?Q?6H7skJnZUw21vPTFfeHWpcNq/DbdEx0a26XObJ9voEP6LrcRi7xIt1xJuBEQ?=
 =?us-ascii?Q?0BMGAsXBieInKZ7Hv/uhIG9DChyTUDwQ2vWoFPqjIt+bTpcAMdRCK8yUEnCW?=
 =?us-ascii?Q?UtvH+xhCvm3q+1+Qfer8DZu2+pPVcSn0IIbE4CaqyLTstiFOoiYCk+YmjZyx?=
 =?us-ascii?Q?CljDbNpauDY8gW/sAHyvj4gObnDuE4vOw7uVgtUK/jqcItuB5oVdbPQXk8P6?=
 =?us-ascii?Q?UV7b6llsHnzAlXEA+ApzO/1HTM+yPyFXJdZnYGGHDV/1+2ZP2RG+CGP5y0r9?=
 =?us-ascii?Q?DGd64MUEPvr4RjABhm7dhatnUZVnZe7UPsnOqtzZWlFM5NPMMQv1MMmtSKbk?=
 =?us-ascii?Q?guPsNuYTIZrNKFxlsUrLlg+eStZyNPKd2xycnaeCS8+trOHurIPIs/Dy9UOJ?=
 =?us-ascii?Q?aqrHSYkA/i/RjdjFIigpgeEQ7AmGG2G/cj0oX7SfdUhflMfNE9eCiMicE2aU?=
 =?us-ascii?Q?6UHqH1JwjA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: bc0cb841-9e07-4d36-e213-08df575dae40
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 08:06:37.6699
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BCJ7hI/lBOMH10P5GBSe3Q8UCIqZ7R2eaoSfmocR7vEmEMzUANnZCVeg1/aaKUuR6d8AWIMvyFsH84sjmBpHVkdgH9S8dwCG0vilyPY34iU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PU4P216MB1238
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_000650_137753_A145710E 
X-CRM114-Status: GOOD (  13.98  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Frank.

> -----Original Message-----
> From: Frank Li <Frank.li@oss.nxp.com>
> Sent: Wednesday, December 9, 2026 1:03 AM
> To: Nas Chung <nas.chung@chipsnmedia.com>
> Cc: Mauro Carvalho Chehab <mchehab@kernel.org>; Hans Verkuil
> <hverkuil@kernel.org>; Rob Herring <robh@kernel.org>; Krzysztof Kozlowski
> <krzk+dt@kernel.org>; Conor Dooley <conor+dt@kernel.org>; Frank Li
> <Frank.Li@nxp.com>; Sascha Hauer <s.hauer@pengutronix.de>; linux-
> media@vger.kernel.org; devicetree@vger.kernel.org; linux-
> kernel@vger.kernel.org; imx@lists.linux.dev; linux-arm-
> kernel@lists.infradead.org; Fabio Estevam <festevam@gmail.com>;
> Pengutronix Kernel Team <kernel@pengutronix.de>; Nicolas Dufresne
> <nicolas.dufresne@collabora.com>; Ming Qian <ming.qian@oss.nxp.com>; Mare=
k
> Vasut <marek.vasut@mailbox.org>; jackson.lee <jackson.lee@chipsnmedia.com=
>;
> lafley.kim <lafley.kim@chipsnmedia.com>
> Subject: Re: [PATCH v9 03/11] media: chips-media: wave6: Add Wave6 core
> driver
>=20

...

> > +static int wave6_vpu_core_runtime_suspend(struct device *dev)
> > +{
> > +	struct vpu_core_device *core =3D dev_get_drvdata(dev);
> > +
> > +	if (WARN_ON(!core))
> > +		return -ENODEV;
> > +
> > +	if (core->vpu_held) {
>=20
> why not check active_count? so needn't vpu_held

active_count alone is not enough. It can differ from the reference
when power/control is used. Two cases on i.MX95.

1. decode, "on", close, "auto". The core suspends with
active_count 0, so the put is skipped and the VPU stays powered.

2. "on" while another core decodes, then decode, "auto", close.
The core suspends with active_count 1 but no reference, so the
put drops the other core's reference.

Still, based on your suggestion, I think both fields can be removed. Call
wave6_vpu_get() in every runtime resume and wave6_vpu_put() in every
runtime suspend. The runtime PM status then tells whether the core
holds the reference.

Thanks for the suggestion.

Nas.


