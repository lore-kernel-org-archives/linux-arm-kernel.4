Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D56B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0CsSJba3;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=hT0YQYIU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:CC:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9KFGj/N55TEPASKApFWx+UZYkWhJxA521T7y1ASV3OI=; b=0CsSJba37nstu1jwq6bilFbfOZ
	djv86LbrbsmnKgNSWvPmw2WX8k4GBlc8QFaAikv1Y8BTA6XjHg9c8yfOmCbvped9KTIDIx2+hMdvS
	QJCZpBlKSXHo/8AlDRGEFPnblP5Y4j5eEnpiJAz6rx3/1HEM0qiAQBwmkuZP3iWA2dBzJWxCX0hPM
	yMcLFw6+uAy/gwiEXZflQKp5PFHsIV+4Huu+RcqFD4gZ4v/V/vGMCwcd+jBDx6AMcsx/0XmPsEIkT
	4FD3teMX6DVRYn6kWiPyP7gnZ2etBvco+YOy+edXdyi4Ux2asQoa6MMt/f0lE/siTDaxratUzlBbV
	FtMSrN6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEJe-0000000BSak-0Hbu;
	Wed, 09 Dec 2026 09:50:26 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEJB-0000000BSI5-11Ew
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:50:20 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HIfVkZ37jUbczkttAWdJMZIrOPeJyUybKPTwXYnaIPvBTKPYXrGEY0cgiyodPEYwBvKEN+NobQ8UtlMt0BahuTO8aoT8R7rpPg6OA0t9zS0sZ0sF3TW7J7tVpQqzQT5/kBYj+RrLFT6lTuqVTfrX6uTJrSkxuKbRPWxYl80FI+0uRQ2dmPKNuSD/6zm/429IAN2pTs7Ypr/68vjE+TzgiIdlukoX4hfiHuQb3ftU1TcFpo34E3J/y2+DzVvFtvsFc652HF+Sx9j9w6E5y/EGUUimeRSLypG77AVYKMMRv3/usYAo8zg6YBRjUVdoArOc2g2RV0GYw1LkaSyTWBKMwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9KFGj/N55TEPASKApFWx+UZYkWhJxA521T7y1ASV3OI=;
 b=ngkciSzgOocUggw44l3znXr2HhhWqRYY2PyOUadbMVvod+xJg/sVwE90z+34vjXCYiVeLc2TyQfL2VXgK/5xq5hoEF5oIHjh5nn8AoIk3O9UoZw2UM26gfPQ2vnzW9dsyoy7f+cVKve28zf1lUgOI5xNOopKGoZvhsIC7uFax7FGmxJyb0AU2ymJC+VsNIqHUWYmKBoZYsPUH5IdTnyfpkIjr1e/04s1UYsv/sdIIQu5hzXrXb9Ox81a+Bz9euij9gm2h82tICU0Jsfsogvi+JyDUCFj3SfetsDZ3Y0B5ZKYxkcC3HOoN7xrWUItl7EV2sW5qp+gHcQXW/Qxo2Nx6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9KFGj/N55TEPASKApFWx+UZYkWhJxA521T7y1ASV3OI=;
 b=hT0YQYIUSzDMxnSutYK0d1GZfJ+uy4Cy4sXfB+LWMkPp0cLkUHBqZE5SMY0clfv0k2Z/gVO9jq6Ih0Dhhx7G2h4YP+Ywo7ZtjtOUKtuLPtyUF6vJ3mGnXKRBO0jWfyT6kFztlBYvqRFWkHs2W7dgEdyr3oI6zL/l/zKujXBp9phoI0wI8NIt5NZyZ6ToBaS/KUKjvNGxACfwzqicg6uVLbjm3/EoWOEVlRH/PLvU9yCWzjsHgJOYnGuNDHLnbECb7avHFmuARI5YbiN5eAcftNI6nKrN5sosAR1a5sxdgo10MFNhwlAXmgXB22kjWAhhIM1vHDKTMwhKhKD+XL2BRA==
