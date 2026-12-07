Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D0B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sXJbfFD9;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iki2syqr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gfn8OgGdG+iIhIz1P9un2pnwDJ6nrLmLPNifh468mdU=; b=sXJbfFD9Z/v3qI
	2f5FeXRAbAn99EfehV1w/aeDE5sHv/wv7Hi0L0pGZJi7Wai0ETWm144JFSfhspiLy3ZVNts8HQRLw
	WOMVNLxPNe5x3PMSshRCHzeJ0eX7APjXEBYjb7s4Fwk5jK+nBC7aNFScv6bWAmhh24flMj/e1B+wF
	JI1IuppTQsMJKkuUSClh5MMkhWSxsWVLXY2kzpMqFtdRzkQQyTFlT5VQXmW3hvHB0i6rJfZqD5P9u
	VGAl1UZHyEeaL7725qrBPj+oGiXw+R5Sg4II4AEbIGb4tOkC21HxIxyW4NH+GS6WNFncp2utR+TdO
	kZau6T5E7Ps6RqV3Uupw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUO1-00000004z2M-0T7x;
	Mon, 07 Dec 2026 08:47:53 +0000
Received: from mail-northeuropeazon11012052.outbound.protection.outlook.com ([52.101.66.52] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUNy-00000004z1l-3VP2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:47:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q81k3zc7TGFtWh57yRj9LynNlxN53X4MQw8x8kks1NaoR5zw3N3fzJZIsKMX8yrY9f9jyzAZjDILzqIrAydZ9WaTsYBFq2pukVEa5SiBsOHHfPmURN34Q7PxDEyJyNoGL5mnDECVUN6+BO8VSjGD+oWqjp1jWjB7LBm2ZdyUtzdSg6AhzjAxPcOWFBaLWzH0C6QmBbLOuDIGji38d8IiDPjQBxqjtWlCrxnPurqsYcS4modDvUunkP7bxlCHsIc/NWKEDw+gXCwNnOBwJ1wG4V58UoZUipyvgkIo2FdOGZbGA3Bq1cVPrXkTNgAcja7XcgqkScZPzGNm/C7EQfE3Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gfn8OgGdG+iIhIz1P9un2pnwDJ6nrLmLPNifh468mdU=;
 b=M/z1WVFrZMenXjKXHgTUkdN8EJpCkLhKyOKijIotlr+gagXvodfHMLqolh44njiUuGNvqCEUNdXX+js/C27dS5R8f46i44p45NR4JUuUmyG4hc6dvnxLBSQCcykM1T16IrbSJz94zpqtYWoCJOSrJ9Q00dqIiCPgVSq/tEgK1jj9UARpKj5IgV0Bq5Bre9xQJAKZtzFmdA963yfNhgk4yM/jcuPLmq/ltZhI1bh29ElFO5hSrJTKRMcPIOvjDuKtrAMxs7uoanef6mp+pbLyJkMiSizOvbnxjN/PXWhIVRclst6bngLJnD/268PPVDjMp9z+xUgME/ZL0A92GtoXMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=mail.sdu.edu.cn smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gfn8OgGdG+iIhIz1P9un2pnwDJ6nrLmLPNifh468mdU=;
 b=iki2syqrgshfAUf4mNk8X+tlxzmEptYgPgtDw/8m3UvRhodPivAQ3h8G1srSb+dRhUiqzU3uKgeiYTF8D9cQzRHfujmPD4iVV2FwYAgHzJrrkpPLxAdCv58vWDksE/Y5NI57Oro+4XsiPFx/Wsy8F7AfkUJfwoNnFstF/vcwuf/tRad2JmD/WpbmG2gc97n07N7bqwNHblzfxFKOZDm7022WCQaMblcKIwjl+emU9nVZSipBFslA43Q5//4VH/KJ7hOBuUCkmOYcCFmOYdYFeoBolW7/A0qahbRM3WhG+CHg2uniClKLG9boJlXjyEqvvbtmTBJpte3KjIMng4/edQ==
Received: from FR0P281CA0184.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:ab::7) by
 VI1PR10MB7755.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1cd::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Mon, 7 Dec 2026
 08:47:41 +0000
