Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4A6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Me6kPexh;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZFr3HGaS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PnoGqMs6R3a8ELrR37majz0vydK64p6o7QggD5nSjxg=; b=Me6kPexhoR08Wof540M8Wtn2zf
	6ShvKbbBmT4GUPiz3gQu3zCz2wZkvWn1xqldWo5+IuC7GDXSNhh3w7+lGQ8ywDS3ICeBfreat92dX
	9ob7+XnmIPRPg1uAHjvB1W8qzjwYUgAKq5SKIGed8/dHNmNCJRA0hY20rx9+IFhYXpi1sJcZ29KwB
	9XLFvdpZeyhrHA+lOfbRjl9fbUIubcBToUgCdjQ7+X5FZbCaqgFvO51OU+/bEi1VqBb/6phm/gKCK
	qiBBNZCgTZb4jqBD4uGvDZU1Ro+KsfbCUOfsMVyrF178GaA1xxV8Qdn19Fy867k0wxzBcQV4om8P8
	nieNhkSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxyd-00000009aMQ-2n0O;
	Tue, 08 Dec 2026 16:23:39 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxyZ-00000009aJh-3xbs
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:23:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hBOz0AUsaiHtaSm28U9/GYBBHYajjS69VDvy8Tybo3/dtq7PsnhZY9O6ldhhUoQClPAy1Fy4CBbdQcPS0ymGxtaUrn6r3tyiugEntZODqTVZ/tZ8VQGuIF0dlY+xHSRMSrtQxxDeqxy/YTFi9xX+sETKhVYtFzsj1nuabkUehgWi0WAUchDApEDe9EC8EAHpR9GDKLwqCQmePa4CHi9HExmALKihUq2d2vDZkxCg7H6Sfmo3rKjATz+gKpRiHuWarweRUunUxPD1Gj8r5XFRbSnibpue9aS2vogxSOLbU3VifDVqJo99v+0Rudv8My6+56tBsYVBzQRvBwbUfOAxGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PnoGqMs6R3a8ELrR37majz0vydK64p6o7QggD5nSjxg=;
 b=d9CXhyMZlNYdrx4vfCOmZkSkg0pYgM6ejqwUs6EcRCvTAHbr7GmiCj7C3FCtqZY+GKNL+xilS2OvQXe3vfK/hmAx6xlr9sDI8txrLnunbzzJSYQ9v5Su9GzvQzHy+fDaGl/GgPeoTBz98uKmU8Jr48WMXrJpkWzcoZSwocNqfKhf6sd6kB4ILjPR/apMewYU12zfHLlpwJ3F7ZaNt4td8Nlhfbmf6Vn8ZPW5GaL5NnCfYmHzm10Bf+Wc3ZcZmACfZt5f+7fLpWpY4RYAvcrYi+aatzSWfNwHfI2Gbf21Bi9+cEvmwsICDV6BThG74beaBljKyWz1K6hkRvFxBbRy3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PnoGqMs6R3a8ELrR37majz0vydK64p6o7QggD5nSjxg=;
 b=ZFr3HGaSlFAOkEnmxhkYtwyTfgdMZdQFNM1Su9rAQa7SxcRTnM7G05t9aizLWvl7DmDDPaIZL++JsN/a9fDEGy4LWmmf5IbX5bp7hCI4GgUjqQblUevclr0fjjUtDg6lBjfU4ccjm3WGUMk4lVBfqk3GvvpnGRoDfY++vILRCik+rgppLFYAVE/NhcXLxZWJISDEsjvhYyNyod1PtoBk6HNs1M8Zuke18qYDMI42IxBVQJ34atqmpT6BGLdTUTUmr5pI75P+7qFD2sFNnCXg/ystdgPMcA3t+CunWMa64i0YIwu6Oyze3k46vnPXXuhDVfdc3lyGtM72wasRJWJPZQ==
Received: from AS4PR09CA0013.eurprd09.prod.outlook.com (2603:10a6:20b:5e0::19)
 by VI0PR10MB9695.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:33a::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 16:23:30 +0000
