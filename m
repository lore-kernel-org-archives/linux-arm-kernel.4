Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE796606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 20:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QH9E1/b6;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kuRLU4LB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0dALTckcr/1we6LuDTQrm0U37xpAah2QI1Xv1QhOZGY=; b=QH9E1/b65S0DjVZ99qncRo+uL+
	vEW70inNgzmyLQahuxrcNhcq5x6hYqvaZFiRto7cBWsjtAmY2LGZ6G5Ss87cea/o3WxhFFnO2h+Uu
	8a3FnrufPaDYfu7YiBktcUPwfRRMs2PsyEfI4MlP2MeJ277/47wnbjJKu3uV6Ik54JvxoPlcsxFkU
	WYg967Ix1s8znkfFn88v/dkjDcg5gSa3M000NzH5RnNZs5nSPYne5XsJLzE90MZf8hKUtwTkkiv/5
	03c6dbbUsqaFfDNJ1ctrTyBY2XFGfLBv7ZTaTOYdvhUE2igynvbCRWFHzsN0hZhLxl/LjG0soGMdh
	8yQteF6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf2l-00000007AZy-3x1U;
	Mon, 07 Dec 2026 20:10:39 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaf2i-00000007AYs-43zm
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 20:10:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xNhPruVknPIVqIP3rqQ17TJOpPg5vJSUkaa5JensEhp0IGUPP41NRZUmzR1MxHv5x+DLGRQmHEGiSGOHFTl/Nv+tzbRRfqUSV0+p3NeMscf2nbG/R6cnn0AXxesUHTQWrEx+XSlEU9Qxi3saDa5qHHObyMpfIvA/AIbxvU/5TYv7VPu9decs2/jP7XhwVGtXf2b1eYwmn4Rizkwb6Z/DnQh22ojLx9Sc5lska4+1U+4ydxinUk8/LOyDixCc5vo3ySFkINq69JHJW+ktRfDuy01UnRTBq3b1klMFdmA8/Z62LsRlgD5/k8WNuONqxhW46XSvzbH1cgEGEiNmbXt3oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0dALTckcr/1we6LuDTQrm0U37xpAah2QI1Xv1QhOZGY=;
 b=V6TWzO+AVgc73J63WESGzTQ4P4/A7ktN4tPQlmgqsFgFjjgTEDadqwxxr//r2Ht0bqA1+tbcR1yyFftrJBGexLLOXebfUEWVK60czPPQ21DEHqMYdaWLBonNDNxcDBw/NCo4S14L8hBT44FSDHoOXCmZZLl0yCOj8mMDXEFnAxvXE7NEph1JOozf8ljE8gQIpIwZ2jear21ZtlHuDManUOYXqYc1G7oleiTd3uouocobl5Dih/fnkIM49mKNhBLqVn5ScRccsQYBJrXP1duw7iOX1Cg2rEr8MdJfbDgkhDSs8ALTwITRcoiRt5fLv+7NjBPBstvQYK3m2SyVF2xiig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0dALTckcr/1we6LuDTQrm0U37xpAah2QI1Xv1QhOZGY=;
 b=kuRLU4LBrBeghgJzRtSkuRFaH9Ngmu20sM5uKnUK0pB9x3kxXHcroICR5tMWuaI2/MXbqietITCFqsY4bfD24I1KPrI/y2Y3IVEb1LuUyzfq6DiWYV7ZdXf3k1G0cLYiI1CIzumH6AoWvRba12wUIAJ7TwMH/xVdpcOIYBIhxKrCsnlLwmGCSoFArJyp8sEE694u/Y+E+p5QoVuNqs8CGFUzC0vTBAPDKmDZbt2c1n+nOi5yu845cz3bWHq+K7c0L/g81cB96C4OSGHSE7/YY/528Vq+4uIzBaut710cubh6itAgtz0KA5H7iqT7E3Ek4Hbftp/7jZ5HPBxJ1kKCRg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by CPHPR04MB117587.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 20:10:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:10:31 +0000
Date: Mon, 7 Dec 2026 14:10:18 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>
Subject: Re: [PATCH v6 04/13] ARM: dts: imx6ul: Add Variscite WM8904 and
 WM8731 support
