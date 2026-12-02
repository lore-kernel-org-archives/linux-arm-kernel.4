Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26E69606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RSok4o8I;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=UttutAQa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sRfSIgxSPbrQGMe1ttUMSBV3CvxoGba3NB5u15koKtQ=; b=RSok4o8ISjQQtL
	yFWfADgPcv0Jbt2G16/d8VcwIWRPQSW1TjhDIPjaHWnMYGjDoduQEfUEXYe6MGKDpLeIMxgjt7oqs
	Cmr1kMti2kG9WLGmjp8lCQUQ4t03m2oiohQ2GgrFO+gMNy8qN6INs0Pg2Iw2DyBlrwJ1NY1Ib8cMk
	EC3OC78lh8bPfFxE2hDdPq6LqOXdLaSxdjyLQHSaKwKq+30cE82QIK6G8C8Rhn38+NewM1YJ8fGmI
	nrRVVU64/ZkyewomknctnpQjV7ow0+kijWcKIrRYEJvX3y3ZYhxPd5C0qUnOr2QWIujwZAPg0aurW
	3T07yg5eotP1pkOOOFJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkn0-0000000Beoi-1kqN;
	Wed, 02 Dec 2026 13:54:30 +0000
Received: from mail-northeuropeazon11012022.outbound.protection.outlook.com ([52.101.66.22] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkmx-0000000BeoJ-2vQu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:54:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YDDK6lKkNuDLb7oqJTMBAcW5y2PU/RebUs9Tv3cZ/5iXzzrtktBFo8DhsjA37/4loyRJJR+7hR9hLKD/pZKUzSci1eXcqqjU05T7bXtNzREfkLGNcvA4Cja217EoCYL7fp/vJDHr2JXT7Q3MfbV516oL6Uv2rPVfgloHaa7N8TYTmYwQ3y48l0+kHBimSzAuu+A+BTAOwSY74owNeg5ha//JlcpsihpqyKeQ71daiQABh2OKGvxYZyBuSIMsAm4fI5p3o77sf6Wqf9aSdeB+r+Hkr6TYYZzHvMpm5JoO3fe9fqb+sCz1URQjzL1QdMDcfoTNWOfypCUgOCG41+JJKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sRfSIgxSPbrQGMe1ttUMSBV3CvxoGba3NB5u15koKtQ=;
 b=RDMXJ5O/IyBrDoct7GHEajKZLIddVVbtjvJ5ksui0iS38jn3Jc5xh6MH5xwZriUDwi2ZGBSsEiS3iVnF/oZkoupGjR8lbJUt0J7vzQo5BH6Q8T9xBe5Pxqm8xeYYpOXdCASeAhSvpubbIC32OdJPPJ8DBMLn3NtQYrMuBJOCHqmEq+jds6/bPj+rOEP7RRm7RAO+pIZAUsl+g/ewT41/BwNtVz54HPYCf5PJYeeHWdadAO36cwr0EbnZ4NTARvLdMkBqSogc6/2ia57K5WzoMto+o/2Pz32aD31fAzA72FFm3toE4+r9eAC20oknWa/O7HDFuF/JVDT6T/3W0rfyUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sRfSIgxSPbrQGMe1ttUMSBV3CvxoGba3NB5u15koKtQ=;
 b=UttutAQaNCKWaAz0vCvYjXFIczw0cz5I3O+2Y2/8Ex6NdqeSFqUpWh+qh1S7t3UGIwSd5zm0LD+qwbFuEzNuKkBjRfOF9KSqWVekJ70Vu2bs3YuyXhkoGwRw2VPpWXM/lHN08ZkYupsXNeXhzrxlwY1xvoPc928oy35mkEJW/KCFgXx0jc5R/Neef6lZwZH9L0AOBg9NDaSVegwLUPucl847b+Cq9m+9Svfun0/dQo+dNhkDxsbyv0RSHCUs6Op/hHOsXQ62SB8cy7GcKEUNv8s7tkxKcGMm/wl1eDABxQ3DIiiSnZu4eat83FVsdM8RAmlGMCzt+6iJa4N6rD+v2A==
Received: from AS9PR0301CA0013.eurprd03.prod.outlook.com
 (2603:10a6:20b:468::13) by GV1PR10MB6635.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:150:83::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.4; Wed, 2 Dec 2026
 13:54:20 +0000
Received: from AMS0EPF0000056B.eurprd02.prod.outlook.com
 (2603:10a6:20b:468:cafe::96) by AS9PR0301CA0013.outlook.office365.com
 (2603:10a6:20b:468::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 13:54:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AMS0EPF0000056B.mail.protection.outlook.com (10.167.242.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 13:54:19 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 14:55:39 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 14:54:19 +0100
Message-ID: <d40fec79-94b3-4afe-bc3c-1a66434fda63@foss.st.com>
Date: Wed, 2 Dec 2026 14:54:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/8] memory: stm32_omm: Depopulate child devices before
 disabling clocks
To: Lee Jones <lee@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Kerello
	<christophe.kerello@foss.st.com>, <linux-kernel@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <stable@vger.kernel.org>
References: <cover.1796203994.git.lee@kernel.org>
 <a7f884f8ebfd8b80acfdb14ed77ee8c1d652bc84.1796203994.git.lee@kernel.org>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <a7f884f8ebfd8b80acfdb14ed77ee8c1d652bc84.1796203994.git.lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS0EPF0000056B:EE_|GV1PR10MB6635:EE_
X-MS-Office365-Filtering-Correlation-Id: 1575cab0-86d7-4a95-fd9d-08df507bc37b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|1800799024|36860700016|23010399003|376014|4143699003|18002099003|22082099003|13003099007|11063799006|10067099003|56012099006|261022075727099003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: BF0aC6Dp1uyyrDzmk91cdAbV7KlZZlwwrXWeTos7J9cfIq8dQ4/WzIk8+kCJzG8j/PU2vYV12OO5q3r67RkJHBAJK3BKAMjyAwaLqrWpe0ven3yDkRkSQNnF6qESNTAcU1MS8/iXa6L7SexqCL8Rna15FH3KiZFwyK2C9F/NCGGHJTs+hH3TorSSKAfQBnQ9RkpF2nFk0IyzlDDccwjlSyt3riXCGTnv93JznL5KlffyLqGWdLNHwQgHnfFyK9n5w/S3QmaoBUIaBqe1tJN7ExGm5IGIkMjDlSdbWviEJ9WJI6CfQ1sy8bbSV6WwjgxLZEZqiNNAPkiSXnlHy9OlX52EoFd3/Ic0ieh1WKKnHujpBxQrz8XOD0MG+3hoHWcekc4mg2KJBVMLjj6200PWOgM7TQVro12doRSV+7CW7JwcQ2AJKx8OEu4T9rBK3IjnzNgrLm3BG8GDo55JmbLs2WMLCyqZFrl7OPaX02rvO9FxEeZM02r11/UeC73EelmPXU1iF45yvGnimWEtdMog2qQAy/wfJdiy4zBN08fbLIGJUgOEuuMcJKB6K3K5xgjC3ml+r3kcmnZWmdkcyoJDggfvfsrAewO3Cz37oTi/YXTO2JBRIDDetPLKZAUlACVliCZEBKYql0jPTswYP9/lBw==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(36860700016)(23010399003)(376014)(4143699003)(18002099003)(22082099003)(13003099007)(11063799006)(10067099003)(56012099006)(261022075727099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wnWoKJogEJ3zj9PIHSVTu3DcabW8FXtYLCJtqWDWDbnDOEStyZT0ULjDujRKoA9KIdfzlJhe2qw5qVDdvWsfMVg94NF2CuEl0CTYByaxZBWRScHsqJNySd2zVGabvcm7U78i1fB/dMaW3ZXd2PSiBVlI7PlauJAACoKH5DCByL/4E0JYLH094hs/8N9m9F3SizkuHRRyEsQSfpfXA2BQyDcEzPl4BtbrPA/vqtoZi6O8l7LRk1hJlaOVo635+zpudRYDnjr6AglM6eL17tiMGcpQgXWYNfs/S2Ud2GfmWM/YBNaQdSlS/TWPt87pRnH5h1CtZ4D4pu4nPnfe9HeilohKcUvOcaTu4lViMIbXHPsX/VxUgDGikIkRxHd552WIMOosvSDM73JYfmU0ce+U/XBu5/deA0WcX0l405H7zXXjJCUMQhkWP+LdN9nAy8AX
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:54:19.9948
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1575cab0-86d7-4a95-fd9d-08df507bc37b
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS0EPF0000056B.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB6635
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_055427_974989_C8EEA7AD 
X-CRM114-Status: GOOD (  17.38  )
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



On 12/2/26 10:33, Lee Jones wrote:
> stm32_omm_probe() registers child OSPI devices via
> devm_of_platform_populate(), whose devres cleanup runs after
> stm32_omm_remove() returns.  When CR_MUXEN is set, stm32_omm_remove()
> disables the OSPI child clocks while the child drivers are still bound
> and may access their hardware during removal.
> 
> Populate child devices with of_platform_populate() and explicitly call
> of_platform_depopulate() on partial population failure and at the start
> of stm32_omm_remove() before disabling the child clocks.
> 
> Fixes: 8181d061dcff ("memory: Add STM32 Octo Memory Manager driver")
> Closes: https://sashiko.dev/#/bug/linux-24c34b63-4c84-4d67-8ee1-eb7964079c44
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/memory/stm32_omm.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/memory/stm32_omm.c b/drivers/memory/stm32_omm.c
> index 3599683ab04a..5ff63870421f 100644
> --- a/drivers/memory/stm32_omm.c
> +++ b/drivers/memory/stm32_omm.c
> @@ -368,8 +368,9 @@ static int stm32_omm_probe(struct platform_device *pdev)
>  			return ret;
>  	}
>  
> -	ret = devm_of_platform_populate(dev);
> +	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
>  	if (ret) {
> +		of_platform_depopulate(dev);
>  		if (omm->cr & CR_MUXEN)
>  			stm32_omm_toggle_child_clock(&pdev->dev, false);
>  
> @@ -383,6 +384,8 @@ static void stm32_omm_remove(struct platform_device *pdev)
>  {
>  	struct stm32_omm *omm = platform_get_drvdata(pdev);
>  
> +	of_platform_depopulate(&pdev->dev);
> +
>  	if (omm->cr & CR_MUXEN)
>  		stm32_omm_toggle_child_clock(&pdev->dev, false);
>  }

Hi Lee

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice

