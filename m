Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EB5606A326
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MjPHbEvK;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KMSTWvBl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5PohkgfhIpMSx1zT4CUjNgEPm3/qCMQxTfyzYB+isLg=; b=MjPHbEvKZBwZqVvwuzEg+J1oHb
	oHyci79STke/HZzVQflUiCzdhtVnMiq5Z10PNXEnUMHeU8eDO06xGH4eE6EoauVckVhmt/V6it5IN
	rHbxzOwHYd2V4OR/7SuNCwkFZDWREi534T3rBek4Oou+RAknbh3eJRnUzjA0QvTAa2DfCGXUGEZ/8
	ojagiVl3Yirl7rw4GzCZ2ZcUPxopqAyqtao2kubB6x9DvFu+Itg1BBC7l+Kjxr//+qH3MfTUNqML0
	ufSWlCHvSQzhLHG/kwj8ot3G4yrOHobal5cTEIGnKNEIQjXFYTLYkxWtF2PUkzfB4+yO3PCpps6in
	fwDXv0BQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNbs-00000004KY9-25nA;
	Mon, 07 Dec 2026 01:33:44 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNbq-00000004KXk-1BgO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:33:43 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gJFgYA4FwXPIaf9pUQZjfkrKbCusFOh1hk1KhtfxYCRun1bgV3NMhTgMxVQm0vFVDO7uG0hqr17nq5kSI0++wZtGtsocBoghNTIC+ZUfQ4+fbC3/+XthFNGaaYHRTAZ2F7hiR6xh86v5BglaRuXMjfVBvpNaS5rdMnFkDFoUaV5GtpsZ8RU2bV/kAJU14SPSm3RYZKExr9prEzRAWyVNWrgriL2IwO18NNDyNEAvKHAmBLpayknkk9UIhSWtaldE/P3kNYut6gHH3fCncwzdINeQfQwRaOjMF7nbPrdksvryJlzkVO/BopFiVwHp/kDd5JuDJ+8jRnpJONa4MJw1cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5PohkgfhIpMSx1zT4CUjNgEPm3/qCMQxTfyzYB+isLg=;
 b=v5eTJRC88ADSJP2fJiPQjxPBW5EOTF2NnOUVfBOciJKHEPxSGijPJJFHpFy+fwNVxz5IrXViiltX3OablcYG1yjvXisBc1YAzkfko+isdxE7VrQLpAoUGjNFGG4/B+j7VODArlybNc0J+TqaCde81hIb2pp8BaBy1hNgyUfEAbVJQFuBABAMC14ZAPDZLq8y9JeVHMjSwOhAygMSZa93M8+xo0j50ly5FKgPF4Wj8ZVxZNbC2ivj54DrJT+TsJHpcoApvj6iWWHmPR6wNVjf4iAibYHQxqbwfoKBOjKsLYU/gJeNUPswBN1kWLfhFSXnx6usAOfYIUStExXeNcdNHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5PohkgfhIpMSx1zT4CUjNgEPm3/qCMQxTfyzYB+isLg=;
 b=KMSTWvBlPt+hMduUZOGo3QW8/+z0mHUm2PITHCq9o7zT+1M8UCG0MkY3Pfyr73aaGWKE3X5VVppChapB7Ak2IBmgSS/vP4QNC16C1P9hy7rDiTvbkB888lAquptAXjp4QqUhZ/YwveIJPaUFwD6wHCqzm7URDsEvLTpO1Buct7sfgDUkpkFtcKmyAGNdCXzpHHTqTauuuMu0wwM5sZvwS9bPl/27HCYQLajwCcEudCUE4BdVtkO43tRbv7UBLOVYHunPxlP40+5/4o0hEsCXjgjvvExFlfPoHhWHx5GT/EnNN+542ia/YQx7rxUIvDAv+RC/z8wgcy6o0guj6dmbpg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AM8PR04MB7475.eurprd04.prod.outlook.com (2603:10a6:20b:1d4::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 01:33:37 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 01:33:37 +0000
Date: Mon, 7 Dec 2026 09:38:50 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Philip Radford <philip.radford@arm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org, sudeep.holla@arm.com,
	cristian.marussi@arm.com
Subject: Re: [PATCH v1 0/1] powercap: arm_scmi: Keep protocol ops private to
 each zone
Message-ID: <axYOKgGmYmx9D2wv@shlinux89>
References: <20261202083635.619055-1-philip.radford@arm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202083635.619055-1-philip.radford@arm.com>
X-ClientProxiedBy: SI3PR03CA0003.apcprd03.prod.outlook.com
 (2603:1096:4:297::13) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AM8PR04MB7475:EE_
X-MS-Office365-Filtering-Correlation-Id: 1efb1a1d-2b0b-4254-87a5-08df54021d45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|19092799006|23010399003|376014|1800799024|11063799006|261009223027099003|261021121427099003|261021123027099003|3023799007|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: OYeeCf+zB38woLLlV4hQwj2iNSWOUXpfUenVVbscs4STRZgXxERYa8imL3bCNnDOIlXoHoqAKwu0oF0cU3ovAQiP9TTF57l1QQqK2PSJq3JDJYJ6lquhlLhkFab3klbDUrzdTxjbfphUyk0n/8SpqMIgQaPGfscUnKV7lwHrWoRp3+wvfGVXJtLGOM5LVDDN1owpsq/hoN5rACO7EpbEeCWqfGbGCLRYdMdsRFlQD/qowWxJrofiHz70C9WuiorTk8bF0aKdKugdtaC/UOoo5YO+CWxdBD0Jbmi0s5kn7mka9+FtzTJKlTIV8x2Yl5GTRTfA28JvNJJ2gMAUYIauX3VdLmlLq23gsJ9s5ppB5Bzjdw0/ZsywIHBV0aYi9RnKA1MMbR5AK2H3l9+q34MsGsjQ1CLkJ4WoGhp/Rr5jo+nh9Nrf4e/bA10ESHFCT++HJi5nw4WRvxloU72dZd7+r8xNBu6aSawMaO+WY/eetYF6VT2vo1rQfci4DLCGkNRHpVKLwP1TBd4Lw/OP8Y+vb8uiEBFdLF1BJ7k4D+1mL9Dac1I42HMYWFQ28qGZZeoMxQAQIUeGNkWTcCNdvLqEFsIDDZxcOnQ41m4Nbvh4ek0iwxE96pcesdZez2CQQslUUK5JZ57VmoFaBNPU73VV8GKw/iXPiY14B79LUGtNOZs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM8PR04MB7874.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(19092799006)(23010399003)(376014)(1800799024)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(3023799007)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PjVp4jVgYpWZxg+jYOiIvbcwZPeW8nQoWS9dm5IDOUydeeicfRRuu3GWknS6?=
 =?us-ascii?Q?X/2g87HEbUN4US4y11YCifli5bIRnS3dkWgJDtTqHR8WP3ZwO6TllGcEUffM?=
 =?us-ascii?Q?uRXv/VDNlH7WJs6GnLJ2r5qEKt+F+2BkXv2CRUcYL6idAbfGfyZu6MtCf+ev?=
 =?us-ascii?Q?fpJWU+KRdR026Z2q3FJB1c7vhq0n3XcvZZKX+m7GePu2oZkQV2HR6uytcLBL?=
 =?us-ascii?Q?XIG6awHp83Yzxy0aixZ3++5pDODL6oUzWkiH8/FxYVC1neiHJxI7v+MUll9i?=
 =?us-ascii?Q?2/M8o0hHJIf7FJFdwtNqxPvQzn9gYaKPZovg2QqTbMiWWiIVB5kAeWctw9fp?=
 =?us-ascii?Q?lFwjOwIbWJVIfE35EGXd7rttaRbfJ4CLtBiDKa0000bJKOB7qYkw93cVfrXy?=
 =?us-ascii?Q?udKzcQS8u/J7AfEmaFas57tIqQe5tzsQXAC1VeADytRQdkKu3XERb//l8Mqu?=
 =?us-ascii?Q?jjojeybGiHy3q6mdz1TbLrJjgs4flNB2QBl36GJHxYcYSqvGf0nMr1UTztxf?=
 =?us-ascii?Q?E+TXCYQ9P0GaSuajIuel0xm9iT/tnrxbY3CsQJ5sEoiAmv+/eWpIqbY45k9/?=
 =?us-ascii?Q?VQDLYdWPwBYqxSw2ZIeSW4BS+j+0Du1uK+U4v5Gu68JNPcttRs1tfR45Lwea?=
 =?us-ascii?Q?Efx97QbSnhPI2s0spO11JwDNirakU5p1ByMEYXTT/G/37y2ZHq/uO8TZytgG?=
 =?us-ascii?Q?kKT48LgUzs3pZOmx2NbVE1ofW+xcEX3KKteen21HZfXjK215ETWuZbfEOllK?=
 =?us-ascii?Q?Y5hpxmOACTF/n0p9kKhgzfURCXX1U0hPML1+zmL21BYDm8rXOTMCYAPczNCV?=
 =?us-ascii?Q?/Eb9ajP2ZtfQfV6GQiAecSzkh/OWfaMS0nogHF2CLA8SL/Msuv1UEHQj3fxt?=
 =?us-ascii?Q?CYF90d6/5ZQW4DSGicPi8bxE34p0QBeSZqDA/2go1w6o1A1wohrcyNLJFrNA?=
 =?us-ascii?Q?C+Mg4Ka04UjIs/5CQYLnJv04PN6R6zqgDu0eXKeroFSB9rdrYDMkkHugAuVL?=
 =?us-ascii?Q?hBs6WH5dAvfQqOQhvbmFcCm+7P1s8TQCWTH90048uvWRfLzFrgwDRr890WRG?=
 =?us-ascii?Q?TZ9tpDq4k3/wRmZYZXG69/pbNaMHceDUjW2lvzVmc9oLjQfzKFrTPBR0JEKD?=
 =?us-ascii?Q?9VFrKTiEDVIoBF6khkhAZiRRUIeNKem/e60BcJ28EGIn8S/E2tPA+jZb7KsJ?=
 =?us-ascii?Q?k0j43sffyIQmMfyaJNCVDAcRuQo8C1EL0rdMdRsyR0Mu9WnNvoTLQ19S2fZs?=
 =?us-ascii?Q?QrzidvCeDHx0qLnzws0BGdCUAJgmc3cWQ6bCB6FpqoZGXpp2LB0El9Q2n6BI?=
 =?us-ascii?Q?gLlHYPQnb2y/1LJN3u1CBFM2IW89iEMk+kQ/8pvr+GqKWJU1s9rpzREvhErU?=
 =?us-ascii?Q?4pWXhAfwcE/OI3TzAn7oXj/bnGZslHO2z5f3JZVCnM1guNuUaPxchOKzuTxz?=
 =?us-ascii?Q?+tKPCDlP4Y1dhDfszp+UFSNK4lyd9vpeFrWEolo5vSMMQ1Qs7colzttIVfC5?=
 =?us-ascii?Q?LPxRpiaO00nUiw0MxDksnCjRKmkAemWdvXl0Uu2QXxaCEV0QI0k6hzlsRQFE?=
 =?us-ascii?Q?//NH/apiScGcUCVfvkMlKbDK/r5a+MKjxtVxJ63h6qirObFHJtaRaqGN6j7p?=
 =?us-ascii?Q?j4s+Jis+b/m0nU8IreyjoToWjGEzgod8AZZciRsqdImEE7D8fEDQtcHzH04+?=
 =?us-ascii?Q?QZ7Ck9vvV3hd4lePFwxdSsspUiLs/lAcVWXEUl+tdcG9Dz4uqb+tGFKKHe6K?=
 =?us-ascii?Q?x4mSQMwHRra+vLIS9agR3mognooDLbljVbDsKQKzLhhskSSclr63?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1efb1a1d-2b0b-4254-87a5-08df54021d45
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 01:33:37.0134
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rKY++/1CtbbpSiQbQGc+Mu0Mu+2/+QqgMHgFQpBhRdx6FKqTH95xZgsTZOW1lnTD7agD/42tnRa7Qjo8oE2WsjgZmNwMQK2MPBzXdrz07BcJa6/o1hES71b5SV3Zzu5r
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7475
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_173342_327877_09EA82B4 
X-CRM114-Status: GOOD (  10.50  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 08:36:34AM +0000, Philip Radford wrote:
>Hi,
>
>This patch addresses an SCMI bug reported by Sashiko. Global powercap ops
>were at risk of being overwritten with an ERR_PTR value if a subsequent
>zone failed during scmi_powercap_probe() in a multi-instance system.
>
>This patch stores the pointer in each registered zone to avoid this issue.
>
>Based on v7.4-rc3 and tested on a multi-instance scenario on an emulated
>setup.

scmi_pm_domain.c and clk-scmi.c also use global pointer.

Do you plan to address them?

Regards
Peng

>
>Philip Radford (1):
>  powercap: arm_scmi: Keep protocol ops private to each zone
>
> drivers/powercap/arm_scmi_powercap.c | 19 ++++++++++---------
> 1 file changed, 10 insertions(+), 9 deletions(-)
>
>--
>2.34.1
>
>

