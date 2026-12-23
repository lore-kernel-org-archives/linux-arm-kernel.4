Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A15606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 05:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LVLO1TLI;
	dkim=pass (1024-bit key, unprotected) header.d=tesla.com header.i=@tesla.com header.a=rsa-sha256 header.s=selector1 header.b=nO6UvHd2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:
	Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6dFJD7s26XypG9fLyCIeIZ55L7lOQHB/nvzhipEFzxQ=; b=LVLO1TLIu9qTUdkxPKxf64BOlw
	ebJ2j6w3MfnyeJTWeCf4KZNnByXz+hpSrxGrEtW7I88ssut0e9/nsx618AmvQWZYCRS8h+Zk5j/kG
	5GQMEObDNjWa1FaG5C9Mwr81xKQtPvzG13wvnfQ7aPnqCe57ZcSU1kcOcJqZJGk10i3WEU7Qwog/u
	LpvVlSwYSe0s+OzFHSY2ZQZqc6AEbvDBbRSwiXvJAs2hx43o3eEOSfYNhjNGArIUoBZAH5ChaF97X
	AqW4U5NgT1xRogdtc9y6S0weooRf3px4DK5rNROQr/Ww9ZE25MhrcA1Y8D5Rs5O/bSJFy2NB3+MKw
	a+I1kikw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgET7-0000000CPPQ-16Zk;
	Wed, 23 Dec 2026 05:00:53 +0000
Received: from mail-eastusazlp170120007.outbound.protection.outlook.com ([2a01:111:f403:c101::7] helo=BL0PR03CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgET3-0000000CPOp-0qaV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 05:00:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W9qSl6nxrBXYJ2nk/xbtw6Oqo8B7wfXh7fHNVJlWVtMxxpkPv1TL2hgHQKkAnFRPKEK1QyzMx5GlQrS3h3PBnv77GT6bWk8tGiFhTx9tzf24WU877q+NggEFaWkmLSijykWP6MOUtGH1kIQI8aMEdx79enxMh5uRu+gUx+CMuTT2grQQHxFW6Dg7V2UWQJwSRdCMx5+SDk4l1GK7WI+ll6C6nmsIB63vrZ2UC9wziiwyhwKlcDDpN9eFbtRZFRquAZ8yCHzLGv9J4E6jrJ9yCqIOwkNIKSrRSMBrXscBL1WLrrM0FRwZzs3Hye/wNq/KebHgcalfKPDzVFbm65iX6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6dFJD7s26XypG9fLyCIeIZ55L7lOQHB/nvzhipEFzxQ=;
 b=Z9xYZ8YIyqpzA6gMNfbkCtDdy2aZ3Ixjx521CPUyVqG3pFVmUh83q21wuBk+De5wDFnwQqjwy4cSQTQjvy43pB0bsf8ifuYAV5HaYE4fmBTjcCD1vFwgI19nAh5eJSTyetgEzfvDPi/4lfM+M+tr4N7HPGqvkgxFQfTnjjzMQeBt2I8QBvXkJJPBRW+obhZWZRNdm3Kma3+coUdAwgACygsYxDNm1v7HeQKzEimQeVPKoDK//ZhJROsvu4N3Or7HPgJwo7xd0HWN9VrJcJKCXoen7WwqXpy9nx+G8zsjnqxhcdNAz/W8To5Id27YKfyfaMQiNzzp1AdkM6QgZMNs6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=tesla.com; dmarc=pass action=none header.from=tesla.com;
 dkim=pass header.d=tesla.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tesla.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6dFJD7s26XypG9fLyCIeIZ55L7lOQHB/nvzhipEFzxQ=;
 b=nO6UvHd2z21Ynn3OFWShShbXoWsPRPoGJYjpZe+3Z74DlS/ixe+7mOW8trGc0ge4ipAH6dnKRKx0Ls14miWCyi/xw2Hpdgo/DjJdwnL69fxjCT5FZZuqzppGuCTSphLcIvlgJbqjX4o/4GoUF5G+M5U9J2j1lFzUj4a2lW4MpXg=
Received: from BN7PPF175DB1016.namprd16.prod.outlook.com
 (2603:10b6:40f:fc02::706) by LY0PR16MB631022.namprd16.prod.outlook.com
 (2603:10b6:404:208::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 05:00:44 +0000
Received: from BN7PPF175DB1016.namprd16.prod.outlook.com
 ([fe80::2cdd:b03b:e52f:13ce]) by BN7PPF175DB1016.namprd16.prod.outlook.com
 ([fe80::2cdd:b03b:e52f:13ce%8]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 05:00:44 +0000
From: Charlie Jenkins <charjenkins@tesla.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre
 Torgue <alexandre.torgue@foss.st.com>, Sasha Levin <sashal@kernel.org>, Johan
 Alvarado <contact@c127.dev>, =?iso-8859-1?Q?Bj=F6rn_T=F6pel?=
	<bjorn@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-stm32@st-md-mailman.stormreply.com"
	<linux-stm32@st-md-mailman.stormreply.com>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] net: stmmac: skip end-of-burst TX IC while the TX timer
 is pending
Thread-Topic: [PATCH] net: stmmac: skip end-of-burst TX IC while the TX timer
 is pending
Thread-Index: AQHdkpi967ALgVfgFkWefe9s4a6dlbdqDKgAgAADRoA=
Date: Wed, 23 Dec 2026 05:00:44 +0000
Message-ID: <aytVe1T8o2DV3MUT@LUSHFWLN903JX.teslamotors.com>
References: <20261222-stmmac_burst-v1-1-c247e3500dd2@tesla.com>
 <179800134056.3287.3766017603369644194@kernel.org>
In-Reply-To: <179800134056.3287.3766017603369644194@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=tesla.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN7PPF175DB1016:EE_|LY0PR16MB631022:EE_
x-ms-office365-filtering-correlation-id: fd734d3f-5176-4975-e8e8-08df60b1b394
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|18002099003|38070700021|10067099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: pumw10m5+zhGzWlWCy8HLSB4alVyqs7TTa4KPgC5KzbOIlYn8f4RJBBPGWaORKr8/40yT/QXBRd6VDYXoj7m3MCe3lk41WvXi4dW/1EWpg8McBLPqeu43qc6p/yf8tNsyQhtQl67qIUoZVCIqOUkEj3iQrqfnyWXLxqIFvUC5wgJc08Jr3Mndx0bThtxpdChfCcArsqF1AOOk2Zu7UJ8gWtqk2qf1nUWBU3jN5zQhMslm2B61j0F+SfqE0C4ZSceuZGyNhI+/aLNen8HOkxzttegGJOf17CU/oI5+sWpdCoLh2+Ji/4qApf37VdVbOdIxHeVPVUMRMCOotakki+x0RnI61Vt43Ug0P3cjRXsCtG1pQrP3Vqqsaxtex0HZgEvLgyRW1xi+UEx6CtIwGQxNiJEsuyohWeTCrmFRv73WRdMb+3if8BjLC3eFNXlvv4Mlo/eul/+nObX3/rsMK6lV0E+ya2h1paMosTunN/AebU3VpgKrAZv+VCNb0ocN7pfeHOyXdEXiR1Km5BwLTsNJuK3t+dD03awNUmfzJq6DSS+RDWFdz8KfX6n6/78SPGo72j32fB0xDvPfD2Pb88F4bmK+zW+KSnwYdH7sJLh3XFZMEMPmARV4uni9r8eueoZWK8Y0O+h7p54G1hmdjC2jMErRfnxTRsm+eJOB1/1mM9PlzrgfrDBmLuGQCEbN4A6s+zitfXXKucoEzm0/VeAiA==
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN7PPF175DB1016.namprd16.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?ovcoW6Qrq5eat0a7wgun2BDAd5xw3WqJ2yvcCDFmznY6tcZ1dH/77GLKaL?=
 =?iso-8859-1?Q?IU2TL6bBgi7Bw2SNLgg+wWtHL2ZeEyYO5QLQoIGrga6gXvr+zSNgdW+XTL?=
 =?iso-8859-1?Q?boIQn66nV89ysKes1gtx7wa9K/RPf3u+x2FPoieVk44vQfU61/9z1GVaea?=
 =?iso-8859-1?Q?HZ2S5PU6WCpiKNi8JG+mAg2+elrDUOC9K6bsqkUKqSwqpkOzNnOGjrFysD?=
 =?iso-8859-1?Q?jAyD29vce2NGoxvI8lPqZfzhfqy/8oOys5/RzxOWJPS/RVEd41YYb2xpQg?=
 =?iso-8859-1?Q?uABoR9iP6OefpXU8wqAMApBHTcev5ylVKg5UFvjg0GkHtUdgZ2I/kNcttg?=
 =?iso-8859-1?Q?0YEt30D+SbAipHayYz4uJMGcjimY6hmFzTo+8erF3+TRcfE0ibYRZhqp3n?=
 =?iso-8859-1?Q?F6yChT61wnpJwYECIZgyA1bPQuQxc1HlgPtYrdl24qblqBOn9//FRvAzwA?=
 =?iso-8859-1?Q?7qdIdfEWe61qIhKCWdclDFUo59rh/liLAq2jY4xfQRsK5Anh+aJlaMPYju?=
 =?iso-8859-1?Q?/fmsI620NunWZwFMR4h6GSHgC268ZhW912oq9XYtUEsaPDiGraTRCERXee?=
 =?iso-8859-1?Q?NFL04/bX+qPPrHktBVFSAMyhHY4HMnJhoi4hdeFMAFP0z25IcTiokK9FRb?=
 =?iso-8859-1?Q?qn5IvEAuH4+DJsi9P9f/QdL6UgKjZnNCZhM+Z9MqbXtuiaEAXBNMIYZh2R?=
 =?iso-8859-1?Q?43o2Yh61rdHM3b/j1unMs1SKYW8LYMYzqe2dOELjFFcQVkQgPITH7h+lHt?=
 =?iso-8859-1?Q?1MG8KKcSQQYKoSRb1nqyQk44ESrhOdcN6073+3uDXhVEMa/GnlfCqZR2UX?=
 =?iso-8859-1?Q?GH7sVRKUrsEHh+aj9wRtpMB+4GhD6kMpfQ/78yIdlQHA2tnhcoiqROIi4x?=
 =?iso-8859-1?Q?YMQQRsw32PqReI/PP4I9FR3laV535hSsN3KsHeHuEL9pUAbdBp1hYARdJ5?=
 =?iso-8859-1?Q?1KOeDijRZvmYqy6Iz8TIj8Gz8Yq90BzJrO3FwdLT2YV7/+738RUUdTK0X9?=
 =?iso-8859-1?Q?B22AV7cyVAzgSt+HubcpjaGUfqv5UftT9i9UHgxN8GHuGmggmMU45BlZAA?=
 =?iso-8859-1?Q?Olev1CcWOQDZ6ncF7/uFtNiWkoTvKL5TyBjlfEfQEVPwx/S4ZW56QBGJN7?=
 =?iso-8859-1?Q?IcUj6YKnqmdL+8qGmAsUDK2pdxo1UYK+/SqvtnAcnNictVLgghAt3i0UeH?=
 =?iso-8859-1?Q?oba2G4AqkkoG7/lbI9ktgW+5tdSOEBBEvr5/A9oZh7XVVIy2MNX0p+5DeB?=
 =?iso-8859-1?Q?tc0EEETS584uvar1y+mpWqAeA3pX8qt183iPLhzjdynqG08S0RdQD1aboU?=
 =?iso-8859-1?Q?lEWh2mqFK2rdZkZpNH+mBwa7IFupHgR7SW6qHYuF+KqkzEg/BLdmnXSOUy?=
 =?iso-8859-1?Q?PsCK2bLCRzijFJ6JamE46F9xDA6Ol4tVotZRJ/3wMx8NxOJg2fTO+UV+XB?=
 =?iso-8859-1?Q?+erc/eI3zKGou0KQYP2e8k6C4hpd7JK2S5xAXfnlnytVOv/Tu22bY1A61e?=
 =?iso-8859-1?Q?yszo1eOchEZJN4ItRZ1g+IKuzOx6T9beMqhdldpoymtBUPZuyg6dbQhGKQ?=
 =?iso-8859-1?Q?DcK4Fjp4aZ0a266CjbZTVdTDYipkvkl3WgMU0/EojmoqffRF0LQuAJLlyy?=
 =?iso-8859-1?Q?1tYr3AJ7a5w9xBkMOrPML3yk1kiOtPEpNyiHqvR5hlvB2Z7tBBUbdu1yQa?=
 =?iso-8859-1?Q?Zn1f2FEp5VWnWdtOd67NOpIVi2MhdOEHfKTYDze7VzKZHziU62petI8jWu?=
 =?iso-8859-1?Q?+fctoDMFL+kkKURe6a9gf0un1UhWk5YL2kmKAAb7dltiquEAwZ5R4KF24K?=
 =?iso-8859-1?Q?Yd6dzxu87Q=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-ID: <2C66EA87CF817F40A7E8C6B420A14435@namprd16.prod.outlook.com>
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: tesla.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN7PPF175DB1016.namprd16.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd734d3f-5176-4975-e8e8-08df60b1b394
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 05:00:44.7430
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 9026c5f4-86d0-4b9f-bd39-b7d4d0fb4674
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xoVzNat7sUcwfJRvSqgDGA67errJOCf/79M8IJmiMFh/gpCmCv8v4SR0IYPIo2e5FdRmae2TU+boPVD8Meizyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR16MB631022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_210049_368223_3929CEFE 
X-CRM114-Status: GOOD (  17.45  )
X-Spam-Score: -3.2 (---)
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 04:49:00AM +0000, netdev-bot+sinfo@kernel.org wrote=
:
> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested on a Tesla FSD SoC.

- Charlie

>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.=

