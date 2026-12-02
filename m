Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8E8606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 09:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wrHKFIzl;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=SVXvRHbM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G8aAbVXvBVqiCk89jgUNc7+UTGw/cU8JI4IZgJaWbgo=; b=wrHKFIzlOQjOG7
	cJ/3drZeQm7h9xwaA9CoR7si3O9vnGIDa4Op0W32Ms65ZK0HsFtkAsK5UB+SajfAn/aXBnSiTUVS0
	MXwZbCxGuThz33gYNwnL7nTo2ayARA7vXS0ZWqSPfHt3YaSkbqMI7OC7fW4/nLwYsGPdE3mk3JxqZ
	ibB0AeYFgUNm9kSiGSyJKK2WhpwrLV8gSpoGj1mHqb2QaOErK1dGhv5fcRuyL3dTAdiVFDVJHy71G
	VJ+GAwt/z2oWCByCLVMpczSuNvelRhYdkmIJiJehT2VfRuJ0vr9KomHTLL1e0ialTe0tr1DrZdw75
	wnmxLOwfJSFwVRpm6cDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgEv-0000000Al0D-0sHs;
	Wed, 02 Dec 2026 09:03:01 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYgEr-0000000Akyu-1Q59
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 09:02:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RxemsJsZqqdlMTsw3kmkRQWHgGRlM216a5q3mlZoSWROoMXDH8Xx5it2LDDEVYPObjaRIPGh9ZJdkN6B1Zy+KOAEKehLCsUbo/hDKmLK+KYUkXYgqIk905iCq27AXPnFQIldzxwULbR54ZrfOSWFC0VU1Bg3SzWjVBoeo+zbyYazmtolfDgUWNNlsTEqT1omRpFVQ1SKjpahUwJqJaoSbbldUD60EC1Ei71UuFT+Hqsf7LBPmVf2XbnAXV3D7jOxzefGhGo73kmjSv8AhW6DZfEaYTGOghoU7CcmmJVgZMFecbOnhLHKs1RxFjx25jGhnZgVnMybebTJ1txe5plQLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G8aAbVXvBVqiCk89jgUNc7+UTGw/cU8JI4IZgJaWbgo=;
 b=mnnBNhZo+g+QfATqExSkNxZDfrzs86bcYW0JDNs6uOA99YDZYUFpLFtxKx4OI+6NDQsKgPqR873kfqBlaVu98d8n9dXAF2m2gX3W5Fp4cq+/nLqUACNGX4HybduXNLYZNaNeNv6x8KEFrts1DZF2z4sO78XEHU8jsyEChoJvmNgX73icc4P7P23XuzBF1iHHNFJXpyZUbFdZZHmTA9HKVW3K1j71ThodY9b12/qxxDiV2fhJot/4vubMFIMOKFhkVhIGPTyqI2ccX1L7i3rhTP7mCP6q/JNpOc1XoPGjRGVBEJ/1pYIY7+oBi6Ky16+/XOM62rTHSCNz6XcwbOEpMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G8aAbVXvBVqiCk89jgUNc7+UTGw/cU8JI4IZgJaWbgo=;
 b=SVXvRHbMfEbJhzpK8/u05zMkVam8luRZzawfS9o6Gojowd+93bEl+m5zMxFkd2Je8igxsEJIr5g9TWmj8t4IWvpwwBiBic2Ba3ot7s+ZMFIeY+Y4OUGWG+x3WXW0J1Cmxim1kl1VfFWvTGn2vcELi+vRaMkTdNgwEZ8KTI/B0DubJRKdzWoNob2aspdjiQW3c5qYpjhN+IQBDG36Y3bKK+RYB08okYrbGbwAoRrLpcVyU6flQhr4hgvBhzgg8ZOS1d1PYXkTT3V2OVCpv6Wv8/XpvaBgzF9XukZo8PXQFY34HZNfTGsMZG7LEbY/jekEM9wMogLKCvfMtEZJR1N4Ig==
Received: from LO4P123CA0035.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:151::22)
 by DU4PR10MB9192.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:55a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Wed, 2 Dec 2026
 09:00:50 +0000
Received: from MI3PEPF00008488.eurprd02.prod.outlook.com
 (2603:10a6:600:151:cafe::b) by LO4P123CA0035.outlook.office365.com
 (2603:10a6:600:151::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 09:00:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008488.mail.protection.outlook.com (10.167.240.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 09:00:49 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 10:01:51 +0100
Received: from [10.48.87.222] (10.48.87.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 10:00:31 +0100
Message-ID: <bbdeebac-15fb-4dce-bd3c-d2aa87e85265@foss.st.com>
Date: Wed, 2 Dec 2026 10:00:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: st: add optee interrupt on stm32mp211
To: <gabriel.fernandez@foss.st.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>
CC: <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261008080738.21355-1-gabriel.fernandez@foss.st.com>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <20261008080738.21355-1-gabriel.fernandez@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008488:EE_|DU4PR10MB9192:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d364c2a-b1fd-4312-7c2f-08df5052c2bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|82310400026|36860700016|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: BcJyxP3SbmZGpda1HFhVEBfT0Vpm5pZYy3163m34YQcrLsrbh9YqJBSAo+wKjSkQQBJkTv5j26tfAN3dyvwCUv6y77zUckFyfiiHAgUBiIVNwVCMcUvhu05OZie60O3tTELRaZng1fM4d788L5SG5Ai+oMSgY885TKmosbXVer5KENvDsfjEqUiPOvl6TtnDBVMMlzeLrLfqTK24P+AR/Rq+5B6vD+QkunYFoTEG/3K5KJ4uik6lZdFLMB3zSF+pGabCvdrsPCNHqw31Yo9XEJuqLVH7FRzCghQc+jNkiYpUu4tk9ci5cpAp5vTc+uPiAbtG/5ZmJ3XB5srWCi0aiKWN4nU6GflEf/thLaB+LsU0/nGQcK1G9XghNlVaqj2yI2Uv/j+1QXZ0GySpebR8pNISAFEQY0N9iN4GnbutBkIl9mK8B8NUOUniZfFjv/Q6kO+BD+DWL+Qv3D7DJT4CawDjBVHDrt1Ut+/PGfy8cd9WcNEE0E5iRn0ZQBLm37wxeXRSrIci07xRtYe93ONW3o0nTq87CrAePzIhdVoE6OFeUD45RZT7YW5p20zcxLoyEsXhMWp++tG/5mfd6uCWTkAGEhOFlXrumbturAv3DNDPY4/+mXdS7nMKEZR/4bxl9uTc9n3f1SFF5l1AMdzg3Wyyd50X3fKwnWAo/9M3l5x1wsk/d3B6Ej/N7vT1u1N8ZWjrU4601ZW+Vn6GgF15cA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Ol5w1c2l6Voot94c6xFG2Kxj99AHQs4aeMLIZ+iyVfyg7YSOZ3L1vSA9MjpEv0sPSilXExC0nGTt4H6Zn2ZEBIbj+R+/3Mj6LA7CBXIGRrvTg2/Dgo6FZGC05qtA4i71h2NRV1qXZbZ/ZcJvQG1jjUi8iXnwzrQH2RXioseJnOva2fL+6AKkaIQIaHWS6TlbDWR8KN9gxE4mTRt96Uu01Wt7ygNeUsUK8XN2weWbqDezmA5p+1jOJca3z+fvRgnjCcO5Jt+15QkPvEEGETggQKIZpAzTdwezj5uerJirQpjJZkX5nEmP3d+Cx2VAqtMi9OW1EM2SDfu19UbH0i8C9L4NgpvUhxe0oVePQr/4J0HQ6ELXyWSikfLiErXmrMZTduWpUDLfg5EBkh2K0QHrGZX7AzRXj3FwkQ1KdUfqJrDHEB8Y+kCgUpT0g+j4ufhk
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:00:49.3887
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d364c2a-b1fd-4312-7c2f-08df5052c2bd
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008488.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB9192
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_010257_585274_18841B4F 
X-CRM114-Status: GOOD (  12.07  )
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

On 10/8/26 10:07, gabriel.fernandez@foss.st.com wrote:
> From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> 
> Describe the secure-world notification interrupt of the OP-TEE node
> by adding interrupt-parent and interrupts properties.
> OP-TEE uses the GIC PPI 15 (level low) as asynchronous notification
> to the non-secure OS.
> 
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>

Hi Gabriel,

Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>

Regards,
Amelie

> ---
>   arch/arm64/boot/dts/st/stm32mp211.dtsi | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/st/stm32mp211.dtsi b/arch/arm64/boot/dts/st/stm32mp211.dtsi
> index 4bfd58b26b51..11929bf00ecd 100644
> --- a/arch/arm64/boot/dts/st/stm32mp211.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp211.dtsi
> @@ -50,6 +50,8 @@ firmware {
>   		optee {
>   			compatible = "linaro,optee-tz";
>   			method = "smc";
> +			interrupt-parent = <&intc>;
> +			interrupts = <GIC_PPI 15 (GIC_CPU_MASK_SIMPLE(1) | IRQ_TYPE_LEVEL_LOW)>;
>   		};
>   
>   		scmi: scmi {
> 
> base-commit: f831584128ac2a36fb4fa62fe106793d08c2dbf1


