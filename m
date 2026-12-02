Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6FD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 01:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I1hSWbXJ;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DeYsCR0T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bND6A71bus3gsdOq1k9LmkJ2ZNiwT7kdkjjHoxQY0nw=; b=I1hSWbXJ4p2dwvl3YaTaKnFeS3
	gZd5/+7oYvQfjvtRCogBewrlBD5VrSaIsALuJvt9D7zg+9+xNk+1MG4M3VG7EAmgr4XofJw7Ci0I3
	RTbOPcIuBMJc5Oe02YFUaVZd5qzXvhYlaakVWA5az+A3kCtgRuKLYbViXCH4n3lWNFUQGQ0QsqjTT
	trqlrQXJxzFkTX7MfNKaJnp0fEwv3ROoBr40Nl+ZPSL8DhW06FFeFSfZHT0fD1OqFCTo5oiYUa/8H
	jI8lM7qw+baTYNXCanNYmqBX5cfalgnoQrVlieuYasb/iFaF6vlW0NUtbS3kLmLi3M4XN5RS9yljj
	iyhHPKYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZ17-00000009riW-2Dh3;
	Wed, 02 Dec 2026 01:20:17 +0000
Received: from mail-southcentralusazlp170130001.outbound.protection.outlook.com ([2a01:111:f403:c10c::1] helo=SA9PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZ15-00000009riB-0tyi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 01:20:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LYrzSN0NawQwdG1f5oy4V8uE962eeIiVqQzAnYjRoUPBoOEvYv3RgxkEDGryI/WBAblrx7Yu5NnK08O1KVV1LUjXHNT/6ZtX9KtZ1bkwM9wdlM/edZ1B1P3nvZKNSc4W5Kfs5juDkW4nZTaJQMai0ieP/hF2Ywar1afgQE+tTCfwBbbO+BycBwI6ey/kjVkcEVvMbwlyyn6oUTBAe440mVzdtacsz9u+rAKflx6mmxFjYGQVI7rbEsvw4Mclh135vMOYKHYtHKOcYY8BfVPEkMQcD2blpkZevrptSESZkBDKp39ZOX5mAb1+edTJxTeNIY3wmt6+4jBrhki8aNcLLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bND6A71bus3gsdOq1k9LmkJ2ZNiwT7kdkjjHoxQY0nw=;
 b=cblG4etp7A1/+zOCpig4l9FWVKmugkJW4ckokYPaglfGlWQy7ec6TYrirx/2wWBKKYvmoswoYEf2wXOYg9uqm74cv5Brz83Y2fyL1jnK5PU+rkr9ffUnFo6BiltrwigksTjhXIG8kscVGr1YQr22YLf4lrCV0Wq904OKL7VylVeDdB97cj9P5TWncslMnLVLtwFLo+k8f0w4CXhGkU2+9Gn96QdHfGO09JHKgTmrgs4QMfKcH60lxlR3NyUeJJ08YRWvSyUP9Gug2n4JXSff7p/2GhbQu4ohrwrDbTPL8CJe7GbsD1LwYlpWZtZZdqr3ES0a9VCPBmdodecsAnKIpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bND6A71bus3gsdOq1k9LmkJ2ZNiwT7kdkjjHoxQY0nw=;
 b=DeYsCR0Tv91y8wUzsjt/Xya/UC+PLT9C4pCctibhD/EOZkG1iLBHmgcFXs6Y8FqCXRc0FUPseNi4UnwbVQEiG/sY+5YBoL8ttAcd5boZBesZBN1OIgHBvFh1TW2DlAlFNuNnY3UrqzFkQS8HlB8go1AThqF3Z9pEm2Bhzc2rvXSLdlnqKXM8c9HqXOfKaDoQlnTMm3cZjKoTmZSt/SIhgh0ih9+c8omuV9obtb8lSdFy6RrKTYmENmQqJZLkEiYeK1dp0L0lBcMOMuTRA8mHtaHqxMKOgfrb/8Ucp/cMEP8+whk930PpoRMSLuddr/mpn+eT3TqgmH/gkSaUHMVtQw==
Received: from SA1PR12MB6773.namprd12.prod.outlook.com (2603:10b6:806:258::16)
 by SA1PR12MB7272.namprd12.prod.outlook.com (2603:10b6:806:2b6::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 01:20:08 +0000
Received: from SA1PR12MB6773.namprd12.prod.outlook.com
 ([fe80::ba62:69e8:261f:1cdf]) by SA1PR12MB6773.namprd12.prod.outlook.com
 ([fe80::ba62:69e8:261f:1cdf%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 01:20:08 +0000
From: Besar Wicaksono <bwicaksono@nvidia.com>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, Will Deacon
	<will@kernel.org>, Mark Rutland <mark.rutland@arm.com>
CC: Robin Murphy <robin.murphy@arm.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-perf-users@vger.kernel.org"
	<linux-perf-users@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Matt Ochs <mochs@nvidia.com>
Subject: RE: [PATCH 2/2] perf/arm_cspmu: nvidia: Fix TGT address-filter slot
 lifecycle
Thread-Topic: [PATCH 2/2] perf/arm_cspmu: nvidia: Fix TGT address-filter slot
 lifecycle
Thread-Index: AQHdfj5v4eagVDVPZ02ZjT6dgx8/frdI+KxA
Date: Wed, 2 Dec 2026 01:20:08 +0000
Message-ID: <SA1PR12MB6773DF96801EE40F195D0786A04C2@SA1PR12MB6773.namprd12.prod.outlook.com>
References: <20261127071021.820833-1-jiangtianfeng@linux.alibaba.com>
 <20261127071021.820833-3-jiangtianfeng@linux.alibaba.com>
In-Reply-To: <20261127071021.820833-3-jiangtianfeng@linux.alibaba.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB6773:EE_|SA1PR12MB7272:EE_
x-ms-office365-filtering-correlation-id: 370790fd-6ff8-4119-cf77-08df5012673f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|5023799004|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|11063799006|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info: Ax11a77PGYRqLMhirTU/BhD+9fdIjMKIaOy3jHrLPIbaR1fgRUvs+aZ4ZgA7c0sGw5Nv5UHqDd08npPVUx/s3ObaOs7LZaZRiCan1835aNBqq4Cvo/ENaI2NFJW6VavLWNq+m1HEbsZ/iYleMCXqduHHiuabT421yhlC2VmyQPJ2+WhInKcXjI0Rv0qKo6lJD0bGkH9hSor/n9QVWedFqo8EMbUXB5vic5+q2kW4K5i4m2TdnG3UAhLOoVjACVmXsHcggu4PNHAM9zZqRS+uiYsZDPGbpcuViAl9ZAio/DTePlV6zrAapnbh/GDybA2mB7CRs4gR/cOTGz+5rlY7Umv54N3u7R8KWEt8oq3kVP+JX7rOyw9vsPM2U0NaB2b4vXCFJPoZ/FykqIsKb+vrGkj9UA2VIcPpodvNK8wlt6VllHR4B4hTR4uHvlfInJWcUylu5cmYW/0YdClns1upsPb+2YtwuULPg6vKqhP/EHYb+LUc9lyxnZCHc/eQCmqAozC99R0kE+BCiF9U1oS+yJ3k5WafwQEDYRIqtdwrRufqkxcepWgcZr/3zl+D3gcOgiECSOLXRPKFdkwFflvwcV2HA58lm7KU5DUiiKAHE2kMdm0PbuPVp+wXhNPwzGOzaJvVmrQCkpPUwkGwAcvcFNlE8A/IEzqN15rbZ88kMM/IEn6a2OBq5LKeQc8MxdkaYjMvocBfRA1TQkC9bEput8g/Fo8zKk/DcIEjbjRUE1A=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB6773.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(5023799004)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(11063799006)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?MxK90H3VHUnIoT0IziuF0WHcYrRtEcjlHVfd7fYFvGBRRbfnrzD5YGtRSzF3?=
 =?us-ascii?Q?araqtum+b7368e6ppTMBt7ZbdLmgL8Qykv8t8Fh8VyfUNKm/ye8+k3QOFYbD?=
 =?us-ascii?Q?wUF11bp/lhjAjxYG6VLvG7AqXDhxEpaqPomkrg187x19hSOOQh3eZTRzPtav?=
 =?us-ascii?Q?uRsyiTgAo3++xhI6pNSCdKtYoayYdJgvqpoycnuyofuTCbhVoqskxy8EzxRb?=
 =?us-ascii?Q?6W3mmzM/ap3bJe2qlQQe12+Ymrgg14Ab7lug42Ot11axVHRZpOO0kyvqaFDI?=
 =?us-ascii?Q?6S5/n9RMdpkrpmt+//TczKXIMBxb3m1bXeb09w2pVYdnIRWcaUGsA3RcQfdy?=
 =?us-ascii?Q?CZDSBoGrqsjEZiANDvO+H6GJeC99PFQVdewWiygk4gl3zNdlTw6+5RRkzG7q?=
 =?us-ascii?Q?2LX1rGt+JKaTTixgg6qriFIjtrynSfepjC0yX1Or6MoMi2hKsxijMwBhTmKC?=
 =?us-ascii?Q?TQ7/UBfkm4vDVtujYcsLur1jSAs2+bq+B1Fl/SZGTJONA/YDqpn09LmNRp63?=
 =?us-ascii?Q?rNVzcCdjl4ZHziz8DfboTIwpozSe4mdUX/AjkOzYWSsXgZulilctZrozf2rX?=
 =?us-ascii?Q?eebQmsh2v9G3v79PifTuWzYWfyVgJOCLuqwvaLOW3mm2MkPVAuMsBlr4aORq?=
 =?us-ascii?Q?YMYXvvoytMdvD83HoONdp76SLWNyj2FFd9tM2QVTfNNlLoPq5NB/6ObPFFPS?=
 =?us-ascii?Q?mLHpsPt3IoHO0zjXVRH50ziFMrCAhXVOSXJQwBE2pNJNR0XNtcjEdISY14e6?=
 =?us-ascii?Q?+8aAxRWJhuSkxkCI+coCSBTkzF2Yyb8TeL84brdB1BlLn09qmlH/4Naai5Hg?=
 =?us-ascii?Q?EWdQgccWk7jm7MCquy/Q8dCvCT7L463BUUDOEKjPKi5lVumorgVSxseGF9hM?=
 =?us-ascii?Q?d04z0EH9BJQogev7zd1uAYOv+HNmeDxAWsHBmllu7wcyZdkSgd1sEuJiXzg3?=
 =?us-ascii?Q?aXkwCXvx43/OBDSO4P9TXHbEMJ/elEeTgp+cNexzvBplTLA9nLlsdCK1S9W2?=
 =?us-ascii?Q?U2Swx+0zQlu/roo575jYNJ172HfGPg7VC8q4PwGyEdooYaWJK3aCGJwriONE?=
 =?us-ascii?Q?YuopFfCWdlhpDbtyYrkPLHyo8Dsl0Nby64oYPzgE4TkAlOjjmeTK9V01AIuc?=
 =?us-ascii?Q?LJyhuahWoGv396sAjM1Hlul42Q++95Egv5cf30V9GZ/SLK5HSRClYJch/hZT?=
 =?us-ascii?Q?igATndmnossiZuNyFcExj8qbpdQepUk2ML27HzZsUFR/TLQnvxbaI9xs8oW3?=
 =?us-ascii?Q?yyRdiaApX3kYGZ6SnfQ+NRL1WyYk/VSf4qxHRH2wKQi5Q2L4qizT+Y2Ec1k0?=
 =?us-ascii?Q?SDTQQQnBHAkmtkj5yEls0F8YferfTWIdkSGhhT5x5uMF19jmpf/o/xngmgnY?=
 =?us-ascii?Q?TEYu01IRD9HtFtJmmzVxsTKEVklgWG11dE1NBIzjqXE6+QCSY0MAjy8OIhcJ?=
 =?us-ascii?Q?AxnYHVJxKY/mh6hVNBKd+g3nEHO5vEo/ZLb//9efOHh2OSLGu8krYaQptZ7n?=
 =?us-ascii?Q?IRZGv8LSXuOu5wUa2doNKiyhgjqQ591lE8HL1WKjB+s3/QdNl4Z7EYLOf7Gy?=
 =?us-ascii?Q?RaeUazBIOQhKrYXpzIqd65Ydqbn3GP1lxAJBem0dmyHEuFGtavdiW2178o4e?=
 =?us-ascii?Q?cwHAIPPi34SlgdfltaqghzC+PBrvpxbT4LOAj1kUNE3Y/bFwGZ8M3yKwS1r1?=
 =?us-ascii?Q?zyHIAQDfjSEyNSt+ECnEw5HdDzrzSjzTVuyG3+8lrIxdX7YAhg9UDTjeV31G?=
 =?us-ascii?Q?Exanl/e5Zw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB6773.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 370790fd-6ff8-4119-cf77-08df5012673f
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 01:20:08.1692
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UkpnMJ0oQNlJCSjck+gm6Qjo3VqizOYQ5hiifGgoYT2FxRBk57A1/szIAdjyKQTvHq2Ka+4BgjXjtm/ZICI7CQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7272
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_172015_268874_05913847 
X-CRM114-Status: GOOD (  23.66  )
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

Thanks for the fix Jiangtian.

Reviewed-by: Besar Wicaksono <bwicaksono@nvidia.com>
Tested-by: Besar Wicaksono <bwicaksono@nvidia.com>

Regards,
Besar

> -----Original Message-----
> From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> Sent: Friday, November 27, 2026 7:10 AM
> To: Will Deacon <will@kernel.org>; Mark Rutland <mark.rutland@arm.com>;
> Besar Wicaksono <bwicaksono@nvidia.com>
> Cc: Robin Murphy <robin.murphy@arm.com>; linux-arm-
> kernel@lists.infradead.org; linux-perf-users@vger.kernel.org; linux-
> kernel@vger.kernel.org; jiangtianfeng@linux.alibaba.com
> Subject: [PATCH 2/2] perf/arm_cspmu: nvidia: Fix TGT address-filter slot
> lifecycle
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> The current lookup returns a free slot before checking later slots for
> an identical active filter. After another filter is stopped, a new event
> can therefore occupy a different slot from an existing identical filter.
> Reset then searches only by base/mask and can release the wrong slot.
>=20
> Reset also matches zeroed metadata from free slots and decrements their
> refcount without checking occupancy. A zero base/mask filter can thus
> underflow a free slot's refcount when another filter is stopped first.
> Cycle events never allocate an address-filter slot, but their stop path
> can still call reset and release another event's filter.
>=20
> First match an active filter so identical filters share one slot. Only
> allocation searches for a free slot afterward. Reset must match an active
> slot, and cycle events return without resetting an address filter. This
> keeps zero base/mask as valid filter data and does not change the shared
> PMU callback ABI.
>=20
> Qoder, an AI coding assistant, helped analyze the issue, develop the fix
> and source-derived state model, and draft this description.
>=20
> Fixes: 3dd73022306b ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE-TGT
> PMU")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  drivers/perf/arm_cspmu/nvidia_cspmu.c | 18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c
> b/drivers/perf/arm_cspmu/nvidia_cspmu.c
> index a0257dc3249d..1e9e52cbec09 100644
> --- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
> +++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
> @@ -589,7 +589,7 @@ static struct pcie_tgt_data
> *pcie_tgt_get_data(struct arm_cspmu *cspmu)
>         return ctx->data;
>  }
>=20
> -/* Find the first available address filter slot. */
> +/* Find an active matching filter or a free slot for allocation. */
>  static int pcie_tgt_find_addr_idx(struct arm_cspmu *cspmu, u64 base, u64
> mask,
>         bool is_reset)
>  {
> @@ -597,11 +597,17 @@ static int pcie_tgt_find_addr_idx(struct
> arm_cspmu *cspmu, u64 base, u64 mask,
>         struct pcie_tgt_data *data =3D pcie_tgt_get_data(cspmu);
>=20
>         for (i =3D 0; i < NV_PCIE_TGT_ADDR_COUNT; i++) {
> -               if (!is_reset && data->addr_filter[i].refcount =3D=3D 0)
> +               if (data->addr_filter[i].refcount > 0 &&
> +                   data->addr_filter[i].base =3D=3D base &&
> +                   data->addr_filter[i].mask =3D=3D mask)
>                         return i;
> +       }
> +
> +       if (is_reset)
> +               return -ENODEV;
>=20
> -               if (data->addr_filter[i].base =3D=3D base &&
> -                       data->addr_filter[i].mask =3D=3D mask)
> +       for (i =3D 0; i < NV_PCIE_TGT_ADDR_COUNT; i++) {
> +               if (data->addr_filter[i].refcount =3D=3D 0)
>                         return i;
>         }
>=20
> @@ -748,6 +754,10 @@ static void pcie_tgt_pmu_reset_ev_filter(struct
> arm_cspmu *cspmu,
>         u64 base, mask;
>         int idx;
>=20
> +       /* Cycle events never allocate an address-filter slot. */
> +       if (event->hw.extra_reg.idx =3D=3D cspmu->cycle_counter_logical_i=
dx)
> +               return;
> +
>         addr_filter_en =3D pcie_tgt_pmu_addr_en(event);
>         if (!addr_filter_en)
>                 return;
> --
> 2.47.3


