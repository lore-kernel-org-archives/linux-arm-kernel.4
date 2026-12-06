Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3A7606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 05:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VlCqLkLe;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=c3k5BYDC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nVOPriqjBl+h9Ns8x6bpbU83LduAJwsfB14npQfew64=; b=VlCqLkLe9hPLU2L4hJsFEtuIqd
	0K557rXmsAwvvWPrEoBVnzSO2JIVRG0fzm3prEI0Od4eUTc8M27yokSP2I0PE6WWoteqDOax4wg53
	NaXd0cuMdBp3zaRqn+nf55tndfnfX3upAPAJVZqgGVYzitu5fR+wk06EG1ofHQaXTEZJgEs1roFFB
	9wlSIq7lKqjqy6FJJCNFj3fdhaZ+O+UFk4YXjy00LQ2q6W5VGBWI+2PecgvdWqvuVqQJbY0rWQqsH
	Op/4+VYnhXE9u2uJq5eRbum7RlQMqIanlyFsaWtF9jL8Tl0vaFz7hOIjO4OWiaPyqJiUoSRsTlg2P
	F392mCiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa4jw-00000003Fln-0BSF;
	Sun, 06 Dec 2026 05:24:48 +0000
Received: from mail-northcentralusazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c105::1] helo=CH1PR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa4jr-00000003Fke-1C0t
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 05:24:45 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T6pnnFF0EZarcuHYnNreIPN//hneaxBjiy+RywpGNpPbed99lmz1tYAc8XQRhYPDE764hcUSSkf0WDTos4BGM6x5npi7V2pCZF7aMTVePu3PEw5esvQF7vDbWtSRCdXH5vghRzposYpI9NStSL3MKBZ41Yat/ByxVoV/4DTGUp0bJw+LP7i3JoFckt5fxQUNDGSa31Zb6CyF8wYnjsAVpfYmUawjO/dmFyvmOc+2T2odXa8vvOlvg9oto9NLUQAkmR6iR5oIhZfJMz8QRVclbunx3VgHsP4pDfSaihqMoBxODEC51zcJ7b1TGFD3uIPzhuzHUkitDNo2dOL5/w65iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nVOPriqjBl+h9Ns8x6bpbU83LduAJwsfB14npQfew64=;
 b=bZ2fYmJ3xUeqJnmhNX4ITe4gIBbv1NVxVdZRDPA0C+uBs4rCcnVKNWuTars8mfHBddzwZhzRN+OUR81NxBwxjpuNE08zVw62ETKLgxcHePpYSQIW3cImi84lAdaDGjhhslB+etTNZ928YGdJ1xYx6DLqo8DZzGMw4amR63PUo2GByyai6nEUoJaqflbsr7Bi06uQ8jJz4mfExQ5DqvWZ49zf0iVlNbXitFnmhnV6ADviObUQKRPHnEXycS7lwHz07zKkZybJvqyQ8CguOWCk3yz9aTVBOOJFVgWuSYzPDNYK2CSUzc5EvoptahjR8RtXVuJG0uE7nVNTfzThCgitXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nVOPriqjBl+h9Ns8x6bpbU83LduAJwsfB14npQfew64=;
 b=c3k5BYDClNkqeCjZz12ry+eosvRT5o0nfEXM/yojNqFNkI7Ni1vAICtueTFbTBeOqzC+X1fBShT9VYMo0CqDXnMABaJXr0+9i8aMW9+uCu/7dL3W02PPsJzkZv17Pey9zEJFjb+azaX7KepwdcRLTuXLHxrFx5jnb4bQbSDQjIizMb1QgvQcFLaOIBd7oxQeni5RAApsRtRRHDyHYpIwqbA7DUwrXK1+aUAbAnKp2/DqVoLmhYJFVYKAmpQdSKXyrY5oI60tnStAOTeoVoxuFkqiOF79nNhWYzFrZzL7KsbkyMEDHjM7zyAP2De9XQcDDexVk6Y8gnRA3v9AzOCQ+Q==
