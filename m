Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCA1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JJEE3VO/;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=PLRLwy00
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-Id:Date:Subject:To:
	From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=486ZSJoHMtZYKOYmiHoAMgX4tovBV9WVCHFivx6b8Rs=; b=JJEE3VO/wSnPbd
	FKCklMIAP/oIPc7g0Ph8XggFbkqSv1XA10l5U9eiknBVp9aUl7ujXY1gtXTF30D12w3zqs02F8Hdg
	Ug3seHgXivVZqIc/dUHoTXdg7P00HbM12/PXUxEFGzM4BTML23Nf8aQx1ypfCJqxPRabMrlIOIBWe
	vPOvPnhN87Dvi740jkUS08zHFaP8cY4JJCfVkspupG2HaMaRza6MSZRXu1OrJZgyG77akbDRENkt8
	imP30mpvKM9/hZUFvYq3QIaVV3yyUyygjlPggh04x3ZqYzHIG5i0wRlvgbCYxixKGEN0HeyfUxY4T
	Fs0VffLWPC8Mx11T38ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPad-0000000A7UO-2yys;
	Tue, 15 Dec 2026 10:16:59 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPab-0000000A7TW-3YZr
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:16:58 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SARpME1pCqH4nRPOqcQPCZEfqPMUJDIFMsfqtpQkNka/EWVUckhhMsqagnKO7lEUqum7XvDLuJx4WrA6jerHfMuYWYS4K5E06e6A1Hx714BFkjz2MgyjizsmMp241UfSLs9BI8ZunueJAWvFcfu/XdbZXUy6YpC6WBGWUg/QWPedzMh5/0lXSGBSStTLJmHE0bXiQ+oXZUDezBRo1Uv6V1aQ39GlVBot6eITtJnwtQC4yiKDVM4qf0hOzDsIc++fRLXdwNh1jj9fMPI5gt8ocFQwKtesFvUKiIDOk6Lt2MgMwc4Ejf0JavZDOQAUqKvp9i7MpPs4J/waJluUWDjUCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=486ZSJoHMtZYKOYmiHoAMgX4tovBV9WVCHFivx6b8Rs=;
 b=BKAoCkWqA6JZCDzIh1PaqiktRvh2lbHwwNDEG3b2icoPp7KPStWXg8RsJp3GoPeRKTxn6Rt2D6NBpCnzcAiU/USqMigGeXKAIZzirftP7cuZNcHrjEN9W8UfNsCuRcyYt+KbNgdfNqbBf+S6XPhy3xiPX/olO9iON8lZQ4T0NNgfhDcoK/93eR58dLdxvGBP28DYQHO0F6ld/qF8lPq83V1+rsw1k7Y7PPr3IM3ROu1ntq0sgvLqNA9NvWAXxGk7A4ngzaYUwBPgei3dWYZwXLES+Q6R7z6uMfY9pygc6zSS5PUhMDqX/F0Ufshppsz2vIfJj324VBJ32uOhtSVXWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=486ZSJoHMtZYKOYmiHoAMgX4tovBV9WVCHFivx6b8Rs=;
 b=PLRLwy007SyfwmlGve+z9TLOMAKSi6SsNBYN912CddkTRu/3klXVrCyNySXYoBPXJnKvGNSuUWcbrFKUS515fjqxo/DGi+svYZWwFKoxLhblzSqRhRO0hY6f+IZC8v9ItvQWqOoH1O+0Ejzf3WEcQvnC4UQAXqYHEosOSYCzVdsUv46AVvrY4v2BFOzTsItykPX9M0R1ZM8t4zXIu1jbSwIYgB5BC7uBEZdL9cFrZtlm7Ko2Jj9UMsvwY6Nn5uuuC1WhQc/G+KvMG7TFEzao1noyIGpVfZoD9rj8u7Q+63XJ4vb/23xc7BwwmBLGZUd3pQJ+2Jh3stMcm0DLHAYVaA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com (2603:10a6:102:2b6::17)
 by PAXPR04MB9059.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 10:16:52 +0000
Received: from PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa]) by PAXPR04MB9351.eurprd04.prod.outlook.com
 ([fe80::1058:a430:52c1:5aa%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 10:16:52 +0000
From: shengjiu.wang@oss.nxp.com
To: vkoul@kernel.org,
	dmaengine@vger.kernel.org,
	Frank.Li@kernel.org,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	yibin.gong@nxp.com,
	l.stach@pengutronix.de,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 1/3] dmaengine: virt-dma: Add a helper to collect engine-owned descriptors
Date: Tue, 15 Dec 2026 18:18:36 +0800
Message-Id: <20261215101838.3028132-2-shengjiu.wang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215101838.3028132-1-shengjiu.wang@oss.nxp.com>
References: <20261215101838.3028132-1-shengjiu.wang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0211.apcprd04.prod.outlook.com
 (2603:1096:4:187::19) To PAXPR04MB9351.eurprd04.prod.outlook.com
 (2603:10a6:102:2b6::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9351:EE_|PAXPR04MB9059:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6c011cb6-9431-43ee-9d0c-f2d419fb9149
request-id: bc5984e3-709d-4594-f268-08df5a948985
X-MS-Office365-Filtering-Correlation-Id: bc5984e3-709d-4594-f268-08df5a948985
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|19092799006|18002099003|22082099003|921020|10067099003|261021123027099003|261022105027099003|261026140227099003|261009223027099003|261021121427099003|261028144727099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: oVVxWK2Nk37Gos8pncHbrTvDZncoiRjnrK9jHPYurKdENeaUQ8e3+siWJP5Hy0iPovkV8k5zwlrqMKukbr8N4h2e1632XPV5ebc869pWPG4iYB9LRuYADZu9ske1wpGPfulRizM/bfYQkx4OqCeKv7k3BYxImqbqeDS6gJvH3wSxLMbw5HkyalHep1wAy0HfGA7ggud2DSPHUijSHKRDk3yP0QqqgIg26+DTNPpWLFB0/bcOe1EPkazfr39R2Zr7GVkPJ67qUZN8oK6bXg40tC9PPgG4oCf7RWFIKsNtN1hZNVdZ/wLvDjLjMMkwANUYiq8Y8GM1EBh807LwD7pVue2ChxzytY5Ui4tM0nDD5md0Lyv1cVe+5FSav0nWvBAaADmbLg78a6TTmpst2WKqGH3l+o/Pjg5VSYpVprdFyTJbGxg+waOLqmnD3k50YvLU9YEExTWQWnvhSyTV/vIyATqdfBoQOVP/k4cLMIiJRSU17fhTkIOO53gl6SF58ItXLSdWIanZlfy/KRP7U/UfqGG+fURKYC2Z31D9K0MN6QTooTKMg/+vWjCLUvrGJnre/p+pQ/aPYYYLHLt3kgOXaGkmJq6v+82GVeoAHJ27hgOVc9PxfpiA5+FtumMOfsu4mibszVoS1EStRt/8H+yeNvgue6fOw9qmYxOLV4QSu5Ef05EnsoVAJ+VbwzRjO+zSq+VNN0310PXyOU+d10ZPOA==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(19092799006)(18002099003)(22082099003)(921020)(10067099003)(261021123027099003)(261022105027099003)(261026140227099003)(261009223027099003)(261021121427099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3ialwtzQmAKev8B5J9pIZcXmxjS3J8y+T74ajeXy+zDN1big6qJdEX1haQ/Z?=
 =?us-ascii?Q?TveM1Sr4HSuHZP10FNzjWWvjWFBX+yWDf5Me2id/NF4JsRrKB088CG0Ws/sC?=
 =?us-ascii?Q?V0Nx1ndjsSdoOfpVLXGlm3dNW0evWgcvByPZSIapK80K9W5wZE28GVhZVXsu?=
 =?us-ascii?Q?h1dnXw9XzOHgJLd0hijl5Gt4hlbSRXv8lLcC7NsGfc91g1gQKuAGb3fF7pf3?=
 =?us-ascii?Q?amswUgQQHvYV0ZeSDbGeEi9xOqMA6cK9xOJ6wKhYCoRuCPp858/iDjzLvPtl?=
 =?us-ascii?Q?FYVyu5yF25VlTYruKIQjpPuRGuQmltYbQt+qhwlaDEuhRexk+F3t0CMcDhrv?=
 =?us-ascii?Q?5W6teMwwTflFptBZbPaWdles8ezGBEYdiiPDoZ+utjmShUDdguQkiF9IaeW2?=
 =?us-ascii?Q?ea0xwedH9sRp9FzhZC+qeVsHZZJ0QQHJDDcyRk2tB1SV+1KwJkMRdeUJdJws?=
 =?us-ascii?Q?vhfQ4u5FvrzNsTbPHWy4EGc006MQw/A7OL6TncvAr89cZRdy9RL1VE8uYL39?=
 =?us-ascii?Q?c1GgomH3Grlv+W1cqX8iUD6v2G4YF9AztWDxulIpygUna1g2CYGURXfoF8Fz?=
 =?us-ascii?Q?vGHT/JolC/Xh1JNIScghz+9roaIxlXBpDtEKemxciswuBLNFA9gQC4GFy/4Z?=
 =?us-ascii?Q?1Hxd9ALmVxAWCMe/N38A2cja66GqIUJ1SVzgr/YVcWGzfHVuLw/phWWUCO43?=
 =?us-ascii?Q?HxZ9709vxsU+NC3+vN8cVFQ8Zlqnu87W/k4Ehixx5aCj2Ydvt8+UkLF4u2v1?=
 =?us-ascii?Q?Ow9KyESd5Xc+M53JFl8tv4ElMgUuLsXF4O0sDRp8e1guZMfybPLZaFOPzCBB?=
 =?us-ascii?Q?p2ZueDho3AtWZG9poV6bSswFGGhTsdDl5TxHVc6b1jgfTyKyLyT/ygSMwYiZ?=
 =?us-ascii?Q?Zxs3OXwLo4/yctivYKIzBgJTUmU6omqaaIhwKjIZw4Nqp6yFBlkm3/vZXFQi?=
 =?us-ascii?Q?pIK+WkoqTqGDbzS/Iv3JwQT795r7IAz53w/PAuwLIR4GWR8ql/UcGwcNt4O3?=
 =?us-ascii?Q?QgGNc43BFHjytVsrCxtzp4vJ6izQPfT0+VrIklpmN+nKbqoHWxq504x6J5+N?=
 =?us-ascii?Q?EWaE5o7waAp6X5AbW8dg97PUP1YufX/1TIaknPT70Ga6alLYHPc1spLlK+bm?=
 =?us-ascii?Q?bZOScS8rLf6f7bp9EnjBG9WqbyKWhFVX2EpY7QF+QOPJrmwY+1f825aqeFIK?=
 =?us-ascii?Q?mQDScrzb76DaiAOcwroDHPdDjNGosYPGmwcHU6y1Xt/zbuC0+Q7UG1Pye4Fy?=
 =?us-ascii?Q?dRSnx/PJrj3cG+eKJZqV34nwyBIWZw05TcTWrWGidNb5/RwkdumPWBTEUYJa?=
 =?us-ascii?Q?s8FCEYO15nTGIv6RGwR3wlvjzzRj9611XzlAJ/42S7HLOndJFDF77BodVo+z?=
 =?us-ascii?Q?vs3QwKaTc02NsBNtbnTl/OKmeSyM03bv2v2J1+JbYWujV7pSdvLkIGw9fE9F?=
 =?us-ascii?Q?2MkU5M/8+ktDaqV2uPlNG1+7ZQ7PwyMI3xyd5imLD64hAAVliROzWmxutiKl?=
 =?us-ascii?Q?3cp8NcCeQT/Z2Ga6+GCf1uxns/MyrUtEjxSoi0julQYTAfd49pkinSAemr8j?=
 =?us-ascii?Q?dKyYqXrHTlrK2+wu5NcrN7PK4aZuBWoCrrl2DmTzHisoTD3jks4vMf2/MLnq?=
 =?us-ascii?Q?N1dunR2cdI8pEVQtUQ9USmHBKfU2clhuK1tbfTrHWyZR7ITwQf4AF3/+31km?=
 =?us-ascii?Q?VM+bAcyzJm94jvW0DJDI85CeW/BO7lZr3y3VZTeJAr4WUk7OTjzFbYxTfp2A?=
 =?us-ascii?Q?9msekYpPR8Rn5zKP8t9I12BI5c8AELrP1KOtRKttItcTpNbmNbX1?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc5984e3-709d-4594-f268-08df5a948985
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9351.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:16:51.9920
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XT3VoCK5MSIjD6bs93ji8TSO9h29lRnBCyh3q9zSl6B9dQeOboyNfB+LhaQJ+fP3Cqf0o+zCYa6CPiLunzqAW9xykn1h7L0cO4mIBRTAtDXTZvUcW1DzQmWvSTnn8SGE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB9059
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_021657_891021_1118862B 
X-CRM114-Status: GOOD (  10.50  )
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shengjiu Wang <shengjiu.wang@nxp.com>

Provide a helper to collect submitted, issued, completed and terminated
virtual descriptors while leaving desc_allocated untouched. This lets
termination preserve descriptors that the client can still submit.

Use the helper in vchan_get_all_descriptors() after collecting
desc_allocated to preserve the existing collection order.

Signed-off-by: Shengjiu Wang <shengjiu.wang@nxp.com>
---
 drivers/dma/virt-dma.h | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..85121f6bf01c 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -178,27 +178,40 @@ static inline struct virt_dma_desc *vchan_next_desc(struct virt_dma_chan *vc)
 }
 
 /**
- * vchan_get_all_descriptors - obtain all submitted and issued descriptors
+ * vchan_get_engine_owned_descriptors - collect engine-owned descriptors from queues
  * @vc: virtual channel to get descriptors from
- * @head: list of descriptors found
+ * @head: list to append the descriptors to
  *
- * vc.lock must be held by caller
- *
- * Removes all submitted and issued descriptors from internal lists, and
- * provides a list of all descriptors found
+ * Leave allocated descriptors that have not been submitted (or are ready
+ * for reuse) on desc_allocated. The caller must hold vc.lock.
  */
-static inline void vchan_get_all_descriptors(struct virt_dma_chan *vc,
-	struct list_head *head)
+static inline void vchan_get_engine_owned_descriptors(struct virt_dma_chan *vc,
+						      struct list_head *head)
 {
 	lockdep_assert_held(&vc->lock);
 
-	list_splice_tail_init(&vc->desc_allocated, head);
 	list_splice_tail_init(&vc->desc_submitted, head);
 	list_splice_tail_init(&vc->desc_issued, head);
 	list_splice_tail_init(&vc->desc_completed, head);
 	list_splice_tail_init(&vc->desc_terminated, head);
 }
 
+/**
+ * vchan_get_all_descriptors - collect all descriptors from the queues
+ * @vc: virtual channel to get descriptors from
+ * @head: list to append the descriptors to
+ *
+ * Include allocated descriptors. The caller must hold vc.lock.
+ */
+static inline void vchan_get_all_descriptors(struct virt_dma_chan *vc,
+					     struct list_head *head)
+{
+	lockdep_assert_held(&vc->lock);
+
+	list_splice_tail_init(&vc->desc_allocated, head);
+	vchan_get_engine_owned_descriptors(vc, head);
+}
+
 static inline void vchan_free_chan_resources(struct virt_dma_chan *vc)
 {
 	struct virt_dma_desc *vd;
-- 
2.34.1


