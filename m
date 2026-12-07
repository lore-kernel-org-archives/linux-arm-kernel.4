Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A3E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:47:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dCV3XGtw;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KPPGm8fU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:CC:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1tOVQXKoYegtVK+7sawcAmh9XLZYGIWjG3sgn2jJsYY=; b=dCV3XGtwHzaz5OEPzTtfRZVnkn
	wroiIMlJnEqcDhVhXqV4jmYfNKOhVZ2Qjc7ZECuHC+vis4gDR0a0Xv0vCSN9N7N2cMrSDjIzUYBpt
	ueAfOBkfmk+oN4FZ9pxHDUMDUbPvSsnKl140SwlDlsXHQBFN7DIe/EwIGPt4+CBC1LFYCEPGJKzEL
	HyTRT9ki/4qgDDGWrGIHsw6MJYk+0ua6HGJL/pxphe2abwhnImvAOELpbR+if8tWCZ20aDpmr0a60
	dpxxYfrDituOtXzq5jOkqTBRYBDa9DSQFJHmKFtLQeUqLzjX94g2cxPiTiL6Md2b/JaDyu/JroFPt
	E5iZrHEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVJq-0000000594K-3WvM;
	Mon, 07 Dec 2026 09:47:38 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVJl-0000000590W-0vIz
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:47:34 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bjdMkgiBNuSHfIFopfgJc8tF7f+ZI2xxzOO2JAZbgXiwyAl0r+gE/wkSuuzvsU0FA79jtJAQTWpsAxxzQ6/ZclTCm3vefXQjsNiuokJHIxPlkHWm8wKhjyywy34BtpGlsCx8fzNk8m6r+PY2uQF2/wbJFaaK7s8DPqjwKqvEX44X4z34uixmaxu0W59J63lkRGalrQIGU9MEB9lX1Uu6+/PdgBMLDDVQk+2VXosCAUIeTy3bDgK/SAa2XynxPKkW3HBz5sav3J4LDmO438qi/sDjc0oHzhoPOh0E4npFx0zA3kxztLjz216BBM9XrnM72zeie3kNMRHDhmBZ08ggzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1tOVQXKoYegtVK+7sawcAmh9XLZYGIWjG3sgn2jJsYY=;
 b=Vv0TvOKJVdWpOB2JrBOWd1J5cjjPEFE5ZdosfDRRf46XNxLY14ei2sEWs8mgSMOOkimW4YO+bLlASm9z3FB6mJgOyaqP3Dzb0+8fVQ6NCmM1crFNNOYb4frO0nN4kr7WPG1rBMrlfKoij7ABsineRjtHrlGYrLXjH7Ok8MoktTuIyiCywq38AjsSaFyroWmH+k72IaSl+7TpzLjYagNkN79SDlKXG7aN/TADQl4JagGsEIOQF40h53Y0JEUxvKFlQrR3FexE0lhbIhRmyumDrPVwm44zUmQ8XcnTtoQxwZF/tRKTpYuEGxnAX4fsMdZEfHCdeH9dU/F/qRAdrvNd8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1tOVQXKoYegtVK+7sawcAmh9XLZYGIWjG3sgn2jJsYY=;
 b=KPPGm8fUnwmgxC9iHWhCoi5tThYewRn3ijymaM+c8D5K8qEt6tFoBy2G2h8XmSvBqA2GakH0WyGQTiWT8FuwVa7fQRsWE8aIqIGjDEztPUcnzyRGdhoIIALLLvXmeEC4InHh/1E0dToZ1hmLrkVntOiUuY/pQgrQ0MvbsBBaco7z5orT8UBK91b4h4Vt4YMrsoySxTNyi1cYQ6zA2wZnVgvw/7bAwTc2IchGxlpH65K8JP4sp5xx78FTi163dgfheCUxgBYIogB/pLZUi2qC7vN9kPt06b3atKbdQUtSpc3Qa+8vwpXuJjKecYC1ezp+m5gfc9AxEbxJxH5pW3Kxgw==
Received: from AS9P194CA0004.EURP194.PROD.OUTLOOK.COM (2603:10a6:20b:46d::32)
 by AS5PR10MB8219.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:680::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 09:47:22 +0000
