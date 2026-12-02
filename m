Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F7C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MbzJ9oEk;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=drjzFDTe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HT8H0WRdNxMEr99AiRNFnfAts8yMrE1KThqMaVYz4Xs=; b=MbzJ9oEkxDjLXC
	Uxp4Uhu9iXGlnKvSzCen+Pj/uIJadavfWEmtzDP0rwpvxFaGJexsXfEB9vp8ORv+ev6ESYLKSnGr3
	2ks7dgYxiDM5QVvlbaWWwkNo9GXYSfmF+ka/aPkX7B60d75FFRRgQi0Yw7670+Mt3Yp3wgQoTL5Kp
	YLfWcgC7kuo/zeOeZjGqhdAi/9z4d4DmmyZEdhDoFOGxpR624xHw9AO4S/gHl3+VfzMGTin9J4NZD
	FP2e8574GaMu5C4TVX//RbhGP/EJhSFHoMenlaQPxdNJRZ4UXUoqcNPs2UizTr5/1I8sSDCLZelZU
	AW09xRrP/l5cnXEXYR0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlOa-0000000Blbv-2SKJ;
	Wed, 02 Dec 2026 14:33:20 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlOX-0000000BlaJ-1KvE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:33:19 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hTrQAJyT4apOzXTXwEUc5XMZIvFHfE5wAY+MM/cZr4quxwrr5P03wlgugHpUjsJXoRjBmALfe8Ee7Osu7IX2YRF9X+JxnDx4p5gY61n/u8ALhEH2ul+GAxlbkOP3XRG5uaPdp2GfjLMMFvaw4oKCIC+NbrU65sRZkunM5VvbVIDm/xxeLkwc3B1zwbTRdKInZnu/3kwMsjzADxkdgP7N/Ls9+xYFwx+MwQmzt3mjaixlBSbyXZY/uCU1q0vT+pzIGTtJaeNB2RLF4NAy+5PhkOrg7QaH05m1tUXPRjNREOd32NvbDEeX326JlZWB9hXPB5jGfi7qsL46PrnKHvDvoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HT8H0WRdNxMEr99AiRNFnfAts8yMrE1KThqMaVYz4Xs=;
 b=h/0eDbQ4eehPvvyX+GbH5AX+oWI8Dc0f5yX/Ut1bnkPx0uSCQo+KH5/3pHK6aGvSkwBnEgKN60KluejFVILPxz0pMFvHJpugceODraa6fRa5GxtJdd7WDvmSEqgUHMek3abblQN/4qLHhKowIkNYlPevIjPnXmjT248z7GMZ31ztDnlNIzOoGC9U0poK288sesIzZaTrAYU9TO9/wVCqmQaZmzwrrwpGNeOS+HwbBER/aBwVAZR8wGcbWobux6PdRU9mSr4BszuZu4cp2Ez/eqAEpPh3U1f42NJc9+8kVAzlQs84nJhPEXJ2jIFpBT278sSlMFvmJPCSVJYpQREn8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HT8H0WRdNxMEr99AiRNFnfAts8yMrE1KThqMaVYz4Xs=;
 b=drjzFDTeLItM4dkBF3fzgG6guJ4KG1UV/P+9fK8dvLp6sRZiWgiQICWVSZfOQ2Fo4/3V9CKfDe/dB82G6a43daY4kFoLOJ0TSrQG4uScixxFg6eKcdIaiYJibvr8yvHrP1CIQ9qQpEIuwD8RMP2C/91J1W/49jUG/pWEWI2QlcG/+tnvckgUCc+Vr4epqn6m3VsOsdjNYalnIDz6Hn18GOIC42+qZUVpORa37zIjgA44fV5LtxKRNY/0bO3b8ftTP1Y/v0pu/JxMzBjCFwSVBycjpUnKUU0bn53HRCEFSpHVvVjR5qmDCoc16QzVMvnQtQmw+y6OiLNfwWtdbLRjUQ==
Received: from AS4P192CA0011.EURP192.PROD.OUTLOOK.COM (2603:10a6:20b:5da::8)
 by AM0PR10MB3697.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:155::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Wed, 2 Dec 2026
 14:33:10 +0000
Received: from CPH1EPF0000051B.eurprd04.prod.outlook.com
 (2603:10a6:20b:5da:cafe::42) by AS4P192CA0011.outlook.office365.com
 (2603:10a6:20b:5da::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 14:33:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 CPH1EPF0000051B.mail.protection.outlook.com (10.167.241.230) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:33:10 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:34:16 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:33:09 +0100
Message-ID: <de40911e-c34a-4493-89cf-4a9056c764cd@foss.st.com>
Date: Wed, 2 Dec 2026 15:33:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6/8] memory: stm32_omm: Shift and mask AMCR value in
 stm32_omm_set_amcr()
To: Lee Jones <lee@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Kerello
	<christophe.kerello@foss.st.com>, <linux-kernel@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <stable@vger.kernel.org>
References: <cover.1796203994.git.lee@kernel.org>
 <38de9a4431c4d997fc56cefda75ca8d6ae01c56c.1796203994.git.lee@kernel.org>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <38de9a4431c4d997fc56cefda75ca8d6ae01c56c.1796203994.git.lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051B:EE_|AM0PR10MB3697:EE_
