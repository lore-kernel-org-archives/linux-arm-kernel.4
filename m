Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F72606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 01:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AWETn78H;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dcyxXk/Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gFgI4rCNeuladZo6hmYhmWxfnD4PzfS8jx+31E/+4nw=; b=AWETn78HMROjs+62NtRVzg6ERo
	bZjcvSfCV6xeMD4GG+6c+tHpU6kinlwRd9dMkpxk6r2d3xzJRRGL2iVUaQIcz91EQLCvNboxTTdzl
	Hbj8M7hK9Mzb3tOXNYo2zkNFFj50cb75exLMMgnpQ2/IPRDK6S1O6MFVB/0YhccGXNxv7/z15B85p
	cFw/hQXgLYgeUptSIBI8PQY/qfrgQ7OsTAGz5QNkyjnJef8M0QpMvKGsZ/V0Ivgtz7ysUx4MCxGd2
	4gNDg1VyDA7sGQT89RS52EXoOj5y0mdwlYwY4e+7xcPD6p9dYO9pOlS4Wa7NDtKyOb55cVz2ksQsK
	6YkZr0iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYwX-00000009r7e-0Pp9;
	Wed, 02 Dec 2026 01:15:33 +0000
Received: from mail-westus2azlp170120002.outbound.protection.outlook.com ([2a01:111:f403:c007::2] helo=MW6PR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYYwR-00000009r6o-33ay
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 01:15:31 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CzyAyDcAWqg29EmpX+nuHYN3xdOj1gCXV0HU9btKjeOVfvjYmI3RFiIX/5JQnwrITFKpsZW4oX0nJSxdHtQhJtyNCykJfXKFt8XqTlRx9QP/1chzllJKaO94Wek9Y8YT6ZBrWY9lderZ+g5eNDoFJThpsvby805doNmFuhxZdetwAN5Z0aTS3XCqpsAbn9JnP848r/9C4+dgaV72UVX5v9nXHf0S5onpucvc4gdilV/Fcq0QvYJLVN5PDOAwDm6JwWtwGecQQbKm98KjvVLsVRGVs8ukaLVyVyPGamEZ1QrMh9ZBhflVN7VbSvpQGzsllly/0w34HZCpnLl27Dri7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gFgI4rCNeuladZo6hmYhmWxfnD4PzfS8jx+31E/+4nw=;
 b=BBlqqSo4TgWEUSeFsiTYo1VCkcTgfq7b9YkWSGLxSnBsDqQLWhDkXB8h1E1q8rYofLDDT3IQyM4f8Iu5NR8tEBgc1ofvR6ldKu5SwF/txC4sacZOumvpNtza2K4Z5rDNiEKPhU3dSWlek0ywiYuZkw5aXgU9tkFseDmsZuJe7Ko5wz2+oVg/cOhIsRPkGFlY7K/gVFHE9lExX2ysEsZCuGak+EpqWCVeclaTqAbuPQDFWIKjbrd8+NNp6SMkkzlhKvaipjH0vSXVjnf/rQ+kj0G91JvlDPlOyAzw94RTSXSc5Mfp654J4lPbkguJ74/hWRzLauyMU0K1QCadlb62hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gFgI4rCNeuladZo6hmYhmWxfnD4PzfS8jx+31E/+4nw=;
 b=dcyxXk/YL0cNrZBFNgs0/RgvAcA1V9crT9tS9S7LXps0tYhVhBLqPFfFzjCCYv9vavXDf2EbAQPnxCLrVuHcNVG1o+vUummDyd83CzjuqDw4aMbwkvQcrK2i+M2br5qLwDTnFXp/VJztz17LSqssrIJDK/7aQRWOFES9F+Bb0VleAantCfnFpJJzz8Fj3PXuhGGfVZoqwiLfyVNBeJ9zqGYYzydJYf2jnkzqiRvCPaYJA/9dIWr6bW91wtZsOJ3c0I0puD4z7Ek2qTOC/1Nb7n0M/oWNlJZd/vNDWGsPiFYe4Mgok6HGKX7DBEs9sfJ7JPUNPQDff1X+zKxUEWY8+w==
Received: from SA1PR12MB6773.namprd12.prod.outlook.com (2603:10b6:806:258::16)
 by CYXPR12MB9444.namprd12.prod.outlook.com (2603:10b6:930:d6::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 01:15:07 +0000
Received: from SA1PR12MB6773.namprd12.prod.outlook.com
 ([fe80::ba62:69e8:261f:1cdf]) by SA1PR12MB6773.namprd12.prod.outlook.com
 ([fe80::ba62:69e8:261f:1cdf%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 01:15:07 +0000
From: Besar Wicaksono <bwicaksono@nvidia.com>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, Will Deacon
	<will@kernel.org>, Mark Rutland <mark.rutland@arm.com>
CC: Robin Murphy <robin.murphy@arm.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-perf-users@vger.kernel.org"
	<linux-perf-users@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Matt Ochs <mochs@nvidia.com>
Subject: RE: [PATCH 1/2] perf/arm_cspmu: nvidia: Reject missing TGT
 address-filter resource
Thread-Topic: [PATCH 1/2] perf/arm_cspmu: nvidia: Reject missing TGT
 address-filter resource
Thread-Index: AQHdfj5sTJH4PaPW3Eq/xVDhQ+lCh7dI+GqA
Date: Wed, 2 Dec 2026 01:15:06 +0000
Message-ID: <SA1PR12MB677353BEAF63A41E7EE68A2CA04C2@SA1PR12MB6773.namprd12.prod.outlook.com>
References: <20261127071021.820833-1-jiangtianfeng@linux.alibaba.com>
 <20261127071021.820833-2-jiangtianfeng@linux.alibaba.com>
In-Reply-To: <20261127071021.820833-2-jiangtianfeng@linux.alibaba.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR12MB6773:EE_|CYXPR12MB9444:EE_
x-ms-office365-filtering-correlation-id: 1324b90f-ed97-419c-9b4d-08df5011b3bf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|5023799004|4143699003|261009223027099003|18002099003|22082099003|261021123027099003|10067099003|261028144727099003|56012099006|261026140227099003|261022105027099003|261102123227099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: 3cZ/XpNxXEc7XxAPFR+rv4eJbTzCF04aF89y6EkmZsWvMocHNy6f8/40B43dpllpZKq/TuGFkNNs7vplluqBgXKNUZ7R6fTsoINaSS6H6uBoJ5upCw++D7qC+WeEGWhjfI91LuwLsyEB4Ea6+dpTpPj0B8EPaErtFJcv3YgsygOupqU2JLsZCwzHVXycJMwKpMVKzY3+sN944R0c7CZ6rL+2ZVMkX3Rzn0oHVdfWJklhzwhTdFujBHVC/9Es6PmBqgCjuue74MgjN4wRD8Oj5znZ1XWR6CTJxl/cxnEFjwGjpmWLKoAuAwU4pgAYOl3Q4QKiRCm9kJTV0EAOc4tiIJTIIqR/Fe1EOqKbrSLv2eQhq55YrFDFDDbGY4mJE1aE99rvI0VrWFFTIOTiFPSXu4O19OPsZJ9YMkCvaJqke27fdyZ41VubpstAC74uHxD/lx/ysKYiYrbkyo+Pm4zCX6QT4seNmuO798tXIOyei15N/Um8wU8R/hnyLs63Ux7HQx1F5FISeftgI8PZLHsTmZJXJQkOG5sejZGm2NiKhDFJldGegFx4fHASeVsodmk/xEh6yaBwU5lw9fRd5pEMJ/+0MLOkXk6Mv+LXjkO5JuNnK8GbIRDXFZLvvRB/xIiBeGoti1r6uJqMNQuIu2Xkx+A192EHydjda3ZIA0p1/j6gfODCuL7Cs3PvKRd/vZmrn9LLupWk20D6tcH3JAVAg8RaVdAV+wB/Egl9YLbUzVY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB6773.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(5023799004)(4143699003)(261009223027099003)(18002099003)(22082099003)(261021123027099003)(10067099003)(261028144727099003)(56012099006)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?w0LYkQDIsdLWUvTtdNUDiojU104PQpc5u12OAjJzQPmpbNGyA6c1Shz06ykX?=
 =?us-ascii?Q?X4+Y3qXc6fo2vbdkswvbWnAqF9Nx78+35KMwddqhA4Xfekm8LBjVXmAQYuMV?=
 =?us-ascii?Q?myu3+gZXGcBtoJ1h68tyhC5+935bNphZAEclCBOuL/teoL8vlAIyI142JdQk?=
 =?us-ascii?Q?FNsxP0vtos7xGD5p8/0yMFeJ/EVTkQn1Yp0Zi9/ZJWklz1iUThuyZPEi2NyV?=
 =?us-ascii?Q?60U5VEk5GcoMiuRyxdP/wn7tRoqSXUMMVNa5SXnhOuSJAykMFN4jtyAZUOkJ?=
 =?us-ascii?Q?cx2ia3+ipy7i6PB73BMbHn0eInOf6PAtirJ2qRtU3wmToAA5rCojiPSELqfH?=
 =?us-ascii?Q?sTowtow6+XzSdjRMbqTgWKkMA1my1SrdE/8x0DZBhNb5aJj32dAjZtl0FdDy?=
 =?us-ascii?Q?MwpTvP7GA0kABvC6XPqsoCVwMx19a/rd4lvaw1vpD8f8JepieeH+xUAfvO5g?=
 =?us-ascii?Q?IfXCb05x4N9Ykw6iuXaQ9LLEMBnbZwUaMnqqFe/g9xxLIVb4ZLLf6UkRRIyz?=
 =?us-ascii?Q?SKiBxcO0b0GfFfBUJZDaZod+SZrJBJ68SsL189++3UQesbNF+BJJvRhDQmcY?=
 =?us-ascii?Q?CXWuXrrjoBYZmYT+dPKRhXZ1b5lJTCVVCqgecn0Grs6DkTGPlQcDr786Q5xh?=
 =?us-ascii?Q?4dfz78ghHcl2V8FUzGSOBKEIG3l+QgeoCS+G9Yge6si6QjaysoWfBRJ3PpLg?=
 =?us-ascii?Q?SAoc5wGRk6tby+UME41VlupMeKyBEQTYf4Er9CDjtGQ4gROG8ka/4qiefjjk?=
 =?us-ascii?Q?3vNyFZApoXm42H39+KYaX7sqghSa2qmGU4ur+jKcJGn8sWpWexLCcVgw6hQd?=
 =?us-ascii?Q?HmJkEO+DPpwsr3kB3rXQ9BdC+X99gfFc2a6UMfpjhNU0Fg6T/LPTshGiCBej?=
 =?us-ascii?Q?jaKmiTOIUa7bq+0lWMT7IqTnwomao3dDeMHNOTsaTUZzVWEAEpyAgfLbM1yl?=
 =?us-ascii?Q?FM9higKayR9NPeLBBClhyacRjpYMN70Dw1Mor+z47KBRTs7dc7ICOg58Ztuw?=
 =?us-ascii?Q?fr21k9Flajv1SgsFVdoAFOqjFQ7jF5msDXWFTDHblalN92BlslG/p1wF02xb?=
 =?us-ascii?Q?1AzrFUfE8enoIPEbhtxMkNpWSKSnSmSi2T7xeC0GxpdmFOIzjx8zhaggMwJu?=
 =?us-ascii?Q?yYviZKQfsUND+kXfgqwTGUmY/wOYMO9pSLvSZ1o1Bh5iw9H66w5TcaqLSAjA?=
 =?us-ascii?Q?zBWkGegJXEdpRc0L6+Uf1zK/lnurVP6NRjQLYvsjlrPDo28HYx3Y8S4rBF+A?=
 =?us-ascii?Q?+eX8qHOf+MHV/EqTSEbWPO3Zylz+HJYGG4ZlHgbtTc9ATR+GZ40IrSVPX/uZ?=
 =?us-ascii?Q?RKc7rYNKTHTIg5r8oQI5uxtlvx0SH39BPXbC31EVxqijKTZEHZPPpZfhnCfB?=
 =?us-ascii?Q?2wlCPACxqcVqQS5G6Hqlgf0phqYgqkfiNJeUTleXU8oNYJr2dWl5epqURLpW?=
 =?us-ascii?Q?FUCT/sMVUWa6tOgvUKQL2HPoXd2jSdWIj6zR/DWcMtOkXENL/d5CfSexBM5o?=
 =?us-ascii?Q?t8+Z2DRRGeLpyMxRaOWEpfw4GJsmhLV0JfK6R76BLYF4g7GeGJnXlRLmGFHp?=
 =?us-ascii?Q?ioyklVNOpZlaMkUPXkVQgYOAuj0ojly4mIaV4KycTQ3iOsLLl7Dv8HVTJe3k?=
 =?us-ascii?Q?rXg9p9+H6GxQrDyzOJfh79PLWGDQiZ4iir/6P+3kKdaY5G39xAKpXdHzE+cZ?=
 =?us-ascii?Q?vyFT90Uk7Xb5H/9v1MmSE7YsWOYi++phXhBYho/xpm8EP0LlebST7P8hUcZU?=
 =?us-ascii?Q?i7OD4d18KA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB6773.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1324b90f-ed97-419c-9b4d-08df5011b3bf
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 01:15:06.9129
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GcTKMDSi0aesY5GnuBjo9XI+a5nXAl4GqXGHex02QGbynlC0TdtG0p28plprGwCRkYM9OhGTX603pdz7GPErRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9444
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_171530_333988_7A3AE4EC 
X-CRM114-Status: GOOD (  18.99  )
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

Reviewed-by: Besar Wicaksono bwicaksono@nvidia.com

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
> Subject: [PATCH 1/2] perf/arm_cspmu: nvidia: Reject missing TGT address-
> filter resource
>=20
> External email: Use caution opening links or attachments
>=20
>=20
> acpi_dev_get_memory_resources() can return 0 with an empty resource list.
> In that case pcie_tgt_init_data() leaves addr_filter_reg as NULL but
> returns success. A later address-filter event then writes to registers
> computed from that NULL base.
>=20
> Reject an empty resource list with -ENODEV and keep the existing ioremap
> error propagation. This turns missing firmware resources into a probe
> failure instead of a runtime invalid MMIO access.
>=20
> Qoder, an AI coding assistant, helped analyze the issue, develop the fix
> and source-derived state model, and draft this description.
>=20
> Fixes: 3dd73022306b ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE-TGT
> PMU")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  drivers/perf/arm_cspmu/nvidia_cspmu.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/perf/arm_cspmu/nvidia_cspmu.c
> b/drivers/perf/arm_cspmu/nvidia_cspmu.c
> index af256f662731..a0257dc3249d 100644
> --- a/drivers/perf/arm_cspmu/nvidia_cspmu.c
> +++ b/drivers/perf/arm_cspmu/nvidia_cspmu.c
> @@ -555,7 +555,10 @@ static int pcie_tgt_init_data(struct arm_cspmu
> *cspmu)
>=20
>         rentry =3D list_first_entry_or_null(
>                 &resource_list, struct resource_entry, node);
> -       if (rentry) {
> +       if (!rentry) {
> +               dev_err(dev, "no address filter resource\n");
> +               ret =3D -ENODEV;
> +       } else {
>                 data->addr_filter_reg =3D devm_ioremap_resource(dev, rent=
ry->res);
>                 ret =3D 0;
>         }
> --
> 2.47.3


