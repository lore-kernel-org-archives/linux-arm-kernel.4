Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA4F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Nvl9wqBw;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=PKTk4xk2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sijXTWFMt5C6Su1EnV7V3jiWjpgHxg/XZ4zA/EU88KE=; b=Nvl9wqBwBmJlbyFoPcG/sM6DEW
	/1CxuH7wkiqyCIcaL6eqioO8tzPiErW8YUT2YqFqAKSRyrvXb6DHnMPTN5DHOcanEE15SFPrBZCHx
	ZZcQfUbIddmCyVmJDsO9mZjTL35PRKkts5VTfRAoMxVRQfphr5rlbTd6hg4VUhrnvQC02hksNuvtN
	15JH1rAN6W7fXQYgutkaafNp44aTJYNzSRTR/1vPed2oEbGI0AYhl8+ikc58ET595QmMEeFU1dMNw
	EizHwDtu52MzJRFtk6TSyDfPxDUMkQCskzZ7U2iUOmUCycz2rsY1g6rMWWJjvS1mRgVxnHgta3VkF
	8LWT4DvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDy4-0000000BNXO-2Ytt;
	Wed, 09 Dec 2026 09:28:09 +0000
Received: from mail-eastusazon11012055.outbound.protection.outlook.com ([52.101.53.55] helo=BL0PR03CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDwy-0000000BNFw-34ti
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:27:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hvfHw+Q9QPrsLXjOApvi+zYCQeilTGn9ohkzxcGZ+RqdUyXqCn1iWjD1QeoV432mbNP2UoA28fSumcwdR/fMB36NmoClzKSoO/wRP/fyxbMkopdHD41IQbuvHog819gInUieRnux91C7ovSt4GI7kCrmeVbNPVUgZpRBEQ7l4yrnO7+RUNn9tdJ9aNqkDezNgX2+z6nCirPQ30jsFco9V3cu9+HgIKlHKxjmDN8AvZg1Iltn4MzCoRJKVpUaYfm2FuwXrSGNlB6nY7j2ExRepSRKNtXm8SCetoA8n1C7HoJBO2lmu0OsLKLm935p5p9z3yIBHzJgHIJZlclI6Oj0oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sijXTWFMt5C6Su1EnV7V3jiWjpgHxg/XZ4zA/EU88KE=;
 b=SUGgOMxndUdBvhSUf0gjQeMDBgi+TiDpJuE9f8xUiE8cO6uyBRwDrru5cH+xMlSHO1LZHo4WH3Kevu5NYRnyRaUTK5+ulA2VQGIBkQC0OC03dBcX6Gv2Y/YuiySbp2ARrIFyX2AMuqzacWIGIsxbd4x+FvRq/vu4XVw2tk5Sxk301ItsO8I9bkRK8HCFJ3Y0lsyLAEvTF2EMRORDUaxT1kvlUg4eDUSPGp007rmJY09ABAS4+VWRQuhfLpDLfTbgMZe8YsXlafW9IqEe5M2YrHtH9lMyJ/EQhJ64wZCWiAt/VW2vTtdiBgcUoulP3geUoNbTUQNPCLxkHaPPIxZXCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sijXTWFMt5C6Su1EnV7V3jiWjpgHxg/XZ4zA/EU88KE=;
 b=PKTk4xk2Fx+GiVu+l/Z6nEDVglLvoRbUZS/nidD7NjdYPIWzQ2dJMqPc22bNBJzfRdrVYf59/XdwtRbEUVlD+cYn8pgFBiixdnpDZSAYpixH6HyFc3RNUoNMyIrA5JIsMWkOiLdklUMHz/Hk8X6w+dGCUBlgRvXFpbpXVPZ+79Q=
Received: from DS7PR12MB9503.namprd12.prod.outlook.com (2603:10b6:8:251::15)
 by IA3PR12MB836219.namprd12.prod.outlook.com (2603:10b6:208:61f::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:26:54 +0000
Received: from DS7PR12MB9503.namprd12.prod.outlook.com
 ([fe80::62c0:6aa0:897c:44d9]) by DS7PR12MB9503.namprd12.prod.outlook.com
 ([fe80::62c0:6aa0:897c:44d9%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 09:26:54 +0000
From: "Mahapatra, Amit Kumar" <amit.kumar-mahapatra@amd.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: "Simek, Michal" <michal.simek@amd.com>, "Potthuri, Sai Krishna"
	<sai.krishna.potthuri@amd.com>, David Lechner <dlechner@baylibre.com>,
	=?iso-8859-1?Q?Nuno_S=E1?= <nuno.sa@analog.com>, Andy Shevchenko
	<andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	"linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "amitrkcian2002@gmail.com"
	<amitrkcian2002@gmail.com>
Subject: RE: [PATCH 4/6] iio: adc: versal-sysmon: add over-temperature alarm
 events
Thread-Topic: [PATCH 4/6] iio: adc: versal-sysmon: add over-temperature alarm
 events
Thread-Index: AQHdasTDCATWDqm4wkmL9KJvnrricrcjTgOAgAzxiPCAJGin8A==
Date: Wed, 9 Dec 2026 09:26:54 +0000
Message-ID: <DS7PR12MB9503CFDD92326455EBC0F98EDC552@DS7PR12MB9503.namprd12.prod.outlook.com>
References: <20261102122112.1723130-1-amit.kumar-mahapatra@amd.com>
	<20261102122112.1723130-5-amit.kumar-mahapatra@amd.com>
 <20261107234323.0aef5ae0@jic23-hlaptop>
 <DS7PR12MB950372357A9D1D0FCE0F6E01DC7C2@DS7PR12MB9503.namprd12.prod.outlook.com>
In-Reply-To: <DS7PR12MB950372357A9D1D0FCE0F6E01DC7C2@DS7PR12MB9503.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-11-16T05:22:57.0000000Z;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General
 v26;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9503:EE_|IA3PR12MB836219:EE_
x-ms-office365-filtering-correlation-id: 89bf5571-4691-4689-1928-08df55d69076
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|261021121427099003|261009223027099003|261102123227099003|22082099003|18002099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|38070700021|10067099003;
x-microsoft-antispam-message-info: h1FrEo0xB0mWTPeohe9IyUA0TDedbEMVMdXLVnthVozJ4AuOBj5bWl6LN2SKx0pZcM0w2tNP0QayQ0+TL5nXya4nkuhfCeD7dMEp7YOYoKYZjzrwNDWenFbVCf8fdS9btT2k3cBKu6zUjKu+tBYKY2LwnbresbaDCc/PfONcAPmhOxRtBT3bsjVY6Yhf2TsqexKJJXCe8dl1rvde+5e6N8FYqqwWwGCG6Sl1VXqF7Va76o8GlYZx6Jx3oq5/+bB81BhSHBIPgzbs4uHg1XpvvgLvNTFblPfdviKvmOKLMqpqzKBTSwcU1tNq2OyX3x3QlJTv3nf7HMrpl5zlJ7Vzu1g1muQlkZKeRbtDvphAgy3KwQ8Sd8aQJu2ijQQw8mx1PFdSXJzlI5LGjgTRIQWjAqSzCPumbmNG1bwVwj2yJjSVG+S4gj8sB21OC8MrUtskE0xF7iaBQfv7IDktrRrGC7jkd0NyHqaczvyUYxN3m5hGr1ZfX0jq5XrNNFsBHjEDqSNPTKpX6X+S5yB8Z63ikqdhsExnHMav+fXuqIyPDUShdpnjAr1G0xHbw/roj4GDR/gbebYIItcgTVGY5EGx7Z+0cx7bhdzJJJry2hRLttjQwvDoSBhV+3+xRBUUsHqRu0ESEuCs8CVkews3KJwGllPULuRHculk/iI6ek1VPwDnHZ4gW5Adl1JHVcSnAqpODPG6yCP2qzF24suhkhQF+KAUwve24YW0CmRAsyGHIzo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9503.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(261021121427099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(38070700021)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?eBGHIFblr5xl1GPsXlZomTsSkNJFQ7GWaxEMkBzLQUmMcyfjoLxL/FtimU?=
 =?iso-8859-1?Q?HlyMvtRxHB/ecUDC1TW+xDWfUhPgyAHvQAr02up22FZ2zjyUHSMObxm4Yy?=
 =?iso-8859-1?Q?ZsCZnEbly9NiAeK8tDMe+EVwFLvIVpBAlx1w/BWP/AMXl3SUW6eeYraPEK?=
 =?iso-8859-1?Q?oRb4MDJ+Nlc3DZO+YkxxXHJUKYzXr+AQZ/QabjkTvkLqyDtCGSDn9ZirSe?=
 =?iso-8859-1?Q?Qr1M7HWRaplpwVM6vdn/TmtV4wnsd+oS9iDag1RJEVCeZBYTDsEFEovcPQ?=
 =?iso-8859-1?Q?jCl/OWQ0wW0X8UyItjhi+nquHBAMnr9pXe7P41jgQ+VcN3Xt7hT6TVCyDi?=
 =?iso-8859-1?Q?EZPUC/fDnZQHaaLqLQjM6uE0BHfmn5yGwHNeWKN0pbl6bmIqHeJOpijiqQ?=
 =?iso-8859-1?Q?lJQweGuNlF0I7CTEAH1J/Vn39VDL7HQRKQu7uR3gBbGFlRgSdjTxtAG4Ac?=
 =?iso-8859-1?Q?To9FwFFOFRRE0zAY8mkAhdZ+YgkDrVgmb3QlIR/JTDuxr4jRb5Snr9DVUY?=
 =?iso-8859-1?Q?h0woxL8Unj3lzvygGE+yiD2i/wRRvbYH9tZa/YQ1q/Eq5XIt2kmHViysk7?=
 =?iso-8859-1?Q?Q5y3sopN2VHro9E5f9L2ZTvZfEIBYWyVgM3s4O6NVpotfM/ubdy0U2oV0p?=
 =?iso-8859-1?Q?r+mthPOa6CGan94S428GvbWyMHj7pOjJ8bXSN5KGHo5ThPbTk06xriK2HB?=
 =?iso-8859-1?Q?UUwwhcEG/UV5ureKKvsEpshU48h4JK65fm9f2SxOEx0AmNO9BlwB8UuRKI?=
 =?iso-8859-1?Q?YNzSMW51g9JSc+pU/r6HnCe1YJzMjJWDi3fQfUGQaURi2idPY6c4plkI/o?=
 =?iso-8859-1?Q?8TL8cq+ZdyXehX94vOwlsJMrL2vCx0zkMGLSGASi5m1Qa5L17nbLjrUlDa?=
 =?iso-8859-1?Q?3A16obIphpHWIcOH6jLAkZsX86ub8UASqiUPbJVBgn7Jk/aEw1vEJy7hIT?=
 =?iso-8859-1?Q?acH6J53danwZSO5+yMn+CNxdiB21NRP40E51ASQQi7aEZtXeYH7vvYd15Z?=
 =?iso-8859-1?Q?LrDAoZrNHwzryzV1Mz251fNNdaMhm+/2rNi0PEfCvTTmp/YtMJGSy/zSp+?=
 =?iso-8859-1?Q?qUWlNcbEBkR/9y/1Owir7wDJdTRU5kLqupXggpqCkwXCgwN8m9jyKVNjIU?=
 =?iso-8859-1?Q?P+gQ81F+eWL5d+CdQ9mCPW71X3ubNLDcalVaQ3otrioCET0J1bTRr9nfzW?=
 =?iso-8859-1?Q?R92Dhb1+HsQYQXg34JRnZOCqjrBBthKZHS8jW8Ebzp2ROWggCFV3z6w+XW?=
 =?iso-8859-1?Q?DHIYLJ1KgDpgkJf8WYV403TyeQB3whYEnbUZMbJao1zo84Di7Uph4H/E4o?=
 =?iso-8859-1?Q?crv7VSMoyAxfFuRIsveSYmOJz/llaCYmJohLMNMWHAJdDJ8uOz/24VOfAB?=
 =?iso-8859-1?Q?JN26pBMSHu7ASmAjiSdt9FlfLuiT6Duzqy7UEHh/GMYeulh3qvkuIyyMok?=
 =?iso-8859-1?Q?3ZuNjyYWxScyt2QgI8TTf04UPBVd6roXF9k67nJHFDPnqQQX21pw4HoXpd?=
 =?iso-8859-1?Q?Btj94o4pRZ0OAtZ2ACviskIe2vMUczHFOus+eeoc+H1mz5wlbjyiarDCHH?=
 =?iso-8859-1?Q?hc7Sdz+1GpTLe2Od3/SrEvehr/sVIS7ElrJ0dQINRspC4SN5fTLR7DxAe6?=
 =?iso-8859-1?Q?AtaJmsUu+2sbo8U5L3IPYaaqk1BHSTEX9nmCzLvUY4n1OWy9N4m8cHo3X9?=
 =?iso-8859-1?Q?bVNHzt94h2uu5lZ5RT0uDpmXxvRUgSEX4773nXdUn9W2YgRy/EQCLr2/Fo?=
 =?iso-8859-1?Q?G8RnZBa13wqAPsQCxqQAQIwWTPlqYF1Fcb++37GrFziB45?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9503.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 89bf5571-4691-4689-1928-08df55d69076
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 09:26:54.4557
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HRwKVhLpjWrla1DaLUkOM4PaMtkw8X6xKDbnKE7ARODs0ETKyOBId2RYMhZgQDJ6f4yFsyDb36DY/wq5L8SLCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB836219
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_012700_887956_795F8A53 
X-CRM114-Status: GOOD (  45.43  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Hello Jonathan,

> -----Original Message-----
> From: Mahapatra, Amit Kumar
> Sent: Monday, November 16, 2026 11:13 AM
> To: 'Jonathan Cameron' <jic23@kernel.org>
> Cc: Simek, Michal <michal.simek@amd.com>; Potthuri, Sai Krishna
> <sai.krishna.potthuri@amd.com>; David Lechner <dlechner@baylibre.com>; Nu=
no
> S=E1 <nuno.sa@analog.com>; Andy Shevchenko <andy@kernel.org>; Rob Herring
> <robh@kernel.org>; Krzysztof Kozlowski <krzk+dt@kernel.org>; Conor Dooley
> <conor+dt@kernel.org>; linux-iio@vger.kernel.org; devicetree@vger.kernel.=
org;
> linux-arm-kernel@lists.infradead.org; linux-kernel@vger.kernel.org;
> amitrkcian2002@gmail.com
> Subject: RE: [PATCH 4/6] iio: adc: versal-sysmon: add over-temperature al=
arm
> events
>
> Hello Jonathan,
>
> > -----Original Message-----
> > From: Jonathan Cameron <jic23@kernel.org>
> > Sent: Sunday, November 8, 2026 5:13 AM
> > To: Mahapatra, Amit Kumar <amit.kumar-mahapatra@amd.com>
> > Cc: Simek, Michal <michal.simek@amd.com>; Potthuri, Sai Krishna
> > <sai.krishna.potthuri@amd.com>; David Lechner <dlechner@baylibre.com>;
> > Nuno S=E1 <nuno.sa@analog.com>; Andy Shevchenko <andy@kernel.org>; Rob
> > Herring <robh@kernel.org>; Krzysztof Kozlowski <krzk+dt@kernel.org>;
> > Conor Dooley <conor+dt@kernel.org>; linux-iio@vger.kernel.org;
> > devicetree@vger.kernel.org; linux-arm-kernel@lists.infradead.org;
> > linux-kernel@vger.kernel.org; amitrkcian2002@gmail.com
> > Subject: Re: [PATCH 4/6] iio: adc: versal-sysmon: add over-temperature
> > alarm events
> >
> > On Mon, 2 Nov 2026 17:51:10 +0530
> > Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com> wrote:
> >
> > > The SysMon has two independent temperature comparators. The driver
> > > exposes only DEVICE_TEMP on interrupt bit 9; the over-temperature
> > > alarm on bit 8, with its own threshold pair at OT_TEMP_TH_LOWER and
> > > OT_TEMP_TH_UPPER, is not reported to userspace at all.
> > >
> > > The two are structurally identical: an upper threshold, a lower
> > > threshold acting as the hysteresis floor, and a hysteresis mode bit
> > > in ALARM_CONFIG, bit 0 for OT and bit 1 for DEVICE_TEMP. Per AM006
> > > the over-temperature shutdown response is a PMC function configured
> > > at design time, so the kernel's role here is threshold configuration
> > > and notification rather than acting on the alarm.
> > >
> > > IIO identifies an event by channel, type and direction, and both
> > > comparators are rising thresholds on the same aggregate temperature,
> > > so they cannot share a channel. Add an event-only channel labelled "o=
t"
> > > carrying the OT thresholds.
> >
> > So the reason we don't normally do multiple threshold levels is they
> > have minimal use for an IIO interface - as you've discovered they've
> > reported the same on the events interface.
> >
> > If this wasn't an existing driver, the support of this is something
> > that would strongly push in favour of an hwmon driver where the
> > concept of warn and critical thresholds exists.  That's there precisely=
 because the
> critical is often wired to a pmic or similar.
> >
> > However, that isn't normally a problem even in an IIO driver because
> > that threshold should be a design time concern with the
> > limits coming from firmware.   So why is this even settable by
> > userspace? Feels like an interface to create the bad type of smoke.
> >
> On Versal the split is slightly different. Per the SysMon architecture ma=
nual (AM006),
> only the response to the OT alarm is a design-time setting, with a system=
 reset as
> the default. The OT thresholds themselves are described as user-defined, =
and the
> manual says alarm thresholds may be modified through the register map onc=
e the
> design has defined the channels.
> That said, I agree Linux userspace should not be able to move the shutdow=
n point.
> What we do want is for the user to be aware of the OT
> temperature: to be able to read the threshold at which the device will sh=
ut down, and
> to be notified when the alarm fires. Today that information is not visibl=
e from Linux at
> all.
> Would a read-only version be acceptable? The driver would not touch the O=
T
> configuration at all. Userspace could read the OT threshold and hysteresi=
s currently
> programmed, and optionally enable notification of the alarm, while writes=
 to the value
> and hysteresis would be rejected with -EPERM. Since event attributes are =
always
> created writable, those files would still show as 0644.

Gentle ping on the over-temperature question above.

To summarize the proposal: the driver would never write the OT configuratio=
n.
Userspace could read the OT threshold and hysteresis programmed by the
design, and enable notification when the alarm fires, while writes to the v=
alue
and hysteresis would be rejected with -EPERM.

Would that be acceptable, or would you prefer the OT limit to be exposed
some other way?

Regards,
Amit
>
> > We have a few times discussed how we would perhaps add another layer
> > of indexing to events, but it is hard given the the compact event
> > codes and I'm not sure I'm seeing a usecase that justifies that complex=
ity here.
>
> Agreed, I'm not asking for that.
> >
> > I also can't work out where your new channel turns up. What does the
> > userspace ABI look like for this and the existing event controls?
>
> The existing DEVICE_TEMP alarm is on channel 0:
>   events/in_temp0_thresh_rising_en
>   events/in_temp0_thresh_rising_value
>   events/in_temp0_thresh_rising_hysteresis
> The OT channel adds:
>   in_tempN_label                         ("ot")
>   events/in_tempN_thresh_rising_en
>   events/in_tempN_thresh_rising_value
>   events/in_tempN_thresh_rising_hysteresis
> >
> > Thanks,
> >
> > Jonathan
> >
> >
> > >
> > > The channel is appended after the device tree derived channels
> > > because io-channels phandle arguments are raw array positions, and
> > > placing it earlier would silently repoint existing consumers. It is
> > > created only when the device has an interrupt, as without one it
> > > would carry no events.
> > >
> > > Signed-off-by: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
> > >
> > W
> > > @@ -880,6 +932,9 @@ static int sysmon_parse_fw(struct iio_dev
> > > *indio_dev, struct device *dev, int ir
> > >
> > >   num_static =3D ARRAY_SIZE(temp_channels);
> > >   num_chan =3D size_add(num_temp, size_add(num_static, num_supply));
> > > + /* The over-temperature channel exists only when events do */
> > > + if (irq > 0)
> > > +         num_chan =3D size_add(num_chan, 1);
> > >   sysmon_channels =3D devm_kcalloc(dev, num_chan,
> > sizeof(*sysmon_channels), GFP_KERNEL);
> > >   if (!sysmon_channels)
> > >           return -ENOMEM;
> > > @@ -960,6 +1015,25 @@ static int sysmon_parse_fw(struct iio_dev
> > > *indio_dev,
> > struct device *dev, int ir
> > >           };
> > >   }
> > >
> > > + /*
> > > +  * Over-temperature alarm. The OT comparator watches the same
> > > +  * aggregate temperature as channel 0 but against its own threshold
> > > +  * pair, and IIO cannot express two rising thresholds on one channe=
l.
> > > +  * It has no reading of its own, so only event attributes and a lab=
el
> > > +  * are exposed. Appended last, because io-channels phandle argument=
s
> > > +  * are raw array positions and inserting it earlier would silently
> > > +  * repoint every existing consumer.
> > > +  */
> > > + if (irq > 0)
> > > +         sysmon_channels[idx++] =3D (struct iio_chan_spec) {
> > > +                 .type =3D IIO_TEMP,
> > > +                 .indexed =3D 1,
> >
> > indexed without an index? I'm not even sure what this turns up as.
> > There are already 4 indexed temperature channels so why isn't this
> > just landing on the index 0 one?
> The index is assigned afterwards by the per-type numbering loop at the en=
d of
> sysmon_parse_fw(), which numbers all temperature channels in array order.=
 The OT
> channel comes after the four static and any satellite temperature channel=
s, so N is 4
> plus the number of satellite channels in DT (in_temp4 on a board with non=
e).
>
> It can't share index 0, because IIO identifies an event by channel, type =
and direction,
> and both comparators are rising thresholds on the same temperature, so th=
e two
> alarms would be indistinguishable.
>
>
> Regards,
> Amit
> >
> > > +                 .address =3D SYSMON_OT_TH_UP,
> > > +                 .event_spec =3D sysmon_temp_events,
> > > +                 .num_event_specs =3D ARRAY_SIZE(sysmon_temp_events)=
,
> > > +                 .datasheet_name =3D "ot",
> > > +         };
> > > +


