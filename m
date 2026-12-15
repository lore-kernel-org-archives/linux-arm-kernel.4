Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00725606A686
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lA1SC5hM;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=T6G+SXwC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l+fS9M8c++zEsvBc36JLFzPb3uDv6t9Glnc16maDOaE=; b=lA1SC5hMI8Nxna
	bpZrymU2ZOGSacaz8wUklv1+szwqcHb93oIPiLoMIHbTWXrK7WSDtYinfjXP1tcluYIi2iEpAMV2E
	zGokepTH34JQL4TtdzCIQ5K+zqqIfZHQ18Vmy0wrlr/Dlnb6t4iUiRGGin7/dSQsFgQI6oWbF+lFz
	zzIQl6l28Z9qlo27WKLKzlZzMJ1eF/idDHrburbQflNhAYlWyqy2DiCHb5Zd6rJwShMPk3lV/a3GY
	szsqMJCI7GzuxQuBYSq/CGQ5EKKe3Y7lJaQC2u2D/Xw3OygzMZNCrbHWN06IA7puLheo85JpJPp/p
	wGvqMQ8gyGmbjgwm6o9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOcW-0000000A1GH-3WT0;
	Tue, 15 Dec 2026 09:14:52 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOc2-0000000A0v3-3Qgb
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:14:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sGQG32TtYosN+FTvbFfQs6BYS4VocOWmarT1sh7iIIUpVLwL5skKZ0VsAAjuYospHwhvS+t4su+U9Yt//B8eDj+CtYMSDyZogygkLizkNiAlMqOXE2+g5TjXMIOUcfcIIypss8B4YAMrN4n4seZtb2knB5tkRiYoPi1OKpMlPimhSXHEpUU4fnt0hqiwJANJhpvrqMsEQvPgxjutK/n4kyTIRwdZNAiIPKbA9aaJULSK6fO6/qrCVrYAI19BUtkHhYuoi8us6RVojpJZ004v9LSAWXQLaQnsu2Vl1lofO0sI5yvYKgiVq9HHMIK3PeQsCdC1jh1E/CGMPVZ8DOgQFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l+fS9M8c++zEsvBc36JLFzPb3uDv6t9Glnc16maDOaE=;
 b=dwlwjdkW58s2JQUx1EBuT0rdvOgzUAnq3D6aF0fLYNSnhaIHQ7qrVdESK2Aiyc+XkBGn2HX+D8ifBHnJqPvm738B28o+Ej/n4uX9i6u/coeooBFEt3GInAxWh6iO5Wf7U/bjHLjw65hbP2QWsOJWqHRQoaXfCKEOzQRQZeeblfxWOkWjFJlrievpyLRBp27ihVPGdx6QUCIIl3d7M8cIsgxj5uX0/KzrRg6IU9xBvfduvMkIdFR+vWKNMcwW5ER36Q78eHxPjRLt6tg2k66u4/p4tpYxA1LhJ3hr9jLcq7OLPgOYWSso7Asb9szS77dQ6SRSRtmVNHwIOuRgaiM/ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l+fS9M8c++zEsvBc36JLFzPb3uDv6t9Glnc16maDOaE=;
 b=T6G+SXwCL1rQcruiPDkkw7ci1RQJ0jL2aUAcOEmjaL1bq/VFwfPOYswjX+JDqjoIszxj9eFxYHvtrGMIHogPnZO4AH91mo/5NUe6MjgaR1c7hrhIHTSLF1XayX7kUMQmwP2mXtgL61dqvyMxfNtWK2BbYeqjPii71mGh0NVoJ8CY1eoxrnIpNJpksY2pmX3a8iCqrip1/E9K6K7C15hILH+kPJ9dqwEiPsTpXmiG2B/lt5ct+LnVZtAwZhkgLckfAmoOS3c0uitYk7Y2GH2ylAgrcEWVpwEOwbRkbENJqgRSItsFMYl0jz+wrtl14UfMZQrlgX9txYn2yrcb4ylqqQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com (2603:10a6:800:1b0::22)
 by ZR6PR04MB686841.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:14:19 +0000
Received: from VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74]) by VE1PR04MB7216.eurprd04.prod.outlook.com
 ([fe80::a9a5:cf83:dbe8:1f74%6]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 09:14:19 +0000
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
Subject: [PATCH v4 net-next 10/14] net: enetc: add kernel-doc for ntmp_delete_entry_by_id()
Date: Tue, 15 Dec 2026 17:18:27 +0800
Message-Id: <20261215091831.3522881-11-wei.fang@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
References: <20261215091831.3522881-1-wei.fang@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR06CA0230.apcprd06.prod.outlook.com
 (2603:1096:4:c8::21) To VE1PR04MB7216.eurprd04.prod.outlook.com
 (2603:10a6:800:1b0::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7216:EE_|ZR6PR04MB686841:EE_
X-MS-PublicTrafficType: Email
client-request-id: 66e58201-f314-4776-b4ed-c13b58b7ff06
request-id: ad379f21-c6e2-476b-8e3d-08df5a8bcc80
X-MS-Office365-Filtering-Correlation-Id: ad379f21-c6e2-476b-8e3d-08df5a8bcc80
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|7416014|366016|11063799006|921020|56012099006|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: T+fd2aryuu/wMPFknldrx1Lg8O9G8JzJpSBTv7ZshDzGS6BLiD+0LiVUW/PbOPoiO5E/D4WRlgdtapbB4oVZhGz0bo5kOfZQY+D5np+WUEjG8ci1aXUxUCiRUUgNrKmsVnn+0+aP0WPrlzKlzHuRNvfdQKlSdGXWtydGCuXxNwztfnTzNA08m3v8L+fRIqDKEwVhap7p6WQrI1/nfmZsZ+R7fiJuwa1ZeEjHGpTP5ZZw21vfbVEdfGC3TKYJ0k3kIfJsJrOg1+ktzMgVq3nyfWbd5KjX1zft3xtT5JK/QrG60mh2itvN78iwsfAa+TS3xJq/8tdjgZ3K5xMLnlb+PkN/enW9bjX0PjnOasreZZZvI/ObbYAsnV0ad4FwjWTVaQDckLDZmHazh6zEfw3tPbcxv2hKSKYmi9/qJcQ442roO3XelPGw8ry7kTqj0Co33ojnqzTdU/8kSQlQcTBqZxu6k7BoQbTQ8igtVac6slB7JUvyEY3LoWOMsFYng7bKb6PsL2+5xvXANk76iSVjAWtwGTL9Sr+t6JmktBmPTOTYa4caQuFbbTRN2gvrMlLzYLpLHNAwkzRT4WhmMd0lEvqFh2zIv8am+VpOj+Zz4E8pCHL9lsctiraAc35u/GDK+W4eeP2n09WZkvYJQFwDWm8/nh9ldM9zBbykt/g+HGWw3Dk0KHD4FjIRd9KCLC192C6wztVCbSif8nkkx3udxA==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(7416014)(366016)(11063799006)(921020)(56012099006)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ydjeJwH19mSfEk9ZF0zl8pUUksk0ikzZfuiDJ3o52o7aUtVazs28d1OgBAxs?=
 =?us-ascii?Q?MZXD/+DIlU862hRKEBNYgGDh4IiOQJdY+KD+44xKFQHhvkFaHk5GtFB9TuxA?=
 =?us-ascii?Q?290CJ+O5SC10eL1Q+05/NCOd0u9eTEyuXQYAc3wkqBPQ7C4MbPeAQGsWAy0h?=
 =?us-ascii?Q?r18pO8eUnD/IOSbjZSA3pJV9d7QcRbRtlD60zVTRf3GKsKYrGpuwQD3c8Q04?=
 =?us-ascii?Q?QkVhUoXcAvicjLspaArWED4vbURD/OQQ25+uM7jVQ0riesF68HCsvyS2GoET?=
 =?us-ascii?Q?0GiGNssvpUD6ObRsBQxC2Cdt2J+/bOUbthQaADTcti7F8JEiXc1Rx0wfH0mT?=
 =?us-ascii?Q?DcPCtfGKpBmcVHOyZx05mde4mxgiPQz3kmVysvozAeiOHvC3AA12Lmu+zo9L?=
 =?us-ascii?Q?yLY8SnFvA0iFQoVPqbh5Dz5qLJNIUAY4vpph+dxA4ywnoGgX6bWL6G3LpXpt?=
 =?us-ascii?Q?LnRzPzayhauFDdPYqeuaAU4lvYaINZoSwBIDIRY2jXd0MV3cLA7fZ2iataP9?=
 =?us-ascii?Q?MD5yjoA7FxuNJC9NnxDT/DcYp9O7VY7sWfcJvFi4/C3keLT2LLtbFgewZwWt?=
 =?us-ascii?Q?HDaJgf2T8AL04YbT7CUz4rhfWSX/i2t5n7IUnAYA2xvAHnyfVVK3oDpkNX/Q?=
 =?us-ascii?Q?6YdivSF+5kOY/yJ9NJy6VBW2PCkGnFutzdwr4GP++GeOXR9q51rbn5g0rIUC?=
 =?us-ascii?Q?T+M+9NzKbwwET4WlJ66tVh1LPHz8MihmD/1ZUYGaJdE8MNBJ4HMFfLn/NXAY?=
 =?us-ascii?Q?AO+b3y+mMoBiEcXxyiXBBJKz7nYehFSiQKWsFLr1psJdUMFtHWnRZuSFueDb?=
 =?us-ascii?Q?NkaoZlARDwJmu/BZBZixxgpaOz0gI+/A0yVqtvt6dxKNvzBZVXTZcrIe3iDF?=
 =?us-ascii?Q?63ebqfPw2VPeTLiWcTeDrAMagSC18ftkrlMaYwRq+KavrTjI5SIwoQ03ADVQ?=
 =?us-ascii?Q?eDmAvqhdAEBDa/ot4QSnpomw6H1J3zK4tdhw1QYP1+7cP6EHeuEIA11X3TLQ?=
 =?us-ascii?Q?x3oQ7XG7plcxCQDNh8SI5tsVUxwYKLxs7ivIeeN64BJAarRX+EwoymQpeXND?=
 =?us-ascii?Q?PdRRyVnEgRdAkPC8D8Lqa4MCjyize8YnNIwU5p0juRDXHuFtIxlAj8Kb+2PY?=
 =?us-ascii?Q?rLDTG716S8DBUsg+WkMhVcr7TBN5mRzaCeE20QVBmBZ+JNn3JhIa0QAJe3CH?=
 =?us-ascii?Q?aa7mwJQJw0NVLPe2tMVv4OgIsi65rri7aZxDGw5vyWky+xxjh52HmpeUCx8R?=
 =?us-ascii?Q?zjJ64YgP2US60kONun7lC89JjsXTmgvDeJePKRY4PQqc4D05YQFvJyOd7nVS?=
 =?us-ascii?Q?oeZX/UYbJC/xo3psF4RNlQF2J0I4Q/cnKZ8IVSvMo2kgFnRA9GzYlt/eMJ6m?=
 =?us-ascii?Q?oVqjia6OYAl4CQCIFL0Ua3Jrdtwji3cEZ7EZ6cPtLAeevGeX4zy1VMER3HI4?=
 =?us-ascii?Q?33+nEszzodgILoiLZhc/Jpwi2uTWWwZvj8VA42L+TYbQadYNN3BHXH/82xrN?=
 =?us-ascii?Q?WWXTserNPBGpwhhg0Axt0EcNzKmJdzoeSmUS7ihhFLyV5OzL9Snlpr3pw3f2?=
 =?us-ascii?Q?/GhLBH0AFKAm2TrSxYVPWj+afmOvEHw743tMFrOAFunQIgnGMI3SR4HzsDVV?=
 =?us-ascii?Q?8U/rBpLsArH3bp7JLmBG+3f0LhgV4qBkzDIb1dh4z38SMNcD32UvLN8If1ZF?=
 =?us-ascii?Q?RrCNMns/sIIoe0PcVqgOtUmFOZu2d59ZtKzWyYc5VzuAlog9baT/q/iCTkBc?=
 =?us-ascii?Q?h37XSsWBTtuHqGEdJSLrGIOdPIk26PfexSwwPmJugy40560GibQt?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad379f21-c6e2-476b-8e3d-08df5a8bcc80
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7216.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:14:19.0718
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Jfmxbeae5GR4JGuXhU+9yorTe2+y+SgfGF5UMWa15rkJjXIcM0uw2QX1AvLJxi7HuOoV4hjKQlxylylhXtdKpRztpWu0Ic5UgLK95hlSys3xsbmUVb/9nY2YFrBwHyD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR04MB686841
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_011422_856813_DBD89AD3 
X-CRM114-Status: UNSURE (   8.89  )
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