Received: from ZR1PEPF0000E45E.eurprd04.prod.outlook.com
 (2603:10a6:d10:ab:cafe::aa) by FR0P281CA0184.outlook.office365.com
 (2603:10a6:d10:ab::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 08:47:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E45E.mail.protection.outlook.com (10.167.241.54) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 08:47:40 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 09:48:23 +0100
Received: from [10.48.87.222] (10.48.87.222) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 09:47:14 +0100
Message-ID: <4a1f1074-3ed2-4d40-93ea-a1c4898d6526@foss.st.com>
Date: Mon, 7 Dec 2026 09:47:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/7] dmaengine: stm32: Disable manual bind and unbind
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, <vkoul@kernel.org>
CC: <Frank.Li@kernel.org>, <dmaengine@vger.kernel.org>,
	<mcoquelin.stm32@gmail.com>, <alexandre.torgue@foss.st.com>,
	<cedric.madianga@gmail.com>, <pierre-yves.mordret@st.com>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
References: <20261204121630.1720746-1-202300460064@mail.sdu.edu.cn>
 <20261204121630.1720746-6-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Amelie Delaunay <amelie.delaunay@foss.st.com>
In-Reply-To: <20261204121630.1720746-6-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E45E:EE_|VI1PR10MB7755:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b5d8f75-c8c0-47e9-9acb-08df543ec0b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|82310400026|376014|36860700016|23010399003|11063799006|4143699003|22082099003|18002099003|261021121427099003|261021123027099003|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261009223027099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: mzJ7qxZ9IhXmSzg2kurWjwXL9anF2/5B5+43jDaZGtpK6jAshkxnySz767/WoHU3LitkxmrpcQjERQgTqrUXSfRGcbR3fQ/oxqEMp1csYkcEH6Kdjw+pxQOyuJYLqJ6nk9Hi0cXEzYJQjqO/ebtnj3LnXEZhkZmgKmejYoIwpIY1uKHmrJhBApqSz5mrq1xdQaGUtrB+Vf3PPMlPOFH02fphdlrzOqQoIOeeHq6z9BdGkf12I1WeuRorOsfk2X5pTJhPuNxOD7dH1UUEco5fngNz7kF2v+ULJClkFlz7f97VoL8ytcuuNBL/AwBpIpLa03clAw4dCM/UHNmwWEpPMZb/fAPMhUpG4GpXdEzbAMG9nTe36Re+zGiMN68obb10fZ2Ahp46mH8hd0864H5mAEAzia2nXzeY18y9LyNpT/3+HYasBGGqFAFAqWT/z+DZMF6Ig4diwkRdBYSRz1qarjG7drnlz9fw3rFcgNDJVIfmV1/2vQ9RvbwBYjpESZtHRe4zGFPsyP2ZSWfWYLdWwWxgTEODi8BX5oAg30unRBSTX0cLtfTEmeEFy4Xsf2Bnak5Y0EUqferzXdTZHKr3prJHwjAfpHdK9uHUkrZgBK4bFnSgCNzUiM+Dt6FDLH8usUPdzbfttQdy/Iz9lZ3zsg==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(376014)(36860700016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: YC3ftQy+lR/ooxpecIF8sRMm1rLnOwuu/9qXndLhp46y4zF3Cjt/GkjorSRnBjmoUtrSXT+Hv4xjZVCd/WeTivkgLDwwBis2hKq4ZZGH26dlOJ5adlNo3myPBWj9xfC7PL9/bXQXY4vzLc+XOr3gRYkq12LJ5oWmyJabgyPUgqbQz5NDqbe44gH4JByMYdNgFD2RhWtFOB2H42yJImXV9RtQVP+V9kg54pBFE6YxqWnkIGgtaRq06gnTxdv4DgEjY721zwnLeBe8eKShqgrz0BUJXZk6xDqMf5oLMn39iIb3WL6dFD93sGWd2zdUmU3MpShFa8aDbaYBaAjXz620LlqoimtiarSw4apptc/3NjmFXzKjB9um1+F5uZwjngtofAm/N3Q34Fsc9KAplrYuyhKj3rrKWBBQ1eAB7WsbdUO5a3okmxwhLj3M0CBoqQ1J
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:47:40.7366
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b5d8f75-c8c0-47e9-9acb-08df543ec0b5
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E45E.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR10MB7755
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_004750_992900_FCD053EB 
X-CRM114-Status: GOOD (  16.03  )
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

On 12/4/26 13:16, Tian Xuechen wrote:
> STM32 DMAMUX routes peripheral requests to the STM32 DMA controller,
> and STM32 DMA and MDMA channels can be chained. The three built-in
> drivers are not designed to be unbound while those paths are in use.
> 
> Set suppress_bind_attrs on all three platform drivers to disable
> manual bind and unbind through sysfs.
> 
> Suggested-by: Amelie Delaunay <amelie.delaunay@foss.st.com>
> Link: https://lore.kernel.org/r/f2a156ee-55d4-4a00-ac75-bb51f1785a9d@foss.st.com
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>


Thank you for this patch.
I agree with Frank: it is not part of the initial series, whose purpose 
is "Manage DMA router registration", even though the cover letter was 
updated.
Anyway,
Reviewed-by: Amelie Delaunay <amelie.delaunay@foss.st.com>

> ---
>   drivers/dma/stm32/stm32-dma.c    | 1 +
>   drivers/dma/stm32/stm32-dmamux.c | 1 +
>   drivers/dma/stm32/stm32-mdma.c   | 1 +
>   3 files changed, 3 insertions(+)
> 
> diff --git a/drivers/dma/stm32/stm32-dma.c b/drivers/dma/stm32/stm32-dma.c
> index 4688cebaf..f34e5e36f 100644
> --- a/drivers/dma/stm32/stm32-dma.c
> +++ b/drivers/dma/stm32/stm32-dma.c
> @@ -1764,6 +1764,7 @@ static const struct dev_pm_ops stm32_dma_pm_ops = {
>   static struct platform_driver stm32_dma_driver = {
>   	.driver = {
>   		.name = "stm32-dma",
> +		.suppress_bind_attrs = true,
>   		.of_match_table = stm32_dma_of_match,
>   		.pm = &stm32_dma_pm_ops,
>   	},
> diff --git a/drivers/dma/stm32/stm32-dmamux.c b/drivers/dma/stm32/stm32-dmamux.c
> index 57318715d..b3cacd57b 100644
> --- a/drivers/dma/stm32/stm32-dmamux.c
> +++ b/drivers/dma/stm32/stm32-dmamux.c
> @@ -393,6 +393,7 @@ static struct platform_driver stm32_dmamux_driver = {
>   	.probe	= stm32_dmamux_probe,
>   	.driver = {
>   		.name = "stm32-dmamux",
> +		.suppress_bind_attrs = true,
>   		.of_match_table = stm32_dmamux_match,
>   		.pm = &stm32_dmamux_pm_ops,
>   	},
> diff --git a/drivers/dma/stm32/stm32-mdma.c b/drivers/dma/stm32/stm32-mdma.c
> index 04639e4b5..e2e638a1f 100644
> --- a/drivers/dma/stm32/stm32-mdma.c
> +++ b/drivers/dma/stm32/stm32-mdma.c
> @@ -1806,6 +1806,7 @@ static struct platform_driver stm32_mdma_driver = {
>   	.probe = stm32_mdma_probe,
>   	.driver = {
>   		.name = "stm32-mdma",
> +		.suppress_bind_attrs = true,
>   		.of_match_table = stm32_mdma_of_match,
>   		.pm = &stm32_mdma_pm_ops,
>   	},


