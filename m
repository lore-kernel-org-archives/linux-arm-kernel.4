Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B7E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HxgENKJ+;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ib7mkRiz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=X+sgS9gsPYEZJ8JgeH9fTdWKh2Rq9BxI2F50ixLvHGw=; b=HxgENKJ+fGH6nz
	3lwuREUnG+B77lIrAJdkznNjnTGsMca4OXj4fCgUUaJp3x8/Erb1ENoRaszcuAnWWTU2HJST+EfHU
	PwLcbdqXNq+iSmBN3wfMwWTZ0/kV/ou2Ns+jVSdSlgjG/GkNjD2zE24FSfiEI1C+QFK9OUdPw49ZT
	IlURSTAzmhxb5PPhlWFT2dPwRebEaKYUkYb2ZFSngGqVhbJ3FnwTWt5XnEn0wUxs8EXyNhkGmwfif
	lTJJBjwUjt1KTXv0F41cErOzIZEWbg8gRxIH38kaSPJLLdqZCcZVlOv4xzdcLxw5fT096oR7i6wHM
	In+v5qFBCgBAIhNbDgcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazEz-00000009rqK-1k08;
	Tue, 08 Dec 2026 17:44:37 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazEm-00000009rnx-2xF2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:44:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h4SVJ/D0X5UzjQ6fknOwZc/9atL/b123Dbhq0Gp7Ac8wTBfp9e4Z9ICC6dqlR1JGsfY3vDUAp2uop9ddmeKGhYrm3iumYkkXfcqfyU6ybeK0XXz+CoYlodZJmtLFFIXgcoTiULPygjZE3zkdgnOEvz3JjjcKTi7faQ+0hJhPziVQ/FV83Kc28JQ62XgH4goI6INmgku9O4fDwrcYYtPDkJnT2V0NsVKxlqSKakIWjq2t9E8t6vy3lOJW1mI4pyk5UQx6VnmWBcP2nehkfIe1Dj9F906Vtkywgplv0k31pJ9nxff7AzQ1I3Sx/a3FX1zL1bsU/hTFru0/J0ZCkJYhAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X+sgS9gsPYEZJ8JgeH9fTdWKh2Rq9BxI2F50ixLvHGw=;
 b=rXC5KYMwZ0121ke89sWEgU10UrEP5fiWdXajZPfF4Tw4JeNBjQwVf3slH2ooZtA5McFhdXMHw8TOl16JTFFKC31Z1HRgggqTCIl2UNO8UHJnZHySEuE1YGFURF97XEV3Fjx0h5N+9OoiZEvRih/T0cGPUEpLp2fWX8/9kuivpIK/YCVKaa5Ustx4K5JRyTB4ujgACX0nKb+FjYlu5kMqfXtweyAmtGPwCvTiUKOgsesd3Qz+8eQy//wWG9++87gy61zAxCKD0EbDZVBDViyau9j0VbwNHo8u2ogDjfmwgdt6LPlRv/ML0V2XjPIJiID6N5s1NSR3fvbOwKzpsj/GcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X+sgS9gsPYEZJ8JgeH9fTdWKh2Rq9BxI2F50ixLvHGw=;
 b=ib7mkRizttmMcQABSTpuwaaWIAByHBXDUE3W0y1knpQIBR+xchDDtRsMxj+ZHb7RrDCqxwN8gPKJiToGolSsrErWLcdmxr2I6xO3eXURXBoZ4Xy2nJBnGXOE7oXcuC1mCHkMAGMLdWrtM1vL9jP6IjIIxddwtJuyIA4ZUQV8UkM4uZpkereRERu9D/xmBbwlkv1HP72NXQjplfg12JwYnF2Xu3nKbR7j5aKC3OEIptTfHq9AF+2lhL2p/PMr9yVAofnsFXzm/nf/8xJFduIKWOaG+EE6fgMvgsjjFG85N7NpFNcf7+QE6XHhwbGHHxAqpkyjzGvuGAc9Wp7z3ZmUSA==
