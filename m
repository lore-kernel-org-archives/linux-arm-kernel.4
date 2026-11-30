Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E932606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 07:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fxRXOPqB;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=koLIKMWJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5S1YqtMW41P+al17cWPf2V2vozBiM7sqWQUGTN//Jsg=; b=fxRXOPqBnNtTDE
	Eu5kv2q8d+tTfx3gmVzuLhb/gPYmReALSge1rxdsc0jnqWeKE1z3prK2mE38ZfXKuFtGZuG/lotwp
	Y01ShyGS9xBR+54Ljryq+T4j/KouB0ua/HTI6XzTNjJuM6Ur1yD7gfYE39qDtt4clDxkBkerqdwei
	ovdYEgAnGbosgqcVExkl+4IL2Af3p6ipDsexSCWNX+C0QX7f7ntRBOX0rzdkFnsbC3IvKFLsJJk4z
	AnBlMQXIztyI9WUzOkAZS4mHkdz5YSJgD+Ck2f/srBJPqOQmWDuG3DglxA4Koq5er9YFAd+enJ2Xs
	WowGIKPYRRCkxAzG6Twg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw4V-00000003dRY-1LL8;
	Mon, 30 Nov 2026 07:45:13 +0000
Received: from mail-norwayeastazon11013024.outbound.protection.outlook.com ([40.107.159.24] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw45-00000003dFQ-2PBs
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 07:44:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ygE8SJQ7bzOlFGqJjT4tH7hGJ/Zas8SwmnmaLJdk+TSYzwgTnE3yzNZE3vBuayEEEC+vFv1btsGfybPifi53Ns+iHxgWitip2sRa+Yh0L96iYOt17QggBWI9rN/mG6MLJcC0Gl09x6qc7hLNWzgjEKmD9N8yjcCs/3mwS/fwGRJabO3Pq3gZVZu41VjTO9v/wl526I17KntahDZe+Mj3IDPI4ScxmIUTk3ljVg+IS9kAB22FhPa9bA0IrXEj8Bwx4KIw3F9NkKz4pL1vZi/3fhE643NeKoby5X649bV8GsG11qIrkbjIXkZq6Uv6GhIssWj9PPdiT47h/XFFVzN/2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5S1YqtMW41P+al17cWPf2V2vozBiM7sqWQUGTN//Jsg=;
 b=pUp5V+h1uYv/QHwfawDsWf9W/bNHpyECI4MjZQGCllao6yRpDTcFn7GbwTXtZz7bkvfOjHh43in0+qI2IG7B8qajrpM1I/t7tJpv9jy/a408rW45Hf2B6jMd4/dMm/wizSBRkS1+R5pZtQOyx1flOzfnJI9tn8NmNk0cHgehgvD7OXUKScV15TTAHKvN+e3ML9uNiymQNlrFESb09OHkLJPSitwhrcBXy9NsT1v89ZJx/62aAAro18v3w3julBE6aEgAzoe6WooGFfl6yRCqmED+4fJVcrJxPN8Musomib/BkNfjxQIiT2NV1m2s1LOiw6w/Hxd8EPsGQaucNwHONQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=mbzuai.ac.ae smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5S1YqtMW41P+al17cWPf2V2vozBiM7sqWQUGTN//Jsg=;
 b=koLIKMWJPen3EsBOMILjwafc2ALfAhoBSMv487K0zWQFoSIJYZwOKtkv6938SMcJvkb2ILPFckWydTKQhlyeuO0anf6+Sh3H/C6fn2ZDcdxj9MLelUv2LcbuY6Dec0+7w75xvoHe23C9RsoAqTIYAsLxJ6ME6ukfMqNPo8ru0/a1LwpPTVKpE9PiFM5DGzQP4GVqLGDcYCPKZY8WRulr0vgKTTjhqvLCtuuOXltWPe1Of0ALN1z3J+Wc6Vz1mGEYhWfEtMUshnanfT6Zdf0wezcvB0+jTTwK/R4ctX75SVgDNoyBKsM6auVOX+3/2PDWYSCUrwno6c2eRIFkxzMCFA==
Received: from DUZPR01CA0311.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4ba::12) by MI9PR10MB361623.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:290:d0::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Mon, 30 Nov
 2026 07:44:40 +0000
