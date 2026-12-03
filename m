Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C437A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 16:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oxyfH+0K;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=gXKKI1Mr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From
	:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RtkMW5PSaoVAVYR2GZjQmbkx7XW2FqLMXBqxcxKN9+g=; b=oxyfH+0KxO40NO
	InLAlE/wy3B47pSEjxWpuURSZ/Vrw29vvPvJkl1NmB9OgnHTAe5gdwSOBUBuqTVAavkPuxCuluNmx
	s9ckn7X+8kCCG2WZ/KmqxYW0zKVGPKpEHtgIJHPzWFjCmxKL/Tssa8iiQ3Ma75G183P7Y9Ex3rbb1
	gk6oNwJ6OgTC3kAVihtlXZGuzJJilCEPCKRXRVghWsUvr6pt6iF34NTx+gWmTdEK+VB1TFJf/u5uQ
	81AKbQrpq9k36WrqPfv6uJ9YffpA9c0iZ5hyocuMeC0vd+fMhpyFihGG9D+4sH3FIyq/ESMz8sgFt
	3VXpUqo+ZXzVC0yLBwAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Tc-0000000F5Er-2amd;
	Thu, 03 Dec 2026 15:12:04 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8TZ-0000000F5CM-0lhg
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:12:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wbHCKHctD8xd2og31LRFb0J+os3YQq7yN/ZLtmxRb1IK7xv24e5jG9SIGvA+MBw/X8mUHTOyNXcDEPot1X2qfAaNT8sc3CYjVniGCrXdTWV2AwglkV14S4RdwbN/DJdLuy9qnGMxyZMQSUx6dNqqgFJlERmRoe26H3gcnwhuWqz6/iPXDY1MVe9ri+u//PvBdoRGx3ljydAxqyYBSzghGWMRumMvUnEsPc4m6BmPf3xuklDxe5UjZJYoCL8mzJBBl+mMmpfb6Jx8NOHQa8/VWi4sCuUDFux3RQIjeeTePO/suEigqaGp5/Y5HQIGOefpumwbAsBfLV1aE+0Ocuky7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RtkMW5PSaoVAVYR2GZjQmbkx7XW2FqLMXBqxcxKN9+g=;
 b=g6WAmLnkaQ4NrPcBLlM/c37reNP7aJ1zdMo4I+34M2sq3fSCBZQJJPdeAkxXzr+c8mfa4RLqt9tze4dgxtSpxgNr3frjjfUfbNQJ7d7+psBnOlL1ugFCun6KhHBFIqDdFhn3DhKiWv+KXYYmLL3+/FGi1n5lcKcHwSq06gr4TlP45UcPz7s+6jv/lgsYR7WN1WPBSLm1QBGsYgNwVZc9xGNWxiu559KQzMWX8s2EP53QO7Cr2vOwbtf0xtTERTl1ZYFQZb+9jGuf2wfUllzLE3cvwBoygYNib59I6W9FrgFX/k1OYwEqn0ZKP1i0bzOvOzC5XA/z6nk+w1bBlfJlMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=oss.qualcomm.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RtkMW5PSaoVAVYR2GZjQmbkx7XW2FqLMXBqxcxKN9+g=;
 b=gXKKI1Mr/FFS3XmVQnngMUN6Yru4ER/RCi68GQ77dj3bTD0XHumZc+tLCAmVBZvc12+/ySpsaonrNNeLDi+0sP2325hkjz3jqyiHq0WxK7iU/NMBaZ98KtY+NwJatXG6vTF17OKCv9a49qtumcV8gut+yEJH3ejxXnkqT7BopNULDyz2Nsb2B2IrVB5vfXrE+JgRe+A7nxowUVHcRlFQH13+IjZsWzzIXytHjxB/46AGxvHrS1M0gCYkWp3XpwAMyYiaxuBoYfCOVmxYVnXvba+XFcwn1B4VjTg/FRLgkHKcOMjFg8wq6wqC684IacoRbbVN5cgMSy/uk7q8rZzx1g==
Received: from DUZP250CA0020.EURP250.PROD.OUTLOOK.COM (2603:10a6:10:5ba::39)
 by GVXPR10MB208125.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:3a3::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 15:11:54 +0000
