Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8AE606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VrKXgNfS;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iGS9FflT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/lC3RBTNkn/M1zvZhnu+ua9WYMmhBb+KTmKJNJ8TsOU=; b=VrKXgNfSx+tUyp
	lnFBT55K4/nK6OTbL4AEKQJDiHx5XAhnw6HHI2RCL3nPO6hhA4VPvHRIx3A5dd0hkt2KV0Wy63NC9
	5FH9D2Ta/vuKomJIdg7YDSzsvF+AEmun4sT8wULBtqgKevAXmy9XqrrCWYnlF/v98aEKhd1m8IM89
	jcYkvMx/ZGvBgA2GpFgqjSs19ZJSomLr+jrqiXB/u+CxAoFFa4Yq8qOKVjf9Oc6xJnVEbKbLyL1iT
	p6RAF9+LuutpWflD3ZOkJHX9clKdneIj5U2wNVyKt9TuNnc04JS7RtGAj9pzBkh/ExmWu4qla0xY7
	nkq/BHeF2H+0tRHH+TZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7rW-0000000ExfG-03se;
	Thu, 03 Dec 2026 14:32:42 +0000
Received: from mail-northeuropeazon11012059.outbound.protection.outlook.com ([52.101.66.59] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7rP-0000000ExcB-0W2S
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:32:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OpsrSIRhTWqr7q185VXPFUN5pAfHI+T/7iTa6FO4qlLohooPWAez3bOI8xJ/JNX0KOv9P7o1iKdfCbufHrw1M4Xy7dXvE/W8azyVycHRB0Zu97eTTIVUS0Y8XIMeOUNMsStDtvbR/CbdubfKHvzujjkEYpykW+Was0RG0BLu9JulsBn5ItP+lhCMiSxqddg+ESU8QXAKZAAbMSCkdXsfsj0i/cj3z7dU/bW42hEad5iiRHG6fLJ04DZ+gMmFEETDkHQuzSuZsY3OjFC+Ai53AsdPopG/35v6M1spyLlQhloIjUSNhWo87INTCVHfUHk035DcrmK0JVQ0BNuEjMsEuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/lC3RBTNkn/M1zvZhnu+ua9WYMmhBb+KTmKJNJ8TsOU=;
 b=WxDeAjZCFtwM3DXbalmrSjkbEs3IWlmfJw++itbS0j3NIkNnTrRK8XvXNH96VzoC0b9trLAzSclz5T9UB2GT960+807qCuF39iLdtFXu+HfYwWrtiVL2hJ8CCerYMWJbPVSBTxYyexwQFtmncG7VayYI3gggyyhKhjwONaZYer6nAx06U+9bUFDJXX/QCRZbx3aJzz92ijVL74QFK5ZRoU0R/PiCzxi9+4Sr5/FJ6pmqPX6PDg4MGi5g6ygQ77MkQ4PiZ9c3sxy4bbN4egHHtROa/GpOK2R+1c49/ao+f3j5B2Z33lV4tXavzFz33B4PxtX/s/CzRwNUfscurTUIzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/lC3RBTNkn/M1zvZhnu+ua9WYMmhBb+KTmKJNJ8TsOU=;
 b=iGS9FflTUodSJkdxw4BR7a2KI8DZUGOTN3j7skXk4s9d6GPdDARCsqnK6Z0N2NesHEDnBhst1Rp95EE5CbyDdI14YnmXhBBMv7EXInLn/GAydaCub1ifPBzhHW9uZ0ze5T8WuE9g2J3vxLXg6grj88YE8rAIJqm0LbscDJckjniaTXNQKpJexodiyQVnAZ6Nl8Nbs7Bo8XDbDxuvbM05+G3glunLM8pxwBU6qtC43ei0K2cQwLLpPw2Gll+Zm7NPz3ENjJaLFfRIvHwnqJRF4WcJDZnVNy3Xdr/5+7fmVCNGAEiUqMKxubLnTzcovEpltNJwRDaqzNevgPOOjHjVqg==
Received: from PAZP264CA0224.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:238::23)
 by DU0PR10MB6108.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3e4::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Thu, 3 Dec 2026
 14:32:22 +0000
Received: from MI3PEPF0000855E.eurprd05.prod.outlook.com
 (2603:10a6:102:238:cafe::45) by PAZP264CA0224.outlook.office365.com
 (2603:10a6:102:238::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 14:32:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000855E.mail.protection.outlook.com (10.167.240.26) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 14:32:22 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 15:33:28 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 15:32:21 +0100
Message-ID: <5332ebd9-a549-4aa9-ae0a-908d93d1abcd@foss.st.com>
Date: Thu, 3 Dec 2026 15:32:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: st: add RCC support for STM32MP21
To: <gabriel.fernandez@foss.st.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>
CC: <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261008080437.20270-1-gabriel.fernandez@foss.st.com>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261008080437.20270-1-gabriel.fernandez@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000855E:EE_|DU0PR10MB6108:EE_
X-MS-Office365-Filtering-Correlation-Id: c171a37f-e818-4cde-e19f-08df514a3e23
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|36860700016|82310400026|10067099003|56012099006|11063799006|261021121427099003|261021135927099003|261102123227099003|261021123027099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: Lc0g0nhwUFUxTWzG/MnpDqp/upDJ+i+AgK5PKjzayRaS0tX+jezpuATIn8WxiroFrizo9zXQy28gHETcfUE4YeF7hE6pyZgPAw9UFQL1wMqiKn6PD5IyHhXPwkhZtAYXv7WF87YTE0EyGJL7SiKOYx/jZqNOqUM9M7PjLy9l+5PZX9ybaSlngABbw7FLN3Hc48w0RnAHQ1I3w12GC7AGYqs+n8otB32xVDtG73xUC5D2OFFCjrvwOdGiv7t7ulSSUDAgqVxIkY3/Vh4hHPIVIF5/xpR//Zy6lwP4zSZYcA8096xcuggIZVoTid7lnHCVtHC/sPmfM5xgnBkay0Z8ZYGwaGEQAiEXlQTD14siYYPSN5vwzMeK3m6ilcdHaKAryeg2O+ezEVdVZBeCDjiOtCMnOYP9Fqf96rXFNneLvDwPJJxiDIP/Glvuvyd770mVY+QNDsUuKNp/ZlY4q6Vy8RlriWfeqCOEbwpFUpNVOuHZT5QB0NOg/Wen/o4XgLQvDRH0l8mzGBfVC6rUeneeP/e70hZ5zyyOi0tz9zfvc8ujLIymYkarT/QNHLYEZHKpHF3ZZ0kfV2aDWK4rBIUAwl08BTDFTbFdWlEHwIs0WKPVAvZCfhyHzIxyl19g0RQO9MtvATQX1VeyCbJTkV28+jakKtasnE9wYbiTS2jNOM8S03qfzZx9ft0vtOlr0//wrqV5KLkEqxxkxg27DGqjCQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(36860700016)(82310400026)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021135927099003)(261102123227099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: T6Kn5qosZ9TqzMm3PlQPPMU+EwoI+CTtYVaUyfDnGFksF2UXLkDykiTjemk1ZqTs2j2dOn/hfsYVHzOSCBWSImIs/ZatvXSaDx4HXbetZDuXQgNSmEI5zurTzzdr6f6VRTpAsdeEBWcoW73R0EfUkjE3WvmJJCpCGyti95+Mcw/bK+SIgejpuPQnZfOnfstDJHZYIz3oiMXBY3Hb3IiJutvBUBDt7zKJG933HXtkzkxsEowWrBzzQidKPkLqYABRLQQqfOGrzYK1D2DWSt39xQNjhYLrFKBPUhMlsZqs4b10Qddm9hS7Unn0SUG9cHlCYBdQaU92h5IPs9RBhfC2XdKKwIHCppzhYcT4ApdV5AFb2fjxwDuYE1ehvYHd2/qx+vhQsX76DNuHFo/dAhk8g1CjRWl4kQr8cvChpeVANxgQztoXl3QhfnmOsJPpkHG8
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:32:22.1064
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c171a37f-e818-4cde-e19f-08df514a3e23
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000855E.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB6108
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_063235_393263_B8CEA6A6 
X-CRM114-Status: GOOD (  11.74  )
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

Hi Gabi

On 10/8/26 10:04, gabriel.fernandez@foss.st.com wrote:
> From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> 
> Add the RCC node in STM32MP21 device tree files to provide clock and
> reset controller support for peripherals.
> 
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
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

...

Applied on stm32-next.

Thanks
Alex

