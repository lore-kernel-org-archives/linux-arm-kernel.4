Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923C4606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F5YzLfOr;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KAte5/zS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eYj7dcl4NnP3XEeilUcmwUXLZyLthVB6heU5ORHHNbQ=; b=F5YzLfOrVZzEU9
	2JceQiJo/t57C9Csww2E8Mjl2fHGcxuwDxP+YAd9u0zcpgckhRlUC1xjnc/nBJWJ2Wki7rvvOfQG4
	u0flIO2Bfhz3/kmf7gCug1DA8zRLBor0s5rSolJuWQjqDsvAsfWuTJY1F2lEyQ4JeDfPfcN6jFa/7
	m7g8mG9XmFc2FSrWtwHzi9Vvi3X3wMnfDMueeBZVbeaJUfkzBipLKzIbYanys+hLV6F6sIlK7Hsvi
	Lc/trW/bveeKnGMoENohngDj7CuuR7LU4hl9b1mrdM8JRC56w/wfkGLPnnuYTqDPxRxqJkMYwCvoO
	UeskqnZqjPYCJHTh/A+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0qo-00000000pZ7-2APx;
	Fri, 11 Dec 2026 13:39:54 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0ql-00000000pXr-0jb1
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:39:53 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wUy8lYf7K0imwNTRXmT5RcpIfX8sE2G7cHvVxDxAoNeFUNBKwqLDoKWST3z3YLkGN9fsDMqt36EbdguYZ9utDRLsRbzjMhYiqODMb4CosJebJeCxfFLQ+4ON9HMRneW//fPNyO6j51gjoKCPmi4iz4fIf27ecQ9qlmHm0/1pNPI5vJePaz13O5pbv2MHwnyc+OMXaVpdZG3BN0PgYVH1UoEGPuvJ04GA64q1D4kL2PS/A07Mc6IjcWIv5kGj3MA1Ip2txrIxe/2MtvWYODpDe4YTjl355/w5vJQ2F1UCalJy8zHub9P0WJqFf53xUDVuzNnhM8GtLS+803OcKSKySw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eYj7dcl4NnP3XEeilUcmwUXLZyLthVB6heU5ORHHNbQ=;
 b=y3kOdScoHlBCWqSs/LqbHDaivKLsB5D4/BuC9XEeY7odQayRBOzfip/LB0sW/deOu+mZf+RktwKcEkwwp5mZxEW9p47RwrpBO5LYV8T0x6d5qKlNaOutkcTtRDn4XNCjDVJLMkSBxUUR19z1mYH7Jj5CoMaGuQL9ZZawEwvjQqJ9VTawchTyTTTZBAipLNXCrVtUoZQ201PqEWF8ZYKokuBwwnGqpkvV1wahUE1PrTupcS4LzkmhCOzXhOtE+mBlXTOc1fLFRpcFTMx5w5Tiyu2sDEs33Em4L0IfJI45KIk9Kx+xd0zGKfWvGOKzHfLuTkgr1/qF4jlW0sXMQWRnqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eYj7dcl4NnP3XEeilUcmwUXLZyLthVB6heU5ORHHNbQ=;
 b=KAte5/zSx8/Qptjbaa+ytOe1K65ujolVOnFvcRxmNtLpkgOn7oejr2M1f4YGm573BmCpkzyTzwy0oJHaFUHwFUepoW6OWrxCneGIRDYX1y8dibu6muiEU9LdnLQmSnUr1/x38ek2ya/8UZYmllVXBEd/I+90TiFiUxlkEXiFaWy8M+eblpR1YvkJuq6C5vDvvtfktyzx6p2+T9U8uGnEWsogZw/ChfYEyJ9W/ySENrH609PpvQC6NnEYqe2mkcX8KDfQWXInmpo9qPXTa1iy/RURrY7MHub3lCUspHIB61xbFajbJ0FRUBDayYTX3N+RnWNEyaExAXPFdabkSEDvJg==
Received: from PAZP264CA0205.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:237::15)
 by AM0PR10MB3668.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:15c::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Fri, 11 Dec
 2026 13:39:37 +0000
