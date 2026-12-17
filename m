Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B886B606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m86VPxwv;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=lAFfimFS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=htv5aG0X7sdZkPchYYCnrKSTzj7WCFOZgpSQiIhIyDY=; b=m86VPxwvoIBr7k
	KO8GHI4M0LID8/PA5klVxczJu48vQQEL1z57R0AdA4xuKivyJ7VW8xTHtCV1zO0MYTy/+BQ+ZwRIf
	fD+G/bapu0+vpmJZtggwS/pwzrudO7EjxwTBiPJ+Mhlo+BhDfzGRPsE1gSPulIz3z3joeBOwnKTqD
	ncP4S4WgeSUF4tbX+BDZjhw+JkLuiwcyNB+xpzrTULPsxXOgA26OoUIZjqVRfC1xyblttk6Y9op1V
	Acq5+HYjp7c5jlXFKsmnoHUlO+FTSXArZzgkn5GHI2cnWY5ipvSrs2C4lwXebgSBIoYAbdJXDcRUn
	maGnlg5crb+smL784nwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCU6-0000000H4Ps-0wAF;
	Thu, 17 Dec 2026 14:29:32 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeCU2-0000000H4Ng-3BcH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:29:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=izNAfIN0jWBrTC5OpbU7tdNj8R/qICpaDScNL6d5szmxjKfaitS3mH9+e0OCrcqq4IFlyRWAoPZoJ6wo5VbCSAQWFlQtuj7Xe/LeupHjgIBoLkHxD3Q//YHDBxoi/agA13E/kCAWIuiRf4SJ1dCRfbpXcdf0FKrymTFHpmtHzDcX/qJd5CDEZQmpDo+IyHjxOHyKKAMqaF02O52CY+lQHr+DO2ETM8StNgjakqIdeP10RKY5axZ3TfX4zcy/xhCt43k6O+2CJyIzOcpN1Iwe6vCQ7bG5mJsqz1lI8/c5fKB+3BB1L1TyEbEjyc0bqXYEqRvCIBUsbVetMIxvSKhzsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=htv5aG0X7sdZkPchYYCnrKSTzj7WCFOZgpSQiIhIyDY=;
 b=pcea3QxejdCy3cicFHxqXcFfPKdoXN+WdJzn1po0/sSD34jRIgH+YcAOPfbvuu2nTHW3s0OogZevtoJbQmMiDGiNvro0lw1o+cHjUPTxwfnv1u/PIdgfA4pyEhAw2cDUmCn80uT9q918tjpqPT3+mNyQPntXKSif03mBX+UEvaHHhU/O7cMFH3KbNHBYEPMG6nzVZOpf3KCJKgMrGD7EIk0mfrblfNaJEijP+XEf2eJvE2G8vVp7CfBWVEXdMcwB28UJ/ZY/64HckxDdK+kNV44nK2yjusQWftR5wBWLGj4aOzMImYq7LiSgFqabagbOz7V/xysjU5pZurTW5wD0JQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=gmail.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=htv5aG0X7sdZkPchYYCnrKSTzj7WCFOZgpSQiIhIyDY=;
 b=lAFfimFSiC6saRoEpomr6BZqunQ8dcrzbnqpwVwsvmYDyr6LisuWfo5yZJBtRfFAgkgT9Uw32roQc8F0JWnnIaYROQXEg5Ry9DL24O/+liG1w410TZKlM5K7TKg2M18wcZhLm+48jB4LwX9bsAL3sxKYmuXDXZ10bz3/FEL67wOK8vJ0Wr3FZ6YOJfZZ80Y07yhpBKfzUbSp56lV0uNn+fdgF1qn2fbNICYLDSet8PO/VXb4MPmQ3arkl2jveTHKKY+rHDWhBd8LvwHJUcrjCMsvMm2jPSmmOeM+vG0icrb4PGCufE2RswJLFf9SYvayKGKsksFXNcQpya8o8f1fsQ==
Received: from AS4P189CA0058.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:659::20)
 by FRWPR10MB9395.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:d10:1a1::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.5; Thu, 17 Dec
 2026 14:29:18 +0000
Received: from AMS1EPF00000097.eurprd02.prod.outlook.com
 (2603:10a6:20b:659:cafe::56) by AS4P189CA0058.outlook.office365.com
 (2603:10a6:20b:659::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 14:29:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS1EPF00000097.mail.protection.outlook.com (10.167.242.68) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 14:29:18 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 15:30:52 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 15:29:17 +0100
Message-ID: <4ca1a28d-e811-45e3-bdef-6d25dcfe9355@foss.st.com>
Date: Thu, 17 Dec 2026 15:29:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: stm32mp1: use devm_clk_get_optional() for clock
 dependencies
To: Rosen Penev <rosenp@gmail.com>, Stephen Boyd <sboyd@kernel.org>, "Brian
 Masney" <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Gabriel Fernandez
	<gabriel.fernandez@foss.st.com>, Etienne Carriere
	<etienne.carriere@foss.st.com>
CC: <linux-clk@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
References: <20261214031035.956233-1-rosenp@gmail.com>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <20261214031035.956233-1-rosenp@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000097:EE_|FRWPR10MB9395:EE_
X-MS-Office365-Filtering-Correlation-Id: 35a46e90-2092-4fdc-621e-08df5c4a2235
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|376014|82310400026|1800799024|18002099003|22082099003|10067099003|261022105027099003|261021123027099003|261026121527099003|261022075727099003|261102123227099003|261021121427099003|261028144727099003|261009223027099003|5023799004|11063799006|56012099006|261026140227099003;
X-Microsoft-Antispam-Message-Info: doi5S861ViACU+SpNgXeHLI5XYd5QyJeNOAzHcluRIlk/nnRFCaKNCxfCrWP/wd4Sk9uThzow7o4HSy0pe5IQsaRX4E6n7LX87nmqgObBYVljBiETSFiBwoMD0G15AGQg3xOxBVgEytg2G+w1a9FRrZZsXJKoT2Ti8DmUiXr3k62uLxXDLnI5cJ19aMSDSl9346uSKqEIyB0TeUxVb5txjN5kgqTL4GxbRtCdAAKZdfAOWmmIGZddp1EY+OU6HdBFL5rABlLfYsmr/C3UfHgDY5j9xCAzfAG4nLitF2gOJLYneAWtqCAx5IuxoWMv8B0HUJYvA9Q/Z/jgKIYRTqa0Om3IXdcN8oOojvumpTZUsgDp4gBC80ptQhgbmhRwdKc2maz66F5gpEULFnlbyUC1H+kuxTjfRMVt8v/DWsQRwAXyyIKXVC7cmo5/tZ8gMkhL7Kpp0Po+B/2L37SFcJIbvaLooWoda9Q+OdZ6lhCZrwVOs4xGrbT0cdh/oYYpTC9LAgp3QE+d9MGhLPMDGKdgqpZgbKKMZ0LAWCwGfKv0NwfQGADQDA31BoQM46VrV7ek3ep8U8Z4hDF6bxccNbTGw/nGHVv5orZOxt4dXLlWlZ41g+6I+yS7VccZBdMPdsnuufvAQLqGj/mlDNK/Nx1ffd5U8D/QGnOMgYhnzEXCVT3XCcS9yad0iGvIIm04e+wUl5+Wv5PqiEuRjIrCYjpqg==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(376014)(82310400026)(1800799024)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021123027099003)(261026121527099003)(261022075727099003)(261102123227099003)(261021121427099003)(261028144727099003)(261009223027099003)(5023799004)(11063799006)(56012099006)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1LhbSISo89OCF3QOxwK+6lBFT66KfGr+o8NY9BRd336FgPzjcRFNeLY+LPhQCOuS8aUriZPMRD70NxM2verH6UdKYpVqSxLNb3rUqjgJX1nCAyapATbJM/QPp2aehwMngrmJuZ+pmFck79fUODPl8xdvpZtbzeADOHJ9CPLzAd/M34GEKcM7E+RG8FUU9Ml+RSDD1vnF2V10M641JeyN7cTEWK1AT2Bz43u6EaqGyFbV8uIe2u0sbA3QCNvQGZO7mLMIuuJsSZlr5UcFkH2j9opluWRk9KYxePtI+BJyokuCkL7SihBiNLH812mFazqNKUc3wRHreFyoneGZBKZ/VuIlI5/X36myxfGhKiQ/T0Ri5o6dsqc59UelK74TY874fPnXsIgDuI7q5mKQ0HJen5bqZMymEA4N1ZxcxB5GsWWUzUqrPY6wyvU0PtDXBl4I
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:29:18.0370
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35a46e90-2092-4fdc-621e-08df5c4a2235
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF00000097.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR10MB9395
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_062927_138996_4719C846 
X-CRM114-Status: GOOD (  21.88  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 12/14/26 04:10, Rosen Penev wrote:
> get_clock_deps() looks each dependency up with of_clk_get_by_name(),
> then takes a managed reference with devm_clk_get(dev,
> __clk_get_name(clk)) and drops the first one. That second lookup uses
> the provider's clock name as the con_id instead of the clock-names
> entry.
> 
> On boards using the secure RCC, the parents come from SCMI and must be
> named "ck_hse", "ck_hsi", ... for the RCC parent lookup to work, while
> clock-names are "hse", "hsi", ... The second lookup therefore always
> fails, the error pointer is silently stored, and the device ends up
> holding no reference at all. Nothing then stops the SCMI clock provider
> module from being unloaded while RCC clocks are parented to its clocks.
> 
> devm_clk_get_optional() does the lookup by clock-names, returns NULL
> for an absent clock, and keeps a managed reference, so use it instead.
> EPROBE_DEFER and real errors are still propagated. The devres entry
> holds the reference, so the clk_deps array that nothing ever read is
> dropped as well.
> 
> Fixes: 21e743300dd0 ("clk: stm32mp1: new compatible for secure RCC support")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---
>  drivers/clk/stm32/clk-stm32mp1.c | 22 +++++-----------------
>  1 file changed, 5 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/clk/stm32/clk-stm32mp1.c b/drivers/clk/stm32/clk-stm32mp1.c
> index 8c36f54a0e2b..2cfb1000e21f 100644
> --- a/drivers/clk/stm32/clk-stm32mp1.c
> +++ b/drivers/clk/stm32/clk-stm32mp1.c
> @@ -2311,26 +2311,14 @@ static int get_clock_deps(struct device *dev)
>  	static const char * const clock_deps_name[] = {
>  		"hsi", "hse", "csi", "lsi", "lse",
>  	};
> -	size_t deps_size = sizeof(struct clk *) * ARRAY_SIZE(clock_deps_name);
> -	struct clk **clk_deps;
>  	int i;
>  
> -	clk_deps = devm_kzalloc(dev, deps_size, GFP_KERNEL);
> -	if (!clk_deps)
> -		return -ENOMEM;
> -
>  	for (i = 0; i < ARRAY_SIZE(clock_deps_name); i++) {
> -		struct clk *clk = of_clk_get_by_name(dev_of_node(dev),
> -						     clock_deps_name[i]);
> -
> -		if (IS_ERR(clk)) {
> -			if (PTR_ERR(clk) != -EINVAL && PTR_ERR(clk) != -ENOENT)
> -				return PTR_ERR(clk);
> -		} else {
> -			/* Device gets a reference count on the clock */
> -			clk_deps[i] = devm_clk_get(dev, __clk_get_name(clk));
> -			clk_put(clk);
> -		}
> +		struct clk *clk;
> +
> +		clk = devm_clk_get_optional(dev, clock_deps_name[i]);
> +		if (IS_ERR(clk))
> +			return PTR_ERR(clk);
>  	}
>  
>  	return 0;


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>

Thanks
Patrick