Received: from AMS1EPF00000090.eurprd05.prod.outlook.com
 (2603:10a6:20b:46d:cafe::96) by AS9P194CA0004.outlook.office365.com
 (2603:10a6:20b:46d::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 09:47:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS1EPF00000090.mail.protection.outlook.com (10.167.242.87) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 09:47:21 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 10:48:30 +0100
Received: from gnbcxd0016.gnb.st.com.gnb.st.com (10.130.77.119) by
 STKDAG1NODE2.st.com (10.75.128.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 10:47:21 +0100
Date: Mon, 7 Dec 2026 10:47:13 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
To: Lee Jones <lee@kernel.org>
CC: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, Andi Shyti
	<andi.shyti@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Cedric Madianga
	<cedric.madianga@gmail.com>, =?iso-8859-1?Q?Cl=E9ment?= Le Goffic
	<clement.legoffic@foss.st.com>, <linux-i2c@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH 05/10] i2c: stm32f7: Prevent duplicate execution of
 stm32f7_i2c_dma_callback()
Message-ID: <axaAocaS5t_e3knU@gnbcxd0016.gnb.st.com.gnb.st.com>
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-6-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261203183214.1939736-6-lee@kernel.org>
X-Disclaimer: ce message est personnel / this message is private
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF00000090:EE_|AS5PR10MB8219:EE_
X-MS-Office365-Filtering-Correlation-Id: 5914176c-2313-4668-5b49-08df54471749
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|11063799006|5023799004|4143699003|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: asmSPcJFyaA/Uy4OfrhMfGkH/DnSZ7uprRygN/kKgWcJFGEtOkoyE9wef59NjLRQE7NB64ObZNDkcl6joaaNl6CF3fi62x/dIknnJtGmHM0oGASOdrznRhjOYOX5M8yQS9yzXIZ9+lssX0k8LUUWPUpqx3DaVRomexMNKF/6F95fubrC+xeEZ95PJNDEmzqR8wyxvisIhnu/X4Am41W4wpQljJRkkyRICqzFJuHuHkLl8fhw0QC987dXIoUQsKvk1y/msPlJqJ5vGkIGY7rlfwTZOnVYZkPvi5fXDx4PGY7M2oR7rVeoog8ygIoRMHeN7DHmHxsfVvv2GshokqWUlpWPRkgDqF6OTmXTr58wJAUMuQir/kMhOeIC9jdIlwPX4vzOI5x3I95AiXCAcqkMVqLy301yJJw69zXtG7y7bg7P5RbNxlIrdjWXYQvrMT0tHzyCzcSx0FoqrUGWjqFeEyhE3vAs0hgBw1i8SObvTF7MJXjNufpok9E5EFLV0CUE2OPdwRQTPjwlcuRVjW8I3z6De48Ix7Wu2ahKcmXbctdQ3fCbA96FJOkgzBk9p6nuK+lVsOBcE7a4IjF7VfmmAEzTkQDRALFyJTap81WU1TuaPT/H042PRW/PgFvBBCV4uwdBjWiiHRaaqBPs+BksaQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(5023799004)(4143699003)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: w6apPOG76i55+00u3L/1qIji6kPNJprEpHAd2oVerI5j/S9wt+l4fMl/t+/IpX6AfJvbTsMsyn++dnuK0VY4q5ADE+CC+QKw3V5yg37pWbJk86yM2dlyc/8Ikik27VFy8d4RlgzqamHe9KWgJrM125QJTmojSFw0SGQX47uKvlNjk1+qM2/Lq2b+qsrs04USniV3zi6OSlTu73/h8xdH0y1eFhYJbwqy7X46SDQcL7yRkmv1UKN8t2ShUoEsNV7vnwim8ilpGq5cAk1HmoNKaUiputxL4q8MhJNrokgpruRVcUHtUv01/Q4bjwTd+307QjXhYL2JrsYjmlbOMp4Q9wob9pVsMfyjA5nr9I5jL/j642WtcXbSXprA5VA2C8uDtbi1aN+mhxyia/cSlWrlyBk7q/4knZFoR+VlYR++ZiGttZJxke40ZAlYKeeAbRV8
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:47:21.9108
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5914176c-2313-4668-5b49-08df54471749
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AMS1EPF00000090.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR10MB8219
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014733_495258_4A52000D 
X-CRM114-Status: GOOD (  11.53  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for the patch.

On Thu, Dec 03, 2026 at 06:31:09PM +0000, Lee Jones wrote:
> stm32f7_i2c_dma_callback() can be invoked both by the DMA engine upon
> transfer completion and directly by the threaded IRQ handler on NACK,
> error, or timeout conditions.  When these race, dma_unmap_single() and
> i2c_put_dma_safe_msg_buf() execute twice on the same buffer, causing
> double DMA unmap and double free.
> 
> Guard stm32f7_i2c_dma_callback() with an atomic dma_cleanup_pending
> flag so cleanup runs at most once per prepared DMA transfer, and route
> threaded IRQ error/timeout paths through a helper that calls
> dmaengine_terminate_sync() first so any in-flight DMA callback has
> completed before proceeding or advancing to the next message.
> 
> Fixes: 6aae87fe7f18 ("i2c: stm32f7: unmap DMA mapped buffer")
> Closes: https://sashiko.dev/#/bug/linux-ec58601d-83aa-4888-8bad-aa0356a7ae85
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/i2c/busses/i2c-stm32f7.c | 35 +++++++++++++++++++++++++-------
>  1 file changed, 28 insertions(+), 7 deletions(-)

Reviewed-by: Alain Volmat <alain.volmat@foss.st.com>

Regards,
Alain

