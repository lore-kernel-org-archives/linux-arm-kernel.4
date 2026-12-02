Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7719E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 15:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mDDEHnnn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PtYXaUI3;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=lb/26i7o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mVuq1+qlaBxL/ptKhR6eydeGtMkvMDjJCv1PN4b3AJA=; b=mDDEHnnnEkwqG+
	cUzTmLEknYWPLQFw6rLW0oagkEWfbYQhWOeGnWI8sKP6E0aPOmn3moEM6VcuwllX1ahd7YTmqhEVA
	GLw8I3DkMPSA0mlCmxLe1kLWbCSMfqjgsaD8x6PV0SnTrXF8ZC5mtM275eXfDZlM0mZFz/1mPFdmS
	5lSEqn7uDnGuGzTZCN/hrvxChE/AxTRPuTaxvzC4rqHOApygHBephYwM6hGKYz3yqM2dw8dO2/ZQ5
	R9n0+8nY0O6oBdL0C9XAvImZUZUMu9OiPja2ygoGAoGqwmiZQICioksbOkLS5UJjaNaYqEH9QFSJ/
	/4m7VMMk4iJYXsucmwNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYl9G-0000000BiUT-10ly;
	Wed, 02 Dec 2026 14:17:30 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYl9E-0000000BiUJ-3t8T
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 14:17:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=mVuq1+qlaBxL/ptKhR6eydeGtMkvMDjJCv1PN4b3AJA=; b=PtYXaUI37BVt6rJX0T5BTqkxbz
	Ywr1iXf0pYo11mCsxbU7yU0L6iVwXs0IN+9ulusYbJBBb+Z3tw5EpYBPaH4lY6g190ucG5oXOQK5t
	n5fraHdHqXIcsJQIjOibFhlqvSr8qScggQzDKvgiShA8Q/unVN+Hu6KeFvY72PE59r9RtwMlQwED1
	sIn9McEKxQhsxh7YK2g6MjAhBT7QORzveTxMQA6jYAIhfho+3n4j7qyt9+zndi2teDJFc58b7YMHV
	MMQWVr86vhonm2IMQUSgH1Mrj0+D0F0BqXwikF3N1XXfBVTqFkqF2j44a91zLM0Qtffr0nCIbwvnh
	ium/qWMg==;
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYl99-0000000CMSp-2cic
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:17:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TYwMfKXrcS9mswoOjd+FEA6BVW9abZA7pM4ytm1/7tybs/3F87FQ1jmb/kykQDzaDdPlCMi0AWmETMJ48+FPJ62bdRxDbAIpCWioXI25gNp5E2WiqmpOU2/5zrE9fhzu+f9ozc4z5HycR7k9wdI0ey69bhuzWZWqdaxl6IuqHds/Ruu2ZjCIGo3LP+BEQCR5UyhC8SkfaRTEGwmca0qDgk+a47dYxj3COjA5zcFdg5z/qeE+IJellGUJgVbi+K6MVdXYYA2Jpiu6lEajbu4kEKuaD+bhzhuQaShMsLgBvHyjv6HTRK+neuAYAkFNaBKLCKG0bSHMxJ37Qq5eOtm32w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mVuq1+qlaBxL/ptKhR6eydeGtMkvMDjJCv1PN4b3AJA=;
 b=Qz3B1l1LWO5IjROqXIdum6hvw//ftL0GOdhITfBc9iacWoEBwG+lY4MdkVEETaHI37Ipq3X2BD/Ou+NzXI9amJddmp4ddhBtneXqARD3BiW2Mv0SwpySOEl3KLp/MCRuUT+1YzBwyIy5K59TvHeJjyd3pM4gar/7nC+qYeEvxCO4TxuhqQNTvVWkNzX8gf8vLjHs2r3tSxmd9vbM2DzSTLuDCgLtokTY9q2IyPrtunvdYo5zQDFvIYF2gzDCfCW9uB+bIEUa5IOn8II9Nd7CmizLdeubxCrKZg8Si2xnGCShIFoJrJIiZn4C2UG7xbJ+DOnTTwtddfUZQxz8MJNT2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mVuq1+qlaBxL/ptKhR6eydeGtMkvMDjJCv1PN4b3AJA=;
 b=lb/26i7oqnvUMLjvjvtaaKmsDKjOUV6YKPjHGrIIRD55RwP1t9fN3DZQ/u6OgYc0XrFA13FTuvn52mjseY/0k+mxsqylwqGgpy8PLTDnJV5CkukARtzsn4MvrZxmXiQ9eztduyCoUxkwiaMVpTJG7qwWXaNmvR1sGCeXjNWy08s8Mu22DtMR7gTbG3xcvBjNKMXGXzXTyal71ggI2tLtebXDA4Vz5d6WysDC9TDOfdpDOSun4YUx+ok3ogAOqYnrwDlkV+N/OqtY+ZBJ31eRA1xWXljakFefjpFbQbjTyVtPQUrXmdFN4/Pdn4x7Ku1G3E6gwL+KU6DEVUfyMzhgSA==
