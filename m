Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D745A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QsA8RLP9;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=NsOl22fP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XissfHurrSRBjXX+7//DFouU705JdbxiGmVaU1WUldU=; b=QsA8RLP9dfJt0l
	DRjLk+BIN4zoHBZwedtKT73ejq2XUQPWse5JUQbkJ85EeH8sGGv1TP0Efc3tPoQGJGZrs27eNAEZV
	PxmBm0jg73/QRanEfkG62WNayJ7spgzexGip/BGbJQu2q7MyP/+LNIHjJCNYA7GL7KD43ZtFOV1FR
	2kgGSQb5JdA4dB6rJrv77QryHgzf4qn6VhS/pVKMOKZ7cMSImw/N/yjdpf/rhDJV0U0/lfgyPj+Bi
	qfuKeDdKFhaKPlh3ubncrPtmLKS5BtROpI17jtz9bi+KNE60A2BkHUNmrE4pz59PL14MSZKxYPN/y
	q4kXFPMioxJLXUbJF6Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5am-00000001iG1-3RLJ;
	Fri, 11 Dec 2026 18:43:40 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5aj-00000001iEK-1Csd
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:43:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ABSSfS5/n/hxdTEMMm1xQZSRCaVWOLAzHXsb53CON+Xa9jEb43ojpTey0K6W3YzF/F+xOE95TDBl2pQYKjJscPW9pOmOYAs1q6D4Vg4qaHQ2HFfs5vycm/3ozXOca21Ux/zkzsok7MRwXl0QQhPLxIv1i4oln7TaRU7p6oi7GjTKRmqX3CTvt00/9W48a8FDhIGiFEpvI+47kN2UOlJuRmIazarplllW1YHmLEPx1W1IFj3+SNolW3unWOYGlXxEgxrHw2J284bjA2qbjnLnr7BDv/Rny60srTtopwGk2MyvZYfIY+/zXYU6OOvpwpY8Ne3QNHoZAvAUudXZHTELrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XissfHurrSRBjXX+7//DFouU705JdbxiGmVaU1WUldU=;
 b=UV98DHrr1v2jfAAfztjAVB6933HWZxCX0AXO7l2Ylv9ViXHEDCDNnEDJEcQmlvH8xLWvrDhVh67wuckCo4J/3GvJW8Nd9UFTueLoCkAHefGBZ8zUuuWr/w4bWVfVAsa8oPJ55DRhrnm0mnrpUGMlRrs/3n4yTGcCVroBM9cMlQlgxsHGGMmzOx+P/SoYWv8tSX9Cc4SWpEz9xEFQ5vBOrLVBn/az0WqPG98zTwmckn3p13/f/A2JpFF4lfKv5NdjpNbSGFN1tX0Fw4U94+XFDsbMQtaX88TFG+eNFpRKiPnyTQGM7APlCDx1ThGSV6ERAJOGPAtev0/FX9/oDE0boQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XissfHurrSRBjXX+7//DFouU705JdbxiGmVaU1WUldU=;
 b=NsOl22fPM1sAioEl8CYgobBUHBwW+N//2fQe8VMluZZN0IZYAKnoVZcfzUigkRRpY1ELuXohTXK/aVXVSUTHWL+1LccnbyFVFMcz8zmGe53x8+gbpUHvLan00f0x2ByCsxnlZhW3///dZGwlPDYXDVYtjz3RWw/TwYZqwkMov7d6rcf2u/p57bgPb4v0x1Zyz1nIOiK4xYU+2votu7F29yidr3zcQrQWTZt8IwNxDE1V4cwRJWE3jTM9IOeWOdB2jDpeRQBpE5Y2r6/e/NHViDAn7bTw11jvQYkzL1u9MV1WmKpLNtM92Na/ZK9rKlbhrNsRxmgqc1uLuxsX3WiBZg==
Received: from PR1P264CA0191.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:34d::13)
 by GV1PR10MB8606.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:1ce::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.0; Fri, 11 Dec
 2026 18:43:24 +0000
