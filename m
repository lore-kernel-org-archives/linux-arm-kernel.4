Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5333606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 05:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NBv8SK8o;
	dkim=pass (2048-bit key, unprotected) header.d=mail.toshiba header.i=nobuhiro.iwamatsu.x90@mail.toshiba header.a=rsa-sha256 header.s=key2.smx header.b=BWnkfr5I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=xrxdpAl71v3i9iUsizxKwHGKx3YkCmhhkMpywO2OHw4=; b=NBv8SK8ojN3ZKNoCQMVf6PxFa/
	K4lg+UmAYEYT6oHH/gwdvSSlS2AahLLPmmtqmcKB83Qiz6vS44AJRqrsUUjrfRDIgc3ecwXmRZ3tx
	aTiqDORD4Tv849FEcg305mYxPnRMhBAOtGXUKCLdOV9jmucaZYd8ZjLyfIo+62UJm80JwWfuMM4j5
	iQnOsmP8amRQk1BObaMXhR36j1WDaUDICK54Z0xgh2K8WCSKbsn54YTGkz4+vTq0i6rO3PSSlsmmh
	7MnrSO53we21a0RmYIcd7/hFdDrvYe7oddRDCH4cmeN0W3iDnsYxZMKdKpsqd79CczwnZlez/Ybd8
	loaLigSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGJJ-00000006iIx-08iw;
	Tue, 01 Dec 2026 05:21:49 +0000
Received: from mo-csw1802.securemx.jp ([210.130.202.152] helo=mo-csw.securemx.jp)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGJG-00000006iIB-0i4i
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 05:21:47 +0000
DKIM-Signature: v=1;a=rsa-sha256;c=relaxed/simple;d=mail.toshiba;h=From:To:CC:
	Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	i=nobuhiro.iwamatsu.x90@mail.toshiba;s=key2.smx;t=1796102499;x=1797312099;bh=
	2cS6uftIcfprhSZWDr6XYt/xLX3/2Djd40w9mRZuLq4=;b=BWnkfr5INY7ZqvKStTncrG/7zoXBuA
	EeItUcJJcRQlnNyTvsy1gOLzVQVo9uMWQQEpVJBDEghnQ8TrGjurD/+gO4d+ZiVNbIkWA5NQ4uuk2
	WFjGgric5gyLL5EV0SFSlm4HaAuGUeg1pCtKCNXWm7dFjZCn2YQde9Yru+Waqrsfb2iU3OkH8uFVe
	kPjc/KGdRwGyS5IZTmvBCnSCoH1K61xD8H3i/fzU8ZZFQ5QEYTVpnzTXmsytPTp4+rWrTUOIB0PMQ
	zCynAQjAF7HCjIPxphIpgv3KZzTgS3MqtHkOmx1whwB6xmf91/qHQd3WcJ8FrQSMsKZR8/cAaYrcI
	bSsQ==;
