Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0D8606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b7ILNca6;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iNcYRxH1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HtqAY4/slFqfXSaXYRoukuJ4KnNOCuPZsNBoauFmI0U=; b=b7ILNca6p040hR
	Y4vH4vNhY+bhjvELFNxIuZeb8Aa6ViFzUkPDNHp7eqUpYdHTyIrX9lvIHYN7Vh5UvYwdceEK7QXS0
	uPk30s91WLMFpO23ciKRs0N85Ofz3I4SRl4MyThsdlbOoiHJeM5+KfTe3tURNAwQP+ucxyB/23ePH
	KFPIXvR2M/1RpP3MvOdJ4H4lUnh8O8a/yRWWDpxNlxZwrHrUXixHg3vH7VXYG8XhLMHTW8yXL8bqX
	aZL9fKGBGKOYbW5OV/2WxFpdKDkGFSnJ8KLwd7xL7C/dA32LpdyGryZCeSknocfVX0dWQRqa3Sb9T
	ZFvdRlBKJPQRoLoZxbHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Cc-0000000F1mX-3FxO;
	Thu, 03 Dec 2026 14:54:31 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8CZ-0000000F1li-3mAa
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:54:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cwiI7MaGtNu/sylHnzz6KQ2XROn4q+vSxVmTvzpK03PizF2zpMJ1T/8DpdJVNaVQEx/bupZ7Gfe8M/vVlFH/zClv3YqQJE+6WGYDfMe5ZXAqClEjFdtpcYpBJddJRMvc4HizYh06MVz4ymHrhjb5pg8LF7FDxv+FGHnIUzmFzr2Be5g6R2AFhBSnAGzVEEjM5O3oQLJxKW9n6ae9yAyBBgh/9b/W+ameerNbcX6urLPJg7pFKm8NWC4O6uIqexagjLRBDK5kMCCP9RHjMqB2hy2CS47br0pW5WBLwdE9oJvBkEeHMmdvRiP60Dt/6VuhagVBrPd84GZmvjvZ7uiTgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HtqAY4/slFqfXSaXYRoukuJ4KnNOCuPZsNBoauFmI0U=;
 b=hIS8t1ctZuaHkbTZkv+dP73g+/MdfU8sVw72h547QCn+x0EzZVCzTJk/7T5vbGWL29HoTSMXmX/L99Q8xmT4ZxVRhrKuGhELX9Se2Wx+9HEWlWce+ZgQpqiHobk/YvxGyQ0oGYn9K8gLnQ1TT6W7prMgcGjnZHg78kGh91oLEHZWryHZigvs/zRnyMMcHs+VKTw32+Jf4fVSDVvyFmLYmBMnyH6Esaa61c61eqUOrPAMDhHwiv0Hh9xTTuZO5feuIBeSFRVaJJ+GGCjquIhGwS36Zm0IkhV/9nqV4zSEeFgnLCPSMdF1Gd3cxNlfGnbzhTajIXm+tVLKZkDK6jJ4mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=amarulasolutions.com
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HtqAY4/slFqfXSaXYRoukuJ4KnNOCuPZsNBoauFmI0U=;
 b=iNcYRxH1fVR7Ndu/WC86djlcK2VsyTUm2pW8mBdYEejX8JW+hn1MNV0EYB5WrYugcplieV1FQBR4qOvV9mIQizS1hNS1HohL4vruwQGvCX7XSxLrbMzEYeKg9qPPxEtxQCMDSHIL7ledLB1mCmZCBoPt6Qb4PWKBifrJuJ8qxEK/FtcJHbKhiASYyvMlNuXlBNxrik1d1SRC7gr+OJZU3onmZTWwyVYRKrPhb5evLCQNOpT2yHzTDCYfaS9TBVSqSiA8om5bWGdXZp1Edm66tYhf4j6lCu/Sp9MGzxEhNIPrtpEx+uqlN6uyXh7U2xM9ZVqhe7FVHBhFpQrREpf9ng==
Received: from CPBP307CA0023.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::12) by
 DUZPR10MB8170.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:4ad::18) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 14:54:18 +0000
Received: from CPH1EPF00000526.eurprd05.prod.outlook.com
 (2603:10a6:380:2:cafe::81) by CPBP307CA0023.outlook.office365.com
 (2603:10a6:380:2::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Thu, 3
 Dec 2026 14:54:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 CPH1EPF00000526.mail.protection.outlook.com (10.167.241.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 14:54:18 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 15:55:38 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 15:54:17 +0100
Message-ID: <43dc06a1-a9b4-4da8-9697-557a60aa6116@foss.st.com>
Date: Thu, 3 Dec 2026 15:54:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: st: add boot phase tags for Engicam
 MicroGEA-STM32MP257D-RMM
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	<linux-kernel@vger.kernel.org>
CC: <linux-amarula@amarulasolutions.com>, <michael@amarulasolutions.com>,
	Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Rob Herring <robh@kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-stm32@st-md-mailman.stormreply.com>
References: <20261107141353.2228391-1-dario.binacchi@amarulasolutions.com>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261107141353.2228391-1-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF00000526:EE_|DUZPR10MB8170:EE_
X-MS-Office365-Filtering-Correlation-Id: 4aaad884-4160-4e3e-22f5-08df514d4eab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|36860700016|7416014|82310400026|376014|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: +xqcnj9qpgeiukDxxV8WNMyOQldcxHsXon8IToIGT4XObegAg6zQb9UQjLxLlohAIwMP8RTfql4vArKCp9LI7NybVFSOVunW6zvtHNElOOS1EcTmyx3Lwt8+ILVqIKnFC78I2oqkEKspfehFakZjenkcX3YeIq8PKxjELRdFwfojAGRRn7rgsDMf1o0UO0lsgNWmqOu7RSzprni9jroQ6shVNkH59rFo8dNsgMkCCWDv/tyPQR6LS2AsRR2HnRL6rgZBZYFPyQTICgbYNWuR1xjHuguP9C04ptg49FTCLpCtSIvDrpi9+R2j5ezC8lNySm5ELsOJjsI1n3/nm7hP0bNEv3okyoNe1pvZ2tFoRBRw24Tab2BXiCZt9pdhwI/Cw9UfW3oXGRC0izN7fUfsmBP64jqOVeiYvkTXwTRSUk8CQQoBIeDabpFao7FPGydZ+qVhZ78+SZ+XRKrXEWVzKM7AOXlNwnLrpfA5JWBQRdZ85BpGwokintJ4LEXisGPlQ59VOqtTrXZineK0GKfQv07ztJM+QTXPQ2hbqRm1+xXT+EdqN5jdIToub0piB92imQXgqJQGx+A7psUv6g3U++oVSjs+tsJy4WuVc3WZ9jeZxWbZpzRfqSRnP1SZRxmUizpc4BtsvTmdsN2cyZ9nyL5CogJSFECyQHSNvlyIIwHwGcNYFimX18z2CfenxIbo7RHI+3AHG5hS+CPVYgwuFA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(7416014)(82310400026)(376014)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cwRTdaaUY6SiOfqHGh3RtQKjWK0lBzhyeL5h9v6ab84EWDoG1JDigkaCCM0OBv4+ASU+lQYDwsB4WtSBnkua0EoqqIoFCUe/ad1kdj94L7eikuknmc9kK0k1R59LWP7iqjfvT7bDA9KtcLwuLzv/VUnDN7yB3a0aNbQLg2jFN8+Nxa/az/jT/qxfLsJXZ0eY5i2Ngckqkvzw9HTIjpuL6E/ow3u6Wv7vkDvhVMjiAxN5iMMpXzu9eoBMxqiMWa6OZjg4MfCSuk0bZGYrb7NCHy779kblZg5tXRgXUKaIqkrMflq/edV71l37ZIPGqNDkEA1HkmEvLeZrYmKG4p6vT8MHMQbDPZLpTwgQrQqDEs6yWXngJE+ZbzgEcWtM5NUP66z29h25iB4ZX6OVwynvvGGZdAkhhpoZ+3sWsN1lM1E7feV6OhpVpn2m5xLZGQPd
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:54:18.3065
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4aaad884-4160-4e3e-22f5-08df514d4eab
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000526.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR10MB8170
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_065427_944765_C01B96CD 
X-CRM114-Status: GOOD (  13.45  )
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

Hi Dario

On 11/7/26 15:13, Dario Binacchi wrote:
> Add the bootph-all tag to the nodes used by the bootloader during the
> early stages of bootup.
> 
> This includes the console UART with its pins and the display controller,
> used for the splash screen.
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> 
> ---
> 
>   .../dts/st/stm32mp257d-engicam-microgea-rmm.dts | 17 +++++++++++++++++
>   1 file changed, 17 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/st/stm32mp257d-engicam-microgea-rmm.dts b/arch/arm64/boot/dts/st/stm32mp257d-engicam-microgea-rmm.dts
> index 96b7cb6b5bc1..4495b168fdaf 100644
> --- a/arch/arm64/boot/dts/st/stm32mp257d-engicam-microgea-rmm.dts
> +++ b/arch/arm64/boot/dts/st/stm32mp257d-engicam-microgea-rmm.dts
> @@ -163,6 +163,10 @@ sgtl5000_rx_endpoint: endpoint@1 {
>   	};
>   };
>   
> +&ltdc {
> +	bootph-all;
> +};
> +
>   &m_can1 {
>   	pinctrl-names = "default", "sleep";
>   	pinctrl-0 = <&m_can1_pins_a>;
> @@ -269,7 +273,20 @@ &usart2 {
>   	pinctrl-0 = <&usart2_pins_a>;
>   	pinctrl-1 = <&usart2_idle_pins_a>;
>   	pinctrl-2 = <&usart2_sleep_pins_a>;
> +	bootph-all;
>   	/delete-property/ dmas;
>   	/delete-property/ dma-names;
>   	status = "okay";
>   };
> +
> +&usart2_pins_a {
> +	bootph-all;
> +
> +	pins1 {
> +		bootph-all;
> +	};
> +
> +	pins2 {
> +		bootph-all;
> +	};
> +};
> ---
> base-commit: d48723711bae9b8cdc56719c448ba42fef28cbee
> branch: stm32mp257d-rmm-bootph
> 

Applied on stm32-next.

Regards
Alex