Received: from MI3PEPF00008487.eurprd02.prod.outlook.com
 (2603:10a6:102:34d:cafe::14) by PR1P264CA0191.outlook.office365.com
 (2603:10a6:102:34d::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 18:43:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF00008487.mail.protection.outlook.com (10.167.240.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 18:43:23 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 19:44:48 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 19:43:22 +0100
Message-ID: <de073fa0-f188-4a81-aefd-70f7dd0327bd@foss.st.com>
Date: Fri, 11 Dec 2026 19:43:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/7] dt-bindings: power: st: add STM32MP PM domain
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: Ulf Hansson <ulfh@kernel.org>, Alexandre TORGUE
	<alexandre.torgue@foss.st.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Linux STM32
	<linux-stm32@st-md-mailman.stormreply.com>, <linux-pm@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
References: <20261203171721.1525015-1-patrick.delaunay@foss.st.com>
 <20261203181556.v3.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
 <20261209-transparent-imported-husky-53b2bf@quoll>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261209-transparent-imported-husky-53b2bf@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008487:EE_|GV1PR10MB8606:EE_
X-MS-Office365-Filtering-Correlation-Id: 3aa64ba1-6304-4370-c444-08df57b6a2d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|82310400026|7416014|36860700016|376014|23010399003|4143699003|5023799004|11063799006|56012099006|261009223027099003|6133799003|3023799007|13003099007|22082099003|18002099003|261102123227099003|261026121527099003|261022075727099003|261028144727099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 7ICGA0YWHp0fjLeDVk85r2YURr9ZCBvKEFKKhAPerUgLwzq5t7ATVR0BB4nN8AbVVHgojOFEllYYx4Kcm0ORpvKC7ach8jBRWlKGbnFDEZt9yCmbYdzl3nZApxlLKCHIgm3kYoeStzrSO3QoJaTD3jK9KTPrVuvaeqZkfEhxH1p4HCbA1yspdIIEnqRZhy9oeC0BBBhYm/5ANiPr8aKAWcwJfBsAaqRY2W8PzGK9uOOwgKyvQRQxLRz9vnPN1wTOqPlL7JezLrDwOMvsDmy/xx6r5HSLVopScKpR66K7aMrTbw2FSIo+rWyM8EPPH3NyXtPKCjjRcyfN5CRJKbjN8fcRgT8PSTctk8xEDZ3dGgYy2X38+tmQT6Da3OqFeoaabGIWQS82IlsVNk2iKURoxdESmpHbs3inQkOdbv9G5t2K2XTkW8uc4pz1iRMBWLe/RuaA60iz4eXXyFYsBDB6wGDis4zNZ/YybDZrNi0ScjM452nHqLPudHTulJyLgfBo8cOxE/WsDtI07ko4NmqHyEGWym977714DU2m/yBfX+srMJhvGGoZ0rl/W+XSQ+zIMX535Ic8uZWxG3Z7HDI82lemAokL0OxT1X/xhi2ptdTDfwP90tYys6M7sOELJ3CfqdB9ba+AiOvBBHN05F283g==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(7416014)(36860700016)(376014)(23010399003)(4143699003)(5023799004)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(13003099007)(22082099003)(18002099003)(261102123227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1Sca7O5WJbR0eeG4Ujk6gTM+coxHaoyaOo80J658+xifCGj58/7ijvF9+gNxcJ7LAzjdAVVGDfLeFvpUa9pvfztWPoTYDxhOM6xsS34IO3RBWOr3aCM1YafyViN9mwxK9UEPvKEt/eRoVlTNGvufXUgCECpVummJ2A8RzxTvp8G28MOZbTG7HAGmC71oojL/SeTYMZZLCMdMTIYT6SG+ULsyn2ing1TF/L7QmTAvbaWDRLJ/OkFImh5QAFxDnyUZaHanJH86sdwh4oYqvOmdTObSnLANkCuK8nESDz/koUPnqhDl/YRiYQZr/K9bXbdCl6QTaUGlZLJvnBltR7wMGfHATmRb3t6H/eR+4TX7Tay5l5ra5MOPlU7taX45yV9nMUUUyyqzDzS5UMHeIvldtUwOoS8ZOQ/uTQzkN2p89N7UfpiMosnHQcrKxbvn2dby
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:43:23.6973
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3aa64ba1-6304-4370-c444-08df57b6a2d4
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008487.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8606
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_104337_809703_D1146848 
X-CRM114-Status: GOOD (  25.40  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

On 12/9/26 09:20, Krzysztof Kozlowski wrote:
> On Thu, Dec 03, 2026 at 06:15:59PM +0100, Patrick Delaunay wrote:
>> Document the STM32MP D1 functional-dependency power domain.
>>
>> Some peripherals assigned to CPU1 rely on RCC clocks that are available
>> only while the Cortex-A35 cluster is active. Model this dependency as
>> a child of the PSCI cluster domain, which represents the PWR CPU domain
>> powered from VDD_CPU.
>>
>> The D1 domain does not control a separate power switch. Device wakeup
>> routing is handled separately through EXTI1 and the retention power
>> domain.
>>
>> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
>> ---
>>
>> (no changes since v2)
>>
>> Changes in v2:
>> - update commit message
>> - update binding description
>> - move additionalProperties after required
>> - rename "power-domain-d1" to generic name "power-controller"
>> - remove "generic" in binding title
>>
>>  .../bindings/power/st,stm32mp-pm-domain.yaml  | 48 +++++++++++++++++++
>>  1 file changed, 48 insertions(+)
>>  create mode 100644 Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
>>
>> diff --git a/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
>> new file mode 100644
>> index 000000000000..b4118e1e5a38
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
>> @@ -0,0 +1,48 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/power/st,stm32mp-pm-domain.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: STM32MP power domain
>> +
>> +maintainers:
>> +  - Patrick Delaunay <patrick.delaunay@foss.st.com>
>> +
>> +allOf:
>> +  - $ref: /schemas/power/power-domain.yaml#
>> +
>> +description: |
>> +  The STM32MP SoCs contain a D1 domain for PWR and RCC, which defines the
>> +  devices assigned by RIFSC to CPU1, the Cortex A cluster powered by VDD_CPU.
>> +  the devices in this domain are functional and clocked by RCC only when the
>> +  cluster domain is active, not in Idle state. The devices in this domain are
>> +  not powered by VDD_CPU and are wake-up capable in Stop1 low power modes.
> 
> Same comments as before, as previous explanation was unreadable. Please
> respond using "normal" email clients, so text is properly wrapped.
> 
> I understand zero from this:
> https://lore.kernel.org/lkml/7493faea-092a-412b-8332-8fd68d20057e@foss.st.com/
> because it is just one big flow of text.
> 
> This device does nothing, your drivers do nothing. Express the
> dependency of devices on final power domains without intermediaries.
> 


I understand your concern. Let me clarify what the D1 domain represents
and why I added it.

D1 is a real hardware power domain in PWR, powered by VDDCPU, and it
includes the Cortex-A35 cluster. The corresponding power switch is
managed by OP-TEE, not by the Linux genpd node.

STM32MP SoCs have a functional dependency: for devices assigned to
CPU1 (the Cortex-A35 cluster), RCC provides the required clocks only
while the cluster is active. These devices are otherwise powered by
VDDCORE and belong to the PWR D2 domain, which is not represented in
the Linux device tree.

The wake-up path is separate from this clock dependency. For example,
a USART wake-up interrupt is routed through EXTI1, which belongs to
ret_pd. During S2Idle, ret_pd must remain active for wake-up, while
cluster_pd should be allowed to power down so that the system can enter
Stop1.

With the current PSCI/genpd behavior, attaching the USART directly to
cluster_pd also propagates its active wake-up requirement to
cluster_pd. As a result, cluster_pd remains on and Stop1 cannot be
entered.

The proposed d1_pd represents only the clock dependency: the device
depends on d1_pd, which is a child of cluster_pd. The device's wake-up
path goes separately through EXTI1 to ret_pd. This allows ret_pd to
remain active for wake-up without keeping cluster_pd active.

The expected S2Idle states with the added D1 domain are:

- When device wake-up is disabled:
   - Device PM state: suspended
   - d1_pd and cluster_pd: OFF
   - EXTI wake-up: disabled
   - ret_pd: OFF
   - PSCI idle mode: LPLV-Stop1

- When device wake-up is enabled:
   - Device PM state: suspended
   - d1_pd and cluster_pd: OFF
   - EXTI wake-up: enabled
   - ret_pd: ON
   - PSCI idle mode: Stop1 or LP-Stop1

The CPUIdle states with the added D1 domain are:

- When the device is active:
   - Device runtime-PM state: active
   - Device interrupt: any
   - d1_pd, cluster_pd and ret_pd : ON
   - PSCI idle mode: N/A (Run)

- When the device is suspended and its interrupt is disabled:
   - d1_pd and cluster_pd: OFF
   - EXTI runtime-PM state: suspended
   - ret_pd: OFF
   - PSCI idle mode: LPLV-Stop1

- When the device is suspended and its interrupt is enabled:
   - d1_pd and cluster_pd: OFF
   - EXTI runtime-PM state: enabled
   - ret_pd: ON
   - PSCI idle mode: Stop1 or LP-Stop1

In CPUIdle, the expected behavior is unchanged. In S2Idle, this
separation allows Stop1 to remain available when the device's wake-up
source is enabled.

I agree that the Linux genpd node may look like an unnecessary
intermediary. Is there a way to represent these separate clock and
wake-up dependencies without it, using the current genpd/PSCI model?

> Best regards,
> Krzysztof


Best regards,
Patrick

PS: I fix my thunderbird configuration, sorry for my previous mail