Received: from DS6PR11MB528084.namprd11.prod.outlook.com (2603:10b6:8:4c7::22)
 by MW4PR11MB6716.namprd11.prod.outlook.com (2603:10b6:303:20d::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sun, 6 Dec
 2026 05:24:32 +0000
Received: from DS6PR11MB528084.namprd11.prod.outlook.com
 ([fe80::26f1:f8cd:f9b6:6dc1]) by DS6PR11MB528084.namprd11.prod.outlook.com
 ([fe80::26f1:f8cd:f9b6:6dc1%3]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 05:24:31 +0000
From: <Varshini.Rajendran@microchip.com>
To: <jic23@kernel.org>
CC: <srini@kernel.org>, <claudiu.beznea@tuxon.dev>, <ehristev@kernel.org>,
	<dlechner@baylibre.com>, <nuno.sa@analog.com>, <andy@kernel.org>,
	<robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
	<Nicolas.Ferre@microchip.com>, <alexandre.belloni@bootlin.com>,
	<linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v7 08/18] iio: adc: at91-sama5d2_adc: adapt the driver for
 sama7d65
Thread-Topic: [PATCH v7 08/18] iio: adc: at91-sama5d2_adc: adapt the driver
 for sama7d65
Thread-Index: AQHdgiuv/e4ppfvYrkm/X6+nG8pAe7dPI2mAgABcY4A=
Date: Sun, 6 Dec 2026 05:24:31 +0000
Message-ID: <b9f6771b-17ad-4e0c-b7bd-ea8d2d475932@microchip.com>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
 <20261202070458.87970-9-varshini.rajendran@microchip.com>
 <20261205235351.62799059@jic23-hlaptop>
In-Reply-To: <20261205235351.62799059@jic23-hlaptop>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS6PR11MB528084:EE_|MW4PR11MB6716:EE_
x-ms-office365-filtering-correlation-id: 480d1374-f500-4d3e-4ef1-08df5359351f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|7416014|376014|18002099003|22082099003|10067099003|38070700021|56012099006|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|4143699003|11063799006|5023799004|6133799003;
x-microsoft-antispam-message-info: tZsLXJXlJFG13XRhln31RzMXAmgeRCQCK/kQOvcxjBcdUPweU/FAHygyWNEV747D+Pr3hQwIuGuzbJPVJQcyZMKEu5WP3LUC+/f/Z/Zvm3UC32lyxlw8Uq0Fm+AscK19o0R/EQw/oAqknOvbX8fu9JfSkR3FyPcAMUb1+U37ID2M9ZQXPcNBG7T+y8imTnqvZoEzIq3GUUOS5bi72E2e9zNDg6VcCAIfAE1r//z2Fn4g33fU3ZFEuEsYySRctSVH3iY/+S2gF69PIi/9UDjP+9v6KTrxz6UA2OHmR1Objqvs48KO8Y86aaDHB7vLx1kZuuHOKYcoIXJA5GMrwa4xRxszgZf9ViioSDNoiMceO5Hf70dRfcQ+uPYhq+L7uU3nui2L2iDx/7IZKiEC6HAzdY2QHFbUDYP4Qejr6+aTi4+gRuijh5eYgXduNfw9EguaoOdMe/iUpKnG+TARXRYqSggWlXuSq29lel/XYfsDKQGp3gQP7H6atUr1PFveI/WJdF6elGVO8+sQovMx8gIhBl21/Vi1f0IEh4mB1WVTpgHir0Ypz4QhFSsV9KR4TEP3uTVuZnNWNxZ4WFZcMBWeCsrkhBP/clXso6fzXoZErK75JgclHg9flqzJXjFkDS0mnIHJIxueH9NZjILveX7XXF5UQt185VGycJHIsm8T8qk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB528084.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(7416014)(376014)(18002099003)(22082099003)(10067099003)(38070700021)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?S1hyYnBRWXFoNXh5SEs5UnZ5NU5SbDQrV3pCWWc0OHI2em94SnlJK1FZODZ4?=
 =?utf-8?B?WHBOYTNHM2tabUwwM3RDNVVMUHFIbUxyTDJuZ0tZYzhNd2lHakY4M2VtTmxk?=
 =?utf-8?B?Mk51YytWd0JTVm0zWmJCZk5xZjByZkhuVWFxNXBLUW9aM0NRWmEwcU9Ydk5y?=
 =?utf-8?B?QTZJcEp5RElBOWh0NklXZm41YkJIT1NIVWZUY1pBNExZZjhoeHQ1U3d0dDEv?=
 =?utf-8?B?dk55K1BFdjFFdGFneWlrQm82N1hydk9odFZEOU81NWV0aTFvbzBzdWFHcWFL?=
 =?utf-8?B?TnR6RWtuc2hSb21IT1ZIQzNsc2ZRbUhkMkNicG1zRytkN1N2cUdTblRDb3pn?=
 =?utf-8?B?LzJXeG40RUNOcWUrV3hSeVIycFdaRTA3Y0N1enhKZDc0UUtIVXRSOG5McEJG?=
 =?utf-8?B?cVV1c3gvNEc2TGkrckhVeDhOR2hqeXp2SXYyNXdzTG5ITURqR29tMzJKZ0NZ?=
 =?utf-8?B?SVV4d2JSQjIxWEZZL1pLZGpxTWVmYkVvUHZ2VXpac0ZueUlyQlR4aEtlS1ln?=
 =?utf-8?B?UzZiRUVlNjhZbzY5bmkxOTJCWCs1QTZtZ210Zncvd3lIdmswS3EzRWExdWdK?=
 =?utf-8?B?TGF1bk85M2prRS9waG5XQ0swQm9KUVNxSEhRU3BmTkdLc2RyTFZ4Uy9CZmZs?=
 =?utf-8?B?MGljTnp3NjFCUE9lelIxd043MDQvMGljYm5hY0VMVnR2SVZFZU5uakt2T2xo?=
 =?utf-8?B?emt2RWhoYnA2TG5TMmdYaWhna29KYkN5Q3NQeW9UTW91L1ZWK1V6b0VUOVJl?=
 =?utf-8?B?bzEreUR6LzdtUHZFVnNkdE5tSTJLLzdkNldxN2JUemhzdVN1aTIzVzkxUGhP?=
 =?utf-8?B?QlJDRFhkdmY4Z3I4cjlvMnVic2QvSktkbUhvbmR4NXhiT1MzTTZuNUNwTTVL?=
 =?utf-8?B?RmF5VWJkNGozSWMzbnZacnRtQnZNbmFETEhOL1RER2k3NWlTZHcxN2YxYVly?=
 =?utf-8?B?ZUZ2aTZyWW84d2liUGVvcndvTDBxd0RFcGZUUmtHTmN4dDBzL2l0a3NZcHBC?=
 =?utf-8?B?bUNDREt6L1B4c0NEeno5N1ZmajZZLzRnYm5SKzRmcTJmL2FFa1RkK2N6bGNL?=
 =?utf-8?B?eDdHMUg1SzRDdWkxQm1ZU1hMdTUwZTgraXZlTWNkdW54NHp0QzlGNDFCOGZz?=
 =?utf-8?B?M2VTSXZJeXNFYlVncThpZXpZckJrU1pOVGxUUDFpbkxCRUE4K3BhbmtMVjc5?=
 =?utf-8?B?Q3ZuTVp3OFUzNkoyS0ZFc1RENGFCZE0vQnUxVk1aRkJWK1hqTzVuYXRSQnBt?=
 =?utf-8?B?OEVDeHROSmZFdEJsVlc0ZDZSN0RJWHl2NGVsN0JUMTQ5WDMwaVB5dXFPN29j?=
 =?utf-8?B?Q3NEZTFPb1VXcGR1NWlubU1NcVRRSyt5c1pHeWZpZndUdXMzZ2JZWERTa2h0?=
 =?utf-8?B?bmNrUnFYWTBEZ0kxOXllVWNhSElBK1pjOERHa3RkeXZkSEkvZXhxejlXMHZZ?=
 =?utf-8?B?blJGdlE0bzJKSGJ1TWFoUTg2NVdtZGx3WTNPV2xRWmxQYkFtVkFFSzA5WEx0?=
 =?utf-8?B?ZFNJS3hkMVEreXc2T0ptRnBRalhSemVhQWlxcmlXeEpPVWJadysrTWsyb1N1?=
 =?utf-8?B?aVR2Ky84QUVWR2JGOEZwbWQxVG5nNGkyRUV5ZEo2cUl6Ty9EZzdOMGV5eHds?=
 =?utf-8?B?Z1NJZ0R3T1JHWW5KZWRWVmkydFFrZ0NGQUVBT1p6THcwZ0IyYWdmWFp4aURo?=
 =?utf-8?B?RlF3MEI5L3hPa08vaU9wT0hTYzBrTnF1eHpjUThicXYzSHlMWVFQT2VTVWJJ?=
 =?utf-8?B?SU5oSVkrbUZsaWVKTlU1V2RzZ2ZmWUJaSkxkY3pyRjR5aTJxL1dZQzFFOElJ?=
 =?utf-8?B?anRuaFpZeE1qb3E0bWdibWZQbUxWTXlQcHZ4Vm1FRkozRU5ka28yb1F4SUJI?=
 =?utf-8?B?bGhtSFlvZmRndmU2ZlhmSzRZMDVSeWwrS01sR0UwSzdzdkpGRDFHNklYajhq?=
 =?utf-8?B?dDJYUGFBbS83YW9Vd2N3WHc4Zmp3Z25hMFFZSlJkNklxL3l0bHlqMVJNT3FX?=
 =?utf-8?B?NFVFellMK0dOVS9oVTd3b3Z2VEtjTHZjR09ZVFJRZ0tGUGxhUjFCbXE3YTVZ?=
 =?utf-8?B?Tjh0ek5rWFRqckRacEh0VnBpTm1uQktkUGVFZHRXQVFpVWd5d3VGcUtMWXVI?=
 =?utf-8?B?L0pZdDNVWnJud3hpUDZtT2M0eEpRUWdBc0pvbXREdTBDVE0reHkzNDdYaFVq?=
 =?utf-8?B?NSs3VXJ4bE8vS09vM3FyNVVOL0YwZTRGaUQ2NkJKUUMySXlVdUM4QWh0Sm9L?=
 =?utf-8?B?cW5yMHZCK3NhUFpUR1EwNGhIWEpNV1d6RkdGMlFUNkJmKzZlYnVEMkl2Vzhj?=
 =?utf-8?B?NUVpOFBjb0t5WVJTWkh1SUtDcVdHdmxTeHFiZXVXK0hWWTRQbzJDb0JSalp1?=
 =?utf-8?Q?tc1uIteXAuuh1rMbMM8lbk/OlR2209KRv8oGi0xAj+vZW?=
x-ms-exchange-antispam-messagedata-1: CGKB/SqHR6I/Atx9C7LKubJwhvTXNLRUChk=
Content-Type: text/plain; charset="utf-8"
Content-ID: <117892F80C4BA34DA5F63095DFB393AD@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB528084.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 480d1374-f500-4d3e-4ef1-08df5359351f
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 05:24:31.7910
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ji+Hvo40O2wM/SGIp7puYBWXLknxgFYs8dhcaZi5qUuuNSaoScoEpa26wdt+7+OvoI7p0kPYuAwAhkUCVNPh5WUzxfHpLPw0fZGf74IG/Mmn+aqt6aEd6+lh6bD5jUH4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6716
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_212443_646736_3DC4417B 
X-CRM114-Status: GOOD (  26.40  )
X-Spam-Score: -2.2 (--)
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSm9uYXRoYW4sDQoNCk9uIDEyLzYvMjYgNToyMyBBTSwgSm9uYXRoYW4gQ2FtZXJvbiB3cm90
ZToNCj4gRVhURVJOQUwgRU1BSUw6IERvIG5vdCBjbGljayBsaW5rcyBvciBvcGVuIGF0dGFjaG1l
bnRzIHVubGVzcyB5b3Uga25vdyB0aGUgY29udGVudCBpcyBzYWZlDQo+IA0KPiBPbiBXZWQsIDIg
RGVjIDIwMjYgMTI6MzQ6NDYgKzA1MzANCj4gVmFyc2hpbmkgUmFqZW5kcmFuIDx2YXJzaGluaS5y
YWplbmRyYW5AbWljcm9jaGlwLmNvbT4gd3JvdGU6DQo+IA0KPj4gQWRkIHN1cHBvcnQgZm9yIHNh
bWE3ZDY1IEFEQy4gVGhlIGRpZmZlcmVuY2VzIGFyZSBoaWdobGlnaHRlZCB3aXRoIHRoZQ0KPj4g
Y29tcGF0aWJsZS4gVGhlIGNhbGlicmF0aW9uIGRhdGEgbGF5b3V0IGlzIHRoZSBtYWluIGRpZmZl
cmVuY2UuDQo+Pg0KPj4gVXBkYXRlIEtjb25maWcgaGVscCB0ZXh0IHRvIG1lbnRpb24gU0FNQTcg
U29DIGZhbWlseSBzdXBwb3J0Lg0KPj4NCj4+IFNpZ25lZC1vZmYtYnk6IFZhcnNoaW5pIFJhamVu
ZHJhbiA8dmFyc2hpbmkucmFqZW5kcmFuQG1pY3JvY2hpcC5jb20+DQo+IGh0dHBzOi8vc2FzaGlr
by5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMjA3MDQ1OC44Nzk3MC0xLXZhcnNoaW5pLnJhamVuZHJh
biU0MG1pY3JvY2hpcC5jb20NCj4gDQo+IElmIHRoZSB0d28gY29tbWVudHMgYXJlIHdyb25nLCB0
aGVuIGp1c3QgcmVwbHkgaGVyZSB0byBzYXkgd2h5Lg0KPiAoTm90ZSBJIGRpZG4ndCBsb29rLCBi
dXQgdGhleSBzb3VuZGVkIHBsYXVzaWJsZSEpDQo+IA0KDQpUaGFua3MgZm9yIHRoZSByZXZpZXcu
IEJvdGggY29tbWVudHMgZGVzY3JpYmUgcmVhbCBiZWhhdmlvciBidXQgdGhleSBhcmUgDQpwcmUt
ZXhpc3RpbmcgaW4gdGhlIGRyaXZlciBhbmQgbm90IGludHJvZHVjZWQgYnkgdGhpcyBzZXJpZXMu
DQoNCkJvdGggc2FtYTdnNSBhbmQgc2FtYTdkNjUgQURDIGRvZXMgbm90IGhhdmUgYW55IHJlc2lz
dGl2ZSB0b3VjaCANCmludGVyZmFjZXMuIFlldCB0aGUgZHJpdmVyIHB1dHMgdGhlbSBpbiBhIGJp
dCBtYXNrIHdoaWNoIG1hcmtzIHRoZW0gYXMgDQp0b3VjaCBjaGFubmVscy4gQnVmZmVyZWQgY2Fw
dHVyZSBvZiBjaGFubmVsMCB0YWtlcyB0aGUgdG91Y2hzY3JlZW4gcGF0aC4NCg0KU2FtZSB3YXkg
dGhlIHRlbXAgY2hhbm5lbCBzY2FuIGluZGV4IGJlaW5nIGhpZ2hlciB0aGFuIHRoZSBtYXggaW5k
ZXggDQphbHNvIGV4aXN0cyBmcm9tIHRoZSB0aW1lIHRoZSBpbml0aWFsIHN1cHBvcnQgd2FzIGFk
ZGVkLg0KDQpCb3RoIGlzc3VlcyBjb21lIGZyb20gdGhlIHNhbWUgcG9pbnQgLSBIYXZpbmcgdG91
Y2ggbWFzayBmb3IgcGxhdGZvcm1zIA0KdGhhdCBkbyBub3QgaGF2ZSBvbmUuIEkgd2lsbCBzZW5k
IGEgc2VwYXJhdGUgZml4IGZvciB0aGlzIGFsb25nIHdpdGggdGhlIA0Kc2NhbiBpbmRleCBmaXgg
Zm9yIGRpc2FibGluZyBidWZmZXJlZCBjYXB0dXJlIGZvciB0ZW1wIGNoYW5uZWwuDQoNClNvLCBp
ZiB5b3UgYXJlIGZpbmUgd2l0aCBpdCwgSSB3b3VsZCBiZSBnbGFkIGlmIHlvdSBjb3VsZCB0YWtl
IHRoaXMgDQpzZXJpZXMgYXMgaXQgaXMgd2l0aCB0aGUgZml4IGZvbGxvd2luZy4NCg0KDQo+PiAt
LS0NCj4+ICAgZHJpdmVycy9paW8vYWRjL0tjb25maWcgICAgICAgICAgICB8ICAyICstDQo+PiAg
IGRyaXZlcnMvaWlvL2FkYy9hdDkxLXNhbWE1ZDJfYWRjLmMgfCAyOSArKysrKysrKysrKysrKysr
KysrKysrKysrKysrKw0KPj4gICAyIGZpbGVzIGNoYW5nZWQsIDMwIGluc2VydGlvbnMoKyksIDEg
ZGVsZXRpb24oLSkNCj4+DQo+PiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9paW8vYWRjL0tjb25maWcg
Yi9kcml2ZXJzL2lpby9hZGMvS2NvbmZpZw0KPj4gaW5kZXggYTgwMmQ4ZWU0ZGQ5Li4xMGU3MjZi
MmI2OGYgMTAwNjQ0DQo+PiAtLS0gYS9kcml2ZXJzL2lpby9hZGMvS2NvbmZpZw0KPj4gKysrIGIv
ZHJpdmVycy9paW8vYWRjL0tjb25maWcNCj4+IEBAIC02NjUsNyArNjY1LDcgQEAgY29uZmlnIEFU
OTFfU0FNQTVEMl9BREMNCj4+ICAgICAgICBzZWxlY3QgSUlPX1RSSUdHRVJFRF9CVUZGRVINCj4+
ICAgICAgICBoZWxwDQo+PiAgICAgICAgICBTYXkgeWVzIGhlcmUgdG8gYnVpbGQgc3VwcG9ydCBm
b3IgQXRtZWwgU0FNQTVEMiBBREMgd2hpY2ggaXMNCj4+IC0gICAgICAgYXZhaWxhYmxlIG9uIFNB
TUE1RDIgU29DIGZhbWlseS4NCj4+ICsgICAgICAgYXZhaWxhYmxlIG9uIFNBTUE1RDIgYW5kIFNB
TUE3IFNvQyBmYW1pbGllcy4NCj4+DQo+PiAgICAgICAgICBUbyBjb21waWxlIHRoaXMgZHJpdmVy
IGFzIGEgbW9kdWxlLCBjaG9vc2UgTSBoZXJlOiB0aGUgbW9kdWxlIHdpbGwgYmUNCj4+ICAgICAg
ICAgIGNhbGxlZCBhdDkxLXNhbWE1ZDJfYWRjLg0KPj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvaWlv
L2FkYy9hdDkxLXNhbWE1ZDJfYWRjLmMgYi9kcml2ZXJzL2lpby9hZGMvYXQ5MS1zYW1hNWQyX2Fk
Yy5jDQo+PiBpbmRleCA2MDQ0MzRmZWMyYmEuLjc0MDNkNjJlODEyMCAxMDA2NDQNCj4+IC0tLSBh
L2RyaXZlcnMvaWlvL2FkYy9hdDkxLXNhbWE1ZDJfYWRjLmMNCj4+ICsrKyBiL2RyaXZlcnMvaWlv
L2FkYy9hdDkxLXNhbWE1ZDJfYWRjLmMNCj4+IEBAIC01MjgsNiArNTI4LDE1IEBAIHN0YXRpYyBj
b25zdCBzdHJ1Y3QgYXQ5MV9hZGNfdGVtcF9jYWxpYl9sYXlvdXQgc2FtYTdnNV90ZW1wX2NhbGli
ID0gew0KPj4gICAgICAgIC5wMV9zY2FsZSA9IHsgLm51bWVyYXRvciA9IDEwMDAsIC5kZW5vbWlu
YXRvciA9IDEgfSwNCj4+ICAgfTsNCj4+DQo+PiArc3RhdGljIGNvbnN0IHN0cnVjdCBhdDkxX2Fk
Y190ZW1wX2NhbGliX2xheW91dCBzYW1hN2Q2NV90ZW1wX2NhbGliID0gew0KPj4gKyAgICAgLnRh
Z19pZHggPSAxLA0KPj4gKyAgICAgLnAxX2lkeCA9IDMsDQo+PiArICAgICAucDRfaWR4ID0gMiwN
Cj4+ICsgICAgIC5wNl9pZHggPSA1LA0KPj4gKyAgICAgLm1pbl9sZW4gPSAxMSwNCj4+ICsgICAg
IC5wMV9zY2FsZSA9IHsgLm51bWVyYXRvciA9IDEsIC5kZW5vbWluYXRvciA9IDEwMDAgfSwNCj4+
ICt9Ow0KPj4gKw0KPj4gICAvKiBUZW1wZXJhdHVyZSBzZW5zb3IgY2FsaWJyYXRpb24gLSBWdGVt
cCB2b2x0YWdlIHNlbnNpdGl2aXR5IHRvIHRlbXBlcmF0dXJlLiAqLw0KPj4gICAjZGVmaW5lIEFU
OTFfQURDX1RTX1ZURU1QX0RUICAgICAgICAgKDIwODBVKQ0KPj4NCj4+IEBAIC03NjYsNiArNzc1
LDIzIEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgYXQ5MV9hZGNfcGxhdGZvcm0gc2FtYTdnNV9wbGF0
Zm9ybSA9IHsNCj4+ICAgICAgICAudGVtcF9jYWxpYl9sYXlvdXQgPSAmc2FtYTdnNV90ZW1wX2Nh
bGliLA0KPj4gICB9Ow0KPj4NCj4+ICtzdGF0aWMgY29uc3Qgc3RydWN0IGF0OTFfYWRjX3BsYXRm
b3JtIHNhbWE3ZDY1X3BsYXRmb3JtID0gew0KPj4gKyAgICAgLmxheW91dCA9ICZzYW1hN2c1X2xh
eW91dCwNCj4+ICsgICAgIC5hZGNfY2hhbm5lbHMgPSAmYXQ5MV9zYW1hN2c1X2FkY19jaGFubmVs
cywNCj4+ICsgICAgIC5ucl9jaGFubmVscyA9IEFUOTFfU0FNQTdHNV9TSU5HTEVfQ0hBTl9DTlQg
Kw0KPj4gKyAgICAgICAgICAgICAgICAgICAgQVQ5MV9TQU1BN0c1X0RJRkZfQ0hBTl9DTlQgKw0K
Pj4gKyAgICAgICAgICAgICAgICAgICAgQVQ5MV9TQU1BN0c1X1RFTVBfQ0hBTl9DTlQsDQo+PiAr
ICAgICAubWF4X2NoYW5uZWxzID0gQVJSQVlfU0laRShhdDkxX3NhbWE3ZzVfYWRjX2NoYW5uZWxz
KSwNCj4+ICsgICAgIC5tYXhfaW5kZXggPSBBVDkxX1NBTUE3RzVfTUFYX0NIQU5fSURYLA0KPj4g
KyAgICAgLmh3X3RyaWdfY250ID0gQVQ5MV9TQU1BN0c1X0hXX1RSSUdfQ05ULA0KPj4gKyAgICAg
Lm9zcl9tYXNrID0gR0VOTUFTSygxOCwgMTYpLA0KPj4gKyAgICAgLm92ZXJzYW1wbGluZ19hdmFp
bCA9IHsgMSwgNCwgMTYsIDY0LCAyNTYgfSwNCj4+ICsgICAgIC5vdmVyc2FtcGxpbmdfYXZhaWxf
bm8gPSA1LA0KPj4gKyAgICAgLmNoYW5fcmVhbGJpdHMgPSAxNiwNCj4+ICsgICAgIC50ZW1wX3Nl
bnNvciA9IHRydWUsDQo+PiArICAgICAudGVtcF9jYWxpYl9sYXlvdXQgPSAmc2FtYTdkNjVfdGVt
cF9jYWxpYiwNCj4+ICt9Ow0KPj4gKw0KPj4gICBzdGF0aWMgaW50IGF0OTFfYWRjX2NoYW5feGxh
dGUoc3RydWN0IGlpb19kZXYgKmluZGlvX2RldiwgaW50IGNoYW4pDQo+PiAgIHsNCj4+ICAgICAg
ICBpbnQgaTsNCj4+IEBAIC0yNjM2LDYgKzI2NjIsOSBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IG9m
X2RldmljZV9pZCBhdDkxX2FkY19kdF9tYXRjaFtdID0gew0KPj4gICAgICAgIH0sIHsNCj4+ICAg
ICAgICAgICAgICAgIC5jb21wYXRpYmxlID0gIm1pY3JvY2hpcCxzYW1hN2c1LWFkYyIsDQo+PiAg
ICAgICAgICAgICAgICAuZGF0YSA9ICZzYW1hN2c1X3BsYXRmb3JtLA0KPj4gKyAgICAgfSwgew0K
Pj4gKyAgICAgICAgICAgICAuY29tcGF0aWJsZSA9ICJtaWNyb2NoaXAsc2FtYTdkNjUtYWRjIiwN
Cj4+ICsgICAgICAgICAgICAgLmRhdGEgPSAmc2FtYTdkNjVfcGxhdGZvcm0sDQo+PiAgICAgICAg
fSwgew0KPj4gICAgICAgICAgICAgICAgLyogc2VudGluZWwgKi8NCj4+ICAgICAgICB9DQo+IA0K
DQoNCi0tIA0KVGhhbmtzLA0KVmFyc2hpbmkgUmFqZW5kcmFuLg0K

