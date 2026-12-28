Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEE5606A687
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 03:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TtGF9lzj;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=ZLpEadt2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B1nyLsBiTcTNmExKDsIHNdQ6oir/87+HV/YpW7GsNtA=; b=TtGF9lzjf1q6slqV/CbGxVfYGd
	/EqsC4dio7OqDoQ/lvYegB16xYH/7FeuC0ztbHqGaispGvq02HnQiz4SV2S6nAplKPEZRohil1nd7
	g0k570QFZdNn52K1PBrPo3LDpdCz75SnZ0GZRRP7U9ecC+b44xnWPTLE/BNakRsRMDYlTzlJzEr/W
	TxgOHlniwxlfPhHUdnJBzkePEnKMiLXdW7gSf9o+DF1Alqjexy3jS8DkpXEKcyesuE+fLuqncYN9U
	aKB9yH3TCZ3rWUNI1YsZL5m0Ok3S4KPDxPIwoNAzyuivswjdX1k8RZqGQT2vCPTjiQFHk06CZzFyl
	ZQ6THerw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi1H8-00000001VWd-1LOh;
	Mon, 28 Dec 2026 03:19:54 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi1H5-00000001VW3-1U8x
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 03:19:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h0qkKH81I/5Y1nJI4IWefKVp9oUs4zZysEB6+7V1OccVrVemmjh//n4Glk+VwwBWDxOYufGH5RBeoF1C0BIxwj5r7QEwQczHXc8dsX6sSWu9TyoZljD8rPeWDeT+xdD0/gINRDjP9OLD3g/FCD4/vBSYBdVchdIMnpLnx0LSoi5xslg67qWYiX0vUDHxAcmvoItzXwQS94OFmZqrRKZ5pxb2pTN9YF+MMebj5FGLeh2xS1/xuvXApgXkGOZPZpCbbCRLtVqWZhPDtjqvsENzjmnjoqUQhsfhtKHq9rNV4NaQBfc8TwkGcmBJ/rkvzeQTHMFBZGNftsZxKnZtF9UCWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=B1nyLsBiTcTNmExKDsIHNdQ6oir/87+HV/YpW7GsNtA=;
 b=Y4Kxl4aSLqegbpznrWLP5LDm8MjU9d9AgoWj4BibIjq/KXSwjKj1jHHp2yr5QWYKNGKV5R0GU34XEE768Y6B4gon5dE1Yx3BtU3ttRzNufFFwHWJRYw5iUzB1SwKvduOYVHy5inuTVDxIqijxwCv5XhmaxWTfUattKqGc0SWxO1HGNXeAiGKM47jnJw9/2wQKguTvp3hnvKxjMUsSdgn9tktQbxXaDo4iNg6IGWYymy8EJ9K+/zoiu8zP51KQudHBlK+/DryyWMGlZ1npn2eAc9NArppb1fdU5XNn6ZWEpNzJ+DF6V34T9C+pm6mbHA05lOOWtM/kfAXIyDG6iWBhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B1nyLsBiTcTNmExKDsIHNdQ6oir/87+HV/YpW7GsNtA=;
 b=ZLpEadt2JCRQGYCvH1B2/a+fMWlcZ9Qkoo+crOX8WrJIljNvXRkJCO4NFijKLwBByKrof0qE8Ban7ikV2zT+6zpgsoygy3xBnM3ANg628eYGCSBp6ZqAu+Uan8abfvLlqC1npsJPgJiD2wIGiVYfKHAD63BP7UM6kSVTBmTzf+QrR972LzPSBt/aeboXFNX193ATpUwsxbOZvL+2OdBKoFfySnvgIXebpm+0mi6UFLSiZcWZO+GwNMTxa0AJB4eRy7ixsG4jpGlTe222+LdweW5kaWCItipVThKDzRgvgZsi53ytdUfPIgRA13HrX6krmVmpvKJpyz/uqDE5YWzUPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com (2603:10a6:290:c0::7)
 by MI3PR04MB12439.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 03:19:43 +0000
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151]) by MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 03:19:43 +0000
Date: Mon, 28 Dec 2026 11:21:32 +0800
From: Liu Ying <victor.liu@nxp.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	=?iso-8859-1?Q?N=EDcolas_F=2E_R=2E_A=2E?= Prado <nfraprado@collabora.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Manikandan Muralidharan <manikandan.m@microchip.com>,
	Dharma Balasubiramani <dharma.b@microchip.com>,
	Hari Prasath Gujulan Elango <hari.prasathge@microchip.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	Hui Pu <Hui.Pu@gehealthcare.com>,
	Ian Ray <ian.ray@gehealthcare.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 09/23] drm/bridge: ite-it6263: stop using
 devm_drm_of_get_bridge(), handle bridge refcounting
Message-ID: <azHVvOY_zcVg_0n_@raspi>
References: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-0-ef065e26b301@bootlin.com>
 <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-9-ef065e26b301@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-drm-panel_bridge-remove-devm_drm_of_get_bridge-1-v1-9-ef065e26b301@bootlin.com>
X-ClientProxiedBy: SG2P153CA0044.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c6::13)
 To MI9PR04MB350878.eurprd04.prod.outlook.com (2603:10a6:290:c0::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB350878:EE_|MI3PR04MB12439:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2a59bb1f-94ff-4854-9259-7c93fe7979f6
request-id: 7e3211fe-170c-4ed7-98d8-08df64916ae6
X-MS-Office365-Filtering-Correlation-Id: 7e3211fe-170c-4ed7-98d8-08df64916ae6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|19092799006|7416014|376014|261223233116899003|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261026121527099003|261009223027099003|261009221227099003|261102123227099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: 8bA/CqJ20C4rtTqOU022N3ztSvYmfcIR0yTNuHI0tEnDLkfLoMKuZfLJUCPArrL6wPtBEqErVIEiouek3R/qEOxnoHNxf9gT6VhEB29/I0lKQg+vZzZlfu8zEkXTlim802/mtHsilRRh3cph52SUYpuTDaWmhwZF8AMrRl36y1A1SSolxsL0jq/w0VLqiGvQPnZLd7u7PDzy7L3vFiinyav1dhFL7EXNpgtJ/jN7mcps9lQNP7v2b8tKY5y4ZmgNxp/Kak8EOJIXDITi0BJ1/pPA0TBZ7DMOYc8hHGymGeo2cdQy9S6wrfRRUCGzFyPi/gBfaRYV5b3n+DHhlQaOls7Bxop9aNl/pD/+Q3VJiYmO+QC28VSTqnebNXf/LD3C2CbZBi/YrltkzkYu4k7W/8pIa6J4g9ScKHxWww4Ov8nBlZf+rwO84bSK389U05h0m6hdQR8eWT9xEgz/G/rpR6GZ4jPZSmmdaAZS7/8f897L5JqVbRf1xFHwJh/luBnMhGizqfJvPTLt1XCKmeDSyc+tia9I4DYuydmsgYrjKfgRIp/LApUpP0Mo6+YiHdnBEK0DKcZGgBffOLTGCeNOWWXolF627Jnbffk7DQdM2zGLJY24SKwURiXY/Sdz0pSjRN/O1e9LPCdVQUm2DhdWX6QOhaV8ohh0S37iT04eiGw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261026121527099003)(261009223027099003)(261009221227099003)(261102123227099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DHwOYN3zC2uP8DaD1kk7OfUogwZHlFB7CpMe+SYtbqV2CXR3qgVlUJqlOFH4?=
 =?us-ascii?Q?Bszvd9zUjT+S0mjx08jjCLgt7LFOxstZ9iufy1bNjzUcO8GwEm23g9yOrKHE?=
 =?us-ascii?Q?/72/04nZx6g4d4eag+ASk2N0I9X1qC6VgNWNw4tChBXPJREJu7+7EUBXNjR9?=
 =?us-ascii?Q?qR9W9W4C6tKvHlYcqZb6eIqAGRJ6ltPQq1ZxSxcrAK0MaAxvMX7H/LUEmgAf?=
 =?us-ascii?Q?v8blpMMZX6iJO/X/bt7UgGcZfrnbUZIf0iQjhSaLcCzxX+xLMePK17EOMAJf?=
 =?us-ascii?Q?HtgB24qOb76SBerNDE0J0JronwNPEH3HjmFwv4hpJa0SW5920dio7gmNeKTC?=
 =?us-ascii?Q?q+D+yv3fkotrd+CZ9tgTbYRQzEk60hrbDISPH+CNAohmm/dAZPFiC//QtzAs?=
 =?us-ascii?Q?JF9CLOqzVmX+xz+7tA4FGcvYv7S+nVtWTblPOndJaEzUraGjMVjf5Jn+Ac9q?=
 =?us-ascii?Q?msfDD8TqzBT3rIP7dGG5TS0mzfuTvRMGfU8QR2eyXLYjnLV9Hie5vXDQanc5?=
 =?us-ascii?Q?i4VvqRdL7s+4oO8y5hs9LvMSS9vaKuBehaLCtlfgN+/Ltn8GWu5gp9B2BssZ?=
 =?us-ascii?Q?MG1rfvE8fE/r1rmVv2gYIN31Fn0APSanuxsP1wup34+Md64RTwHC4BXRVbmn?=
 =?us-ascii?Q?RRyQ6YFzhD3wrAx1Hp22qzIGF0BWB7VxA7HT3NYHDfgu4KXH5rDhsqwKmHNX?=
 =?us-ascii?Q?iQcq5mANHu/YOFBmbZDoYJTaG7d19+oHSlQ/qMvk8XMvwE2KQR8STdLGRYM6?=
 =?us-ascii?Q?mb0suE1k28oJJTZzpGmQlqePNpG8+ba88df0m+lzABChsISjm/G/SYz6Vicz?=
 =?us-ascii?Q?IYyWTJOE2jG4CrlZ27tgnUFzEnLyCnku0Lwtm8Gz6qFpV+mni3lW0V4R2qfW?=
 =?us-ascii?Q?jJpcvtkYtbneRV8IJUOBPdhzKtbabI9A3MvWGVtz8Pk/xECRVoM52NMQABkY?=
 =?us-ascii?Q?TqcvNxlHRxdNjQFFOqu2tDTIYO1j3edXq1UzH9z9R3ACR6NRQ5hCNTOHC0Ve?=
 =?us-ascii?Q?IQNTrq6uNQQ2Ue7Tw0ZUwYL0q5NF4+tAk79AhUK0Z+kgOUzcWnFlgT9a3Kne?=
 =?us-ascii?Q?rsqy2onhBJoCdqQ/kAdscGIwiy1RqUAsk0yIMoHHQe7N3ngMIXyGMuOVCLNo?=
 =?us-ascii?Q?GA71C9KLZHDPl+n0Qd1DlOwgX2LZi++/VJpfmnR+lElyVo3hdyoroUYyHc0o?=
 =?us-ascii?Q?F/LdkYhoMwXk7qqmWWUrJCiOfpchb8wiBh3rwmVtbxzGlU8oryyx/mGB+21b?=
 =?us-ascii?Q?1hjc7UyTjX/3qrVuCAUMVPmQ0o76NPRLZa0wJwnoLyavmpYi097hFyoUxtG5?=
 =?us-ascii?Q?p1G/qFnoRRtQiHgKbAsVOwkw818f33qrNYDH0Ppi3DVTp55K+Vf/pm1g2KJ6?=
 =?us-ascii?Q?VKZox/X/VdfRUlwQXiHub7RGaCMYMIyW80qY/ZXBTDjL60XexOJzoM1Iwxc7?=
 =?us-ascii?Q?ybZCNaZVzKAQxaHSsIEAqQyqtSJtsOU6QXDJEeWmq40AKmURY/F9cY7N8Sbt?=
 =?us-ascii?Q?xt+T8J6Dx9AcL386BEu74YS2+ZkAr0yYsZjOKgUcKCNkQUJBe0Cjz4y6rl10?=
 =?us-ascii?Q?wkbs/Pu0hd0IhCUbBa6jESIGHIdPA4UrDpKFmjL0kq5WkAFDOZwbpfAabLQm?=
 =?us-ascii?Q?+Zq28dKx3GbNA2SbUsoDU9Tv53Ho6PyeZw3RtXhGU8qLvObG3eqlxpHEeE/6?=
 =?us-ascii?Q?rE34w8b+AXYwaonPY47iUCu8ssEB3iitmKVV13EBHYmjShPrXxk2apJvCqp0?=
 =?us-ascii?Q?pN4Mb5Z/qw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e3211fe-170c-4ed7-98d8-08df64916ae6
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB350878.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 03:19:43.7220
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: THEQ3IUkNOwvWu2+fMgPngQbnobU0ZR29Yflt8gY2H5aoaTNWjOwzRmTIuhoou7Ab/Ze1Qv4L9sX+sPjtttdxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR04MB12439
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_191951_427643_7AF4D193 
X-CRM114-Status: GOOD (  10.23  )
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:21:28PM +0100, Luca Ceresoli wrote:
> devm_drm_of_get_bridge() is deprecated and does not get a reference to the
> returned bridge. Switch to of_drm_get_bridge_by_endpoint() and ensure the
> returned bridge is put by using bridge.next_bridge.
> 
> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
> ---
>  drivers/gpu/drm/bridge/ite-it6263.c | 12 +++++++-----
>  1 file changed, 7 insertions(+), 5 deletions(-)

Reviewed-by: Liu Ying <victor.liu@nxp.com>

-- 
Regards,
Liu Ying

