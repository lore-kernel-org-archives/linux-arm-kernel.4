Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D044D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lBu2KcnT;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=Ju9jl9sa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2MjvWsaKslgvPURpQ+qMAsPpDWcbQXvIcKpO/ZY4bnI=; b=lBu2KcnTGHK7GD1z5n0Jtfx7FU
	6batYyK9Xwca3MqwDa+7ZxqJO/uPtwCqVfn718wqe4ES45+bAmX9e/f96FT7Ilm8LNIyVDd+VmUC3
	+ZNV0Us1KgJ3SnEtzhhNX6not2SAUyEtS9XMouKr1RJ/KpImEJGVo1BkXZvgNT33GYy6v8d0s7+Wv
	/het9t3D9K/vmgfBwHWednAVjT7tJ2dk+i5nL/2iFg5ykK9lEG6Gm7SHWhCWSr9mdjA4JCztr3rRI
	eX8yRveH8tMtuNam0pUM99f6yCk/atqkG59bbv87QBku7kN6KQ5vmZzj6ME0/Xn5rFOtzDqOQ3Xnq
	cxfUOs5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9tA-00000008NmT-22GE;
	Mon, 14 Dec 2026 17:31:04 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9t7-00000008Nl3-1BDz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:31:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jk20psfOWXx1jpyv9uxa9xDIaExIYe+eRtpE1DwnT9YN29Z5GCQjNybCqQjx8g0FA6fBaP5nM8/FDftzmuRKvx4seCzq44zszdKhvWalAnnBfmQWdHU6ErEtm/DRdpfoW3K13BxezUEV5W21gA1D9xe0tTFydUudtEJ00a7zpBRSoxSLBdO2rbv2X1q3Hqkl1ejhDGYOrYKD1txAeN4VpYqQLZGmd3fOLC53pkfJZsDnU05LEG1fiZQuppi1uZ9BIARhkBVn9CNBNJXErktcwGOCfcb3bc3lInW/20PfB+rt52lhIoHQIZXIcYpQMa2fa7YdVhrsjzz6/UR5ULoe0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2MjvWsaKslgvPURpQ+qMAsPpDWcbQXvIcKpO/ZY4bnI=;
 b=qx1wsEaZIf4PiYWTq7zTl4pOXIQCgKrAljoMDfZg9Hnqf+CHHFmjp/mGCGsCN5Rmv0J9Gondccqj5zdSxA6vbughCz4fRByik5jm+Ae5gMzkho6L+oszDx3Y8kDK1btLeSEPsICUS/+h9UMUDiHIBPQJAAVYsMatassTcpTQ1+TPqcgnSxtoRblzP7fF79KGH2ErrqCXGJFJpfkOrGY1a4swvKrWUdmkysvOQJ+22GXanKZISZjFR47bBPkSbG5zYIVBIorlEwUbuusRmR2R4po5fpnll/gHHgjGz61f2xj+GNh4clODYOR/btvwEPQ0I4R4KIN2BL5AsuA9o9252g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2MjvWsaKslgvPURpQ+qMAsPpDWcbQXvIcKpO/ZY4bnI=;
 b=Ju9jl9saVF4qK8KsJUCQrOuW38weECkhV0NHVYJ65u47fFEuErk8XwXBeKJiOicmQKnLJKvp2nq1giFBRRhawJFUjSqD27LJDRtGYeKeMuU0waCJpOPIsMRHRtuCp2W+lR8JWExcdUeky3sXsq6tN3+y3nhN6a1G345zYB4VQ54=
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com (2603:10a6:800:212::5)
 by AS1PR83MB0544.EURPRD83.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:30:55 +0000
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81]) by VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81%4]) with mapi id 15.21.0731.000; Mon, 14 Dec 2026
 17:30:54 +0000
From: Felix Marti <felix.marti@microsoft.com>
To: Andi Shyti <andi.shyti@kernel.org>
CC: Ryan Chen <ryan_chen@aspeedtech.com>, Benjamin Herrenschmidt
	<benh@kernel.crashing.org>, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
	<andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>,
	Brendan Higgins <brendan.higgins@linux.dev>, Tommy Huang
	<tommy_huang@aspeedtech.com>, "linux-i2c@vger.kernel.org"
	<linux-i2c@vger.kernel.org>, "openbmc@lists.ozlabs.org"
	<openbmc@lists.ozlabs.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-aspeed@lists.ozlabs.org"
	<linux-aspeed@lists.ozlabs.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH 1/2] i2c: aspeed: clear bus->msgs under lock on transfer
 timeout
Thread-Topic: [PATCH 1/2] i2c: aspeed: clear bus->msgs under lock on transfer
 timeout