X-MS-Office365-Filtering-Correlation-Id: 73d3a247-d284-4c46-8950-08df5081307f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: dBkBlBWkiTQ6RRtZQuCNQ8w80nvjRfY8dkZpSXI01ZWOyWzStWXmshyvGj58hXAF1UG2tam4ru0iM8tlST0y+x+HDgI2ujQ1kj6Idh+nemdyWAKDPbOJYlsZpLKkRyN9g8Ux8H1exlMdSciBdnUu5Xl2dAfpRq/MJtjPmqiGnyLLP92KUeScx5TKQNeWofkcuNgr56JVoi2hiz/23YrOZTwWYGhtf4Nz13nQzp8aOZx2xAAiXgIYo7IMHOACH55T75VkEbdEj89++TAn+VPOKGqLGrK1DQ7+qShx7WpNnGnTScFptoCuwqj7/5UXmwU5N6sodnP7dxKzWRJ7Z78g9XIUWMO9s4obdotwtC9fthE3Fi9Kxs/a4N9lqPm8W2aSrD4A0VjSKfeNSpi9Nfbm3BvzztsS1RB+d2NtqnJLliZEnnp0CXVw6u48LPkfk3YQZnd+8Kej7k8PTkJ0Mqg8gHHwrSPqae8GeQSh+2GeO2BBFiJ+UakCwoj4VXRc3sp13Ridlqgn4pt6ifWsmwcp+fcgbAxK1AW//xEUTjigmnp37Q47nhcr/p9P4hDqBVeAMMyWrDKaH6b+5ygUSx68+dOgkrefmZHcLLB8Ke4Bq7yzAIu0O7kVZIIk4aIdsLgVoM0mjwaHiZBZRBSr/2afLw==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: TsfEbfAOaCEkZmHypoGQHASfJAPwrm6uawKOWHP36V9ubF4muEv47STEo3oJvpS2ggMxmofptxBWIDtR3qP/3L68sjUzcPBGjEnDwP7X9YeOTEy2/88cJrL5RtTCTp5mRxjomDB/9IF73ONBN3K0h4gtCq6RwTWE3jDRtrM/AZg2vjjdu+wB0eIhkG+Pu+tJ62FxCww8UKnZ0JT9r0PSsXhO48cNQ00S5fgXY93aexcHCN3I3dFQbzzhnoPZnhqIxbOydIvLVO0KX4mkOvER8T//s07OR3Gp05crDV2P9gVngXIJBzg8RdnVZ4tan/LjbAD4R35OwFZ/muBp+wEkIl0xtB2Z8z7/zwXzsoYscJhI2aHEVSaYzijcTDC07aIZPejt7r+tWCAiqvvNLttSlPCjuL0UkzkZOBv+uxI/nLjWooOpG5MlbtGZL54C3Mto
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:33:10.3606
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 73d3a247-d284-4c46-8950-08df5081307f
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000051B.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3697
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_063317_474524_63F80C8F 
X-CRM114-Status: GOOD (  19.11  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/26 10:33, Lee Jones wrote:
> stm32_omm_set_amcr() passes the unshifted amcr value to
> regmap_update_bits() and reads back the register without masking
> against syscon_args[1] before shifting right.  In addition, if
> syscon_args[1] is zero, ffs(syscon_args[1]) - 1 evaluates to -1 and
> causes an undefined shift.
> 
> Reject a zero AMCR mask, shift amcr by ffs(syscon_args[1]) - 1 when
> updating the register, and mask read_amcr with syscon_args[1] before
> shifting it right.
> 
> Fixes: 8181d061dcff ("memory: Add STM32 Octo Memory Manager driver")
> Closes: https://sashiko.dev/#/bug/linux-c5113484-83da-4bf2-9016-a95d3bd37a5b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/memory/stm32_omm.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/memory/stm32_omm.c b/drivers/memory/stm32_omm.c
> index c6f605531239..211ef9bc59b6 100644
> --- a/drivers/memory/stm32_omm.c
> +++ b/drivers/memory/stm32_omm.c
> @@ -49,7 +49,7 @@ static int stm32_omm_set_amcr(struct device *dev, bool set)
>  	struct resource res, res1;
>  	unsigned int syscon_args[2];
>  	int ret = 0, idx;
> -	unsigned int i, amcr, read_amcr;
> +	unsigned int i, amcr, read_amcr, shift;
>  
>  	for (i = 0; i < omm->nb_child; i++) {
>  		idx = of_property_match_string(dev->of_node,
> @@ -105,14 +105,21 @@ static int stm32_omm_set_amcr(struct device *dev, bool set)
>  		return dev_err_probe(dev, PTR_ERR(syscfg_regmap),
>  				     "Failed to get st,syscfg-amcr property\n");
>  
> +	if (!syscon_args[1]) {
> +		dev_err(dev, "Invalid AMCR mask\n");
> +		return -EINVAL;
> +	}
> +
> +	shift = ffs(syscon_args[1]) - 1;
>  	amcr = mm_ospi2_size / SZ_64M;
>  
>  	if (set)
> -		regmap_update_bits(syscfg_regmap, syscon_args[0], syscon_args[1], amcr);
> +		regmap_update_bits(syscfg_regmap, syscon_args[0], syscon_args[1],
> +				   amcr << shift);
>  
>  	/* read AMCR and check coherency with memory-map areas defined in DT */
>  	regmap_read(syscfg_regmap, syscon_args[0], &read_amcr);
> -	read_amcr = read_amcr >> (ffs(syscon_args[1]) - 1);
> +	read_amcr = (read_amcr & syscon_args[1]) >> shift;
>  
>  	if (amcr != read_amcr) {
>  		dev_err(dev, "AMCR value not coherent with DT memory-map areas\n");
Hi Lee

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice

