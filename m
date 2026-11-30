Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC44606A699
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 13:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s2tnyXE4;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=aOc0aBWh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:CC:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DCZOuzstOMTp40TPaNnr0nqaS1zRZAbwmeCuvEuvdgY=; b=s2tnyXE4rj8euE5QJw9MzFM11F
	dh3+jVdxpdFHKfEkgEypjLViG/PzB9770+BytQRf/aXJP8ixw3vruhE8kI5t8P43N9vcL6qJxVNP+
	UVfTwJ4kLMpb3kJGk9lmzNemtxeTwqS0QFRF26rLJxN2E96rXLE836eYzecIYy1wU5utDy5Ln7hrm
	hSQxFJu6G/rZE7UgPXRpKAooOidIuPgHhyTOunHixsfC9f4cDyHRbCrKR1yy29mtF+4ik/PHTt76k
	PtHXNApRMuBw6txP+EPuUs1+QL0qi8Aa/cLrJWms5eGu2Da1e5A97ft/lZpo+QO5dSTBKhXB3Q4Or
	8U7Yiisw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ul-00000004oki-3Y2F;
	Mon, 30 Nov 2026 13:59:31 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1ug-00000004oio-0UjA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 13:59:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sCgT+Es2DREm81WFT93GVKPFHtU6/CIg30wvedM3vs2Olu1Vasj807mSRPHQCrAIzL4PMPXSNA51Ms2YqsU2TxniY75WxYPM5vXuuorrmxRBjNLIklzqEZewnp3CZvZuVt3R9BBOFVipptd/4i7nE7ZEhHQbeCamWCBBqY/Kel30+Gbc0MiYXDQS0nEu1vzqu4VhaA0KmuPiECP/H9ftqYQErYZNNXSoc0YaMUL3Y0eHnFM6gzBKWLf6q6zigBYxf0VFZjOOgRtfBpw6tPQnymXhu4dvSHmi/nWGuXJxcWqVIQY90YMIzC6tMNvIJbIDSxAGfxWn9j9CjDR4c5Qn1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DCZOuzstOMTp40TPaNnr0nqaS1zRZAbwmeCuvEuvdgY=;
 b=SiVgdNkpDohna1qIsL1RhIM3hi+lIglbJwH+DK2KtFC41nE47vXLNYk2M7+1qhlTauaGMv+YjsqiaT7aXrweyZUyyLndBHGxlFb50drqXldHTQFSIqfjvUhOUtza0jevyAVxDpawLG1BnHK6KtX4mMR26TIusNwevqVrNb+fH3oh0za7ymTsc13tHi+Pquj0Szdl74f8eNx0YAUrItknIxkehWShEBuqoYc+NKcYvEt/A9OMqjO609LjbVhj36fQtVnF3Y4fPCbUjSoMksXrGDWuc+XTbdRFH/9bvkfPEsK3bqq/98tPDItmI55wSTRJurxTd/LkEzJl/jnZsK8gnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=163.com smtp.mailfrom=foss.st.com; dmarc=fail
 (p=none sp=none pct=100) action=none header.from=foss.st.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DCZOuzstOMTp40TPaNnr0nqaS1zRZAbwmeCuvEuvdgY=;
 b=aOc0aBWh3Hh7jopeYp4Z29kN3Bv7p4OpGBTKDX0yfc0xjaVYzq5R0Jko/c+SagiB5nUxrrWbRiUA0YxPWo+y+iRdMrHpEAFUWsu/X4w/YknT2BNmzEjZJNBYaroHQjUesGn+LtiPF5DZ/UGmoeb4E7qY4PuNZC8Zqo/Vw/icAOiN/9kkZSx5e77LJlwdqbyuUwNl4gpseTyfkn+LvZHCwB5tKBGYSADbGo3TSJKOtbyzSKJsixTN/mEzKYJiAroQhDAcuMj1t+3q/mmIKxpGaI5ARMWCg8rRPssRLUko+KaS7WSLQ3pcrjXLLjaw5/iS157+yWQYh99GgxPzgS9gvA==
Received: from PAZP264CA0146.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1f9::6)
 by AMCPR10MB992219.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:77d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.7; Mon, 30 Nov
 2026 13:59:18 +0000