Received: from AM2PEPF00070CF5.eurprd02.prod.outlook.com
 (2603:10a6:20b:5e0:cafe::67) by AS4PR09CA0013.outlook.office365.com
 (2603:10a6:20b:5e0::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 16:23:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM2PEPF00070CF5.mail.protection.outlook.com (10.167.242.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 16:23:30 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:24:36 +0100
Received: from localhost (10.252.23.33) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 8 Dec
 2026 17:23:25 +0100
From: Olivier Moysan <olivier.moysan@foss.st.com>
Subject: [PATCH v2 0/2] ASoC: stm32: spdifrx: Fix control capture error
 handling
Date: Tue, 8 Dec 2026 17:23:12 +0100
Message-ID: <20261208-upstream_spdifrx_patches-v2-0-a99668ea19f8@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPAuGGsC/42NQQqDMBBFryKzbiQJVG1XvUcRMcmkpqAJmSgW8
 e6N9gJdPnj//Q0Io0OCe7FBxMWR81MGeSlAD/30QuZMZpBcVkLyhs2BUsR+7CgYZ+PahT7pAYn
 drKprfdWVkRbyPES0bj3Tz/bHNKs36nT0DmNwlHz8nN+LOLw/bhbBOONKW2GEEtioh/VEJaVS+
 xHafd+/IOPLKtQAAAA=
X-Change-ID: 20261208-upstream_spdifrx_patches-9fb77c5c6d2f
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, Liam Girdwood
	<lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Jaroslav Kysela
	<perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Amelie Delaunay <amelie.delaunay@foss.st.com>, <phucduc.bui@gmail.com>
CC: olivier moysan <olivier.moysan@st.com>, <linux-sound@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, Olivier Moysan
	<olivier.moysan@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM2PEPF00070CF5:EE_|VI0PR10MB9695:EE_
X-MS-Office365-Filtering-Correlation-Id: b0be203e-2140-4dc5-2955-08df554798bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|18002099003|13003099007|10067099003|56012099006|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: YcOaOgMM7ie8Z9qY3pWA38XKm5CydwjWvsU8i198U81UdEEMYLq4vRzVS8ac9nGYakOoyNYk2oaSk/hy4Ww93ncOg5YTl1E+ArcA0p1ViTKbY3t9fCAZK23CEJ8D5sP+ULdI+1t9yvuZVzAeCPYTRI9tifIGVOKv8ScTh9Xomzq2nSkApLfjhBbxS2aLfWDcoq8R5z9AhEC8JtwHZCbYTZM2DhPZ5YL9WNqq358NcIH3wiY3TNynIe+lKTEEk64MVwQ4kCzWLGCcZ8304E9vei8gbr9K+9yrzYiUtDjklUibiBrVvZFAwgqfRlA3vH5whvnrHobu/dKewI8sIvTsishYPEOWECjJL5aXGu2B0xjMJwsz3Axu5IVdvpAEDHtO0qonmbsooSToGvVJGgN4SJZ2YJFdRagh3gBaSdW0C8I3FoX6X3hHun8Ga9ekBYSvJgixcMpB9W4YrhjrJADJc4nS7SjrTCy4rdK5xu6XH/GJwYtGDUvn3ITv17PwGaFPa2kxPJeZKoa+yThWiW84cjiSpERiHOTgoj/Xu7YrevmXvWgi6gR9CDhZyWzdda7NBCMkKgjlCmI3nhcvNZh50fPNvmu8DV5R5jmN+3mTU0N5rf5A9SN9up7jQSLqvqD4S/mO4UY37Xxgqr8hsQumUQ==
X-Forefront-Antispam-Report: CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(18002099003)(13003099007)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Vt1jFvsCUjp1bwLDy3gi0XR07GiZitCVzLZ/MekcEcazNCin56pVV1H7ou/JGRZhT1NoE2KIXizwZ9GBfKdS9FhEiNx9nOixsWxEJxc732WSbtvbE2mw7cvs/3mk6fHipL1Awse3H/jy9IwXALTbbDR5po5F833r6wXM7hgh09wY1beLhskZjf343+vs4+Do2ugqezjl7YceXi/gh2GL94CXQr4SrIcOCTzrvD/b8LMk23/pobE5CvTvDeHhu4bl80pJT1ErLjFdQxOLKvYcL0N4qwR5gQ12QoQwBTVUJWfmxkchjLurdc6wUKy0eIew8et71AtKikkeqdTbWCalHoJ3un5GQO3hAI3gMkmqd8Kj+TxtMJKPl9g3u0b40F5uIhMTCCuC8aLssDHUiBKPiTUkxqfPf78t0W5l7SvEq1nf9sW5jrLS+mArCACkPb5w
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:23:30.2661
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b0be203e-2140-4dc5-2955-08df554798bc
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: AM2PEPF00070CF5.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR10MB9695
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082336_019353_388D15F7 
X-CRM114-Status: UNSURE (   7.60  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two error paths in STM32 SPDIFRX control capture.

The first patch stops the control DMA transfer when setup fails after
it has been started.

The second balances the synchronization refcount when enabling sync
interrupts fails: take the reference before enabling interrupts and
release it through stm32_spdifrx_stop() on the error path.

Changes in v2:
- Fix sashiko issue "kclk disabled before DMA stop"

Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
---
Changes in v2:
- Link to v1: https://patch.msgid.link/20261208-upstream_spdifrx_patches-v1-0-0bcf1d1b1e8b@foss.st.com

To: Olivier Moysan <olivier.moysan@foss.st.com>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Maxime Coquelin <mcoquelin.stm32@gmail.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: olivier moysan <olivier.moysan@st.com>
Cc: linux-sound@vger.kernel.org
Cc: linux-stm32@st-md-mailman.stormreply.com
Cc: linux-arm-kernel@lists.infradead.org

---
Olivier Moysan (2):
      ASoC: stm32: spdifrx: Stop control DMA on setup errors
      ASoC: stm32: spdifrx: Balance refcount on control sync failure

 sound/soc/stm/stm32_spdifrx.c | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)
---
base-commit: 15f2bde65e4d6a9f7f8f9659bda8e07e7680c944
change-id: 20261208-upstream_spdifrx_patches-9fb77c5c6d2f

Best regards,
--  
Olivier Moysan <olivier.moysan@foss.st.com>


