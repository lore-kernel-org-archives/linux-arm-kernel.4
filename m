Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04D4606A685
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 07:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cDEPrqtq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jcDrFA1qZ0xmRYoP8OmkXHkUty05b68cpDto+BzKZhM=; b=cDEPrqtqsP03/8ihMlGeDLZ1cl
	9FfHm3O4591RVLyS/3IPhG6f1NrKcWXb1dnqY+aRBQ/lv+u0konhiyJPSGwAosp06j0kXAY78J704
	FSnZuGtLxdv934eQy9+bR44xu3LQQEaiqc0Cnplp3NjBuNVoOFXcCVGtfnF4yfUe/+XO2d1IZkFuD
	et7PujWQHIoynxz+gCobMsiLIQHNProbdIlNgswBUPdnNhrNDgFoX18KF0TkvA8kzyqlyQC4/pHF9
	h8xh4ql51AwTpPqUW8lil1pWxWSebEc3BE9KAXKuaxAjlt7NDfOokiHP03JZ0TBi+FzIXMX6AoD8n
	fcz6OkRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIbJ-00000006wD9-2hVy;
	Tue, 01 Dec 2026 07:48:33 +0000
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYIaY-00000006w1f-0EKK;
	Tue, 01 Dec 2026 07:47:49 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JIzM553nh1p+AzrggER2SGE/1exXa/9tAbqbg7hMAVGVJ1VaB6ow5+ef5ol6UWIg6eC8dHIZle2g6Nhm9vgw9qECLJkXxur29zK3NuWdvWtHiwEuGYjAD5pMMcN3vVnO9BE+IrXzhlR6ZsGlsri7OLx8/tsBGmaK5up063E2ptJpgqSY4K8Fg/IO7wDf5u7vRwzdfJw/j9u9UJBkT5uozU4DwV+yUWsawnIY/wX6a8DFE/YAK15XS+/dFhwsH/71YxzFLQ+E43GeK3dLuBkMfkfxaf7SlR0tV89uVFS7x1zpkPc9+/NPJ1wAsjaNxRymcyXsqL2Z3+AlujH1kGdPFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jcDrFA1qZ0xmRYoP8OmkXHkUty05b68cpDto+BzKZhM=;
 b=Lg59/Gf2dQpMl+RR6gtZyu30rMIOhrPVachGv+eYDxDwBDUhjRzkrT3bG25GdoIWaAbaLHLbKUemB2OKg6bZLRS7jlsOgrGF7evcuc9cY+HakhL2ZJtYyp7SvwcvmD1vFV1Vm8emzRwL5jAPcfmpqB7vmOUCdvLarZQ8k0g7TejrdAME8+6P8mL4HDln68xenOnjfOJxYJFy/3xQO6T3uUEDiGdeE+uGnxxXxdNNjUoapxfrV/Dv1ZMaahWz28u5MLAStRWIR+UnUj8xYQ/b3sfcRdpDGWx9jOPIYF5742HjJDIibQGTD/0CdGW1tg9fVgxDnH6jE6uOlG2zk9oMRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 222.71.101.198) smtp.rcpttodomain=cixtech.com smtp.mailfrom=cixtech.com;
 dmarc=bestguesspass action=none header.from=cixtech.com; dkim=none (message
 not signed); arc=none (0)
Received: from PS2PR02CA0060.apcprd02.prod.outlook.com (2603:1096:300:5a::24)
 by TYUPR06MB6219.apcprd06.prod.outlook.com (2603:1096:400:352::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:47:32 +0000
Received: from TY2PEPF0000AB83.apcprd03.prod.outlook.com
 (2603:1096:300:5a:cafe::26) by PS2PR02CA0060.outlook.office365.com
 (2603:1096:300:5a::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 07:47:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 222.71.101.198) smtp.mailfrom=cixtech.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=cixtech.com;
Received-SPF: Pass (protection.outlook.com: domain of cixtech.com designates
 222.71.101.198 as permitted sender) receiver=protection.outlook.com;
 client-ip=222.71.101.198; helo=smtprelay.cixcomputing.com; pr=C
Received: from smtprelay.cixcomputing.com (222.71.101.198) by
 TY2PEPF0000AB83.mail.protection.outlook.com (10.167.253.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 07:47:32 +0000
Received: from gary-System-Product-Name (unknown [172.16.66.27])
	by smtprelay.cixcomputing.com (Postfix) with ESMTPSA id AD2DD427EFC0;
	Tue,  1 Dec 2026 15:47:30 +0800 (CST)
Date: Tue, 1 Dec 2026 15:47:29 +0800
From: Gary Yang <gary.yang@cixtech.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	fugang.duan@cixtech.com, Luo.Liu@cixtech.com,
	cix-kernel-upstream@cixtech.com, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
Message-ID: <aw57kYvrEl53XWqk@gary-System-Product-Name>
References: <20261201051629.3862739-1-gary.yang@cixtech.com>
 <20261201051629.3862739-2-gary.yang@cixtech.com>
 <16cdba69-e29c-44b0-a20a-ae7bb7060cbb@kernel.org>
 <aw5onCnHUMBH0ZFy@gary-System-Product-Name>
 <41286edf-0af9-45eb-98a5-f4fc7ce0ef7a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <41286edf-0af9-45eb-98a5-f4fc7ce0ef7a@kernel.org>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF0000AB83:EE_|TYUPR06MB6219:EE_
X-MS-Office365-Filtering-Correlation-Id: be64f835-5331-4cb6-ee14-08df4f7f5b62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|36860700016|7416014|376014|23010399003|1800799024|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: Tj5+YGQNnUru5kXeEYLDcp3fJJvp6R+IhLk4fHrWoikYnf6JvFQujenQH5Y8xNYFrWX7n6W4nL5j7gl4uqEP3c97vx7SMVMYrOgiLgBR0MFg37rTD17N4Zt/tBtpeMM2J9Dv/zFX0WNMP2M8WcMMQ/VtWXRtUCzHfcGn/bG4eUmY9IZsVwPDFl5yE1jCpTp5Xg/q3X8bXtFAk8uE03pkgVVxu9U8Kvk1yUIKhaaVwarjqz7NVxZ8FR4lNndl7jV2u/u0yOePlhCJNcDY6I4dDKvi6DHPLW0NkCKTicXovvFR1PCkvvcQlRJ1KlqWh53MPVcjEwpUQxcNkbO/1XLT30sxGS6Vfm3yuUYDO0CFc3V4KG8fF47sHzAJpbdU2uTIWgHXAGON1e5cr+z/bPf/teGaCZWBYak8mFhz51/gou6ab/eCLXKNjxpqpgBy8Z6fO/O1O4HM/BlpBNUNute1dCAQlE3TboPbWPwS3I5znyUD6lWZHQA7M7NEOV+UtFr5tCmsn3g/jECrWXwWOD/hgJKxIPGWVhRSQZS672UhmKOjqfwQbiMLNCYVRtR+0BcESbzy2JSgyb6SJX8K/jA+++TSPeVNWpaNUemUhemb6lkQMIAO8CTwY6HO09HniTV96WdPXkW/EIEfCzwtQIDvwar3zRCSwG6SQ1PvOWVrse0sIMJBfcGvB8DJpMZy/z1VcpsprOmLZkBwgcoOPRy9Pw==
X-Forefront-Antispam-Report: CIP:222.71.101.198;CTRY:CN;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtprelay.cixcomputing.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(7416014)(376014)(23010399003)(1800799024)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: cEvegElk2LWsI7xjwXqhbSr5P6clqnpl35764KWAKVgU2s5gWW9G3eIHnWbfp3VTZr1QMzU3h3qZEOlrAROXQi01yTGl7SbNch8yY6qWhRDkbbLpoA8rfkbGG5PIpdQKNtaPbtENyj3bRIkxwwImES+wIo507q7kC+2Z9hrlOPftfnA4Vobc9+WXfT9QTTxlFdOIkc52Xagd2ziD/1FL6J7hcz0Jd70Gfz8a4q4HgXr3qBUDj4XZxBrLk/xVvj5ZjuMIXak5y9pw0XFIxMzuI82/MEbgCib3k30nH1Gg+FuCFL9qlqtKqRUCHzFPloeSKcj7QOSs5DVeQqfmLRDeATVxU1AU0RGGhIgs5hEJngHZJpVWN79MMy4Pde4PJkqDZpAkQ2UegrmQoNI0+2CFKqaYBEYj2SeAJiO9BYU4nr0iQU0JzWqlbmIMSr1izvXn
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:47:32.0144
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be64f835-5331-4cb6-ee14-08df4f7f5b62
X-MS-Exchange-CrossTenant-Id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0409f77a-e53d-4d23-943e-ccade7cb4811;Ip=[222.71.101.198];Helo=[smtprelay.cixcomputing.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF0000AB83.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYUPR06MB6219
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_234748_148792_A10329DE 
X-CRM114-Status: GOOD (  16.96  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 08:26, Krzysztof Kozlowski wrote:

hi krzysztof:

I'm glad to see your reply.

> EXTERNAL EMAIL
> 
> On 01/12/2026 07:26, Gary Yang wrote:
> > On 2026-12-01 06:53, Krzysztof Kozlowski wrote:
> >
> > hi Krzysztof:
> >
> > I'm glad to see your comments!
> >
> >> EXTERNAL EMAIL
> >>
> >> On 01/12/2026 06:16, Gary Yang wrote:
> >>> Document the USB/DP combo PHY of the CIX Sky1 SoC. One PHY instance
> >>> provides one SuperSpeedPlus USB lane and up to four DisplayPort lanes of
> >>> a USB Type-C port; consumers select the part they need with a PHY type
> >>> cell, using PHY_TYPE_USB3 or PHY_TYPE_DP.
> >>>
> >>
> >> I was just reviewing v5 and then I see v6. slow down and allow people to
> >> review your code.
> >>
> >
> > Since sashiko was introduced, I’ve been unsure how to handle its comments
> > properly. I worry it will keep commenting indefinitely, but also that
> > ignoring its comments means my patches won’t get reviewed promptly. I’ve
> > read the sashiko docs but found no official kernel community guidance on this.
> > Please bear with me if I’ve done anything wrong, thanks.
> 
> You still should wait minimum 24h before postings.

OK, we will follow this rule. By the way, how should sashiko’s comments be handled 
at present? I’ve seen some people reply to the email directly, while others simply 
post a new version of the patch without comment. Does either approach affect how 
maintainers review the patchset? 

Any advice or guidance would be much appreciated. Thank you.

Best Regards
Gary
> 
> Best regards,
> Krzysztof

