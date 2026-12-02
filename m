Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB5F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 17:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q/1LOigC;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wVek1geJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K7E3uYOOM4/W0pyyoZk5scyhYOsP+TyNsrZXkF5BeMk=; b=q/1LOigC0f/Ha9qe6wxMs7ZNft
	P4zIUGXi/YfI69UNFQ5j0Hk2YIbTl/QJiSCuHeDjNfbB5Rkh8jRpADubbz3/ACXdq4CFFVOXGVzT2
	FsCoGpTyUMjj2RtsmYahAtRNcvU3AI0wtjgUdcpS/t7ouM8WKrr1v/YnkBioX6VCAsbmimbp294iQ
	+1DK5QV9wFMNCZGrdwBNEunzaAbOViGbyQujl4jKjX4zJ1mW9OKx2byju7sp9K/AFmjoVrMShP7WP
	NiRcyf3nUMu7m7QktrSoKxTzvMP9Pmycu6fHEA+02ZWQJ3LXFvWy/hBFFckY+WW5pKF3ZhpmgNXju
	xpvsDH4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnt3-0000000CKDR-07kr;
	Wed, 02 Dec 2026 17:12:59 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnt1-0000000CKCn-0JXC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 17:12:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IVGXz7Fw+sQogn/ihSdWiMl0OEFWYHBuVwC3TWW+D1yoJytGr1xokvBaCPb5TZCk7+vnLLiZjUUOy1Pezs9CdW/n7g7VUnK066NlLnasnJKd2tZ9pGR1/th5w+kLG5S1tKKcvYLlHFpS0suilxj5Ee+N3c8anafYC71+ZlFfqnC+1GMNycwWlRqBJ7FwKt2/bAK2PWd0hJT9NIBu6ejPSOYogzjrw5l37kdVp8EKal80a6zBLW3Bl9CUx0sxwXaausSRBYF0juel+67vL70DRs4u5v9hRmsTSZlfVclzeWzNBnIVhL2fYLsR2AFJ3W9FjUIKSJWXLO3z4KWi9uOJoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K7E3uYOOM4/W0pyyoZk5scyhYOsP+TyNsrZXkF5BeMk=;
 b=hgEHgCsPGiMhjFYWmT8i2BJq9kePrnSKbMMq5vjItnEuJZ1iqy0xx6d0I19pKpkYugdNtQ1gS99Kg66WD6CkYhJ+KWGEItp69Q8X8fhuAQYN0L24JOPwWjWas971M9Aq0+l2S69+eKRhfgX23Edj65uA/X6d6o7qAhy9KQKwAPlleM3QYd3uFpsH9WF68rUeeBjgPRPamoOaSzhE+X/l3IoNjq4S9aBxjhcolUnmnjIeJi4eM0JL+Po1KVNc4PS2Kor3dzb+wL+QSIUrs/boqVOa1SByez/R2a6Uvxd4AHFYHB99Dh2Mgp5IM9Z8pdwkVtjuO80HkkbMPY4aXvN6fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K7E3uYOOM4/W0pyyoZk5scyhYOsP+TyNsrZXkF5BeMk=;
 b=wVek1geJ4n0ZqD1OailLEhTLoZY7YqCydM6J1tujUW/2/i0/CUwBI4saagtSc5nWDnihacB+5BAa2j2p+i8NR53vNxZf57w2E8je6lDkCAVCKnXUTTfdfOtPdDRLjI7C/3gF1GuBF9cyYQtOuCl09ohn+Y8GQOJFkJ32aigV6hm4UMOu7QJrzdP3B8kYZjsx3zIlk0qd0aS0k0HXIyQfGdcd+uxAoGZi4pz36kK0cQ1l5+irF06UmIpDzgLXPG0A68jOoEBW90JL1cQwcmBETH2hGHFS/MnaixCuCLd1p0zYA+g5VwRFwJkst52GUnhKTJ8lwH1iHgXk16N9mQhC/Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMBPR04MB058156.eurprd04.prod.outlook.com (2603:10a6:20b:7d9::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:12:49 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:12:49 +0000
Date: Wed, 2 Dec 2026 11:12:39 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Shawn Guo <shawnguo@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Richard Zhu <hongxing.zhu@nxp.com>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	LnxRevLi@nxp.com
Subject: Re: [PATCH 2/3] arm64: dts: imx94: Add fsl,max-link-speed to PCIe EP
 node
Message-ID: <axBRh62ujSU4f4ev@SMW015318>
References: <20261202123806.1212541-1-stefan.ghetu@nxp.com>
 <20261202123806.1212541-3-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202123806.1212541-3-stefan.ghetu@nxp.com>
X-ClientProxiedBy: PH8P220CA0001.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:345::9) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMBPR04MB058156:EE_
X-MS-Office365-Filtering-Correlation-Id: d19f7ba0-b2b6-400b-1ec2-08df50977da4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|56012099006|261022075727099003|261021121427099003|261102123227099003|261022113327099003|261026121527099003|10067099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: O3MQhM4IgNIxB+VXVtWL/89s7VlbGORzAFZMk2Icl0N8TNf8G1QQQqboIb9cKvlavvetdUeCtvChFKDnGX41zXo7+6/qUtyZInpUzPZiqLbsuKUAg57WbkpPj2nQLkdV7IC6kJntTHXPVGcEVJ3lbLUDEjT3pcpeyDc17DqKOIa/+yfM6HITvi4dw/EV/ROWciBUkazS9dYvzdkz6IBLQ3vbEWyj+s3jX9qHgm2hECTN9HqQ40gYNbWkOvVKbBdYIye086UIGVdbHKqb2qzPxAFcISYZbC6310+ft+iFekNSpA/0kaL055DCYhLL9LcpaGN6PGfDd7amXPOw52ZcCyJzXE0uW+LzOaRgV3pYD96ML4SMmHMd/RC7sDeDOjlon3eaJhtGzIp+Xa9C3eBYTfLMOKW865H9CSSfo0QqCM/ReStnMzE/3/Wzieau7x3qFkkyADIZuXsrbc509blTDGrh0aHZDBbZXfWLtV1cWdp1c7qrV0R3+8Pq4D7rb8ggTdnFcLbnDnhIzIrSIrpq7YZb0CoYdrqHt7flHF7NUDq56l6vvTGFxN5ZqbyVBBxuvHyBnFlI3RfZ5AWWoEs/P/lZOHx+jxAjcgfhPGOGvVoRLVxHugm24+sp65253sOQscJwfHJfaQOiOqigp56LCxB3lsD6qIH4uWDPyfqz9F4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(56012099006)(261022075727099003)(261021121427099003)(261102123227099003)(261022113327099003)(261026121527099003)(10067099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?93/GQmfqNzhMup3Wbho5pA48EUUNVl8c0npPf9e/POi3noj2I7ZAHwUaBIqj?=
 =?us-ascii?Q?ruD+XfES/kY9LL1KQQnkOC/+XKcf1+C/h0YdMESx7GlbzHGlGYfPO9KGdJ2Z?=
 =?us-ascii?Q?vOFitMNQuLcGlYWnoJlycWlVTfyvn20j7ApwlUKyZVFyDtq9pDMJZq9imJAJ?=
 =?us-ascii?Q?+Jy/+aofccBCzH1lkvmP94q9Ng4QO0Lo4ff4hNtQ3MX76gaNhjbLdwy865hj?=
 =?us-ascii?Q?eG0OEu7mXrmiVYWpghGN3RcPmbMrwvXnO/puSC79qxYFvUPMSVDvPjcF0LhP?=
 =?us-ascii?Q?iiChFLNsF+AE8M1zqrCafBVePuhx/y6paA2cynts32brwcV4B3RD5AydZ4Yx?=
 =?us-ascii?Q?k7p9k/xLFq9aPRZOzRxskfLcDg3vPYVXDErKBK5jCnEJgkaPSyqGlKlGPS/+?=
 =?us-ascii?Q?cXFrrQQghgWWNLkZqn/NcFXLLWjqEythmpHyHPS1Ty+7mjQMCyHLA6RUaU2B?=
 =?us-ascii?Q?jyz5kabKyVqK6rDEgE4jqlOK8bfvBL76wkJzBg0WgBjQGm+2Q1sWugNmgndF?=
 =?us-ascii?Q?kZxoCk/lhLZwAzJzXVm2m8LZGPbRBAKzS6tO1pJgrDEvHoHVRL5/kbAageWz?=
 =?us-ascii?Q?H/pePowIq6RQiN40pIrPNvkH71ht2/G2wuDpTV+8Veweuq5grp7ZGopE3Kdo?=
 =?us-ascii?Q?1q+oZV6wFrBO64sDj2WMn66plPf+lttkxqpVZ4SEWniqPiKyCus+c9trWZKO?=
 =?us-ascii?Q?RkHLq9mkWQIo5sduqWeVtpuzTOwQzFJizHtyljpR/IE7PTnLb13AdLyPYIcl?=
 =?us-ascii?Q?Pa7x2aHa5Xb4URF/39fwqFtF6U4ppBQ26UYp7IPFzm8BBHgZ6P0dGMSmHIde?=
 =?us-ascii?Q?aUtXwEhvJzhKJ2q0jY0XU3o/rSTFZ1pBHKZdD4VKowg8XO3uqLvURwq17rlF?=
 =?us-ascii?Q?RDuOFh3Dr1upSbtotqzfmBNN0rogPV3+C1y276NVIhKcHbXiMqGFtmwAPi10?=
 =?us-ascii?Q?BcGgQ5MuNuQKtWbKybOVHo2wYeIV87ECY0smDaj91wx/+rDzO0hl0uZkcIa5?=
 =?us-ascii?Q?VpGIuB2S6f3lUWg2N++6aJ7mEBJZTkeYxYELM2cPKukEsYKM4+NWjxtFdzbg?=
 =?us-ascii?Q?FWsBSJJw7iR4qTHDeYSz71+aE4NOS+mZIJHSNxHqJ30gY7HFETg5H/iOKFhk?=
 =?us-ascii?Q?Uuio9PA9mydO9ewyLCfGNfJA82p4048tp/nKxpt5nYoZADZmEczs8Zzruh5U?=
 =?us-ascii?Q?YNq6SBxLVd+iVlJoldwTqF40fgjdfAafZF9hHxeavfreZfda8SL74/42Hmid?=
 =?us-ascii?Q?uYa199YKaxYxdsh0yHwAL4lvXYsP6CC8ysHYjvE2ZIy7jv2eZwH3sJpfuPW3?=
 =?us-ascii?Q?UgfoZocCHZkJBe4AOjWba+9DDjHWLloBhkyrNKDKEOEl+lTVR/FqkAvmASxy?=
 =?us-ascii?Q?7MGzUnHTj6ZyztynxyBnOUgQHYnxZqEI2W7IBW2YalbUWVw205DRbkUyLp+U?=
 =?us-ascii?Q?1FT6rUQBwUKD0Dk1gZ8Jy63ReCJ89viJ1EqnzBrh+JA0s755c8JGgIWU+7EL?=
 =?us-ascii?Q?fFgeU+RgcXHAnDo7dX3++iCgdWRnhbOciI4Y7ZsVh0t6Qga7n4lZmF7n7rw3?=
 =?us-ascii?Q?dfYPL2UExYN/64VI+QT70usBd3bfPUQ5WmVc5hVAY4/EO2uy38wm0w6hcwzY?=
 =?us-ascii?Q?Q65YNBxV9TTmXrNif8wF/7cOJlCcMcERNBTZLpvuw8pmgq1DsMqQIWieNOSZ?=
 =?us-ascii?Q?FIRLcY2wlB2ALGVTplMK1uIimlTluqPecmL+DYUItn9Tw+Ju2kd4n+KBCjLq?=
 =?us-ascii?Q?0g/BLI2PFETR4IydLHAFaqUqsGD8Q1Fu0TkLNXJovQGp3ZAN5z4v?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d19f7ba0-b2b6-400b-1ec2-08df50977da4
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:12:49.0388
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OU+HjTsgF8WN642lSKlTfCkO66sUvKdBkBK3lY/BfaAqsISMuFUX2aifdCK2HnatFa06pku62XNmsfG1onjKeblZYCcNFomjOSUtVjC1eV/o9O4rf2Mwx6EIqqetlj6D
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB058156
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_091255_114571_67631389 
X-CRM114-Status: GOOD (  12.18  )
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 02:38:05PM +0200, Stefan Ghetu wrote:
> The pci-imx6 driver initializes pci->max_link_speed to 1 and only
> overrides it from the fsl,max-link-speed property. The i.MX94 PCIe EP
> node does not set this property.
>
> During endpoint initialization, dw_pcie_ep_init_registers() calls
> dw_pcie_setup() through dw_pcie_ep_init_non_sticky_registers(), and
> dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
> PCI_EXP_LNKCAP_SLS to 2.5 GT/s. As a result, the endpoint is limited
> to Gen1.
>
> The RC node of the same controller already sets
> fsl,max-link-speed = <3>. Add the same setting to the pcie0_ep node.
>
> Fixes: 8cd439f177589 ("arm64: dts: imx94: Add pcie0 and pcie0-ep supports")
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---

This should put default value into imx6 pci driver data without duplicate
these information at each dts pcie node.

Frank

