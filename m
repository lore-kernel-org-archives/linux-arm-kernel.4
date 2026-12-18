Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD52B606A6A1
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 03:05:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ai9qw7+t;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=HSQK6ZVT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l+fS9M8c++zEsvBc36JLFzPb3uDv6t9Glnc16maDOaE=; b=Ai9qw7+toCgUlF
	5b04TgbYex0W2H0MJ6Y9+OvpQmID+hZ0PZ0UygrObtiK+KucnD7MBjaqe7hm3bCqTQbxfG2jgiVzT
	URttlN8uF9U52CUE/5coylQMaQ2ftqWfoX5O2oAcQYPTkaT99NSKOnM2prm3C7ATGfySB2mU7N43l
	ebRXjdEUFnYCsJSiFq1qXCV+qh5CNZyGpPiIjIxZfcN0u5pSdi60f8zRd3ZjaIJLwxbERTtAfHj9s
	EOv7lgzVjcbb8BZeAVngr/sFe+982EvyHhXXihEMHpjw+15FrhrWX3OKm6A7zRqfBaGv+b4jjPnSJ
	uxsCCaXn+OCMApgjybIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOHU-000000015XO-2kYJ;
	Fri, 18 Dec 2026 03:05:16 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOH5-000000015H5-1JQZ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 03:04:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vpd2DA8tcZSW+ftcBEQvfTB1qYmlYRUYLMFonWUBz7M8Yxng8qhCam/vPYCq5YoEJvPE6eGHcYF/94aAsyyjafi5YmI58r7TBFfQ/HbTxW7Q41GAzDX+aWd3jm8cVIj8ut0PwzQe59iUx50ugN1jB4tHlRJVIKKO2q2uGkhm8cLc2JYtAK9lLsP3+1JOrYYHJXmnZ5tTnOGB8YPAL9s52KsnhovBgCgFq9uOwtuBBL23tlmOahYKLD8I5b6KxfKdAjMfNt0ZW/SESBEgb3/aky+3fPwubJdsFTQK8Ds98tYvnQ6ZjKT/uEp1Ooh4Kq5W7I0pkhXDjlUhbvANvrd9SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l+fS9M8c++zEsvBc36JLFzPb3uDv6t9Glnc16maDOaE=;
 b=Tr6U+NtLBc8upxsW5y4avfjYp0s3q5iuMhXoA7HUlb23GgVm6ExpftP7suR0LSiSRj1D2yF/DuvRWj7Gfsye5wN6XLIJ0sR/1ggBMdjdhhIfrrOgXHEKJQ5sXjv3Fp+pJmVgxhlnG4UdDbOnQNNVh6abXamnD9i+Tt/VFapWqYxIitJl75P/KiVyR4XzjsLGaSFbmPa8E0ah59ghp0Jo9/fyQKF+rH2VJ4CwDNYOrBNb1vQ/sNprDhruWN2yMCtpxVloAWOdlQZObuyQto2xAKSqj06tGnXV8paL5nXNJwKxnn65VsSfsicgbZcKxQV+JDfCEiXvj2KDX8UwfVf35Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l+fS9M8c++zEsvBc36JLFzPb3uDv6t9Glnc16maDOaE=;
 b=HSQK6ZVTYpoaECBAJCWO/gq2OAk65D4XlFxBuFYURJrmHM+baflLFli+d2QTkoubbzzdI7mvXZDwHj2Vq4usuP/NGXf62lHMI0oIOx01DbG7GOofxzjBPPGcZ6usl0I/3tnDKJCRC8wbGNlVSiggKqb6F2IyoL4kYYLhazlkGID2m/AZDxX29SvqWsFtTenMHJGCg2sqe8omdlU+2S7vajEMRcDElYKDp9zcHFTrNTkR3AiJMCeWc1IONOkvWTOg4pXxrflg381EchPFhGOIGkcHkz8k+xYj3gHk/gCYRjR/Fe0SGkIQclsl4WeAmcKEIzUihd1QBSQQDw7L8fPU1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by GV1PR04MB420767.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:04:43 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:04:43 +0000
From: wei.fang@oss.nxp.com
To: xiaoning.wang@nxp.com,
	claudiu.manoil@nxp.com,
	vladimir.oltean@nxp.com,
	andrew@lunn.ch,
	olteanv@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	chleroy@kernel.org,
	richardcochran@gmail.com,
	andrew+netdev@lunn.ch
Cc: wei.fang@nxp.com,
	imx@lists.linux.dev,
	netdev@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v5 net-next 10/14] net: enetc: add kernel-doc for ntmp_delete_entry_by_id()
Date: Fri, 18 Dec 2026 11:08:37 +0800
Message-Id: <20261218030841.2664848-11-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
References: <20261218030841.2664848-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0034.APCP153.PROD.OUTLOOK.COM (2603:1096:4:c7::21)
 To VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|GV1PR04MB420767:EE_