Thread-Index: AQHdi/DfmMGmbTNzeUGnvmXq+xDPuw==
Date: Mon, 14 Dec 2026 17:30:54 +0000
Message-ID: <VI0PR83MB0590B936E1549AEE195C222CF2502@VI0PR83MB0590.EURPRD83.prod.outlook.com>
References: <20261212-i2c-aspeed-v1-0-eb797754ee51@microsoft.com>
 <20261212-i2c-aspeed-v1-1-eb797754ee51@microsoft.com>
 <ax_1-cCbG4Oddk1A@zenone.zhora.eu>
In-Reply-To: <ax_1-cCbG4Oddk1A@zenone.zhora.eu>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: VI0PR83MB0590:EE_|AS1PR83MB0544:EE_
x-ms-publictraffictype: Email
client-request-id: ef7ae1ed-419f-478a-aae9-ac50dd908082
request-id: 6530be7a-5283-4b12-741e-08df5a0801f9
x-ms-office365-filtering-correlation-id: 6530be7a-5283-4b12-741e-08df5a0801f9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|38070700021|4143699003|11063799006|5023799004|56012099006|18002099003|22082099003|6133799003|7146999003|10067099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|261022075727099003;
x-microsoft-antispam-message-info: w5TDhLKor7mTtNTMEWFKDzHsnt6o20Oq44uRF8Uz8VLe+BAHVecPMX4POveCkTwptq5+jeeU2jq+vkRYdEBrg+8WRfBSJXk4lctD5/PCF0iogltkVGnQG/X8yz0eppb1yhWOKGtp4v7sOCSk+dO7yxvFCYNX8NFiCv+C0n72kc/i+WiXij36so9bY0aTF9BijrDYkdjAmyd2ZZHpd1nOuAmOXqIk9TWGMbrm50nC36oJdN09l0K7rB5hpsEnXQiBjJUd4AS3YkR4V1gW2X6vzikAIkQqPLQpa7xpchKYYqFtdBvoyPUVzAxhLkjY03w5FZRVevyau0zG/F90HtPNuGUYrdDwL6I+jJhLB6oQShfR3BudY0FpPsJPmTh96F/LeR4qsBXLv0V3yPXigrZ3a/NTQAZWjstODW8FB4VsvjBBXLVF/F8xQSwX+91jJ5qUPblDyJEwYo79ZeIeh9LHJRUFL8ISXz8tB+PMEHl+cPa0McN9HxBf4F7ZfTA5EG8Is9oB85aTJTbo85yPEqS9Wu3WsQVphvJuqYjzKaLn5ADJCEGK9T4FzmcHScdYaAgencRr6Syy3EyvrXgjGFak4f677IJvImAM8rWtDrDhMriQHFxEkSN6P5AxuxqwIxiMsHiqn8QWBRDNF7eo7eTuSsXsdudbWz6iJwfIjNwlS4Acgvj4tLjX6S5B99j1HOs3Qaurk2JwFE35jA8NNw0AV84YKW6b+L8U4tCKJe6CkSw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(38070700021)(4143699003)(11063799006)(5023799004)(56012099006)(18002099003)(22082099003)(6133799003)(7146999003)(10067099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(261022075727099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?961v4UYf3tf2/y0l1uFBWbCi+H524mMhnFdZnxNKIRxRhv8KAlMM1i+O2hDb?=
 =?us-ascii?Q?Gf/huAhuqMYYa3S5jbIbPXdw2PgB+pYG3Ykqei46n2w3+MgXHIQmNKswI3Yv?=
 =?us-ascii?Q?F81VLl3Pxt9j/e4nW1WlFgZonB4j30tCK0iyVXP9yjArh19mnT/nUCMI14+7?=
 =?us-ascii?Q?ZdDkmzUUzxnGqBdwzLH5otDrJJC8nerOYpVdoma9AvnxhsC7KPiNSJDvD1Wk?=
 =?us-ascii?Q?H/lRZctjg8mbU+srVuAIENRiiec8TqWWompOcilIbfJvpGf6lud4tVH5gYUJ?=
 =?us-ascii?Q?GXPNTlQlFEPNRpDejnuxA9u4i9DrDNC5rLR3wBQSOrvh3DG7HID2jT8eYR67?=
 =?us-ascii?Q?24Na32Zk0Ha8MnlsFZgMvyQimTR6ytYBdzdcoBQXV/RKnbjin/X493hj+GMf?=
 =?us-ascii?Q?m8CB7VNwwkjuptccjrRrp9rxWzwAzvzwyoNO/R39+6VqnH4lZa2wQcfKwex6?=
 =?us-ascii?Q?Q5lOd4OnkGYOIDMFD/9OXG7rd3YqTZ/OC8OCVi92FAJGAQB4XZ2NEABnBuSs?=
 =?us-ascii?Q?UdkIvtHr61J/6jypJmhdnjjjZvTWv3litGh2Nb5YbvxmdRVebMoY6jr+Cy/L?=
 =?us-ascii?Q?3yPsKLo0opFUT91tkJkJTm0ru4FdUjHkUgQt3rLmzRMvkc7px60aRgYjyqyf?=
 =?us-ascii?Q?OH1X94qExhPSx6OPFuB+j7aTnBkn6Spgow5VKXlSu5Fi7JgtPGBA7uvGVh06?=
 =?us-ascii?Q?n8VaCedi46lXn53vbOZbRvjm14D3D1ZhOgtv37kGfMkDBQlPqELubpxX7pJw?=
 =?us-ascii?Q?lbJsnIT8gPxH0pznStef//KG6w12okO9pClt2BeNdt6lBU0TpSA3DxNASEIP?=
 =?us-ascii?Q?rFzhSsYK/Ze7j4NU3i4OH4bY0p+PYCgrhCEKyGzc2rZIw/XN+PdvY+r6m07w?=
 =?us-ascii?Q?7kTobhxN8QRmTLVPreNaT+9YzCnXPNcE+CVgRb/seF2A9t2clGIdaO1KJaTX?=
 =?us-ascii?Q?8NWI8bHoNVLPbJB6Ethq8L7eEmS9f0IexOQWO3e3MeUML/DflBD8TV2Id2yp?=
 =?us-ascii?Q?HJ4KDUgmVuTlG7JUYy8VempjhCme9KzbDSKPfuf6/C71hr3UDKqZ9UQWi9rH?=
 =?us-ascii?Q?/cjmL1H3+r27coKUuQva2eNaZxkGPqdm8qwpedbUJtBCMsVPYPUl7ZYbFN0j?=
 =?us-ascii?Q?gTIMYryCgHUAbnc1g6cp3P2c3CrB2edyno7dueAIiZiCia65PZFDcgGgYjOa?=
 =?us-ascii?Q?b//pa3EkZk02DHT1fAtII3wcBi0AGkvW2Bp7Csg3pDMeEOgsGzZl1a8V/z8A?=
 =?us-ascii?Q?AXEr+hcg3oLRHIoljhYo94GvuPTErGi45Smr635fVX3dpYRY2+uOOclR8MhD?=
 =?us-ascii?Q?4yN0zPfDD4QynYudeH5Q4aZU9mYQLRz/LoVf9kZBe5lWEsGLLztFA4jeAmKx?=
 =?us-ascii?Q?XVfFVpDCTEBmFwsKezyYiVVLMaYMvP8/9HRV5yiRsK+cvNoX49m6AfXJqyZH?=
 =?us-ascii?Q?AW39QfTOOSeRPZl3j+xlUJBME2e+GSyiu3I4ShPS8Lo44AVlskvjKPFTOJT/?=
 =?us-ascii?Q?WD4ajjDEhOn+aUyjev+1AIlaIvbdDao4FEi5cP6bSj1CLN8vLAN4vSUzwsyF?=
 =?us-ascii?Q?TIJzN9jfRQgha4IG514tndHhw/YfF8YZyu12RNw+U5EOI6VtTtJMtghVIPB0?=
 =?us-ascii?Q?tbFDigkv3NXfp4e5PQPqdmMwE6yei7MS2MGWrqyjR/DAjEMS3/G5tkO30k/+?=
 =?us-ascii?Q?WTa8ow=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VI0PR83MB0590.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6530be7a-5283-4b12-741e-08df5a0801f9
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 17:30:54.8464
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: myIxhT3uFFk9ju9Y9R3xEEHHSNFZgROF28+6Qv2Iu1WjEkm/6rWNkIRjWoxwYhG2d3/2pCcCxvXqCkk5yAm4YQEZ3jIkl68ESCCeuxcWkp8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR83MB0544
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_093101_321401_544CA918 
X-CRM114-Status: UNSURE (   6.56  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andi,=0A=
=0A=
> Thanks for your work here, but I'm a bit sceptical about=0A=
> accepting speculative patches generated with the help of AI.=0A=
=0A=
That's fair. This came from an AI-assisted code review while we=0A=
were investigating I2C timeouts on AST2600. In QEMU I forced=0A=
transfer timeouts for 1/2 and tested unbind/bind for 2/2. Neither=0A=
test reproduced the failure described in the patch.=0A=
=0A=
Our hardware logs show controller resets, but they don't tell us=0A=
what triggered them. I don't have a field trace showing either=0A=
failure.=0A=
=0A=
I'll defer to Ryan. If he doesn't think the evidence warrants=0A=
taking the series, I'll drop it.=0A=
=0A=
Thanks,=0A=
Felix=0A=

