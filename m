Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68490606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eUvKthYt;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=cBoKMnaR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NiUizH41oR989+ASXpDTzecKrV+SlKREYwJCUsRK/kQ=; b=eUvKthYtBlmTQGiicXOB1vRLT4
	ZshVvJ78udFnbasHtMOVFbt+mY/gtQNu79pCdGTWaRzVVYD3xG/gmsIRs3ddaYUcwz8i6NLAcZsCc
	CUWHCC3/JIYbOqq7p7conljCwY16PJiGNyi+CVs4/3RR1FMPq5ojE9QSWAul1Em9ZgGhu0z+jyrB/
	SyulQ9ZwnL9XnAllC1PAGCr1c/elrjTSq343c237D9I/WdqoOEgQ/TE5GWwaSEAK6nnuq4P8uiLlD
	SQnDFaU+iDSqlnw8N0+QuY2pXAwEHMuMQTMtQWdt2CblAhHpwAPL3pvpN93vsTHbF4ahD8eX+xokD
	Iw/+WsZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd61I-00000007eov-0KOA;
	Mon, 14 Dec 2026 13:23:12 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd61F-00000007emW-18T6
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:23:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RUFTeaJzoFxrUMu5saEPN0PT+AQzQOrX9NEUfydfZaBjtPdxwnUlzJALCv7diXCU/pOI1hCazlBLoDlBL2WJ4T0k0PrB0BT71yX8Dhv8YA6Hxx9AY5dOqw/TxDUaFJrURmeUZzofBZaecGoPWdczazvTHG+X2iLSI2nvrYO6IyoZKM1qmpYWQCf5yXgWoPsGIKPkeUEu8xb/SA8UNqTYN1RYEaJYB7p+upqI35H1vpXWULJlWPlltJ2oOWLP6mRoIGHUFvYzjgwtRu9uESXsLGJgjShGeQP+vwrExZLNXheH5KYd+Qi84diGoc7Gmj5YIJC8VyMb7S2xkGyT9is2CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NiUizH41oR989+ASXpDTzecKrV+SlKREYwJCUsRK/kQ=;
 b=k0smCFueBSxYnV19m/VIEI8qMSzbAc9/U2h3iPRFJH1ye8v0c4DWPCePqzW8qiog8Uk+NENTGd3KGwEr/6tbaHpdpPtFMWXOd3GyITyLrAOcnvWYpue1tFhoZ32P2XsKcI/z8LAtAfdmQSPGrgWNY6tiI8q1BXjIAb2Fg75D6meTc4fwDHRnsKpQpwr61Irjr1e8FGVuXMrcU75G7ycQ3Squu/QwLMHagaKchjV4z2hkrfiAYCprI2dRlUZulSBuYh2rXYPAwJCshHpxzDCUqTu8eXeFBu1hlVrh/C+bSWQNCFfMQZhBuHp+dspmL2DZ88/gi49RSpbnN9yAnKFn4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NiUizH41oR989+ASXpDTzecKrV+SlKREYwJCUsRK/kQ=;
 b=cBoKMnaRwc/b0pLy7chkHfv+cdK8N4sHMwo96mkkObPaZXGIOUZI2RBGsg/4lDcPxn0583na8KOyvtHcrQ3kII+VCI5xSxDK7dvxFl3dMeSXbEX6yrLg/3NEUMRyj3WaaINDQYT68GcHQvUNXAsFAwnBoHtm72ASlOBgxDz+ET8jGzMpjXX0kjOwHHQUda6gH+hGqi00AmJNBx9dZvY16ff2cPH2nVar1+rqM/E8nhCBj77cixjDh78yhnlW3KLRq2/5sKDDsYeZ71Tl6MHSBTy2nAfqVgxE197tVEg+BRgHT8uQH/URAfIXe8dXNxBsMkNjsLHgM0L4oYt1bYUQ3Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com (2603:10a6:5:3c::17) by
 AS4PR04MB9481.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec 2026
 13:23:02 +0000