Received: by mo-csw.securemx.jp (mx-mo-csw1802) id 6B15LdXV3522517; Tue, 1 Dec 2026 14:21:39 +0900
X-Iguazu-Qid: 2yAbSJ9ntSAAWJmk8l
X-Iguazu-QSIG: v=2; s=1; t=1796102498; q=2yAbSJ9ntSAAWJmk8l; m=yBhAEar7752+UWAEU0JWZGbXrfCAFh+3WNu19HH6y2E=
Received: from imx12-a.toshiba.co.jp (unknown [38.106.60.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	 id 4jdq4f31x4zyPr; Tue,  1 Dec 2026 14:21:38 +0900 (JST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OoXLKThAuHkja/zAuoCTFpw0ng5vXNHGPhEQYOO+kmesHy27hDLxHJu4bXzJntMRSZQcqAoF6xXZxCuXpeNihcKAqlStwE87eX0GYowIoqN5eRu1KYNpAmmPaQJwbvgJCoMZBDGgFL5kw9v8oLfjWyZW65Fr+cELOFE9Vqd4tZXIHs3nw8mdMZk2a3ruMPtRaNwb4o+zpcJoMAznwMjpOj9P6YPUhJNfBhdBLs/T47sQ3dTWHo8/uPk8Pv5/XVSpsUzNOgBPRdwAtHnqpDxchw1qLbKNbKPMdwu9vo3cXUznXIL50mutJncEn9cBPBcU1vWi2RBSiNxoul4VhsnKbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xrxdpAl71v3i9iUsizxKwHGKx3YkCmhhkMpywO2OHw4=;
 b=uK6Xr9RkhzjrGr6os0h/A/qNqixmNkc40vPZkZhrN3Xujt6tSiTYWgkUoGKFDupz1c+LgED0vhnsCZXOTmRbvBtYs0/BArnfRuXHLrvd3C51FTmFgVxZXnVGtTq59rD2UNKf+HDxTdli7V1NJbKsnsPQ/f2ehyqoP4bzELc0Iu5xUYe7b2MW/mNYy2pqMDvkOfj8vBj5l/DPzniIZ53JA3oxjdC8d6F/PDBXBUE24Jp/d7K+jEWAnyML7phdETFT23LC8CFW88FQ9iUoB+8XyZhZB2Z3JkPYU/Jzxo9OonxaiwHTk4KwMf+NdVroUVCTbfGbaQmYpzvnK6sXF2VG6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mail.toshiba; dmarc=pass action=none header.from=mail.toshiba;
 dkim=pass header.d=mail.toshiba; arc=none
From: <nobuhiro.iwamatsu.x90@mail.toshiba>
To: <soc@kernel.org>
CC: <yuji.ishikawa.x51@mail.toshiba>, <linux-arm-kernel@lists.infradead.org>
Subject: [GIT PULL] Visconti5 SoC Changes for v7.5
Thread-Topic: [GIT PULL] Visconti5 SoC Changes for v7.5
Thread-Index: Ad2BU9Q35b8A7YYJRXiRc/AepfLLpA==
Date: Tue, 1 Dec 2026 05:21:34 +0000
X-TSB-HOP2: ON
Message-ID: <TY7PR01MB14818E556548FB0B29D607E89CD4D2@TY7PR01MB14818.jpnprd01.prod.outlook.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mail.toshiba;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TY7PR01MB14818:EE_|TYRPR01MB12284:EE_
x-ms-office365-filtering-correlation-id: a03d5b82-c522-4b13-97d5-08df4f6af761
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|56012099006|10067099003|261028144727099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: 2CMUJVBTh78nnUkOxulOyUF7C4z9fqIluKRzLQX6j7y0VuAcsmXak6NarE2Ooe6K5iREHeZCVFHP6JGdDi3LBWvkBmJ9PxWaoilGw4X1HGVtP11jloHTLiWcDoM7wOWSVu6fYV/MWbe9HI+XNww7YJH1J72Beyoc5L6xXcSZ/aa/VTHZjzxi2Ps7r/LY43FJmAlGAUVXMRWdL5Crs8fSH7qf5kKOu4ur2MwjDJaks1FYmMuP02IDY8XfhxMtlP0Kdw47TRFFOQ8AS7HXh3ZIKLO+xLfbsO/RCUg8ZgOWecegjNUR3TYyxEf/HeIS+5IYn7UCVYQkuLGq1T9lCtVJKp67BnG9WW+KV1dB7XLaXgrL9bLG5kmHRmoZZMzPxnsDsIf7LfiMFKEh49H2+vuykKiqHHO0w59HMS15cFxKlrt9D1rxdGs5Utjrrc8zgsuotp8GkKXtd8BsKZFG02fW/QDegsiF3L9nTpOZRWzoJq3pI/MspQEuiL/1BLP9B6E4SQz5TOgJ8PD353CMNksOG7pvMGvS5Y8Bel324+FC2NA6oiZ8rirH/BervGMpiO4r1B3jpk9A0qpzwCgF7D58JeWqscKDZD889DC4zKkCHWILucCLm+fq6fCdakASSZamacXOOjDUaPf/l0XoUKfIdaASLUN7lYzZ9eTw3FqtUvg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7PR01MB14818.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-2022-jp?B?RXlCL3YrNTE0ZTh3VXV6RlpHeUFMcW5SOWlqV2dqRFBsK3NBWC9lbWZ4?=
 =?iso-2022-jp?B?WFFSY1Q4My9HRVdQbmY1YUlZbElBY3p3eU94N2ZzRUxKNm1CY0JBalVP?=
 =?iso-2022-jp?B?eEp3Sy9oK2k5QTAxbExpbGpoU2svbVd6b2MwMFZTL3NPQzZ0YmVIV2dD?=
 =?iso-2022-jp?B?K2JKN0R4T2xOZnp5WkdoaFFPR0FFYzZTL3lmWGEzZWVJMDRXSEtkOVhX?=
 =?iso-2022-jp?B?KzFrU0lPcHNhZmFxSTg0elYyd3kvVVZqRjB0eE5ZcEFpZWFRSkVKQ2g1?=
 =?iso-2022-jp?B?TDBBTkFZKzJJZjlQMkxVQkNxcGdveGNJalE3UjhJaDF3MERSTnEvaWJq?=
 =?iso-2022-jp?B?d2F2UHhQUnhiLzJ5UEtCWW1VcTdoU3piMXU5RTRFZ0pLTGxGTnVFYllp?=
 =?iso-2022-jp?B?TGE0dFhyVnNaRTRVY3dzSUViY01CUmxTK21CaDVEQzdKRkFHVmdXcnlR?=
 =?iso-2022-jp?B?MTJGMnhuOVBKNElCUHpQMzh0bVNKTWNBL0tWc1dMKy9hY2M1N2dHRmdh?=
 =?iso-2022-jp?B?OHY3NXNLbUdEcWVIWUYrc3BpRUwwa3MwaExzbC9kVVR4UnNVa2pIbmZj?=
 =?iso-2022-jp?B?cGRsS2dPM0lBaytsL2hiUWxvZUpEL0tHL3l4YWdlaUtOSU9VemN3N3VF?=
 =?iso-2022-jp?B?bGw2d3EycGk2TjUrSGZJT0dNTlZDb1JHdzFEOVV5MnRITi9ob0I4MkFi?=
 =?iso-2022-jp?B?NHBodjJCVlFzQWVOU0JiVW1kNmdRanFUcncxNFRhMm9YdElQMmhWZndn?=
 =?iso-2022-jp?B?aGlsTUxMMW1HZ1BkaHNYU3dxd3dPam1mcEhCWFJDZVBKMThnQWpuZWZ1?=
 =?iso-2022-jp?B?QjZwc2xjQ2dWVDNVRldybkZhM0piQmd4K1VEczlJNVRTVUlMdWk4cmps?=
 =?iso-2022-jp?B?ZyszY0U5S2V0RS8xL2lIeXVhQjFOT3I0d0UzZ0t2WVVISjBVb2xQN3Jo?=
 =?iso-2022-jp?B?QTVPL2RDRTA2V1BpbTdGbjQ2ZUZnV1dOdTNZWHk2TkNWZzhadUI2L2NM?=
 =?iso-2022-jp?B?bXVEZHI2N1FKUXp4Z2tiMWwva2R2eEZoc3h0K1J0d2pyekVRRzN3anVq?=
 =?iso-2022-jp?B?RE9hMElvZmdHZm1OVlMydnNvNzl0TXBDU3ZrNWR3bjBrMSttM0czb2xM?=
 =?iso-2022-jp?B?Um96NG9uV3kwMENzS3BSa0NyVFIxZWJYemNoRzgwSTVGeWg3cUd6Y1RV?=
 =?iso-2022-jp?B?b3RxVVFlS2J6Tk90emFpOFlSbmRhbUdCRFZkSGpaNlJ6RHAvaVFwQm9w?=
 =?iso-2022-jp?B?Q1cxWE1hUmNEMHJKMWhuRGN1ZkVDaUo5Ty8zdlhnQ1p0UHg4MG5sczFo?=
 =?iso-2022-jp?B?a0VqYU1DcytnNml1U3BrTHhMbXc3L0ZOR3E2Nks3Nml2QWtXZWtONWRk?=
 =?iso-2022-jp?B?bHdjU092eDBUQWdoOFgrMkF0M1hVYWNmVGJSaDcrbzFBcllqVVpLOEkw?=
 =?iso-2022-jp?B?TFJLUmhlcEVJS1Y0eVJ3UTRNbEZNRkIySzBtOWp6andsTmdhcW9UK1ha?=
 =?iso-2022-jp?B?RHFGd1ZmY0hpTTgyNCtRQzh2R0EyL2RJcmFoakQwRnNWdHN6MGlFL1dx?=
 =?iso-2022-jp?B?c2szaW9SMWlXVTA4dHdJbEsvTnVWNk4wV3AxUmZPTUpxVDIwRjdzTFo3?=
 =?iso-2022-jp?B?SklWY2d5NHJrTURwSGoyZTlMclJGajVrdktmVWJ4RlpEcXJ2NmNMbGFO?=
 =?iso-2022-jp?B?aVJUc3E1eXFhQjhzSW9XeUE5U0NZVVUyNVJYYlFGR0dScC9jazAzNVdz?=
 =?iso-2022-jp?B?Y0dmSi9INSs1SG5xbWdsTjlnWkJORm54MjJQdnh2SzNra3NIdWlTZVZH?=
 =?iso-2022-jp?B?V1NiUjdUaThqeUhuSnhUMytQVG9ab1kwY0VQWGhnUitiVk5rTUZzOTVK?=
 =?iso-2022-jp?B?K1JSejBHMG1mcnQ2MllpdnRFMXI0K0dkdDdON2V2YnZRbEZaUXhUaUg3?=
 =?iso-2022-jp?B?eHM2Q3lFUTd3YzI1dnUxM2ZtanZ4aXN3NXBlWG1uQ0x2YVdQK01FL3ZP?=
 =?iso-2022-jp?B?TWd5RDNjWWZicGJjZEdFUCtRTWJUYXRhZFJSSGlzZzZrdU1Ya2Z5UGpK?=
 =?iso-2022-jp?B?Mld1Rzc3SWVEUmlOVjVWcmdqeHBrTWJpSmFld3ZaSi8zZDFrTnpPSEsz?=
 =?iso-2022-jp?B?ZnFWbEk1NjVZWkcvMndYUVRBZmg5THh3QnErTUlFbUpKaGFJWVJiRFg0?=
 =?iso-2022-jp?B?d3M3OThsVTZ5UFhtbkh6QWJ1TWFFTjdDNFF6RGVqZFRvREFWcTI2dUtx?=
 =?iso-2022-jp?B?dTNLK2swOG1SRjM0YVFBd0hHbWR4OGFCaHBOWUJ6RGtwRUhZMmlLNUhI?=
 =?iso-2022-jp?B?WmxuRXIyTmVXRnRQSEUwSlRzcFBFaWNIWkVGM3lZanp0bUwwdTFkQkUy?=
 =?iso-2022-jp?B?NitQYnMzRTQrRDAzZlZPeVBtaUViQ1JhZmIrMzA5SlcxYmlaWGt0akFL?=
 =?iso-2022-jp?B?Q0VkN054SmxvWU02Nm91ZmVUOE91KzRXYkVEV3lRU2YwYm4xTXhVWU54?=
 =?iso-2022-jp?B?Z3RySW5Sdlh2NCtNOUlXTDVlRHdpbXVYcTAxbERyRkRKMG0vbkVkQWEy?=
 =?iso-2022-jp?B?NkY5T0k1dz0=?=
Content-Type: text/plain; charset="iso-2022-jp"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MDjeADKGkAJONe0SCbFtON/IVLsWiO63FFSQwXPfYyKTApgHzZrzGU5bpqsRPDmk8kFn8De0Rbhw+ApiHJPx7gTNDGO6ixNof57+144rr2VDNsWWcHALeMpQEqexZM8H7aqV3jX93mgeH5IetrwulPvuU4UNtNBKkP7WW14d0Tya/wmMB2KFOkBJtQPrJoJSvB8gGy5KBN3XnCRA6zPVgPxmomBIlNojqKYkVTVA6LEdGofDhQO639TzS0P3JxuDrBTqaES+eCpuJXYDwFXQvCN2o3vKmH0pg47MmHL34xMmR9XKs9LcNeZXVc5K/+eV+Fen7L3pWnp4hFte+n5uvw==
X-OriginatorOrg: mail.toshiba
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TY7PR01MB14818.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a03d5b82-c522-4b13-97d5-08df4f6af761
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 05:21:34.5027
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f109924e-fb71-4ba0-b2cc-65dcdf6fbe4f
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: v8GANEEq/K4yR0rsigoA+xHJACAM4E/7iDai0FcfA2pNqvQ1vfr5meadYt0PkaEXOwLRb/L5FbV6nX3Cw5w2P7tO/uowEFLZf+3xatU9fnuxpkD9xgdT9SUSHySfF+9W
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12284
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_212146_412818_1C9614EB 
X-CRM114-Status: UNSURE (   5.29  )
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/iwamatsu/linux-visconti.g=
it tags/visconti-soc-7.5

for you to fetch changes up to e48f3be8dfd425fa431439758bc32b5145e2d9db:

  MAINTAINERS: Change ARM Visconti5 architecture maintenance status to Orph=
an (2026-12-01 13:59:38 +0900)

----------------------------------------------------------------
Visconti SoC Changes for v7.5

- Change ARM Visconti5 architecture maintenance status to Orphan

----------------------------------------------------------------
Nobuhiro Iwamatsu (1):
      MAINTAINERS: Change ARM Visconti5 architecture maintenance status to =
Orphan

 MAINTAINERS | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)