Received: from MAD0EPF000008C2.eurprd05.prod.outlook.com
 (2603:10a6:102:1f9:cafe::95) by PAZP264CA0146.outlook.office365.com
 (2603:10a6:102:1f9::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 13:59:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008C2.mail.protection.outlook.com (10.167.241.198) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Mon, 30 Nov 2026 13:59:17 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 30 Nov
 2026 15:00:30 +0100
Received: from gnbcxd0016.gnb.st.com.gnb.st.com (10.130.77.119) by
 STKDAG1NODE2.st.com (10.75.128.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 30 Nov 2026 14:59:11 +0100
Date: Mon, 30 Nov 2026 14:59:04 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
To: Pengpeng Hou <hppiscas@163.com>
CC: <broonie@kernel.org>, <mcoquelin.stm32@gmail.com>,
	<alexandre.torgue@foss.st.com>, <linux-spi@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] spi: stm32: select GENERIC_ALLOCATOR
Message-ID: <aw2BKKZYx8SJEqdj@gnbcxd0016.gnb.st.com.gnb.st.com>
References: <20261130124050.73934-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261130124050.73934-1-hppiscas@163.com>
X-Disclaimer: ce message est personnel / this message is private
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C2:EE_|AMCPR10MB992219:EE_
X-MS-Office365-Filtering-Correlation-Id: ee240653-501a-4815-6163-08df4eea2021
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|36860700016|1800799024|23010399003|82310400026|10067099003|56012099006|11063799006|261021121427099003|261021135927099003|261102123227099003|261009223027099003|261026140227099003|261022105027099003|261022075727099003|261026121527099003|261028144727099003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: e8dx53OtacJ/RyH1P9mm5R9mlw20/KqBK5/Q+mAchWNifdps8jZMm240CmGHgcUDKml1w2NqgpmGODzqkkfcmLb6LVX7fQW2FLLYSFI/4qDye/eyf3OB/OjI5QvMIuF7uTwdBRTwAZlJSgXCjZ21anaJBENesfK5H4nlrIic9CwnZjXEdaZDk/yqaWF7xLZ9FBBLJuQC/Q7AXiwu1Mw6H2GMmUA3K391ErZv022igGHqbTbk1GISSHBvo0fzPb4pS1MfsI64UEAaqICdMiwAMQHKieounq4RE7izVHTo3GU0SUfEbaopS1cDR263Dzqb8DcatdCJacYFiWfrPJtNIr2ETljIiHmwVa6zcgqOcXhKA2GAn48Zq5gHcr+BPedwtSAYliKbGuafM7qfwV8ajomnjFdcgww+5hTSxz04YbIKMXRWbrnMPG8i5ONAtf0LyZJ9HBbamh3gI4PPCNAAXzOfj/gBZysqC0ZETsWU9RdV15iTNZDq50GS6dTX/NYXME4WNktGD8lFPVP1gmurP9Tj/i38FoO0AH8IZL412YxmKx/APT9B5GQLhzq+3YuGjbVPPUZptihT3KIfNbrzckgvG5mDV6A5RBe17IYos/XRBSOtub0UsHf6LOfP72+FjdSf3X+HD9gVscC4jZ3D0fd5j4qmb6VdYsDUDAm6M4Ax2JQ7RisF0IzDI5Q7uSMfy+0HkNZHN+PC00O+c6h5ww==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(1800799024)(23010399003)(82310400026)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(261026140227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261028144727099003)(18002099003)(22082099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wObNz5khcuvvj9pAjUawJsrxolwzMGQnKt/wtOiDEEBRH0XN/BPg5RpsfxykZIi4JLIYd9kSTuOTRadqgf6+v6DzbtyCzDpG0iEeWOjJZrllz3/tfwA4eHi5uka5j/X0T322vVET93G+R/B6EiAheGpUR5WfUzNmZUHbSDsRpMDVZGSXbf6z4qKxKoM6iKYOAxaHz7uQKwj70ebU8BUrUVI2kz8bNKI4bRykFdHhBwdnwbR1p+bTOQxxWnk74a/LcB72WJAyT+/Eyjl5FARz/xM6KPPfclwH0+WCJzAtIFU7H0/k/2PSz02p6LVnObrd8SfIXG/osKYxouLFxTmee2QVT3emHn6+hkTQVGxEGd+kfEsNVyRcybfpYQAQYsCn9S6/ELDK1hZpEcUPb0ZwOx8U5dKi6xkMW+Pj92YgwkwMc26fTycbS1DY5Q8y8w6B
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:59:17.7177
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ee240653-501a-4815-6163-08df4eea2021
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C2.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMCPR10MB992219
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_055926_390791_51C94116 
X-CRM114-Status: GOOD (  15.39  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

thanks for your patch.

On Mon, Nov 30, 2026 at 08:40:50PM +0800, Pengpeng Hou wrote:
> The STM32 SPI SRAM-buffer path calls of_gen_pool_get() and gen_pool
> allocation helpers. SPI_STM32 does not select GENERIC_ALLOCATOR, so
> a COMPILE_TEST configuration can build the SPI driver without the
> genalloc implementation and fail to link.
> 
> Select GENERIC_ALLOCATOR from SPI_STM32 so the SRAM-buffer path also
> links in supported compile-test configurations.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: d17dd2f1d8a1 ("spi: stm32: use STM32 DMA with STM32 MDMA to enhance DDR use")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---
> AI assistance: gpt 5 (patch preparation and review).
> 
>  drivers/spi/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/spi/Kconfig b/drivers/spi/Kconfig
> index 49088e5..b22eb37 100644
> --- a/drivers/spi/Kconfig
> +++ b/drivers/spi/Kconfig
> @@ -1141,6 +1141,7 @@ config SPI_STM32
>  	tristate "STMicroelectronics STM32 SPI controller"
>  	depends on ARCH_STM32 || COMPILE_TEST
>  	select SPI_SLAVE
> +	select GENERIC_ALLOCATOR
>  	help
>  	  SPI driver for STMicroelectronics STM32 SoCs.
>  
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> 

Reviewed-by: Alain Volmat <alain.volmat@foss.st.com>

Regards,
Alain