Received: from DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e]) by DB7PR04MB4474.eurprd04.prod.outlook.com
 ([fe80::c22a:1b5e:12e7:8b3e%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 13:23:02 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	LnxRevLi@nxp.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH] firmware: imx: scu: reset rx_size before sending a new RPC
Date: Mon, 14 Dec 2026 15:22:51 +0200
Message-ID: <20261214132251.2110038-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM6P193CA0008.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:209:8e::37) To DB7PR04MB4474.eurprd04.prod.outlook.com
 (2603:10a6:5:3c::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DB7PR04MB4474:EE_|AS4PR04MB9481:EE_
X-MS-PublicTrafficType: Email
client-request-id: 34cfcecc-0fb0-49fd-96de-b9245fefd9e8
request-id: 5e95b9c6-14c9-4bc1-7802-08df59e560f3
X-MS-Office365-Filtering-Correlation-Id: 5e95b9c6-14c9-4bc1-7802-08df59e560f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|56012099006|11063799006|261009223027099003|6133799003|18002099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: M0WdSn1k7T24j2ZmQcWalILG4/u4P70HMvzQtmKcSRtrivVqsLchvzqk+kKAuyC9yTN7WfYFeHv9TmWOQzeNxQxMiVxdCxfHGSaOVTZhnpX/VtuYIXtqPU9zTC9HGinnf+l3/D7QzspehCaE+OphWiMk9ErPyM58iSNesPglYi5KedBI6x/U2q185fVfMdxvCI/TJGak6vBGoua+E8s+us7U7cKfL92GBDRoLqdcCRkZQWlIe/FF1TxC9K36Z788Q6dfwOqvJDxriWBd6QpooSpomwza594g6xDoRW41865eQjkjNbmtdRk6zfWO8DT7xHTMqXCpxjBTy2kQhmzElCtz5kdeQWHhcqGbeMOIkcQ30EI6CPfbV1kNJIpnMZ/8s5l/PJiipnbbzCbSwPLJd5nHkpf9Pwrh8sNYxq0832OCcMDFlpgc4f2SFCRoniIS8epNlCJ7j5ffdHvBJvj3PXHBN+bzCqpoRa79X/ySeTyhWITYHjjWEX1kFLOQhgOO221lHLBCOjAbd7KWFDZDhWKbBBs0HX7b06HYtURaH/fCjLffa8+hq9oPX61udNqqXPXvaykVpsBgEu/S3A+mkjvrOxNHIdG2DZFyCWj565C2oKRymrFQqgN+t9j0osHitRKzkLZw2ByuO/PcVpjZSmtsuQQKBTS08WfzUg+FVw0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eIHwWokTyXvcevWIfNiSv9dcONNoPdt4Bybk+c37B6p7zvyDjA2wPESFJy0p?=
 =?us-ascii?Q?a5wydLX398ZZNCsSFyM7CmCvEKFBCD9OtGSKWqND6OYYBtSxfVwZUwVLfkDJ?=
 =?us-ascii?Q?Eer64RB+4medeNTLJXyh1tsZet62a9VqHHT4UCQzYnf1K8OZpe6V0JzlE98q?=
 =?us-ascii?Q?17dHHZnIJFVP99x16NstqhPszbTHEnbaUZXHZ+VBQUZTzeVYeaYgUV3T3QXx?=
 =?us-ascii?Q?31DhdorITukcRhGOpR8ukC9/ypc4JU1b6/h/0Wxr/i+l+WJMpZbRVKr8I1qK?=
 =?us-ascii?Q?xUZIQNq8M1sfRYMB7wjyd681uqSxuWsO1Ovh2llgKfx6knB8qSIo05ofz4ob?=
 =?us-ascii?Q?uIB/LzSqb3PiC+bFT0aLwNgX1/BNDp98Qt+x09U2eGzc/AacyW+ovEhyCq4I?=
 =?us-ascii?Q?imF45n3PZAvhuoViBvSC2qz3TqhjTdeTD5lzNxnbVW4Lf6yaYmRUyCCa7RGY?=
 =?us-ascii?Q?7C+f+vFHSkTRGGUrMXiyF+O/8+LsJZWTeLeEkcCYVSDtZ5pOjv1xDzu8Ue1z?=
 =?us-ascii?Q?jTXvyzV+/mDMRQUp623isL4+gpXB1lGn1IzSXBPxZQ7kkHR+Hpqx405YMdDQ?=
 =?us-ascii?Q?Ttq5nyBxFPF/8KEDDAHxx+h3ITBMfXsvo2wYk4u2uT6lB/T76/BtCYA7chCD?=
 =?us-ascii?Q?JiGf4eDYvlOHz6V944yL0dUi3kWN6Fr+enyL5pTCwbk1RNNW8cUN9GnB2Qj0?=
 =?us-ascii?Q?iaKSWxYNnHjyKbjTTCWz6qDNbdSGqGDTxFOAKFy99jIdauyu/gmJvexOzQS2?=
 =?us-ascii?Q?V5ZdiydHa5OtEUztpg8dSg7sMeyD2I3ZWTWL+aDawgTxPc4hWxD4KhsxaTGk?=
 =?us-ascii?Q?19kaOpqNpedtT6tzmoKSfUMqkYjvftu9jyHeDo8VuiMiicfNwPx3fYrgldjD?=
 =?us-ascii?Q?pQWxjkmkxlnNnlWs3Ox7QGXMhvtJzFFbItl8JobRewxbP/fNoRwEixan8hmE?=
 =?us-ascii?Q?iZ8jhy8mMiJvY2QfbYB7xC0/hvDhSELm16mTKUx7k285uC3JFki/SCzXz9+s?=
 =?us-ascii?Q?Hd4q3mHT2DWGLvQibHzKxV3396S/Qcmaa8Bo5K4PhFywS4wHCMxeAPQXRgGd?=
 =?us-ascii?Q?gcZZPS+YSRC9v5TArd3n8NT2Sc+tSBDrpGD+R1cDcuIjy+itMPzk5tDu5pUt?=
 =?us-ascii?Q?PrWMWYNSvo4HmCtQL872mKJ50daElHXmckAulWaNZ5nqIj/b7MLCSlbHJpXQ?=
 =?us-ascii?Q?As0KxGmt9UDagrdJfQLCDBDAlWw6kjDb8DVZBtExuCHusRCK+WM5qDT0zI8X?=
 =?us-ascii?Q?6chWOnQgUCiQn6Lik8WMwPyhktW5bcCSDr5/soP6gg+UoA+6mLfDyc+JDdHM?=
 =?us-ascii?Q?PUX2/xg5V7Vs4xkZVhDHj+ct3Jin3hQfmMqVs3M017NWzrOIvUQTg0PN7qL/?=
 =?us-ascii?Q?3aZTQzNTYUWsSFS/QdTX+iMBMKQFFg3MVJU0/S+YWXOE+hyyFvnNQXZtzfy1?=
 =?us-ascii?Q?lnoqDxYF+OBQ3r74eWj9RFHOfmoGR8b3+KBB3eTpOWIm1lIJEjA9wgXgGkFX?=
 =?us-ascii?Q?cdwTiZ1QRk8Jq9wvVLHQmBP7+8dK7+PMf3HgvEdJhRJ0o+rotLfpyWZ31wCt?=
 =?us-ascii?Q?p5Qy/YcQMMAOY7VXSxqv1iMoHg6OUupWguLuuFgEy3ySOQ0BVYxxtvaXI5ff?=
 =?us-ascii?Q?XGBtJyXn6xK155EfxCoOBSqxn359IdtPofsKwaM38RMHDnUKRfNdfdama4Ih?=
 =?us-ascii?Q?1HwaXdNjttAcGpHKgkdqHLSxU24k7kxWoYPeLxsJfqk4JG8pgaaYuodl9Vyr?=
 =?us-ascii?Q?ckFWyLgXXw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e95b9c6-14c9-4bc1-7802-08df59e560f3
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4474.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:23:01.9806
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BDfX8FmRV/TAdnAZccR+g0Jhu5hEJyYt9aUs4ND7NJYmV5gA2tYILxaCreUzbNufDujTrXt0/bEWwzz+xBVyOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9481
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_052309_319051_32ECE64A 
X-CRM114-Status: GOOD (  11.28  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dong Aisheng <aisheng.dong@nxp.com>

imx_scu_call_rpc() resets sc_ipc->count before each request, but not
sc_ipc->rx_size. rx_size is only updated when the header word of the
reply is received on RX channel 0, so until then it still holds the
size of the previous reply.

In the non-fast IPC path the RX callback completes the request when
rx_size != 0 and count == rx_size. With a stale rx_size, this check
compares the words received so far for the new reply against the size
of the previous one, instead of waiting for the new header.

Reset rx_size together with count before sending the request, so the
RX state starts clean for every RPC and the completion check only
triggers once the header of the current reply has been seen.

Fixes: edbee095fafb ("firmware: imx: add SCU firmware driver support")
Signed-off-by: Dong Aisheng <aisheng.dong@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/firmware/imx/imx-scu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/imx/imx-scu.c b/drivers/firmware/imx/imx-scu.c
index 203aac4212529..37c5119461d53 100644
--- a/drivers/firmware/imx/imx-scu.c
+++ b/drivers/firmware/imx/imx-scu.c
@@ -230,6 +230,7 @@ int imx_scu_call_rpc(struct imx_sc_ipc *sc_ipc, void *msg, bool have_resp)
 		saved_func = ((struct imx_sc_rpc_msg *)msg)->func;
 	}
 	sc_ipc->count = 0;
+	sc_ipc->rx_size = 0;
 	ret = imx_scu_ipc_write(sc_ipc, msg);
 	if (ret < 0) {
 		dev_err(sc_ipc->dev, "RPC send msg failed: %d\n", ret);
-- 
2.53.0


