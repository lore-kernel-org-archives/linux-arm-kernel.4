Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16ED2606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ksWB5mx9;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Dd6TFzW6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:CC:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZRXwxzvKNt0Ld337oVLEnENkUBpPdyJ0PIPjEoRZqW0=; b=ksWB5mx9MZfpDf
	Ofog0o9RwhI8oUm0uSQZ+CMxZZjthhnLdzEgrnacHuhVwwig1hbyfAJgcq3qUjpqdYWmVIn5UxR2b
	UnB8gCvKV7Kfm9ZwuWpEVRFzLJPwy4KJRX3m1BOiCsWLN7CIQLolZiBMBKUF02DOdTxb4pgjEiv4E
	3RiVSwzMyCFl85r6GziQieWwyodnp4PMeHIixR2SrunL2g4ibni1qxe0FXqpsQeCwKF5nCW+w0o3F
	JlZAa2xdG8HSMW0jfb8BKrQ+THEwK6Za6gDwebIo6BbYc6w4psDphWHO6AI65hFgDbY0c/VkaDaU+
	aDwXq7EtTSBUaIBqAiVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8JV-0000000F3YG-3IY3;
	Thu, 03 Dec 2026 15:01:37 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8JS-0000000F3X3-2A8b
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 15:01:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ufE0R4GBty/o92Lc6rzwVzEFLFzs/91SzbXkjrz5KIOmwmuSGTacsNtFv5ly1sF1NxcvbqGoSnX3/Llaizj5GfRwFLtEzWA2KytH857rTKe+5JnOmdGfxbo9EeF1DmkqCgS0dO0i6wDKeSpK6K/AXyLJEJqUFrh102wOIcM2IG6AXo9AhWvjUJsQXoo+4QdICR2RApgLgcphbirrJYhXSPd3jSRxQo18lY1mGgrisIvb2QJXj+P069JHYr1KbmaNnSPS166tgKr8YHbeTnEnn3/Hb6skkOB1txznL/lQshK8GqTHKeIZtc+o1R5yNMvzaMRp/cC2wELCfvRDwxsbKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZRXwxzvKNt0Ld337oVLEnENkUBpPdyJ0PIPjEoRZqW0=;
 b=GfauzNZ4zU7fdf+tOqeeXBdvNtjCdUCQ5skapvnmTpFRJkNYc8ivA5HUCym2qS9sWFq2cW4kevb3Lq5p9d4btj92LglRjEWf6fyCZI9JPP/j4LrQhArVUVLfZCj+a5uc/ius+Xd/xsHL6Z+l9ntFcAqAi24jKQsphHvcWuwWJGRAZFig237UZ75QtmcakW04zCYKkphZPl8o2VCMisvRWVQquYfDXv/GI7S0N6sj8AhcEJ6doak8n1j3aChWWPWgIZzsREWO7csw/4+gQoOybZfz10BY4nR9sCpfxEaDpA4wjN2CkWWw8xwUeaeK/FHTUxHdzqDrwzcpISZ6od3A/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZRXwxzvKNt0Ld337oVLEnENkUBpPdyJ0PIPjEoRZqW0=;
 b=Dd6TFzW6WhKRP8aChzDGrqFJvkTPyMiav3PJbnEBxv/sOwPm4B2Wkg10byMSOpZ3jEn8iIVHavFbmgyK+RY7324j/JAptrNDdaK1V1LaERVxvb1bz58fsJEW2oKcXDLCiKZ96gk08vBVf8dTcPFuSI/gH04skbgcMGuAgbAjZpmJ/ZAtQIVKbiljgkY2t2yRtsAhgbMZzRX82EFKj+JvagY9DASiIfdQr7jK5q+zcV4VDHNPkvN0ZK/XEOrBO+P/uFyTz6HFpYqZndt+DVpOqL4HrHdPoFaZwmTqFBYly+y1i+bmJuqSG/PD5Ej1uiFrn3+Jzw0h5KJ14bY3IUpukA==
Received: from DB8PR04CA0024.eurprd04.prod.outlook.com (2603:10a6:10:110::34)
 by DU6PR10MB527600.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:50c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 15:01:27 +0000
Received: from MAD0EPF000008BA.eurprd04.prod.outlook.com
 (2603:10a6:10:110:cafe::92) by DB8PR04CA0024.outlook.office365.com
 (2603:10a6:10:110::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 15:01:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008BA.mail.protection.outlook.com (10.167.241.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Thu, 3 Dec 2026 15:01:24 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 16:02:43 +0100
Received: from [10.48.86.79] (10.48.86.79) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 16:01:22 +0100
Message-ID: <8c4b4806-1b6e-4e28-a40f-3d1aecbf55f1@foss.st.com>
Date: Thu, 3 Dec 2026 16:01:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/15] iio: adc: stm32: add support for stm32mp23 and
 stm32mp25
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>, Jonathan Cameron
	<jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
	=?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko
	<andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>
CC: Joshua Crofts <joshua.crofts1@gmail.com>, Marek Vasut
	<marex@nabladev.com>, <linux-iio@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>, Conor
 Dooley <conor.dooley@microchip.com>, Cheick Traore
	<cheick.traore-ext@st.com>, Olivier Moysan <olivier.moysan@foss.st.com>,
	Patrice Chotard <patrice.chotard@foss.st.com>, Cheick Traore
	<cheick.traore@foss.st.com>
References: <20261006-adc-stm32mp25-v1-v4-0-d31ec75aecf3@foss.st.com>
Content-Language: en-US
From: Alexandre TORGUE <alexandre.torgue@foss.st.com>
In-Reply-To: <20261006-adc-stm32mp25-v1-v4-0-d31ec75aecf3@foss.st.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008BA:EE_|DU6PR10MB527600:EE_
X-MS-Office365-Filtering-Correlation-Id: 61df764f-3db2-4efc-c80d-08df514e4ca8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|7416014|36860700016|1800799024|376014|82310400026|10067099003|56012099006|261021121427099003|261009223027099003|261026121527099003|261102123227099003|22082099003|18002099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: sbTvZv4gqpPmUkYGzajyFS5tIiUMhR1VYHT7hu3XHcyFG/uXu3QeKjmKBLIAKesM+UjOvHwxTiFF0aa+8oLlOmWY3gb5TwSTkdvisi8DxKMJjPGC2DIfqqnuUphW2MlT8HUW7dzilukIywY2/IATPrN6rdibSl05uLK0XyZTHLrXtmEIFscUPsJgY4WGkSZYUB5ceq43Gq5APMatYnbBNuWx9xa66g9lNR+hG8pFheWT0HaC/mCssn5LW6bcRiB+ZqaziSFY2NXi+Qrvw1zLii0K8wZkiC/D9r1GEdKpbCeOe7k/putE/0WEmppPTpiBFwN99wMF0Ivzn//Pj6SDIPu5SNDqcY3J5r53dLFqC0rCKK4ImNYyoU5729+B0VcryPxXun/1h05cImAMO/UbpFgNuWmktO0pG2H3jLtzzekgnCfv4jP91vsqD/KNkzFyHMldDxeNOCooTeE3sL2m7Qyq5LVdYEqzbwYCwVySMYYMz5cNTVpeNS/5B58Fq4cpj/m7G6vxAVpfz5/HcIdMUb+nQkih/cmY8ZK8QUbw2nEgxASkW1EOs7jOLRPn5U0jGGzTwwmFQhiAucsm+wy8hMAhUuFroCby4zk1UhGnxrDEMRDYZBoc6lw6gD84NMbQwiapuvHhRRMJzbbhHt9iVA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(36860700016)(1800799024)(376014)(82310400026)(10067099003)(56012099006)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: hxuEmAYHoZlToGbG9kS2HWyYHHVm/KfPS4ItUQFZcEcCSZ2lWN1BXM2aqqA9r8MXB6GRUPOYXblyTHVQUuRlUgx1pXfwWHdnbFTlCG6Gt/8jYkwrP4O4LR5ut0OI7eZD8PKSoEdHlxkqBDfITqtk5GyRFlSEYjOCQgSdz5o+IOvHVLNIfdQ3JCIF2CKiCp9Y//TGbriyoUQnNA/hHrxIqAv1RMW6H+p0HMWsP966mTSTvBM3ATKKb3SBU5gyxpyfZd7sIXIMMZSqbkKlXTUuIW/czPoHAdPHQ+oCANhYUSRbpk64dvk8ScxCLPi82bLDVFmWLsnn4NAoY5QddMvqz6mDC3LM8r4B0JO5/s8lvqPps1lrAWLtqTb8QVRDf9MnjWShIZAWrwe8qcMco8Gzh59N8Ge0rB7xRdlTSg7E7/ji69kErAmjFfEZ4Usfegw4
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:01:24.4256
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 61df764f-3db2-4efc-c80d-08df514e4ca8
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008BA.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU6PR10MB527600
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_070134_562663_5EB96A8C 
X-CRM114-Status: GOOD (  12.63  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi fabrice

On 10/6/26 09:57, Fabrice Gasnier wrote:
> Add support for STM32MP23 and STM32MP25 Analog to Digital Converter.
> It's a variant of other supported STM32MP ADCs. Add the DT bindings,
> driver, SOC DTS and an example on stm32mp257f-ev1 board.
> 
> Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
> ---
> Changes in v4:
> - Improve differential calibration routine since Sashiko comments
> - Use mV SI unit as advised by Joshua
> - Use const array or structs as advised by Joshua and Sashiko
> - Add collected Acks or Rb from Conor and Joshua
> - Link to v3: https://patch.msgid.link/20260930-adc-stm32mp25-v1-v3-0-406834430d72@foss.st.com
> 
> Changes in v3:
> - Refactor the calibration routines since Andy comments
> - Style cleanup since Andy comments (added one precursor patch)
> - Adopt field_prep as advised by Jonathan on patch 2
> - Rebased on additional fix that has been applied separately
>    ("iio: adc: stm32: fix minimum sampling time values")
> - Link to v2: https://patch.msgid.link/20260923-adc-stm32mp25-v1-v2-0-46bc019537c6@foss.st.com
> 
> Changes in v2:
> - dt-bindings: updates since discussion with Jonathan. Drop fallback
>    compatible and "st,adc-trigger-sel".
> - driver: address Jonathan and Andy comments and overall:
>    - Split into several pieces to prepare the infrastructure without
>      functional change
>    - Add stm32mp23/25 support
>    - Then add vddgpu feature.
> - Rebased on top of fixes sent separately, since pre-existing issues have
>    been reported by Sashiko on v1.
>    https://patch.msgid.link/20260916-adc-fix-intchan-v1-v3-1-b5f05b86bc60@foss.st.com
>    https://patch.msgid.link/20260916-adc-fix-div0-v3-1-bedf027a6e7e@foss.st.com
> - Link to v1: https://patch.msgid.link/20260911-adc-stm32mp25-v1-v1-0-cef26eecdef2@foss.st.com
> 
> ---

...

As IIO&dt-bindings patches have been merged, I applied DT patches on stm32-next.

regards
alex