Received: from MA3PEPF00000409.eurprd04.prod.outlook.com
 (2603:10a6:10:5ba:cafe::57) by DUZP250CA0020.outlook.office365.com
 (2603:10a6:10:5ba::39) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 15:11:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MA3PEPF00000409.mail.protection.outlook.com (10.167.241.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Thu, 3 Dec 2026 15:11:50 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 16:12:30 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 16:11:09 +0100
Message-ID: <47eacdef-64e0-4b8a-bb88-fc1a3f07ab81@foss.st.com>
Date: Thu, 3 Dec 2026 16:11:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm64: dts: st: Correct white-space style in
 stm32mp2xxx-dhcos
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Christoph Niedermaier
	<cniedermaier@dh-electronics.com>, Marek Vasut <marex@nabladev.com>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, <devicetree@vger.kernel.org>,
	<kernel@dh-electronics.com>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261113185402.183367-2-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261113185402.183367-2-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000409:EE_|GVXPR10MB208125:EE_
X-MS-Office365-Filtering-Correlation-Id: 746ca28a-d199-43e6-9ea4-08df514fc228
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|1800799024|7416014|82310400026|376014|22082099003|18002099003|921020|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: j2f9oCRBQH7TwJC9gnZGgbTjC8/cA1yQCSFko2E4MudlDdrUThGKYwxhrvhs8WSwKA94pUev15Ii5xagR/zRXiY8A/0kVYm8gk9slzRL5suag0eLT+Jm0mX+x5ay1REBBih1TgYyXKWYcR0FXy+/WZ4VNOsIBu9NDvO6GlvZGrSuv0W4bMNw1EmGVvoRdq+NQM95Byajmfx4FHBi4t3jhgNuw5a8kKBNn2dX90WrVJ5K4GuRGQW66TCvGPdjb239A8s4HnHMle86Lw256HpzfWUe4PaNv2FbojhTQgVvpuXvxoCsPRLbxFcMvgH9IPso+Nz+WsNpvakvJl3hXWFn2agoyH3j/hjOvh4woD2RsXYhNb6HKH/9iYaz1AJpGspqRpbIm+HsvAfnsvopmIxvVKkB562JPX1TdVywLMm7f7LEinCZ2XUok7B99pOh4+bNJfvzsDFtMj/uuY0mX8WTw6JNNjHT9HUZFT+Uuin6K1yTjv4Z+D7jFGyNeq4wvwZkEa9Ot8yC9mFiY/IzvwaUSgycmuXqpXCKJCAAdwsTc77cIHuSGFn3hCf3WMBEuJyJyM6X5wOVcBDSlUF1c+CP19+jn/tN4vW2XpcrNPKyG7YRVS1JLkv3StlmoM3WwpdMtBuOPUMGE2C7fI5TXxwM+Z8Dtj8sQTS9M7kiobypY9Ffmi58AFTvLws5h4SrEDGYDHQxzXao/OkZSUKTphvS1SQ40pcPPIAim/b2SZ6VNBIKyfLoCHWudEzesNiSg/y6
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(7416014)(82310400026)(376014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: eXV/nmnsv9jQSQ06Zs6GYpglOb2Ue59ia0fKxx+1KHZx/hnh3mYQhexkBEMy9FxrZKdlKcdkLj9mSwFPFXgwSyTAsAP+0IkV1lq8LWsBo5DTHXWYLxT63B9TE6TLd2qchfIijqZSYy2xG9/nak+wixVw8pqRYtJxEznLqpTiV/sidjURsl5yrFrHESTXaAjvCuSH86rXQMX67LB0Lmn+6Cv2L/UYeID79csFTAmz27mio/+yA9zBl4v7uv1fW9LZM8I7IdbNhKsKnjupk6vVUGeKuzjgZEbtpxU+yG3sx1DS07Z4xfMmiGaEEe0D4n0/qgVu8w5lzODobxnLgL9gSF1rqdaUA1+PkiIB+Sw7sKFNiq5v5SDgAlaort9XlmKAo1fkYCrm2NSkjooi5YPjZEulc5Uriwjo4QukTxGDw1ELJQhSkHwGW9lDAbIhYctW
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:11:50.8337
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 746ca28a-d199-43e6-9ea4-08df514fc228
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MA3PEPF00000409.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR10MB208125
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_071202_235194_D7344C80 
X-CRM114-Status: GOOD (  11.47  )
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

Hi Krzysztof

On 11/13/26 19:54, Krzysztof Kozlowski wrote:
> Correct minor style issue around white-space - missing space.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>   arch/arm64/boot/dts/st/stm32mp2xxx-dhcos-som.dtsi | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/boot/dts/st/stm32mp2xxx-dhcos-som.dtsi b/arch/arm64/boot/dts/st/stm32mp2xxx-dhcos-som.dtsi
> index bcf63e2ea989..5453389c3ef0 100644
> --- a/arch/arm64/boot/dts/st/stm32mp2xxx-dhcos-som.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp2xxx-dhcos-som.dtsi
> @@ -97,7 +97,7 @@ cm0_cube_data: cm0-cube-data@200C4000 {
>   			no-map;
>   		};
>   
> -		ipc_shmem_2: ipc-shmem-2@200C6000{
> +		ipc_shmem_2: ipc-shmem-2@200C6000 {
>   			compatible = "shared-dma-pool";
>   			reg = <0x0 0x200C6000 0x0 0x2000>;
>   			no-map;


Applied on stm32-next.

Thanks.

Alex