Received: from DUZPR01CA0238.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::9) by DU4PR10MB9046.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:563::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 09:49:25 +0000
Received: from DB1PEPF000509ED.eurprd03.prod.outlook.com
 (2603:10a6:10:4b5:cafe::99) by DUZPR01CA0238.outlook.office365.com
 (2603:10a6:10:4b5::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 09:49:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 DB1PEPF000509ED.mail.protection.outlook.com (10.167.242.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 09:49:24 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 10:50:44 +0100
Received: from gnbcxd0016.gnb.st.com.gnb.st.com (10.130.77.119) by
 STKDAG1NODE2.st.com (10.75.128.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 10:49:20 +0100
Date: Wed, 9 Dec 2026 10:49:13 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
To: Lee Jones <lee@kernel.org>
CC: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, Andi Shyti
	<andi.shyti@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Enrico Zanda
	<e.zanda1@gmail.com>, Cedric Madianga <cedric.madianga@gmail.com>,
	=?iso-8859-1?Q?Cl=E9ment?= Le Goffic <clement.legoffic@foss.st.com>,
	<linux-i2c@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH v2 4/9] i2c: stm32f7: Prevent duplicate execution of
 stm32f7_i2c_dma_callback()
Message-ID: <axkkC4EAPnZCUzq0@gnbcxd0016.gnb.st.com.gnb.st.com>
References: <20261208163248.1658285-1-lee@kernel.org>
 <20261208163248.1658285-5-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261208163248.1658285-5-lee@kernel.org>
X-Disclaimer: ce message est personnel / this message is private
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509ED:EE_|DU4PR10MB9046:EE_
X-MS-Office365-Filtering-Correlation-Id: e34f82e8-23c6-4d15-9da9-08df55d9b571
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|7416014|36860700016|5023799004|4143699003|11063799006|6133799003|18002099003|22082099003|10067099003|261026121527099003|56012099006|261021121427099003|261028144727099003|261009223027099003|261021123027099003|261022105027099003|261026140227099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: /fqYW7sFzjQuEkIsg66bKfdkqUGZ5TFBqYtHrIrqq/M7KnPgebHab8nY5Rb3RzSWaOxquQnzshVt7C2vPLfjVN8WOsOb/pC/JmK1Puu98Zd3OmDQKc4h9T7MjEW9M5TKdESNzfUMYXOGGOUPKKzSw8jaiyegjX7tbMEojUAYrF6PEM9xsYyrSwJjwjKHLn2l4S9CnfI8k5pyj7GXOdKuFUmQgvSbYHJNwFXbybcwMN9SQqkw11AdUDPfueVCQ+CRn32yiDmvRb5SukzIQojOiOUpU2jWnrfHSt3fcdZV9Wy1hj4+6nATnt7RiOtYJexZqnWH2x5uBu1oYvZ9YJmrsvJk0pHYFC28YftepgvcJg223S4IenvzbC3F0AV3hbRwx9Pf+aIncFTwxlzPUYDSQm1H4OA2VRVG5h5Ue8EgXYc7EXsZ2om/jEtMofCVC6Ajbmo5jWxc8hHQupS1uvUIgcVTsMOUuDJ1hWef05Q534OnKQ/Px/UkDvp3b5BnCqrmWgatOP48EpBj0DG2bWxXZu3fMOKvo6hIhP6oflbJj6d5qT5Z7ELWmRNVAVLsCrnexrCKgOG0ztXHEOfTadz/xSnWt0bPfI59yCFf74wuUz215Hhn1dNb0KM1eVpvpzXWFyksyuwekEKXEUmeDsAxdA==
X-Forefront-Antispam-Report: CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(7416014)(36860700016)(5023799004)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(10067099003)(261026121527099003)(56012099006)(261021121427099003)(261028144727099003)(261009223027099003)(261021123027099003)(261022105027099003)(261026140227099003)(261022075727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yXhPghJjGUy8/eaca9MLgPoHqR3q5OK85JP8fdM0ceaVvrjTUbFLu5WR7Eybpjf3ItlGs+31cDf6Z1hY1/p25icrTeeSCELTpYMYA3JfcukNNPlezHidxzYNt6fheHTSGJdvNo6guxL3yZK3gNuNJAwIIEaWcfpTAKHRB6eQucRkwN8w5EL0/kD2XbqGI5G6knLXiUaTpMQnng3Dql/dtahjWBBUSs9qwjYGrsUayHYVmGZJL1wfptA076wUWTAKlHxvL2d+8DG5cHBOPkEdRv5ee/WTDVgtWg75feJWR2Ox0cTXL7HeqyZXYFq+dYuJ45iJGSoWoODLXhlmBN3NuU5QBy9W5L3Wasfn1fb1b+qmk4ttzOjJEveTHk2TH6mowp0z1Tjed1WYQT9VyaQGjnHZixbpp/qU3Ims8Yyp7tdXyv/nrTDkTFsNzLMoVOo0
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:49:24.9050
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e34f82e8-23c6-4d15-9da9-08df55d9b571
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509ED.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB9046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_014957_331551_4486D24F 
X-CRM114-Status: GOOD (  15.02  )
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

thanks for the update.

On Tue, Dec 08, 2026 at 04:31:47PM +0000, Lee Jones wrote:
> stm32f7_i2c_dma_callback() can be invoked both by the DMA engine upon
> transfer completion and directly by the threaded event or error IRQ
> handlers on NACK, error, or timeout conditions.  When these race,
> dma_unmap_single() and i2c_put_dma_safe_msg_buf() execute twice on the
> same buffer, causing double DMA unmap and double free.
> 
> Guard stm32f7_i2c_dma_callback() with an atomic dma_cleanup_pending
> flag so cleanup runs at most once per prepared DMA transfer, signal
> completion with complete_all(), and route threaded IRQ error/timeout
> paths through stm32f7_i2c_dma_abort(), which terminates the DMA
> channel, runs cleanup if still pending, and waits on dma->dma_complete
> so a sibling IRQ thread cannot complete the transfer while another
> thread is still unmapping or freeing the buffer.  On a DMA completion
> timeout in stm32f7_i2c_isr_event_thread(), also set f7_msg->stop = true
> so multi-message transfers terminate cleanly rather than continuing to
> the next message and overwriting f7_msg->result.
> 
> Fixes: 6aae87fe7f18 ("i2c: stm32f7: unmap DMA mapped buffer")
> Closes: https://sashiko.dev/#/bug/linux-ec58601d-83aa-4888-8bad-aa0356a7ae85
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> 
> v1 => v2:
>  - Signal completion with complete_all() and wait with bounded wait_for_completion_timeout(..., HZ) in stm32f7_i2c_dma_abort() to close the dual-IRQ thread race
>  - Document setting f7_msg->stop = true on DMA completion timeout in stm32f7_i2c_isr_event_thread()
>  - Drop Alain Volmat's v1 Reviewed-by tag following the synchronisation change
> 
>  drivers/i2c/busses/i2c-stm32f7.c | 38 +++++++++++++++++++++++++-------
>  1 file changed, 30 insertions(+), 8 deletions(-)

Reviewed-by: Alain Volmat <alain.volmat@foss.st.com>

Regards,
Alain

