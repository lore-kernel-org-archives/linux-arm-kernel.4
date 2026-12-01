Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33200606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 05:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qef/Sj/n;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=aTRK7729
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vTjpzLM5Otq8GA4Jbj60GKwg9JVo8cbSjtx9zHKoFTc=; b=qef/Sj/ng3bEfY6m9aJGGCs/35
	CbyHQBA4opyIcDskO9nuK+00wNaG4Ing+o8UvnIafc4WhqO0L2dxGL9w1BPXYCYMiUlvtst9W5L15
	aTbnJJ44PXW2hzCE+CxIIEybBVNgQrvfTonLTNmqUbaRG2UyaT2fPD7E7LpWVaWe9poF6QsItMuiW
	Stl4s8uYujdQFcfUJislOG7HVyyS8HQjuspPpng+KyC7sefYx/s3NhIbS/yhkz+TBppLa9UuoatVT
	+rUuedCEkbJy7X6RFPHOY2b0XISSF46uXQWb4HTpaRJg4XPf1bV+N6C5XzxXq8wFKdxACeqJnJlfn
	3/emAl0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGUw-00000006jmK-2CMl;
	Tue, 01 Dec 2026 05:33:50 +0000
Received: from mail-japaneastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c405::7] helo=TYDPR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYGUu-00000006jlV-0tIB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 05:33:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p7p/v2zcDXPQq7XnzDtgpXAo0MEP1UnQjZ3C/GJSVwWmrRdOoDFT5yZ4z+/i8vduU4OQbho673+i6sUMoM+dXSCgVxFYQ5zAH5P6eTueLTUXQxhkXqyOgrGgR/KGJtQTZVym/sIr6kBvUDiQjBgAEHHyv9Q/qpkbVqjjmQIJnLviKl2bEpTv6ZWEfM3YRhK3BXaEV3LAIBvs/SnP2F67nxv6kFAJkXiVNBPV6aX/xlrbsPr0JgiwSG8dlZ+3LvpimwrdMGt97r6eOOjKYLYZEHRNqPRwuHVoLH3tetDfCxJN6qI6NfMixj6BErddfW6CA99wNN9ytM9aus93zc30kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vTjpzLM5Otq8GA4Jbj60GKwg9JVo8cbSjtx9zHKoFTc=;
 b=RhlpxQWCpYVIi5vYotLgZxXN1OaFCafBzWVYYI/aUXAQgtzaPAJOTIsyniA4V+wODhp96q/g6GhwUVFnKcyR35feTDwx7IoN6xY/fgZbfHAEgKtr8ub/JKOH7x1Vq4ZiQJj2AQf3kU2RaQWR2l9lM0Tth7a5M6+I0LprqJI9HKmXswvqfhn5M65nw9T4E8S6QndUzJRQG/5yZUY9a58tB7cJTRBDgyOBHyuxNBSqOzC+M7yT/DW4fQK4OPNBLx/raL7qVwKHmnY0aNC748Bi/sSKqo48gQ2nMaTAjgeUhh4lrDGC0meEMrjpjvMOgzaC4alvybZQq4fvkPC3A3An+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vTjpzLM5Otq8GA4Jbj60GKwg9JVo8cbSjtx9zHKoFTc=;
 b=aTRK7729IM61kZAdNCCtfuRJ7AkgM/uZozW/Dd6Tx3f5BT9Nx7LEoolcKkeXPnvQ5NFcPhoQveeGgSro2rDJPmxiUxDlB0EWkgANrELzDLhk7QJ0OEk93J0yVv2MAa41MkcKB4sKteWDqXAKxWSYMgCbixDHY86UUkhFCgdmw+zerG3eDbxl0vuzoGjNlyUIOkN82e/bso/LZnuLoxkCBENvyDtuHnraEEYs3ri1a2OECzDHbIFCvzW956khSJ/AHcbcD2eBXLEku5PMRGHc01pqN5eWRzkOT4FUCQjRAtmPJTSctMFdq8DeAAgfqG+yeAzAOmJcIR3l1YJanjXQhA==
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com (2603:1096:405:24::8)
 by KUXPR06MB9179.apcprd06.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 05:33:38 +0000