Received: from AM7PEPF00000052.EURPRD83.prod.outlook.com
 (2603:10a6:102:237:cafe::1d) by PAZP264CA0205.outlook.office365.com
 (2603:10a6:102:237::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 13:39:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 AM7PEPF00000052.mail.protection.outlook.com (10.167.242.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.0 via Frontend Transport; Fri, 11 Dec 2026 13:39:36 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:41:01 +0100
Received: from [10.252.5.148] (10.252.5.148) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 11 Dec
 2026 14:39:35 +0100
Message-ID: <5bf5aeeb-af30-461d-ae3d-677c6f3908b8@foss.st.com>
Date: Fri, 11 Dec 2026 14:39:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 8/9] ata: ahci_st: Resume host if asserting power-down
 fails during suspend
To: Lee Jones <lee@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, Damien Le Moal
	<dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, Francesco Virlinzi
	<francesco.virlinzi@st.com>, Alexandre Torgue <alexandre.torgue@st.com>,
	Tejun Heo <tj@kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-ide@vger.kernel.org>
References: <20261211114020.3542807-1-lee@kernel.org>
 <20261211114020.3542807-9-lee@kernel.org>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <20261211114020.3542807-9-lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM7PEPF00000052:EE_|AM0PR10MB3668:EE_
X-MS-Office365-Filtering-Correlation-Id: b5dc789f-50f9-4a44-bd41-08df578c32d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|82310400026|1800799024|23010399003|376014|261028144727099003|261102123227099003|10067099003|260925021911599003|260925021311599003|261026140227099003|261021121427099003|260925022911599003|261009223027099003|261021123027099003|261022105027099003|56012099006|22082099003|18002099003|11063799006|4143699003|5023799004|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: ZKFh8MKOKoOA+k5yhfcBCORRipvheAErkWXLCAXLqLc6ejWGQEE9T+thB3u6xNZXqDR81Td6NBJDIPO0us1w/D9CG4mDT73x2gGCHrtZpsjPHO8Uaqny3vnCI7AA8Tb3ch9YchLMlgaAs1hqKEejvTec0p6HcqE2AbDFCGZPCKa5uQfkIfjctaYj44jANO5/MXI6/PsBoYOiijob3jOK6KNro+ubYBMopy1vJJKG74Zh07E0Fwv7ffZlI8irMGNzuuEStCtdZzdzOpuPaHkDEYgW+qp8rPb6mRg4ynZWxBk/+wb5O+RFh49Rnv+lLkcT2pLdL7KaHFypK1VrzG+fcfLmFcX0KcaiYaCatL3+0m/AkSXx/QNJH7Pvloq8xsV0a6HglTZa5o71MdTzd+4VpM59SC6qRcgifXwXaFIJzeZkbIA+RYBBxoCNxVETMKLoI8Q+KZnZSEjMltXtbSYPWmq3c/axshGgeVkY7+Dz5eT6wSiVJRLO6Z81KgANlhr87Qcj6sG6Mdq8ebep9gtQrB5/xIGZOpvs70r6eOPe7Y6UhtZl09Is1gOkTuJaVXov0TEdq1jLdN6S+gEftlDQUzHrE4ZZfl2sbtIvj4DB5wuQITu/0sdodQqf+h5sUp4xhc9WnNESd3DziKF0PMSGFA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(376014)(261028144727099003)(261102123227099003)(10067099003)(260925021911599003)(260925021311599003)(261026140227099003)(261021121427099003)(260925022911599003)(261009223027099003)(261021123027099003)(261022105027099003)(56012099006)(22082099003)(18002099003)(11063799006)(4143699003)(5023799004)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: QdP9+JjkpzFfHE1qaS3EgKdxfUOkXSpAVyax9NP9QhY4ScfUA9rJIDCSJo9zTLvZAxe37NYV5TPAfMKe5VwBAJAlzs1W8DWtucp7aMVdHLmXFTrnaOBlPg1QZ3HEcO9ffzaTRDurCM9luuKVREJDfhSTLwjfpaZ5BT0CHMNPYwUq+FaoyzqPaZBtmOwhi29FK632dtqsWsHDEU3xojYe0tZYs/NYbx/0rznpfL50DHE61Bsv6/K/NmUZrgKfqoPn4kDMAiOi4b95T62QEu/26aZaEalOwOzucAwLAkeZtkmAtBkoHMhNXZNZARUsGz7/4MOF1XzVu9pqdyucB5gf6TxvUQeuahNeBs2vJ6pjQOLxlyIw3WZU6+DH0mnC6ih3UDVoDOFLKikeUjAps8FEou2h/XSzKif8/4t2foeAKH+N6YTv5pndOHDuIUserBgi
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:39:36.9056
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b5dc789f-50f9-4a44-bd41-08df578c32d6
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM7PEPF00000052.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR10MB3668
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_053951_470223_A2403ABA 
X-CRM114-Status: GOOD (  13.88  )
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



On 12/11/26 12:40, Lee Jones wrote:
> In st_ahci_suspend(), if st_ahci_assert_pwrdwn() fails after
> ahci_platform_suspend_host() has succeeded, the error is returned
> without resuming the host.  The PM core then aborts suspend without
> calling st_ahci_resume(), leaving the AHCI host stranded in a suspended
> state.
> 
> Call ahci_platform_resume_host() before returning the error.
> 
> Fixes: 761a8c2765df ("ahci: st: Invoke AHCI Platform Suspend/Resume")
> Closes: https://sashiko.dev/#/bug/linux-15a09df7-d72d-4398-bee6-995947513768
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> Cc: Patrice Chotard <patrice.chotard@foss.st.com>
> Cc: Damien Le Moal <dlemoal@kernel.org>
> Cc: Niklas Cassel <cassel@kernel.org>
> Cc: Francesco Virlinzi <francesco.virlinzi@st.com>
> Cc: Alexandre Torgue <alexandre.torgue@st.com>
> Cc: Tejun Heo <tj@kernel.org>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-ide@vger.kernel.org
> 
>  drivers/ata/ahci_st.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/ata/ahci_st.c b/drivers/ata/ahci_st.c
> index 7192769311f4..2b585f81c4d7 100644
> --- a/drivers/ata/ahci_st.c
> +++ b/drivers/ata/ahci_st.c
> @@ -198,8 +198,10 @@ static int st_ahci_suspend(struct device *dev)
>  		return err;
>  
>  	err = st_ahci_assert_pwrdwn(hpriv, dev);
> -	if (err)
> +	if (err) {
> +		ahci_platform_resume_host(dev);
>  		return err;
> +	}
>  
>  	ahci_platform_disable_resources(hpriv);
>  

Hi Lee

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice

