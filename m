Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49259606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i5XBMsPm;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=SAcSZ738
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kUW/EPFg2zCbjig899IwGI30nzwTVZWQHbBfSaHTk7g=; b=i5XBMsPm8SGRpv
	C8CWeSxi/XF8gLumtOYJpUWUyCODMHSmhH6tHB4Iiy6Xs1J7tmTHXD/pBgY5hAdU7a9C3qqVmS571
	j8K4sZsdMeg8G3DgCdr025AXnAbIw5DtfDXRDhkOpQfqPSLjqyVLe1pXP+jV9MFKLrqiGrlJl7nby
	fcTz22r/KkxqwddKaBcV6uyeTP6o3xg4lJxRrCdkgYMvWqcGVGjEDCE38hRSGgn2xxdmNPivkgmpV
	XOb9dvs/kj/Ux36yxjq9bhNAp+QqIXf05kC59ZbXksaPUim8iJUW0FLrBkR5Z5mOEtO/Ex2G5ZEfd
	YeZnKXqvQv+NjbDpCqHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgDC-0000000Akem-36A7;
	Wed, 02 Dec 2026 09:01:14 +0000
Received: from mail-francesouthazon11011014.outbound.protection.outlook.com ([40.107.130.14] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgD7-0000000Akbf-2ZEE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:01:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OEaA88JaMAfo/Sar/yBELqBIQqXm1Mp/kpSLWnEIMTTGmquqVDtQavg0vZLSCTPOZWWCkT6LqHiU5I1Pu3JdY4eJa7ZUnLoRib7HxVg5iUdF7wXKem2kZ0kRucrfjVSIPZLpA5CS5ysxfx+EQCKnDj+mxGCTIcBmAmPhm1ZSCYdbwRK705Pli2Bhk5kkUTsGzcChaY9K/oE59GHYofR3atZr0Yz8X//n9IS7EFtXjm66sTcPn4vJE3CzsKT5j49t9S+olBKU5y2OqFflr0Bk6s3a72zA1/a85hT/m4kZgonVdfCzkIqUH0wdnV+Vjy2NRAX8MAbG/gsk+DNFAUasjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kUW/EPFg2zCbjig899IwGI30nzwTVZWQHbBfSaHTk7g=;
 b=dVBJdzNx7SFmMDRtd/NCnXzabWd37b0OV52VOeinfMeNEKkviXdTmwTX5vQajDrG3h7BEAkV7F6BuEhYla/zYh/eFqCXSGjoEWgBV5gMu6/Fn+N4cbmjiv7GUnbcxU+1bz8vug8cGdO/2NURodDnw+i42GXK6OjJgO/kZpnoPLd13/KQbXvb64kNCrAm0Dol3rrJYzQQpfbtwdl7oGt46yRTTS0lSg8gWnq2GYrA2kqEke80aZCCNMs58WoYiJ3z3FicHAh+kpgcxUh4SzKr7vFr/F5M6CfCjGl02fB/pMTjyYQq8jeWXh0WlJC0kHYmoM7ivZR+smOUjHGB7jwNiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kUW/EPFg2zCbjig899IwGI30nzwTVZWQHbBfSaHTk7g=;
 b=SAcSZ738SsClb0DXd39FRJVFDyy0u9kGURZIpAiqIQfVldgKuHD51SHkIamG9TIMTY+0WZU2q47uQnzsUE8N/dKF0b2lmBtNWghZiJS/z8Iii7OD+cJo6rOcoez/xqnwk9fCjo8okFfV0GzGpjYJS770aXUoDjjsZPyvNEW651goE9knHTYrCFpvenIj17SddT2D5GpcAUIhcBJVp1t6aCFtNHWGf9wsJrGzyAD2BPfKCCL8hn/+5d2V5NCx8WF/4MlF3+NlRENqqEuXr58RgTGIQwq654QDK4M0fLNMPCjeM5fHq1GfpGfRd0hzdr0Pk5AE3A2+iHtFlvgae5pb9A==
Received: from LO4P123CA0026.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:151::13)
 by DB8PR10MB3783.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:16e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:00:59 +0000
Received: from MI3PEPF00008488.eurprd02.prod.outlook.com
 (2603:10a6:600:151:cafe::59) by LO4P123CA0026.outlook.office365.com
 (2603:10a6:600:151::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:00:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008488.mail.protection.outlook.com (10.167.240.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:00:58 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 10:01:35 +0100
Received: from [10.48.87.222] (10.48.87.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 10:00:28 +0100
Message-ID: <e73dcb82-3298-41f4-bf28-1395f28bf143@foss.st.com>
Date: Wed, 2 Dec 2026 10:00:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: st: add RCC support for STM32MP21
To: <gabriel.fernandez@foss.st.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>
CC: <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261008080437.20270-1-gabriel.fernandez@foss.st.com>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <20261008080437.20270-1-gabriel.fernandez@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008488:EE_|DB8PR10MB3783:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c3bcd25-4f97-43eb-e110-08df5052c85a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261021121427099003|261021135927099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: Ptdr0CzzAPcqBT0qcdAr1JXgyyrBaUjjcO+1QfUO9BU7+1ydNqFNkhNpI4d3aUuoM6Ub0ES43nUcExrATX5PHDuSuKBBial8O6Ru/XP82jElY7uM83g7cctVVKImB6Sd62EXUzYQmQSUbfoVUbEhCeKLuUuGMv2YzSmJzkaT/HA10EhCj5EV29Z4whpTxrxeNQbI9IVyeHotJXzoulLr4WSX5Ox4n4CeqRe+vAarMu6MlMYNV7ig9GVqTSgyMODDGuhdm5DzWguyYDg/gWSCLzlkqZ6HiJRu6cJRW+Y4YFokjTfzoyGvUN1w11t8LhtSI4TMLfpZkmERBhqiTkzHWAioYr1s/N1F1JGoSHIlsYZ2rglfvvNzV6mfUEtpqz+FbH+XS/PMFsKN2B+bHSvGgIaKRVyYisd5FzJeV1F12/rR1RhXV16mY55KwtBRsgbR+gi5n/JVdIWgK8hf7cKsQI8Qsraw9IDqBOQxVqInkzzdv76n+ksaTzwf4WmmPzCBMUMvO1PwZbwakq1DskNCISAz770cKRhV0T3PKmW9GQqki/nL4M4Lly2HewgJ8C56/cFUpjNGTnX+W/JzPpdKQ3yJBKmut1Fx5qx/EDTbKEEbTZ8ng3bbMD/HRe027alcCSWg+ZSEdXh/bsHEFJsAOljfL9LawqYwFrE8L4QG3sLFJhM7hwCGekNi4h4HYgrYg77EIcX50Cz5X++yK1MMWw==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021135927099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: dxyQolqzV72fNeyk56kDJbYRQLnKIFj4rAygRzdqplM6TQtbZrWnhvirQxOsDX8db0j6P2gpMuAw7AbmxfBLnu2XCwcrD+hzc25oKwDLeF2GPlvGdXGVOHL3rLKsDHC9Vi2uayAfsGd60RDMwUUSryBa5RrXUd13kITNd75FnhOkfmouRhjfRhmXHe1oJGsuMOeShOsbbg32y/qm7+2eNvf5BgBpTmqGVIqlvsdG1niQq3t+42znnpUcD+rYYBxnzys8uY80uZXU736VHX9q23U+zbPR5+WEEGO20C2hJWOSE34BYxnvPQI933QCt+A2CvoLwWfcHEHFtVQxGhXPWTkQ9rT28h6hYvkngS6KCXELXf02yN3iEClQEmXRya9NuTNeSQDaXRvPtojn+jpxHx/+QsYV4qaLeS5QNh7ObesVdQppVSlpbOzYkaaqX420
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:00:58.8059
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c3bcd25-4f97-43eb-e110-08df5052c85a
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008488.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR10MB3783
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_010109_768115_4CE2EC46 
X-CRM114-Status: GOOD (  14.36  )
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

On 10/8/26 10:04, gabriel.fernandez@foss.st.com wrote:
> From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> 
> Add the RCC node in STM32MP21 device tree files to provide clock and
> reset controller support for peripherals.
> 
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>

Hi Gabriel,

Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>

Regards,
Amelie

> ---
>   arch/arm64/boot/dts/st/stm32mp211.dtsi | 95 ++++++++++++++++++++++----
>   1 file changed, 82 insertions(+), 13 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/st/stm32mp211.dtsi b/arch/arm64/boot/dts/st/stm32mp211.dtsi
> index 4bfd58b26b51..599fe7aaa414 100644
> --- a/arch/arm64/boot/dts/st/stm32mp211.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp211.dtsi
> @@ -3,7 +3,9 @@
>    * Copyright (C) STMicroelectronics 2025 - All Rights Reserved
>    * Author: Alexandre Torgue <alexandre.torgue@foss.st.com> for STMicroelectronics.
>    */
> +#include <dt-bindings/clock/st,stm32mp21-rcc.h>
>   #include <dt-bindings/interrupt-controller/arm-gic.h>
> +#include <dt-bindings/reset/st,stm32mp21-rcc.h>
>   
>   / {
>   	#address-cells = <2>;
> @@ -34,18 +36,6 @@ arm_wdt: watchdog {
>   		status = "disabled";
>   	};
>   
> -	ck_flexgen_08: clock-64000000 {
> -		compatible = "fixed-clock";
> -		#clock-cells = <0>;
> -		clock-frequency = <64000000>;
> -	};
> -
> -	ck_flexgen_51: clock-200000000 {
> -		compatible = "fixed-clock";
> -		#clock-cells = <0>;
> -		clock-frequency = <200000000>;
> -	};
> -
>   	firmware {
>   		optee {
>   			compatible = "linaro,optee-tz";
> @@ -106,7 +96,7 @@ usart2: serial@400e0000 {
>   				compatible = "st,stm32h7-uart";
>   				reg = <0x400e0000 0x0 0x400>;
>   				interrupts = <GIC_SPI 102 IRQ_TYPE_LEVEL_HIGH>;
> -				clocks = <&ck_flexgen_08>;
> +				clocks = <&rcc CK_KER_USART2>;
>   				access-controllers = <&rifsc 32>;
>   				status = "disabled";
>   			};
> @@ -128,6 +118,85 @@ package_otp@1e8 {
>   			};
>   		};
>   
> +		rcc: clock-controller@44200000 {
> +			compatible = "st,stm32mp21-rcc";
> +			reg = <0x44200000 0x0 0x10000>;
> +			#clock-cells = <1>;
> +			#reset-cells = <1>;
> +			clocks =
> +				<&scmi_clk CK_SCMI_HSE>,
> +				<&scmi_clk CK_SCMI_HSI>,
> +				<&scmi_clk CK_SCMI_MSI>,
> +				<&scmi_clk CK_SCMI_LSE>,
> +				<&scmi_clk CK_SCMI_LSI>,
> +				<&scmi_clk CK_SCMI_HSE_DIV2>,
> +				<&scmi_clk CK_SCMI_ICN_HS_MCU>,
> +				<&scmi_clk CK_SCMI_ICN_LS_MCU>,
> +				<&scmi_clk CK_SCMI_ICN_SDMMC>,
> +				<&scmi_clk CK_SCMI_ICN_DDR>,
> +				<&scmi_clk CK_SCMI_ICN_DISPLAY>,
> +				<&scmi_clk CK_SCMI_ICN_HSL>,
> +				<&scmi_clk CK_SCMI_ICN_NIC>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_07>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_08>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_09>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_10>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_11>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_12>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_13>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_14>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_16>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_17>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_18>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_19>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_20>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_21>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_22>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_23>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_24>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_25>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_26>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_27>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_29>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_30>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_31>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_33>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_36>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_37>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_38>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_39>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_40>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_41>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_42>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_43>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_44>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_45>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_46>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_47>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_48>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_50>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_51>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_52>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_53>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_54>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_55>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_56>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_57>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_58>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_61>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_62>,
> +				<&scmi_clk CK_SCMI_FLEXGEN_63>,
> +				<&scmi_clk CK_SCMI_ICN_APB1>,
> +				<&scmi_clk CK_SCMI_ICN_APB2>,
> +				<&scmi_clk CK_SCMI_ICN_APB3>,
> +				<&scmi_clk CK_SCMI_ICN_APB4>,
> +				<&scmi_clk CK_SCMI_ICN_APB5>,
> +				<&scmi_clk CK_SCMI_ICN_APBDBG>,
> +				<&scmi_clk CK_SCMI_TIMG1>,
> +				<&scmi_clk CK_SCMI_TIMG2>;
> +			access-controllers = <&rifsc 156>;
> +		};
> +
>   		syscfg: syscon@44230000 {
>   			compatible = "st,stm32mp21-syscfg", "syscon";
>   			reg = <0x44230000 0x0 0x10000>;
> 
> base-commit: f831584128ac2a36fb4fa62fe106793d08c2dbf1