Message-ID: <axcSqhUaP5fRWpRp@SMW015318>
References: <cover.1796660600.git.stefano.r@variscite.com>
 <80fc54d2baabd7acdc26a7a8d4d7bc7d2781a616.1796660600.git.stefano.r@variscite.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <80fc54d2baabd7acdc26a7a8d4d7bc7d2781a616.1796660600.git.stefano.r@variscite.com>
X-ClientProxiedBy: PH7P220CA0064.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32c::8) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|CPHPR04MB117587:EE_
X-MS-PublicTrafficType: Email
client-request-id: 13e56475-4409-4644-8683-cc3d79e9e37d
request-id: e7d8945c-4c24-46e4-c6b9-08df549e24c6
X-MS-Office365-Filtering-Correlation-Id: e7d8945c-4c24-46e4-c6b9-08df549e24c6
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|7416014|19092799006|376014|366016|1800799024|4143699003|11063799006|6133799003|261009221227099003|261009223027099003|13003099007|18002099003|22082099003|261026121527099003|56012099006|261026140227099003|10067099003|261102123227099003|261028144727099003|261021123027099003|261022113327099003|261022075727099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: xvj7BhOZcJRnNmILIwMwtdI7v/ixU4qvw+0piEGGNVhxDzaC6AC/WrVYdv+eK0hr7EPG3FJbsB6jyS6h/Sw+4blZKVZ5lVd5VtVw9hLyjn0sd2Lnq6d5mN9fhbp7UjsPnfAb/KzMguNTHyvj0O8wz6x3yO7p/tepclede8quRQDZPSSGtErequTzZbONQfxL4iGu5ce3n8pbPxwH+Q9ZSEDvFOttdSXWmXfqmHV443s7NNqexNnEu+NkbFkfPu0cAkD4UnGPr8rdcNpGiSCmBmXHccJSWAyZv8xGQHYgD9IcP44F0NjxM0l9RHrf13XRox95Galv2/nS/T3bA2an9Lx1qNyxRoA/LbMs5Ed72wiMp8/4nAsjBqSgdm3t6xqcwFQCxfzs8uohwzOELETA+sZ0a/eflAoGL09wDUuZDQAUwCTFQh2cZDE3gAvcAbQ1e8+iebBVItYl4njUjK438+fN+U8G5ZaqdACvgPpJWmuFWpDqZ9q9D/C26yfg/Z7k2j11bWq+a0cyek7DOdWzPRoNQmw+BD8V36jxXQfpp3e5rF43518qcN0SJ7oqr9H/C1FekokNsxvnuJM5JDFL7avfOwrjWd4KRpECb/NWIHs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(19092799006)(376014)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261009221227099003)(261009223027099003)(13003099007)(18002099003)(22082099003)(261026121527099003)(56012099006)(261026140227099003)(10067099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022113327099003)(261022075727099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tm9CHG2nRAvKknBRaLT0GETEpzTSQscOYF4jZdhl84UMw0IuuOfkdUsPeLVV?=
 =?us-ascii?Q?wq0krvtcEPh1djFFfaFGFPNV6PssRSn6HfVFG6F+Cuc8Vrpl7UhvJUdmNs9p?=
 =?us-ascii?Q?cTiwg8gMHHogNHubZdxbGxxP9z5MM8nkIbkRaP5GkUckzXbt2RR59AcJs2cE?=
 =?us-ascii?Q?uqoErcPN+b0Y2JeUQpXjJcpeTBT5LDWQSGkgha3pbrLEtOxxSy0DldBV9TQS?=
 =?us-ascii?Q?fseCCeAl5l5SGqJywSKOhRztR5pNvtJ1PHHf0yF0F3OE5NTgnjj4uSD0qLj/?=
 =?us-ascii?Q?30zVQMFrN6AfAadZkxe7onV6MTPn04tC18xqRbp8hOCqeGG6/2uyjQhSvDDV?=
 =?us-ascii?Q?oElAwvpxQ88/++0kvcJCNe58utxOCMJ+7WZxwl5daTmxTGGIBemHezGsQS4Y?=
 =?us-ascii?Q?BMMti7+QisAMAiajoe+Jdy8+kkb2tBGApcbx+d2yH15Z6mZqndiG3MafZMIu?=
 =?us-ascii?Q?Kgu0AWMgDp6Wy+OrdU22fTQHrQdLoty5GiWwjIxOHpaP8EF3vo33fxuFPtTD?=
 =?us-ascii?Q?UvuTaQbkrzL0eZ26QvehDwovH8yUxu1dLYefXhSnXl8hqWyIBcuddkE1et4T?=
 =?us-ascii?Q?F8D3puAyMp2cQy8+pqEEOYc/fbi6iOJwJ4qG3wWeJkoUaX7e9R1XfrLZFSSA?=
 =?us-ascii?Q?K0rOEhfWV9DoEH4y+4KXbWkwQTIyMmMRN/GpXBIea30K9dvNE9/Yfk8j8Zry?=
 =?us-ascii?Q?T5UCjMc6nENaVYZKWicOfVQEM9WMwkwcrQlYgCkWdOTfdutBCerMs8FHMBeW?=
 =?us-ascii?Q?yqHfx/Mv3MtKT5k6LKEcSqHE8hy08VrSBQxjklKeRhHEmx6FIj8zd+BXkr9f?=
 =?us-ascii?Q?/Lp8ES93Y/UfbCH/Xos7P6JaYFzli6/XEE9zkwQdlw17HgXtzfovf5ADyTM8?=
 =?us-ascii?Q?3es/uOasHG089aoi2IT5VxzhdLtGWAFqwIYUsnVSaFVyrmoHSNikEKk+35RK?=
 =?us-ascii?Q?k3NNi7JcKWZeLLmxk7+/pDI1rui49sNv3VPWzw9MzD1OAK/TgbS5A5vbA6aZ?=
 =?us-ascii?Q?IABftVMsroDJBNItSeolH05qkxs5Lxt48ZO0MfXQQhi7sUgxU5rQ9gF8b9Zj?=
 =?us-ascii?Q?bLcoXkXNU6D3cRkIcXrZ9O1l8H6F1+GfhttFDFMpvz6vqTUYSEMhNhlN0oXt?=
 =?us-ascii?Q?vM5E119kckUGn+laBAO3qMCtivfbgPJxGL24Mz9yOEqK2IgdGgpHJdk0gQuY?=
 =?us-ascii?Q?M4d0X/zj8qCWa1mlYDpxNOhlD1Ni6xVm5PIGyPOxzK8rx0NEhGUuc3tO+yRC?=
 =?us-ascii?Q?RUaxBDN0+E65lD16yZFLiCz05C+5xeet0MbTN6+clqvpWIn4nB2GhzQcs1zX?=
 =?us-ascii?Q?gc0TM+4ZCkrNrn8OXItffKpLoAxxPDNnPJ/3Hf4cWf2JPUPAeQzDOlSmWXKK?=
 =?us-ascii?Q?v2Z66tyntsHO+dtG73KeNdVjLlMvzfGbwU0gX+glKdG8hM1L3vQ6V7+tpVYy?=
 =?us-ascii?Q?F378khLk5VOe1LBBO9hqO1+phQwxLVMLYejfFVekI8ZCpAxH7YfCIezWOCb2?=
 =?us-ascii?Q?jr4qJDB7GsUmkAkrRAW1uGtM96ALNuf+8wDXyHOFeH3RW/GuRiPRQc9EI1s2?=
 =?us-ascii?Q?8eaFcMiBZxNWQwi3JGCWwJaA52wlIFZV+DRovIOgApTUV70joEbgig1EyPwN?=
 =?us-ascii?Q?53T+tVBKH7iuz6qrftkw002bjMAtJIFMog1IM4nUabLTH2SyNHDVJ7xHvTkf?=
 =?us-ascii?Q?6x98L+2MG5/pVOBgGLruIDA1GjJAKK939cmO0xHn4ZMuKRE143HGmS/gQQWx?=
 =?us-ascii?Q?nVN7VD9TKIrKDTqca8k6GZ94mqNh/lugylgiGrR3RVIuzmXZpHpy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e7d8945c-4c24-46e4-c6b9-08df549e24c6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:10:30.9847
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: blvL4cEr4Mq6NnU9A60O2LLgiraBol7Q/9lMaykF74KTLxKSrBSmbWhF+oPgwTWSSVdAh/q0OOdQbQCG9bTscG9cvNriBtWn+mET1jV6SyLma/3LoRt9FbRX7u+9FOt/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR04MB117587
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_121038_139795_68A82C05 
X-CRM114-Status: GOOD (  19.88  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 07:25:47PM +0100, Stefano Radaelli wrote:
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> Configure the VAR-SOM I2C2 codec bus and GPIO recovery. Describe
> the WM8904 and WM8731 assemblies, including the microphone routing
> on DART. Select the WM8904 in the four existing Concerto boards.
>
> Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
> ---
> v5->v6:
>  - Move the shared VAR-SOM CPU supplies, 3.3 V ADC reference regulator
>    and I2C2 bus configuration here from the v5 module patch. Set up
>    I2C2 and its GPIO bus recovery alongside the codec that uses it.
>
> v4->v5:
>  - Reuse imx6ul-var-som-audio.dtsi for SAI2 and its pinctrl, keeping
>    codec-specific clock and routing settings in the codec files.
>  - Add the WM8904 include to the four existing Concerto DTS files in
>    this patch instead of waiting for a later conversion patch.
>
> v1->v2:
>  - Share the WM8904 description with a DART-specific microphone
>    routing wrapper, and consolidate the identical WM8731 files.
>
>  .../imx/imx6ul-imx6ull-var-dart-wm8904.dtsi   | 17 +++++
>  .../nxp/imx/imx6ul-imx6ull-var-wm8731.dtsi    | 50 ++++++++++++++
>  .../nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi    | 68 +++++++++++++++++++
>  .../dts/nxp/imx/imx6ul-var-som-common.dtsi    | 38 +++++++++++
>  .../nxp/imx/imx6ul-var-som-concerto-full.dts  |  2 +-
>  .../dts/nxp/imx/imx6ul-var-som-concerto.dts   |  2 +-
>  .../nxp/imx/imx6ull-var-som-concerto-full.dts |  2 +-
>  .../dts/nxp/imx/imx6ull-var-som-concerto.dts  |  2 +-
>  8 files changed, 177 insertions(+), 4 deletions(-)
>  create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-wm8904.dtsi
>  create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8731.dtsi
>  create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi
>
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-wm8904.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-wm8904.dtsi
> new file mode 100644
> index 000000000000..236022f3da10
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart-wm8904.dtsi
> @@ -0,0 +1,17 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
> + */
> +
> +#include "imx6ul-imx6ull-var-wm8904.dtsi"
> +
> +&sound_wm8904 {
> +	simple-audio-card,routing =
> +		"Headphone Jack", "HPOUTL",
> +		"Headphone Jack", "HPOUTR",
> +		"IN1L", "Line In Jack",
> +		"IN1R", "Line In Jack",
> +		"IN2L", "Microphone Jack",
> +		"IN2R", "Microphone Jack",
> +		"Microphone Jack", "MICBIAS";
> +};
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8731.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8731.dtsi
> new file mode 100644
> index 000000000000..ed9af0a39714
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8731.dtsi
> @@ -0,0 +1,50 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
> + */
> +
> +#include "imx6ul-var-som-audio.dtsi"
> +
> +/ {
> +	sound {
> +		compatible = "simple-audio-card";
> +		simple-audio-card,bitclock-master = <&sound_master>;
> +		simple-audio-card,format = "i2s";
> +		simple-audio-card,frame-master = <&sound_master>;
> +		simple-audio-card,name = "wm8731audio";
> +		simple-audio-card,routing =
> +			"Headphone Jack", "RHPOUT",
> +			"Headphone Jack", "LHPOUT",
> +			"LLINEIN", "Line Jack",
> +			"RLINEIN", "Line Jack",
> +			"MICIN", "Mic Bias",
> +			"Mic Bias", "Mic Jack";
> +		simple-audio-card,widgets =
> +			"Headphone", "Headphone Jack",
> +			"Line", "Line Jack",
> +			"Microphone", "Mic Jack";
> +
> +		sound_master: simple-audio-card,cpu {
> +			sound-dai = <&sai2>;
> +		};
> +
> +		simple-audio-card,codec {
> +			sound-dai = <&codec>;
> +			system-clock-frequency = <12288000>;
> +		};
> +	};
> +};
> +
> +&i2c2 {
> +	codec: audio-codec@1a {
> +		compatible = "wlf,wm8731";
> +		reg = <0x1a>;
> +		#sound-dai-cells = <0>;
> +		clocks = <&clks IMX6UL_CLK_SAI2>;
> +		clock-names = "mclk";
> +		AVDD-supply = <&reg_3p3v>;
> +		DBVDD-supply = <&reg_3p3v>;
> +		DCVDD-supply = <&reg_3p3v>;
> +		HPVDD-supply = <&reg_3p3v>;
> +	};
> +};
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi
> new file mode 100644
> index 000000000000..c95dbf3824af
> --- /dev/null
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-wm8904.dtsi
> @@ -0,0 +1,68 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
> + */
> +
> +#include "imx6ul-var-som-audio.dtsi"
> +
> +/ {
> +	sound_wm8904: sound {
> +		compatible = "simple-audio-card";
> +		simple-audio-card,bitclock-master = <&sound_master>;
> +		simple-audio-card,format = "i2s";
> +		simple-audio-card,frame-master = <&sound_master>;
> +		simple-audio-card,name = "wm8904audio";
> +		simple-audio-card,routing =
> +			"Headphone Jack", "HPOUTL",
> +			"Headphone Jack", "HPOUTR",
> +			"IN1L", "Line In Jack",
> +			"IN1R", "Line In Jack";
> +		simple-audio-card,widgets =
> +			"Microphone", "Microphone Jack",
> +			"Headphone", "Headphone Jack",
> +			"Line", "Line In Jack";
> +		simple-audio-card,mclk-fs = <256>;
> +
> +		simple-audio-card,cpu {
> +			sound-dai = <&sai2>;
> +		};
> +
> +		sound_master: simple-audio-card,codec {
> +			sound-dai = <&codec>;
> +		};
> +	};
> +};
> +
> +&i2c2 {
> +	codec: audio-codec@1a {
> +		compatible = "wlf,wm8904";
> +		reg = <0x1a>;
> +		#sound-dai-cells = <0>;
> +		clocks = <&clks IMX6UL_CLK_SAI2>;
> +		clock-names = "mclk";
> +		AVDD-supply = <&reg_3p3v>;
> +		CPVDD-supply = <&reg_3p3v>;
> +		DBVDD-supply = <&reg_3p3v>;
> +		DCVDD-supply = <&reg_3p3v>;
> +		MICVDD-supply = <&reg_3p3v>;
> +		wlf,drc-cfg-names = "default", "peaklimiter", "tradition",
> +				    "soft", "music";
> +		/*
> +		 * Config registers per name, respectively:
> +		 * KNEE_IP = 0,   KNEE_OP = 0,     HI_COMP = 1,   LO_COMP = 1
> +		 * KNEE_IP = -24, KNEE_OP = -6,    HI_COMP = 1/4, LO_COMP = 1
> +		 * KNEE_IP = -42, KNEE_OP = -3,    HI_COMP = 0,   LO_COMP = 1
> +		 * KNEE_IP = -45, KNEE_OP = -9,    HI_COMP = 1/8, LO_COMP = 1
> +		 * KNEE_IP = -30, KNEE_OP = -10.5, HI_COMP = 1/4, LO_COMP = 1
> +		 */
> +		wlf,drc-cfg-regs = /bits/ 16 <0x01af 0x3248 0x0000 0x0000>,
> +				   /bits/ 16 <0x04af 0x324b 0x0010 0x0408>,
> +				   /bits/ 16 <0x04af 0x324b 0x0028 0x0704>,
> +				   /bits/ 16 <0x04af 0x324b 0x0018 0x078c>,
> +				   /bits/ 16 <0x04af 0x324b 0x0010 0x050e>;
> +	};
> +};
> +
> +&sai2 {
> +	assigned-clock-rates = <0>, <11565177>;
> +};
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> index 5600eeaa5854..9aab7c402f2c 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
> @@ -5,6 +5,7 @@
>   *
>   * Copyright 2019 Variscite Ltd.
>   * Copyright 2025 Bootlin
> + * Copyright (C) 2026 Variscite Ltd.
>   */
>
>  #include <dt-bindings/clock/imx6ul-clock.h>
> @@ -37,6 +38,14 @@ reg_gpio_dvfs: reg-gpio-dvfs {
>  		states = <1300000 0x1
>  			  1400000 0x0>;
>  	};
> +
> +	touch_3v3_regulator: regulator-touch-3v3 {
> +		compatible = "regulator-fixed";
> +		regulator-name = "touch_3v3_supply";
> +		regulator-min-microvolt = <3300000>;
> +		regulator-max-microvolt = <3300000>;
> +		regulator-always-on;
> +	};
>  };

Add it at first use touch_3v3_regulator

>
>  &clks {
> @@ -44,6 +53,21 @@ &clks {
>  	assigned-clock-rates = <786432000>;
>  };
>
> +&cpu0 {
> +	arm-supply = <&reg_arm>;
> +	soc-supply = <&reg_soc>;
> +};

use sperate patch to add cpu0's supply, which is not related wlf codec.


> +
> +&i2c2 {
> +	clock-frequency = <100000>;
> +	pinctrl-names = "default", "gpio";
> +	pinctrl-0 = <&pinctrl_i2c2>;
> +	pinctrl-1 = <&pinctrl_i2c2_gpio>;
> +	scl-gpios = <&gpio4 20 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
> +	sda-gpios = <&gpio4 19 (GPIO_ACTIVE_HIGH | GPIO_OPEN_DRAIN)>;
> +	status = "okay";
> +};
> +
>  &iomuxc {
>  	pinctrl_i2c1: i2c1grp {
>  		fsl,pins = <
> @@ -52,6 +76,20 @@ MX6UL_PAD_CSI_MCLK__I2C1_SDA		0x4001b8b0
>  		>;
>  	};
>
> +	pinctrl_i2c2: i2c2-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_CSI_HSYNC__I2C2_SCL		0x4001b8b0
> +			MX6UL_PAD_CSI_VSYNC__I2C2_SDA		0x4001b8b0
> +		>;
> +	};
> +
> +	pinctrl_i2c2_gpio: i2c2-gpio-grp {
> +		fsl,pins = <
> +			MX6UL_PAD_CSI_HSYNC__GPIO4_IO20		0x1b0b0
> +			MX6UL_PAD_CSI_VSYNC__GPIO4_IO19		0x1b0b0
> +		>;
> +	};
> +
>  	pinctrl_tsc: tscgrp {
>  		fsl,pins = <
>  			MX6UL_PAD_GPIO1_IO01__GPIO1_IO01	0xb0
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
> index 725f34d6b7ee..66c9deaea083 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-full.dts
> @@ -13,7 +13,7 @@
>  #include "imx6ul-var-som-wifi.dtsi"
>  #include "imx6ul-var-som-enet2.dtsi"
>  #include "imx6ul-var-som-enet1.dtsi"
> -#include "imx6ul-var-som-audio.dtsi"
> +#include "imx6ul-imx6ull-var-wm8904.dtsi"
>  #include "imx6ul-var-som-lvds-panel.dtsi"
>
>  / {
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
> index c249e15772b8..4905abf5aa08 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto.dts
> @@ -13,7 +13,7 @@
>  #include "imx6ul-var-som-concerto-common.dtsi"
>  #include "imx6ul-var-som-sd.dtsi"
>  #include "imx6ul-var-som-enet2.dtsi"
> -#include "imx6ul-var-som-audio.dtsi"
> +#include "imx6ul-imx6ull-var-wm8904.dtsi"
>  #include "imx6ul-var-som-lvds-panel.dtsi"
>
>  / {
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
> index 1b7c1a3383ee..880b72833091 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto-full.dts
> @@ -13,7 +13,7 @@
>  #include "imx6ul-var-som-wifi.dtsi"
>  #include "imx6ul-var-som-enet2.dtsi"
>  #include "imx6ul-var-som-enet1.dtsi"
> -#include "imx6ul-var-som-audio.dtsi"
> +#include "imx6ul-imx6ull-var-wm8904.dtsi"
>  #include "imx6ul-var-som-lvds-panel.dtsi"
>
>  / {
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
> index 9c9d16eb1a11..c481839a98a5 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som-concerto.dts
> @@ -12,7 +12,7 @@
>  #include "imx6ul-var-som-concerto-common.dtsi"
>  #include "imx6ul-var-som-sd.dtsi"
>  #include "imx6ul-var-som-enet2.dtsi"
> -#include "imx6ul-var-som-audio.dtsi"
> +#include "imx6ul-imx6ull-var-wm8904.dtsi"
>  #include "imx6ul-var-som-lvds-panel.dtsi"
>
>  / {
> --
> 2.47.3
>
>