Received: from AS9PR07CA0049.eurprd07.prod.outlook.com (2603:10a6:20b:46b::7)
 by DU0PR10MB5584.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:318::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Tue, 8 Dec 2026
 17:44:18 +0000
Received: from AM1PEPF000C1ADA.eurprd02.prod.outlook.com
 (2603:10a6:20b:46b:cafe::6c) by AS9PR07CA0049.outlook.office365.com
 (2603:10a6:20b:46b::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 17:44:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM1PEPF000C1ADA.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 17:44:17 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 18:45:40 +0100
Received: from [10.252.23.33] (10.252.23.33) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 18:44:16 +0100
Message-ID: <daa7f93f-9ad2-4677-ad8e-0b48b2fbe7cd@foss.st.com>
Date: Tue, 8 Dec 2026 18:44:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH] ASoC: stm32: spdifrx: Stop control DMA before disabling kclk
To: Mark Brown <broonie@kernel.org>
CC: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Liam Girdwood
	<lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai
	<tiwai@suse.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Alexandre
 Torgue" <alexandre.torgue@foss.st.com>, Amelie Delaunay
	<amelie.delaunay@foss.st.com>, <phucduc.bui@gmail.com>, olivier moysan
	<olivier.moysan@st.com>, <linux-sound@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
References: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
 <3fd398db-43bb-4c58-b760-e557023e7963@sirena.org.uk>
 <0e94dc87-b177-4237-954d-12c9ad09cbd8@foss.st.com>
 <e15118c0-a231-44f2-839c-d2ece7504d35@sirena.org.uk>