X-MS-PublicTrafficType: Email
client-request-id: 90869922-db42-4f5d-a541-9610b6beb518
request-id: 983e6bed-7a65-40ec-f2e0-08df5cb3aa32
X-MS-Office365-Filtering-Correlation-Id: 983e6bed-7a65-40ec-f2e0-08df5cb3aa32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|19092799006|18002099003|22082099003|921020|10067099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: l/tYnjBxnY3u9iSZznOBz8hYwNmPfawcPdlvrIz7MQ9xPPFtgTuzpdNr4bF/NjeY45lNscQwvj9Vb1YqInMjZtoqKvbF65TFy46obZcpd7FrgVNKw67qF2qliLXFt+XyIa7ISN/AepTt+7ZfPykLyyIAN/Oa2pnwutOaXgAAfPfmSoIV54Ln9Nb7ePCsF0F1D7iK5oRJYNU6QrSzzUuchZcagTMHf/X2yZ+RixATUy7cKmcvAe6Ne4s7v4cikFwGvKjGuxg7lryclIDrvX6lbrK80vWOzHC3wHz5GN8Ho9J2a8HZj5o8icnC/HaIVxuf5tDXEdt2Cs9qddxV6v9Z9mGIw7jBbsprpuODlAujqBJ/0D4ZAr8yCKcM8XYEyboDJ4lcFcpJxvbHe1hiHXdi35syOqee4ErXInESHFd0UByTYBtNVuwtWvQfhbJA3iZqfBM5OStAJv6f0iY+bpPt9luLagqGtLwLS+hV9jg1mnSCDk5I3SLh3bXY4dmoVXiGi5hr2gBIcfAU9quTthDVTZLmES0A3QYIOyKlHtWWHrmBpESC7M4ijozLrS/VpUvZoFWs8Xb/oPIP/drRDjNjpjej/w3NhLxyfNlR2FLBdGrtY6AmiJ97CJX64+Ho2Qs8D0IVOL06bv3ivOC3xzKwU1rvNAQFQHHx4RgvVP6e1pzuZSZRk1XNgPI4S07eJUP3lWv2Il2tZw+Tyxb3ba8gCw==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(19092799006)(18002099003)(22082099003)(921020)(10067099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?u9JhJY4wOOShO/ufbzbFNecSXjw/zYzi5MmjvLMUzpI+nUVAWO5YM6FPqpJr?=
 =?us-ascii?Q?f/SsPxFleHHa3BUBGDlAdrEdqNhsXvhOCQnYumYQUYG+4jgv3nKMXyGx2q92?=
 =?us-ascii?Q?m6JphHxAacuWIAER13wrDTvcLDi5RM/LAip40BGfjZ6BJDFrY2x8WkkgtPsw?=
 =?us-ascii?Q?cmzfs+nqIETBeANIo1F9lIyAEW7cakGtDwrSXPQS6eAcrP5WN+L5BR5835R7?=
 =?us-ascii?Q?+rHKEWhhFa+NtWoctmoxJoGAQ/Xf/E0RkTTpeVg0SLyeh36SHV5CQfivcrGG?=
 =?us-ascii?Q?/vcSQp5dWruNnlcFXyajcOcZmPimbKJUb0gbzEjebMl8QEU2EvdrZRGJcQpu?=
 =?us-ascii?Q?ScASi5nIbfqVo4a6H9X9QQImwPrCxiB4XCRgHr0HvJgqGiOAwwBxeF3XgkeH?=
 =?us-ascii?Q?+i3Xo32fYSOWacUy/Pepy/TkLCcnGDyp/dIaql1BeGZDlNfhXpgHp3Kf2wMN?=
 =?us-ascii?Q?WWBM/5Abpxa/25MbVb5AvCZD+fL491D4AQBpfqWMbaXPH05S6Psuh73tTCQo?=
 =?us-ascii?Q?y+Cn+gLRcwQF8h6ZS5uSTqvRFo2todjUm8O8eKiX6JCYwL/QyRP3SxGS1zb1?=
 =?us-ascii?Q?KhUtblp6do6MIk0bueGzeHjBDRDEwZZwlDJM43ArkDFd/ZBQA/CYbzvceHfo?=
 =?us-ascii?Q?wq/VjyvZtOvpFoDQINVV00uBZUW2qKb/cV6KdQ5STCU3dbZn++qp0q9cHOQ+?=
 =?us-ascii?Q?xTGjQXTvEPewCEsxdI6JJncsazRsZprGhiwTm7B2HKYuS0cQQfd+BaQs82LI?=
 =?us-ascii?Q?DZVfh55cUoasWiL0I2MeG4BuMmf983p7NP+FY5yv8XrnQw0cGOFdzas0Uuly?=
 =?us-ascii?Q?ObBgCmc3xv/IZiCzsJpTMVg0twJpLlqMVbkUei/FjDLX1pcOQr+eJsZgmy0C?=
 =?us-ascii?Q?f8t+tB8A6iwyvNY9+CYCfW5ysVUz9oDYwjPlpa03kOnUSPvIufPJ8Sm31yRP?=
 =?us-ascii?Q?mH5Jr8gvcDjS84Ycb1bEQjwzqVu7E12wjDQmqZTzXfZBD3O0IHzd6vgm0Es2?=
 =?us-ascii?Q?zrLRE7WJ+Mrd68FsCl762yji+nLzqI6kyEXig8TALyrWO87u08+QSmniJP5L?=
 =?us-ascii?Q?n0XE57MDo/EOXwlBqTSKHr/l7Cq6Na+hTuLg7mD7bNIU6fTY1T9x8MrJps/X?=
 =?us-ascii?Q?d9SMEnJuDnvMw5py8gMg8dzUZFf6mNH38HNoa9F2WwYLfbCSvQttfwrIDg75?=
 =?us-ascii?Q?2Ek+BnAYhNkNCGY7pwh/RviJ/ogdkKJdx+etEKQ/utSEXbzilXp2XQI818VP?=
 =?us-ascii?Q?q7xoFMfYgoz7f5RGmfV0Lw31SYFQgGrIWxYSk639N0/PKZrq17qeAIBzgHLq?=
 =?us-ascii?Q?JG+tD7Aa3X4VamgcBhBrHQvSaXVvTuT8lYESEolzhEFglVdLD5PdNwgcCLkT?=
 =?us-ascii?Q?edpqbCLyN8KJvNuADtu/9dEpHoB9cMdlH80v806EYJBMnwNMZ1uFrVCi7Mjr?=
 =?us-ascii?Q?bhXYEC8TDBS8GScEwvMdHkAPuLEqwi5HAn6NvPsGK0xKbTVYBX+CeQAEOO5k?=
 =?us-ascii?Q?61n5vG7svDdxz3Qseq4hCZQpin1QC6vdTewlpqjZ3+auVp7gY0gSNjYllVFE?=
 =?us-ascii?Q?1BZDDx+Kq0JzRD5EF1gH0ydR9oqcpA0tjRMWyVFGGLNyykh6rAca1vI6apR9?=
 =?us-ascii?Q?KsTB6E7IoeY8ydot+5tmhr9P8SAUe49o0RDw/8UN1rG5XcKttX5zMGwhI1mX?=
 =?us-ascii?Q?NQ+SutNTCTKcHowpfd25YJgn6718vXUjELgFV2U7fRbCBKSebzsSD0iI6emY?=
 =?us-ascii?Q?sfR6QrJQPgxlVP0/0XoEP9k500T0xCwggba5QKuW/E13tEI+ExLz?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 983e6bed-7a65-40ec-f2e0-08df5cb3aa32
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:04:43.5413
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 95dHcYEvaQiRanzpuPWX09B+ZAEW6ocrgUOehJ3j1lFad7ln85Np6VQiLJZe9x9R+k6Nz3EYcdtDx5j6um6gqNZD7HviFk8TujZ0PqrnfpqyeLcHQwwqD33gzwdrn54l
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB420767
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_190451_863812_25A57FDE 
X-CRM114-Status: UNSURE (   8.59  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Fang <wei.fang@nxp.com>

The other generic by-ID helpers already have kernel-doc, while
ntmp_delete_entry_by_id() does not. Add its kernel-doc to keep the
documentation of these helpers consistent.

Signed-off-by: Wei Fang <wei.fang@nxp.com>
---
 drivers/net/ethernet/freescale/enetc/ntmp.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/ethernet/freescale/enetc/ntmp.c b/drivers/net/ethernet/freescale/enetc/ntmp.c
index 0f539ce5136b5..2a78ae59fb490 100644
--- a/drivers/net/ethernet/freescale/enetc/ntmp.c
+++ b/drivers/net/ethernet/freescale/enetc/ntmp.c
@@ -710,6 +710,16 @@ static int ntmp_add_entry_by_id(struct ntmp_user *user, int tbl_id,
 	return err;
 }
 
+/**
+ * ntmp_delete_entry_by_id - delete an entry of a table by its entry ID
+ * @user: target ntmp_user struct
+ * @tbl_id: ID of the target table
+ * @entry_id: the entry ID to delete
+ * @req_len: length of the request data buffer
+ * @resp_len: length of the response data buffer
+ *
+ * Return: 0 on success, otherwise a negative error code
+ */
 static int ntmp_delete_entry_by_id(struct ntmp_user *user, int tbl_id,
 				   u32 entry_id, u32 req_len, u32 resp_len)
 {
-- 
2.34.1