Received: from MAD0EPF000008A9.eurprd04.prod.outlook.com
 (2603:10a6:10:4ba:cafe::31) by DUZPR01CA0311.outlook.office365.com
 (2603:10a6:10:4ba::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 07:44:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008A9.mail.protection.outlook.com (10.167.241.181) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Mon, 30 Nov 2026 07:44:38 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 30 Nov
 2026 08:45:55 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 30 Nov
 2026 08:44:36 +0100
Message-ID: <f44bf245-0306-4c5c-af87-2c934562bbea@foss.st.com>
Date: Mon, 30 Nov 2026 08:44:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] spi: stm32-ospi: Fix runtime PM leak on resume error
To: <arina.kharlamova@mbzuai.ac.ae>, Mark Brown <broonie@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Philipp Zabel <p.zabel@pengutronix.de>
CC: <linux-spi@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
References: <20261129-s2p-c25-v1-1-6630ecdf4660@mbzuai.ac.ae>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261129-s2p-c25-v1-1-6630ecdf4660@mbzuai.ac.ae>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008A9:EE_|MI9PR10MB361623:EE_
X-MS-Office365-Filtering-Correlation-Id: d633c149-f4f5-4dc7-1519-08df4eb5c973
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|5023799004|11063799006|6133799003|261009223027099003|261009221227099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: ALJB90uxg2a95dxLzP6XXegTn5F32RQAEeYetFnkAVb16gZDm2ADo4VrHDlFXrvqHS4jtZP+JUNzKBnsezRy4r5Oc/sduGFCjIpGrzqWxCD1RPEpmbTb0zzotBjKbnG1Gll7DWi+MogNaDuz8CHpFvFeIoiB+Ti2uLu1Ji6SwWvN97U6mE3XWrsa7onFw10j6pYi0hJU93LjkWoCSbO9Jn7tcDk1qDrDoLPOFxo8qLjPKIRY/utX7pek1xw/LXkGp6BTgGz7F0HKIq2fOqjrPBZhPQvm0TR+2Hm2MWj3fNab/IHZpyTuaMDP0oI53Ys6juE8M/yp3fN1E1U4IKwBe4itcFXePoVqfxZFcX5PFV1NpnR0WlJztZ2f3zDrHaNow3v2Mib834L+RypaSaP/fDsozly3xKj1BPXYt8bJ4qcORB33cMFjgedH0RWh+AnV0XL0WjqZf6dKJYQ2bRSqPliUmuBfO+qIkniOi7yKcAS9yhwfVjerfeCguHTV8aDvDvpMlLGN4Kxq/djEXzdAZnxF2pheArvxLFBT53RERJuH7ysU7l4PFkCwvNewzpBQ8LVogTLU8mFvLG5k+1z8AXvHhzbIwI+qz805VaNo+EnFPjDghk7Zbp4hgqrF4IQ2LJhRcbB3ndTUZvOg9LAeCg9K2BWezGmIK7Pg4MoP/K3hZvXvm2dJEnF2pq8T6kBOsOcvhnY8+TRQ+4f5rNwOwA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 5onPDedY01/rY8Mt4FQ6+HgqZxOgx2NZFAZ9I6ygposqRdFI3Fg8ecuZlTugKEEYCyoG9eiG6jpFBHghi3s2tfyMlWqWniQYZCP0iT+R/fbOxB2Qw0blXWtb/HHBCYzRP9n3ozlEwCIpd4Kka8SS66fM11+Sy1aJWR5WXY2eF0HsMRvEyhlxuNePB2DZNTj1CPf4jgWyCbyf3dKdrw+pTY0AJw3REmGIRnubjGO97bAMJXRIDjEqjgQNkEt776EoKs0RmxlI5WIE7pSYdyVdXMjnCV1J07xN+TpV0dNiFY+MjXLtSXSeDsrF7Wk70h72Y1TMWOEPMJ8HwKo5mlyCj9FEpypGlNnsMepL/0maXIONEDT8hEKyCJRKP2iavgq5DAHe7SexfrPuHGakrtw8071QUAx2dRLn92CJZuC5/lj/mjT9EwThlpMKzf1rdIJg
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:44:38.4521
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d633c149-f4f5-4dc7-1519-08df4eb5c973
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008A9.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR10MB361623
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_234445_657791_938BEE1A 
X-CRM114-Status: GOOD (  16.33  )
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



On 11/29/26 08:26, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> stm32_ospi_resume() returns when reset_control_acquire() fails, after
> pm_runtime_resume_and_get() has taken a reference. The reference is not
> dropped, so each failed resume leaks one usage count.
> 
> Drop the reference on that error path.
> 
> Fixes: cf2c3eceb757 ("spi: stm32-ospi: Make usage of reset_control_acquire/release() API")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---
>  drivers/spi/spi-stm32-ospi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/spi/spi-stm32-ospi.c b/drivers/spi/spi-stm32-ospi.c
> index fa0e8e83cb1b..21fe0fbc9cfa 100644
> --- a/drivers/spi/spi-stm32-ospi.c
> +++ b/drivers/spi/spi-stm32-ospi.c
> @@ -1035,6 +1035,7 @@ static int stm32_ospi_resume(struct device *dev)
>  	ret = reset_control_acquire(ospi->rstc);
>  	if (ret) {
>  		dev_err(dev, "Can not acquire reset\n");
> +		pm_runtime_put_autosuspend(ospi->dev);
>  		return ret;
>  	}
>  
> 
> ---
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
> change-id: 20261129-s2p-c25-4da9c48c734d
> 
> Best regards,
> --  
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Hi Arina

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice



