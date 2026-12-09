Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A484606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 13:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vXFE5qmv;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=UCdmm7GX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tt3HKlE30ozByg8H41NGnGf6SuBUfDuovpcfq8lBarc=; b=vXFE5qmvzsmo5NR0lKtFzJ6NZt
	M5RdlGr8pumHd+9zlmf6umfGpYP2RPRlnZpLFwKWm0LNyFCXsTgvP0fw37aXxpDF0Qxg5H0A9XoIM
	UhmpO5dlmwRHecIsz+dvAueMGmTULl2F6w68iBQdOhrj3X0SOVr3L3acx7gdSFjVwxiSHklJkCLjv
	Iz7cjxz2ZomMOODjzjKLg7NxGyNnAAdB6oxGj+r95KEsfdSqGkWXrgeHq46+9fB1Xw4Y6CCCUatg4
	UJtXwIpjhN6avy+2OYG/R5vW7EmO/guQJIlzxfd7pqpbIPAvSdtGP0e0AhLYFhiSaB8s4Vy/gA1qh
	Acv0EvZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI2V-0000000CB3j-0H7f;
	Wed, 09 Dec 2026 13:48:59 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbI2T-0000000CB2b-0H59
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 13:48:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OFvh/6SExxPwhuVOBBHYuF2baEWYE2E6+FULcqTexVBpLgB82h16m9mZ/SsTe6IdBXLhbtS+h+rrW2JyLmCJ+b5vOjzGJB9L+3j5yKH3X1/Nkt+/Ztdm3Sp1yoxIhkUgjv5fvR1JU6wV5e4VL3D3I8IQSaGfSQQMAMrpG4n2I9jLRn/G1x0TTK8obaVam1OzClAnk40k3JC3CH/7mLKs0/1/36CTR9RedD5LXf3Y3biAhl/9iKx+6PUzbyqwcXy0vtGrecTeYZtNNvQJG0mcMYMoWNG/H7/ltA3ZaB6h7PBD+cCCe14Nfn+agMeHmAtCwD1sfiaxXaRVTrRTZ8ttaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tt3HKlE30ozByg8H41NGnGf6SuBUfDuovpcfq8lBarc=;
 b=qmp6sDpzvb5lA8vbcCmXus2Ta09s2lDNcnRMk3E5Sk7ZKjd9wNTEGgLxaBTjFRVmUQda2XE7bjzOirdic/Gvy1dOPJzIGfgPy28jjK8DRcQ0ODzjvR+sQnwV1P8Bsbn+ETNPTDNxBYkPO/qBY+IP2Oz49HceuJWZ3oIFL4B036XRfh6z61VXaBQdhGoNnUQS0atsFa93LXS+mipDidpD64I5vR80XRGeW4DctXu1HUt+k+bKNcGTI/qe1o7rnoXsBKxvY0u1nbfaB3FvkEa0xp3b3JuvzaupzFfnIcpQWGQTkphWeHMvvXdH0TznV0rmgiX9LcoEPoL9PQ7vAW7Glg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tt3HKlE30ozByg8H41NGnGf6SuBUfDuovpcfq8lBarc=;
 b=UCdmm7GX2+wIoP1Dbw9wWW9ZPIoYl1U/TUVswnagfbGn6SkdEkEm6hmh2PykSc468urGRbafc9C4ji93qHqvNEaQuMTh+Qk5xKrOHg4z6t4c4GOcvkk58UawC+zT5BP6ItU/tYbYiV/DCCaIjoYdCSP0piz/weYysvcRP+F4j6cCC9H4YqkW+10fiDXaAvHSwCL+m9fw8QSeNfWUiFx4Mx4eZKCRwjWhRw1+oK8hQyxqkaAQl9GbbIeuLW/Qo3mkGTInnShWOCyN8f5Xwr6MHcWln/UDgX4jAQZ0aekq2IhIQ/hv1BuDy1HtOHUA/+U+jLzf6aqF5X1BFyw03EIzwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by MA6PR04MB198132.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 13:48:50 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 13:48:50 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	imx@lists.linux.dev
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Dong Aisheng <aisheng.dong@nxp.com>,
	LnxRevLi@nxp.com,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH] firmware: imx: scu: Reset rx_size before sending a command
Date: Wed,  9 Dec 2026 15:48:37 +0200
Message-ID: <20261209134837.297365-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0415.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::12) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|MA6PR04MB198132:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8b4547b8-76f6-4dd8-bb17-bd4a0f04ca2e
request-id: a4e17fb3-70c4-415f-4613-08df55fb2795
X-MS-Office365-Filtering-Correlation-Id: a4e17fb3-70c4-415f-4613-08df55fb2795
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|19092799006|366016|1800799024|376014|56012099006|11063799006|18002099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261028144727099003|10067099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Y4qMBPn+ffnz2x0Au3ZUHHY/d6GDSUHVAR9alKatioRgqdn1luz4EKJeLJkKyNyJ5ukPGBbq0PTZw3bHVPzb/tWFCJf8ezgfBndS124OtVQ/6ijoiYcwbY50oKfpnzIKIthXo5IlmHtnn0i9+XxyuVvUAXdo5psdXYu/oHAK+v4SMOwjwfIWnq2iwD/G17ZlnFgvnoLjQpQUVDpOjsIzJnhpUwPYyLPH4qHCHkUPNzuvwhJvI246PssZl84FlgDpsubFJ3rbU7CJCBgSZGKZdoBZq/YA+Xlz9XPXZoO4YdIv7FkJZLSelmqmYTxtoDGC+/O0Nk1a6xEXY/4h50E4gal49KDuqrI9H7S9e+oZvtUiRplgac+5tjoIq2y3OiXReUuag+P8Ryng79w3owoFGfKnAkmVxPOJkOWKI6WY+qflP9ZWEUDnUFs2OIXSB/3l+Ylr0cZlcMD7U11HEuENNVRXgApRE1xjxFmKHs7B0NfSAye1Gs8+9f1md8wnPPp7c5N7/IY1tizbmu2AIw6I4Ezz70ba71svSJ5WZVmtdvMhDl6qXVtNy8N4WDd1W4Ml5p0+uf6rlorLgBeBz66ZPhOc2Frf065jJT07WsfwbyHlb+Uj1MAGPFKhwKQUJ7r1CqA4eYZAnm5kgsUVt8oSFCGbUU14OAy93aOTRe21GlE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261028144727099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?nQB/IVQGckmJ6FzAxMJbrmv1hotAjFOnnDxuUYHugxr+BoncGtVFAvEjM3P0?=
 =?us-ascii?Q?B69Oh1G867Rw8LlyKA4ibQJQA8mN4SAH8KzIfpaTBjbfRGgS+k8aUkghRI9m?=
 =?us-ascii?Q?XMUkQx7Eh+ONZYZ5fxXPuxu/cLDBKnZtn3v0GVZtuIUz6iR5Keh27QXSuY3A?=
 =?us-ascii?Q?+D0ZN9ucBTFWKKIzhRhhiiOlqv6WkJbLY6jlemeCHyEilf+znhQ9SCexzXvr?=
 =?us-ascii?Q?zW0L7flSlEjT+mHpCjOjXgHfjcH56pwbmzBnSFXXD72Jpeo3/oiLGDPocH+N?=
 =?us-ascii?Q?Wnvq8bHQPMJNyink1I0PViTjxPOdHVAsC0Tsrv1auA34t3chRiI5poklmWOq?=
 =?us-ascii?Q?gIjomICZYMeceHHzXx3BjarPLK4hqzt95RfbUoMVv1pgoxGS6CbDJKchGuc8?=
 =?us-ascii?Q?zFVejXSidU+/6XoLHGLhfHRjA8kwANSi0urFJjnGFxeJiHDDIqBDH5NPoABa?=
 =?us-ascii?Q?ccjkErk7GsZIV8xOxsYnTrOvg7mc+/p9QdlmcnQPHLypO7FM28Pp4yEyBDGk?=
 =?us-ascii?Q?A8FeG9oI3W7jD8aPiUldrSrXHalDU32zuyA1nYJmNhKNr7B1rfthjgaaYWV0?=
 =?us-ascii?Q?a9Qba9U/Q/PUA70TlBIrEki1XevdrbuFpjdi0+zAc+Rx+sB7+uhuataH1BFM?=
 =?us-ascii?Q?sy+9rIxd8c18PxwuWlWMIt4coUjgCLCK/Nd06KrlQlzEZdKdNkrzdQtXhli/?=
 =?us-ascii?Q?wMGAeF6T6KHoc6w2DKXzhmuUYlO0zudaUNqcN8llWET8AeDzARoVaZR1llea?=
 =?us-ascii?Q?47IUd8dFH8t7YGBjU01CmOIpjsPlDMiqPoQ7cnnUql0Lj/8VoFdYCiChKAj5?=
 =?us-ascii?Q?bwnEOqjCv9ZZ6CmWFrq50mVNfs+lCoUaP9FFxxQejhQ8koPVVnW+HgPAe/q/?=
 =?us-ascii?Q?X6ZHYJkTVIFv79LzRUCKzEcb9/rYjiP6ugxgz0cl2OwDdPVMNJAd5bTBD+uv?=
 =?us-ascii?Q?kx+jly+iuucR9C8TAty14M9TxsKnr3mQzhwb4/qiHlxt8MoM7moJs7CwIh1V?=
 =?us-ascii?Q?89E1y64hRoVwFzfEYnL1xUWcmRh5JQfTioUsPHrXqVuedO/mik8naJZOy4EB?=
 =?us-ascii?Q?ltvaScigy2Mdu03RaTRCsvMTXrkRK9mzOQeiPIgjEBpumH8l0qYeXB0SVDqo?=
 =?us-ascii?Q?kthLb4Va0WH7oTi/zHuryYITn4XECNHUSDW5/uyqAS/MiEz8B8ZbJtx5J5QO?=
 =?us-ascii?Q?p2RUdE0fBf1jMGT048gWCFVJe0EgkUHOXN6YBAo02Q/qVjW6Vl8HhDnvehvg?=
 =?us-ascii?Q?xWMXaLxMHNuicFX+qSFxhPbNtK9J+QnwA9pNjz3H6nT1Fu8FqI0puCQfYOeI?=
 =?us-ascii?Q?89Ck6DgjLFlttJ8WBej8QOHduJmfSNfRhCD0ARXOpN/tQEaoY96uz+SS0qAt?=
 =?us-ascii?Q?SXvIBYijQ9/i3MrBEVB/iA3Bo29wU9dY9B0qJNC34i4E2SlN+DRwT+2Rq47p?=
 =?us-ascii?Q?7B60YA7nIZPtCvUNVaBRqMN72dgQunS5IFmOXMfSrEMkYJCAw30TSzprnWIH?=
 =?us-ascii?Q?Cyuu0rHI29OfXDVhIbSK6iLNcQg1gZdY997GpoXfEUHjqphDTYUXYu66DZAT?=
 =?us-ascii?Q?Ng8NYzaznbwzfQwEwZSWDTGWrI5Znmwd00PGmH1/IfY7f7T61ygB/KWhDqCM?=
 =?us-ascii?Q?xSil8nbAWBvhBO8yA+RWAZMZ8zsP0h+T08hA04PjvcGZ9IPjYjnKbM4OZ2yQ?=
 =?us-ascii?Q?kdiH30ByVcI7TagaaXtsKncQu3soIJnHJWxuzMwL+gKXtlai?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4e17fb3-70c4-415f-4613-08df55fb2795
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:48:50.0007
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WCmWhj+IcjiEJKV/xXr5mC1biAYSv93f2xzhaM+b3S7iFih7kdcAuDRInDBz7oe4MIRmb0VBInF2HjqEoWqGSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA6PR04MB198132
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_054857_105528_9A70E0F0 
X-CRM114-Status: GOOD (  10.02  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dong Aisheng <aisheng.dong@nxp.com>

imx_scu_call_rpc() resets sc_ipc->count before each request but leaves
sc_ipc->rx_size as set by the previous response. In the multi-channel
receive path, imx_scu_rx_callback() only updates rx_size when word 0 of
the new response arrives, and completes the transfer once
count == rx_size.

If the words of a new response are delivered with a stale rx_size still
in place, the completion check can match early against the size of the
previous response, so the caller wakes up and reads a partially filled
message.

Reset rx_size together with count before sending a command so a
completion can only be signalled after the header of the current
response has been received.

Fixes: edbee095fafb ("firmware: imx: add SCU firmware driver support")
Signed-off-by: Dong Aisheng <aisheng.dong@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/firmware/imx/imx-scu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/imx/imx-scu.c b/drivers/firmware/imx/imx-scu.c
index b9cc6da..0f3bc19 100644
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