Received: from MR1P264CA0076.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:3f::19)
 by GV2PR10MB6115.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:7e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:17:12 +0000
Received: from MA3PEPF00000409.eurprd04.prod.outlook.com
 (2603:10a6:501:3f:cafe::4c) by MR1P264CA0076.outlook.office365.com
 (2603:10a6:501:3f::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 14:17:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MA3PEPF00000409.mail.protection.outlook.com (10.167.241.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 14:17:10 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:18:14 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:17:07 +0100
Message-ID: <594be3ae-1b5b-4d93-a043-a81494f4ba75@foss.st.com>
Date: Wed, 2 Dec 2026 15:17:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/8] memory: stm32_omm: Avoid division by zero in req2ack
 calculation
To: Lee Jones <lee@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Kerello
	<christophe.kerello@foss.st.com>, <linux-kernel@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <stable@vger.kernel.org>
References: <cover.1796203994.git.lee@kernel.org>
 <407e9b75952f7c3b59a7ded80a8516da9a58ea2a.1796203994.git.lee@kernel.org>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <407e9b75952f7c3b59a7ded80a8516da9a58ea2a.1796203994.git.lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000409:EE_|GV2PR10MB6115:EE_
X-MS-Office365-Filtering-Correlation-Id: 77a99d07-a950-42c4-ed94-08df507ef424
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|4143699003|11063799006|6133799003|261009223027099003|18002099003|13003099007|56012099006|10067099003|261021121427099003|261102123227099003|261021123027099003|261022075727099003|22082099003;
X-Microsoft-Antispam-Message-Info: OaRBIQnDXHkbdvmVq5xPBNsEbvy36lu6FHBS1eJgzLhH85zrisfgGfbOZxUoNWSMeeEKKYIeOvLyDgC/8opKlmAgSZHnF3SYcEnJGcqKwAw6p4LoasIFpTr9rHNze5jtLjbqhBAa4B8IJ0s88CE1nGoHaiwABMnh9cCejC9EnibFKCVSWJu934ixkm3pqBgkEULEkCDeiui1u1Ju2gNYah846eUmEffmRg6N4Duz90GWhN6brYTVwAIUAZOanx3+jMomDbINaUoSs1f1YocMlRWsV4q+RTcfrGLgdgmApiIHmY3yBh+hp86ev+I5+yZmDp5f2QUiNaRCGEpfOyGVlz6VZl3aIE+EGBwhspDj6VCD5ABuVU6e9fxfo8Nm0vE9QDGeu9gQVDn36J/hFo+kh02ZsLpD8rxhXG1NIsbBHdE7wDJaKc2NogEz50hR43TWVow+Xb/8oSbCWIYGStPKhOqtachLg8jvyIjDf46/FVr7CvdS5yS+ks7sH1bafo/aMlNooO8upmXemr4KStHrBwo7Ktti6rWMIncVe9AMozJG2rtQ9/Zuy+JFzzZW6Zan63Efa48ixwgsfdR0ZXwbExjP8PBEilWNSanT2k0QmbrBNCGYXYvUuTS55STM3oJaQ8fyHoL3T6+jF/fInT06Zw==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(13003099007)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022075727099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: lBR+A5P0s1SVU3yg3AeHxruJJUwDL+1fTE/Ev9pBI3GpF9/uCdek3phTy/8mH9v0S8yLJvTxoD06p2ZUjKGgjxwYXY2vEPGHKAWU0QUWEwldRJclZDKjQ1V5zXXjZGCvZQCLISRI9lFl6Vb/h3bHkuX4Dq67Mq+biLmwY56L62SK7roubSH2KYKglJMeW2GvkK6jIsMPLqlpEwMFFBGglPScu46loWLu2QRTvavlhblZK9h1ojQs2b5+lC1Rfxt2smodc8ib9l+WC9F1IonWH1ozcfgSzzfwD1VLUKc7RfnL+JRPOCTuLLVVaKfwrTkcWA+CgaO04Bs2XKgeitVGRba89+OavnqUL9WofSarlIZy/C0XC2M5kH9TEMlcMukcxwimzZRX+p6nK3ndG4ubeuwMEpXGcxF250yBx/nM9OViqifFoQJqfzktzmHrsp63
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:17:10.0910
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 77a99d07-a950-42c4-ed94-08df507ef424
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MA3PEPF00000409.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6115
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_141723_911394_07D25DB9 
X-CRM114-Status: GOOD (  15.28  )
X-Spam-Score: -0.2 (/)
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
> stm32_omm_configure() converts st,omm-req2ack-ns into clock cycles via
> DIV_ROUND_UP(req2ack, NSEC_PER_SEC / clk_rate_max) - 1.  If
> clk_rate_max exceeds NSEC_PER_SEC (1 GHz), NSEC_PER_SEC / clk_rate_max
> evaluates to zero and triggers a division by zero.  For lower rates,
> truncating the clock period to an integer number of nanoseconds also
> loses precision.
> 
> Compute the cycle count directly in 64-bit arithmetic using
> mul_u64_u64_div_u64_roundup() before subtracting one and clamping to
> FIELD_MAX(CR_REQ2ACK_MASK).
> 
> Fixes: 8181d061dcff ("memory: Add STM32 Octo Memory Manager driver")
> Closes: https://sashiko.dev/#/bug/linux-18fbeb54-8161-4b1a-a1b9-1556a0bf7999
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/memory/stm32_omm.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/memory/stm32_omm.c b/drivers/memory/stm32_omm.c
> index 588e67bb1cc9..c6f605531239 100644
> --- a/drivers/memory/stm32_omm.c
> +++ b/drivers/memory/stm32_omm.c
> @@ -8,7 +8,9 @@
>  #include <linux/bus/stm32_firewall_device.h>
>  #include <linux/clk.h>
>  #include <linux/err.h>
> +#include <linux/math64.h>
>  #include <linux/mfd/syscon.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
>  #include <linux/of_address.h>
>  #include <linux/of_platform.h>
> @@ -238,10 +240,11 @@ static int stm32_omm_configure(struct device *dev)
>  			ret = of_property_read_u32(dev->of_node, "st,omm-req2ack-ns",
>  						   &req2ack);
>  			if (!ret && req2ack) {
> -				req2ack = DIV_ROUND_UP(req2ack, NSEC_PER_SEC / clk_rate_max) - 1;
> +				u64 cycles;
>  
> -				if (req2ack > FIELD_MAX(CR_REQ2ACK_MASK))
> -					req2ack = FIELD_MAX(CR_REQ2ACK_MASK);
> +				cycles = mul_u64_u64_div_u64_roundup(req2ack, clk_rate_max,
> +								     NSEC_PER_SEC);
> +				req2ack = min_t(u64, cycles - 1, FIELD_MAX(CR_REQ2ACK_MASK));
>  			}
>  
>  			omm->cr &= ~CR_REQ2ACK_MASK;


Hi Lee

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice

