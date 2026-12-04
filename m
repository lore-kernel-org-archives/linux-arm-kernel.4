Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19462606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U0BuLRGo;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gLKCDcu9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=esNrt1OPrP+fC2HIyeXl8Ftapu5h3um5JIcDIAOl0j8=; b=U0BuLRGoQsyPLg
	LWFz/5loVJvgoO0qKnCCy0RoSWSMGKk0gSmN/OaFTYSH2RW+co37PhwihiVMfkYe4eefC4XFLCD6F
	qvnLxLbFNHJFJCWPBqrm3BV2cHVHD8ofLOo0klTUtgIOMOm6AmbJTYmMFfNVSzo8rTOhWbzDdftj/
	4TOy5Qc9JdM+1PdI+wUaMOt0g2tZBwVWHtS88jUyVLPTyc/XUPOSr+n0O8yx0s94aeeWYlauQp6AK
	7aiTqHaFDw9CzS4va4+hdWWQhXY7ODeBoUFFY5xK5a2Ac++FBKbFwn9oZa6vuliwO4wC4Z0nhXLle
	CL5aWJjxDjuRrkdDrOHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOiO-0000000H8i9-1B52;
	Fri, 04 Dec 2026 08:32:24 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOi5-0000000H8Z7-0747
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:32:21 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ePwpiswSDlNYTJ8YwsbSHHt5gT8qn/BjHstXyaw667H4k5Lm5jymC1zNFzUKlkpYq+dDH9BJV4Hprj9awGmjnlNmZ2GXDcNQWcYb96aG0XJT2FP52XYVOoRNgCHlDMhWkW83qR2ny0MHhMCbTD7K0/0TFKnM0Ii3gizG/JfykJ75nMMfJkzgCn3pCM05Ox6RakSJcBH83r/xFXkpTjwuB5yc33oZv7h5pJ4tgq2xUwTan5Qu9Tu01t7KfOsK8Ixev+gm7gvEBtssCc+TChLairQA8QkH7ykRIpijqmgU8Fn/2fPqQqMjgJZ0Y/rZUgg6SPYLZ3q3MnARnx9WMY6tqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=esNrt1OPrP+fC2HIyeXl8Ftapu5h3um5JIcDIAOl0j8=;
 b=ggrTn7p0QLBDHX/Ij7jpHyn3JPADEjcIcNBQ8Q5Rn7owNhNUjgVvo9n33wpgd84/3Jac2HXjsdGbus3dnmiUdEynp973Y/U3j+F4NvhxyUKVsXL5zbH4JtNpk+pi44utACSMXalYg5T8ohHohoggyHLrSj5OdmPcRSxQ4QGLhLX1Erycu+MQf0P7zh72WtZ1RlUP457OJVT9rD500LeiU6iWZvzQ5n8Ko36VhZwLL0fGLd9iK7FRXAT1I4lHgU5yL+X90qFtuW+paF6vYcSJBN5OD9EOffdayy6/ht+WTMbOUDpz1OdzhgG27h3dQazfmF1AgLjTaLXjdEhYiA1Ykg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=esNrt1OPrP+fC2HIyeXl8Ftapu5h3um5JIcDIAOl0j8=;
 b=gLKCDcu9l3c1O0UCJelVBMDBrSftOMSkblSHQhZsklN43oR7rfwDbqZWP9/bB56cVYLH/1mLjEIkaYkOhl9O4G1+QTB3NUg4jHPDcpCQ7cX3/YQ4JRMKjoDwrCoWGY3vMb+RXRBRV1Y5cgg0bIVFsv0vRAEdXBjF6Uh3GwdrUCSyC0xaU3cUXN5AYYgB9hHIDs5CniQMge30q+kQ7hTe/oqhYYBpLU/rLZMZRO+b2pR0dFaABUPg89/cGaslJQnBVL6FhVrWpkY2I3JP4wVgM1St7DhLmaXZgoirA39GFgIN3t66ek5H0yGsE/JuVRU0ZeDcVBXOpJ1XxuMs+citmg==
Received: from DUZP191CA0042.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:4f8::6) by
 AS4PR10MB5318.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:4b8::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 4 Dec 2026
 08:31:54 +0000
Received: from DB1PEPF000509E7.eurprd03.prod.outlook.com
 (2603:10a6:10:4f8:cafe::97) by DUZP191CA0042.outlook.office365.com
 (2603:10a6:10:4f8::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 08:31:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509E7.mail.protection.outlook.com (10.167.242.57) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 08:31:53 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 09:33:14 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 09:31:52 +0100
Message-ID: <3538e97e-ec11-4dbe-96e4-3fce6b7c58fa@foss.st.com>
Date: Fri, 4 Dec 2026 09:31:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: st: add optee interrupt on stm32mp211
To: <gabriel.fernandez@foss.st.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>
CC: <devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261008080738.21355-1-gabriel.fernandez@foss.st.com>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261008080738.21355-1-gabriel.fernandez@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509E7:EE_|AS4PR10MB5318:EE_
X-MS-Office365-Filtering-Correlation-Id: d7638005-e2ba-4706-53ea-08df51e10d37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|56012099006|261102123227099003|10067099003|261021121427099003|22082099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: cQJ8joabiVa4UarJ2AWZd+59IxNPo9bKaPXxmYSLNrN2Dzn5qAxpYVlg4pHm5dsGAHDy/lQjtUJVJlTgVktUjTOvf6mxKEzmiFN/fE2lSydxmqYoCxN2yWO2UegcE98cv5nbz5lVH3L9MYCYAlyNwDZY3PUGhlrs1k6jh8Gw4Or7KT+jR1w0/iAQtVb4VPTmt4rOxFoU96y/JQ7Vi0AYvsPaVJfJiSmfZrz56W6EuhbSenD+rJICSlInVUOmFhZCMrM7gaLNQ2cXKm5OyEsZ1QKO3I+7HcDMxAxCRFr61uUllTnubhM5hVb01Z0JNLK5eEk/AFkkc187ExU0RmiLXHijdtHmx+co3v3NxBPzG/OZu6m6e7P1MrINAYQGffHlUQa/ex2UjJ0K/dBfJuD1dnjUX9m80LvV0FPxyq9/FYzOOetjG6ESuJdNbwZy1eEsx8zDKn80/EtD2tx6e5iCZfx848nGGE26i5kLQGTxElGbSSZpHPZjM9pgP1G2ouk1sqweRYiyGpAiqJCcxLLpkQ77JBOHxHtY6omb5ULBduYKGLmFy9iAy3nypxxY0tXKAgk1k3mvvO6si+eS7Uy2re/zLfQ3+b3QV03sAwqqXuQB9jwTnhHXEvYMNOdq+FlAiUNOwKH0VLD9Z6gDDQKLZqyh3C16ESFEQcUG9+eOG+1kqh/DKK4NcrtMpbcOFk7T3jYgkOUeJCtMJegoBqA8Ww==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(56012099006)(261102123227099003)(10067099003)(261021121427099003)(22082099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xJPXg1vGUniF37mVQ4VNti26qFmApE5x0p4PPtY1BqmjTww8y6X0ysb4XKWP6SY60sd3jWm6qWTxSO1N1N5T6HNdnQItSJqZRd5DugT/Mje5P40pDtn5mpNSjHjqKz67SU05o4W7+JUrM/QoOxhb1K+8jxJZCYCk190xHkfoBH3qRGB54p83IMIifGErJeYVe/2w7tyP8UgqR7eaElHj/uuBnOzdNZXrk+Krca7XUOOr1s0h/7QF7o2hWRl8yjW5NiqfrEhXSdy8A9cdMnEo95itdnrNE2u7sT920hqwNdjGlomyPv4e0AFKqVPR0+CQOb7PD2cZmW4H41phnqjIAvcidOQgaaG2KaVkzFUTRhmXBza081dIy/qzBqZ4gnogHaTlz3RcdueA1W+U7Wtp3p5P9gtP1+ZJyVCoqundh6NrhJO0+rYAmEqFRB5K/EuL
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 08:31:53.9991
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d7638005-e2ba-4706-53ea-08df51e10d37
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E7.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR10MB5318
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_003215_012550_EA02A89E 
X-CRM114-Status: GOOD (  12.22  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gabi

On 10/8/26 10:07, gabriel.fernandez@foss.st.com wrote:
> From: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
> 
> Describe the secure-world notification interrupt of the OP-TEE node
> by adding interrupt-parent and interrupts properties.
> OP-TEE uses the GIC PPI 15 (level low) as asynchronous notification
> to the non-secure OS.
> 
> Signed-off-by: Gabriel Fernandez <gabriel.fernandez@foss.st.com>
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

Applied on stm32-next.

Alex