Received: from TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9]) by TYZPR06MB7920.apcprd06.prod.outlook.com
 ([fe80::f787:b04e:6ef9:c0d9%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 05:33:38 +0000
From: Ryan Chen <ryan_chen@aspeedtech.com>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>, Stefan Schaeckeler
	<sschaeck@cisco.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>
CC: Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] EDAC/aspeed: do not fail probe when ECC is disabled
Thread-Topic: [PATCH] EDAC/aspeed: do not fail probe when ECC is disabled
Thread-Index: AQHdd3BGL+x8V/QOC0WV0ABPx0sHY7dHu/6g
Date: Tue, 1 Dec 2026 05:33:38 +0000
Message-ID: <TYZPR06MB79205B86C683412398EF00A7F24D2@TYZPR06MB7920.apcprd06.prod.outlook.com>
References: <20261118151907.3949719-1-ericyunlinchiang@gmail.com>
In-Reply-To: <20261118151907.3949719-1-ericyunlinchiang@gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: TYZPR06MB7920:EE_|KUXPR06MB9179:EE_
x-ms-publictraffictype: Email
client-request-id: 73aa5420-f17d-4fa1-b29a-bc47fe436b40
request-id: 5486a28d-c416-424b-0eb2-08df4f6ca6d4
x-ms-office365-filtering-correlation-id: 5486a28d-c416-424b-0eb2-08df4f6ca6d4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|38070700021|261022075727099003|56012099006|261022105027099003|5023799004|10067099003|261102123227099003|261009223027099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|22082099003|18002099003|6133799003;
x-microsoft-antispam-message-info: FqeTW8ARtYaSG+5L9IG7OrG6C6/30qDzuaRp6vDfvM/p5sdmZoAUKIKJ7DRHb3+hgyqnrRC9maRtmx/mZLZHUvIa4XGKoxsLVSHVqf/OFh+S1MKhfvdDFx/QH7F/KjnaC6WTugwFoNPKphFeBveNZTV/WuSImzN7uZPy5WXealLePXWqxmB0fzHQzlzoCkh4arBLyMQoGPLmB0fqedcZLJkrYqQqa+MYA1UT1EIH6hGrBIjWYjFGREx4nLhXabiz1nJNIFBQQmNic40eYPQKgPcPP3ybO5fbCZoW9KE5foKw5sBYcVeCL/zI7B2jX+p3zhb354jnPPm94Zec/HjqKyOLlFnWnO6efoQHfCVAQEt3P12B2y0/txCiKX80XvvVSa8qKBCnRhJpCXas/vyVwe54LdQiLmSxq2cps0vLLh0zg4IHUEBPHorQrQAYTEqkiSqx1afvVhLSPgRpo4JZfa8ihLBSZp16NfGQEF9XnAz5oPlhxUj453jn7Ad6SPFX58fI/tG1aon6mcj3jcOSV14LXd0lsKtmTZR/FYAKquDaym0zpVNl/wLnF5GFetTM5LV8qylLlzSEyqCOKzG2EMKUT8yfTiRSOtHQIdvF1HlaP7mcgV7H2aj+oI1m91V3+YGTIiQfTCToF9zfYigSFnz3delM0pNuDGk1MFrnqEABXtdCXTo/Ka7aRm2GRKiYxW+EzAj9fgF7lXmKPbwLFWuQxR73Dq27HeO3RvGuets=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(38070700021)(261022075727099003)(56012099006)(261022105027099003)(5023799004)(10067099003)(261102123227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?RxPYYgNPmTwPb6J0D9HAaf9FXQ3xv4SdqH1l3HrwWeZLRZM/rD7w3owdyLn2?=
 =?us-ascii?Q?T2kFeFRH1yLXz1eitT2RtIsfbwzR8a2keIWScDwN4V9vRBR0aDhO5DV+zba4?=
 =?us-ascii?Q?fZF74F3hmgevnTBdQbpw0SZzT0O4W+GJ28/wNtkdqHEQ/k6xXmVz2SMvu5Lt?=
 =?us-ascii?Q?4Z+ZaBq9w7X3ilRR4Ni+AHFrg8bvhJihTp4qv0COPoE8AcQoZfM43dP4//fA?=
 =?us-ascii?Q?kOgpayaWcQ9DNKDnWdaq1WIGwkqDsDCChqS+tQIQwaxdB5qoUkRFgFvypSl8?=
 =?us-ascii?Q?YxMdu4xQWcZiqt4mg70+iJtHv7QCaNBfu5uusiAx/KjqFGPr4vcmgtgUr84v?=
 =?us-ascii?Q?6kYEWaC9nxM+P+BlCEO5jxLL4PQGJGsJFDd/neKHEdQD/hwhYx+pK8iJhOq7?=
 =?us-ascii?Q?vIRXdS0j/wjJs3THzWolkPVQaGpVnKpe6PXj9+gom0kPuko09Fj8zjh0Bu+F?=
 =?us-ascii?Q?96Zh7i3NmYwIUn1dgotCvjvX1474PlLYmH6QHpeIYqlInBaMj38Re1HrR6q6?=
 =?us-ascii?Q?W67PKRSz2bRacoQc9XuZRdzosMxcT255cdZwMy/wiMRo1g175bql66EfJHdZ?=
 =?us-ascii?Q?hAsa03nMkGRbZKlfv/RxQQPIj5YA7b6wcoTe4Lr3cOaDuwiYTV8dkLE0Fg1C?=
 =?us-ascii?Q?sP5x5NfhPlsgcQ2ZtXXnq94ZPjwfNTOt5U7UfHBeTB5dTY/8JNQAuR/y2Bdk?=
 =?us-ascii?Q?gbBKlpSmOnN31sWocs/3cOIat/UxZSCMRx0eH1JPm+Sfc2wlp8CFgR2QJR+M?=
 =?us-ascii?Q?OyAjAQlyfzPYd2wKujdod8LQF2ZiouRqtQBAacXICnw/hbqZ+Gf2PqSW7xdP?=
 =?us-ascii?Q?m0at58DO/1SCblyfQtqgfHPNHW9JkWJcwSsbman/rJbjOFiPp3QeqiunUXKH?=
 =?us-ascii?Q?/AoJP+m/AZm+dXGaIMDaQFnQO/FvUuKs9UaoPpnNSyC26xToeG+jd+9XXZCX?=
 =?us-ascii?Q?/UNnsRvynrFtzdZN4KV4EkynH4oeG7LQY7v6mCMlTwyHGoCLmC4UUVKQqGXx?=
 =?us-ascii?Q?hCUZXAqH5vPGxuROsEiGUqGyjnNvEbbpQFFlEkC6pLFxzARAuZ1ysNTA4/2L?=
 =?us-ascii?Q?iuncRBZcHR2pc65BvAFQXKcSfViTtkxEJ1iuBx5FydqbgIxhdDmKdo1Cir+n?=
 =?us-ascii?Q?51bCU7/WdZg5wcTDJSEEoKeVbgpUu6tH59Q2hMShQHQJio6T1Og/EqEOf4l6?=
 =?us-ascii?Q?pPChHRtnT37YPY/9qvquZicXGXKPlN77Ke175akREBOFXYQymiFtw5iA7nEM?=
 =?us-ascii?Q?XjRl0R8fMC1w+H/23zl5kRGlmI7hf6eU42XLVMI0QNPSIltzoqVrouUOHQsK?=
 =?us-ascii?Q?vLPyLGfMDySCuDEAttoMEHjVdS4fGSQUwO4rD68pPYCcHhYHp8eKJTyjnqC8?=
 =?us-ascii?Q?+IYOo+gPpMMSV84Um6ma2y0AjOyc9o/T0FPMNvLCaslKkRyTm5N/EbIJUTyr?=
 =?us-ascii?Q?2+njggodYOceessi01kpN7nPCOe7ncP24g7PnxJsAnRF6XeyzLYDuPbtqusE?=
 =?us-ascii?Q?09boxg/xkUyviqxWsNzktZFZ0JtxsAcg+kpV1LrmbjD5SllcFaVBS5KW/rlv?=
 =?us-ascii?Q?oqn172Uy+s5hTvDv9zD1bt+AFxCzlmDlo3JCyVnGV6ZzWFijD4IGxVFzrAmz?=
 =?us-ascii?Q?ZSEF9cObUbkRYjX5/HQw4yK1wYa7Q0qTRt6vtVVbKXwBSeUn4rR0CtDDAFep?=
 =?us-ascii?Q?pkvNVT0xQPQOMkHyBKRn7pIdglne8W8nIaZG3xnPNeAXncRAOlyudn01p4xv?=
 =?us-ascii?Q?Q4Zmhld9mA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: duBvY3eUmtsuKWWlw/zTduHlikKcHLuw3k8xI3VZhqiHqhoc/YmZQ4nWOAENFlrkNtbUH8YyzF+vLvEy7A3/5DmFkkLzfYc82x5g6OusGdVvbltmp1uOCjPUeUx2hZr8x5Kh6IdFMFtAxxmvuf77dVg5x6P/yXL912oP6GPIdihzpYmULomJhPjtzhAxesVjkvQKldcqMAiLo2ylL5drKuV+Gyly5iQL915cX7CVzRqKzke1kNYCkpNBmUE49inkKHYSyMnUyR50Cbrj1AlTftJHl2XQFswWO+OXDIGtVchEUWsF34jFMYGYznmpSG5MMoF9erCqgUPeV17JcPtEMQ==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYZPR06MB7920.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5486a28d-c416-424b-0eb2-08df4f6ca6d4
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 05:33:38.3794
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9Ptx4erep1zKh+Sjoz8YPHAwiI9LMflGCGlHAhIClJ/CTcpXTluIzjO7MQ0WmPe1/tsrAK1dNF4wkYQQJyPAkFpakLLFjD0i9n+uzFWt5qg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUXPR06MB9179
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_213348_280915_4F1DA129 
X-CRM114-Status: GOOD (  25.84  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Subject: [PATCH] EDAC/aspeed: do not fail probe when ECC is disabled
>=20
> The AST2600 memory-controller EDAC node is enabled by default in
> aspeed-g6.dtsi (it has no status property), so aspeed_edac binds on every
> AST2600 board. aspeed_probe() reads the memory-controller configuration
> and, when DRAM ECC was not turned on by firmware, prints an error and
> returns -EPERM:
>=20
>   aspeed-edac 1e6e0000.sdram: ECC mode is not configured in u-boot
>   aspeed-edac 1e6e0000.sdram: probe with driver aspeed-edac failed with
> error -1
>=20
> Running without DRAM ECC is a normal platform choice, not a failure.
> -EPERM is both the wrong errno (this is not a permission problem) and one=
 the
> driver core reports as a probe error, so every non-ECC AST2600 board logs=
 a
> spurious "failed with error -1" at boot.
>=20
> Return -ENODEV instead, which the driver core treats as "no device to bin=
d"
> and does not log as an error, and lower the message to dev_info so the re=
ason
> EDAC did not register is still visible once without looking like a fault.=
 The
> AST2500 node is disabled by default, so only boards that explicitly enabl=
e it are
> affected there. No other error path is changed.
>=20
> This change was prepared with the help of an AI coding assistant, which
> analysed the probe path and drafted this changelog; the author has review=
ed it
> and stands behind the change.
>=20

Agreed, -EPERM is the wrong error here and the extra "failed with
error -1" line on every non-ECC AST2600 is just noise.

A few comments on the patch itself:
- The changelog is long for a two-line change. Saying that a board
  without ECC is a normal setup and that -ENODEV keeps the driver core
  quiet is enough; there is no need to walk through the probe path.
- The note about the AI assistant belongs below the --- line, not in
  the commit message.


> Fixes: 9b7e6242ee4e ("EDAC, aspeed: Add an Aspeed AST2500 EDAC driver")
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---
> Tested: the pre-fix "failed with error -1" was reproduced on an AST2600
> (Facebook Bletchley) BMC by triggering the aspeed-edac probe over sysfs; =
the
> fixed driver builds (W=3D1, no new warnings) and passes checkpatch, and t=
he
> resulting behaviour -- aspeed_probe() now returns -ENODEV, which the driv=
er
> core does not log as an error -- was confirmed by disassembly of the buil=
t
> object. NOT boot-tested on hardware (the kernel was not booted).
>=20
>  drivers/edac/aspeed_edac.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c inde=
x
> 6e069b255..e6f8cf78a 100644
> --- a/drivers/edac/aspeed_edac.c
> +++ b/drivers/edac/aspeed_edac.c
> @@ -295,8 +295,8 @@ static int aspeed_probe(struct platform_device *pdev)
>  	/* bail out if ECC mode is not configured */
>  	regmap_read(aspeed_regmap, ASPEED_MCR_CONF, &reg04);
>  	if (!(reg04 & ASPEED_MCR_CONF_ECC)) {
> -		dev_err(&pdev->dev, "ECC mode is not configured in u-boot\n");
> -		return -EPERM;
> +		dev_info(&pdev->dev, "ECC mode is not configured in u-boot\n");
> +		return -ENODEV;
>  	}
>=20
>  	edac_op_state =3D EDAC_OPSTATE_INT;
> --
> 2.53.0