Content-Language: en-US
From: Olivier MOYSAN <olivier.moysan@foss.st.com>
In-Reply-To: <e15118c0-a231-44f2-839c-d2ece7504d35@sirena.org.uk>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1ADA:EE_|DU0PR10MB5584:EE_
X-MS-Office365-Filtering-Correlation-Id: d452c878-b60b-4051-3627-08df5552e227
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|11063799006|4143699003|6133799003|22082099003|18002099003|56012099006|10067099003|261026121527099003|261009223027099003|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: JCQXZRTQPO4iXug+H8slm2MrW883AyMyYcaxX46Zm7SifIGO0NOTlMN56OlWgGvR1O+qPViGGK7G+p3x7jniyJCrOFxiPPvMP43kQ8xOJS/P4FkrYFy1MuYJxHt6qwbRW6k0gTzQawV+zxgnLmD1G0cz0kloDx9vJ2ITdT+5ovuR+knabmm1+GxSP82itN1egI4D7WunP/PkoW2I769DoOM07kDzjL/8DDjKwyStZqcN63R1lpRFCefyaGrGPbtz0unFI5DhR0O01BWMkR9UR6lB6PVUH7SPjJOlwbZJWO4f2tqxY6wCVlXMUwZiMaanC5pnf98HMjWsX78CpaJzy9GWca7I3boZa7QdALCibZHPGR06Wa4oWFOC9Dz4R6EpSPLfszmB8cs2ACNZaMlm9K6cUg87wHUDCf9+Am5CIYwWLUY7rbYcKKELUDbBU3X3+ZI0Cinpnu81dKuAIcYKHk4w11ivRXewC9QT6CVUAFiQNRivfBH4FHJIkjV/5xnpGGtekEuHjntAHWXBnfBe2Cmstg1/egghRKQzK975NstQAp/Fqvcp27BNlQbldjht4C7U56I18WtFqM8NU5wP73q/hu2+ZpvJOD/vsb6BdpdslgnnEaI4rKCIVy6O/1n7uNqG0sWuhyT4BCV7yMh9zaJJkQ+NEen8/TmCEyoiUujLQLlFXGEUiO4fO9GU753X0pJRZ947/ntrNDvbxjHmEg==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(261009223027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: r3X0prTrLWXhMtbli6QjmQNmC1FEVW7VLBCFevk8tm9nueAYf3wHffHhUb1eFjpxBUHNxVL4iyiCVNp0xdPc6NZiHN/j5YGBAHJi+drtYrfR4TgiiIWyThSpUx6CGdiZotoQ+KJp5sJzaZPAg9GbMIdjrP33MrG+UJnvJJ3P8QL3ZJKKcg7Fbwgy/DZU3iLeLE0MaDv6c1xltP5r8DsjOzOYHjFvzMaqIgVlhLqJJ3eDMph3HkWRrqByJfJKV3t5drxB4zkdDnNyOz23obJbae7dFWZjoWWdCZ3YB7bA8fgt2fgkweJRnN735/TSr86JRtFmyht0TLeq9nA82OhukvX/teGSMokXG/agru7/Af3o/G9OXxP1rasXimj/JYW7vj9nqb9QDO0TOm61gvsIgzRO81EG9lGJBMljekDQqEF2WApx+icDsjvXkkL/0k4f
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:44:17.8930
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d452c878-b60b-4051-3627-08df5552e227
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM1PEPF000C1ADA.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5584
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094432_059269_4EB46409 
X-CRM114-Status: GOOD (  11.81  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The control capture path can start DMA before kclk is enabled and
release kclk before the transfer has stopped. Sashiko flagged the
teardown ordering.

Enable kclk before starting control DMA.
Once control DMA has started, terminate it synchronously on exit path.
This ensures that no transfer or completion callback is still running 
when the driver releases kclk.

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
This is an incremental patch on top of the two patches already queued
from v1 of "ASoC: stm32: spdifrx: Fix control capture error handling".

  sound/soc/stm/stm32_spdifrx.c | 16 ++++++++--------
  1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/sound/soc/stm/stm32_spdifrx.c b/sound/soc/stm/stm32_spdifrx.c
index c54e910cb734..a05febf817d5 100644
--- a/sound/soc/stm/stm32_spdifrx.c
+++ b/sound/soc/stm/stm32_spdifrx.c
@@ -315,7 +315,7 @@ static int stm32_spdifrx_dma_ctrl_start(struct 
stm32_spdifrx_data *spdifrx)

  static void stm32_spdifrx_dma_ctrl_stop(struct stm32_spdifrx_data 
*spdifrx)
  {
-       dmaengine_terminate_async(spdifrx->ctrl_chan);
+       dmaengine_terminate_sync(spdifrx->ctrl_chan);
  }

  static int stm32_spdifrx_start_sync(struct stm32_spdifrx_data *spdifrx)
@@ -464,16 +464,16 @@ static int stm32_spdifrx_get_ctrl_data(struct 
stm32_spdifrx_data *spdifrx)
         memset(spdifrx->cs, 0, SPDIFRX_CS_BYTES_NB);
         memset(spdifrx->ub, 0, SPDIFRX_UB_BYTES_NB);

-       ret = stm32_spdifrx_dma_ctrl_start(spdifrx);
-       if (ret < 0)
-               return ret;
-
         ret = clk_prepare_enable(spdifrx->kclk);
         if (ret) {
                 dev_err(&spdifrx->pdev->dev, "Enable kclk failed: 
%d\n", ret);
-               goto dma_stop;
+               return ret;
         }

+       ret = stm32_spdifrx_dma_ctrl_start(spdifrx);
+       if (ret < 0)
+               goto clk_disable;
+
         ret = regmap_update_bits(spdifrx->regmap, STM32_SPDIFRX_CR,
                                  SPDIFRX_CR_CBDMAEN, SPDIFRX_CR_CBDMAEN);
         if (ret < 0)
@@ -493,9 +493,9 @@ static int stm32_spdifrx_get_ctrl_data(struct 
stm32_spdifrx_data *spdifrx)
  stop:
         stm32_spdifrx_stop(spdifrx);
  end:
-       clk_disable_unprepare(spdifrx->kclk);
-dma_stop:
         stm32_spdifrx_dma_ctrl_stop(spdifrx);
+clk_disable:
+       clk_disable_unprepare(spdifrx->kclk);

         return ret;
  }
-- 
2.43.0

