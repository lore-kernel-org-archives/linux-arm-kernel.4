Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E6A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aJXfJR3W;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=JZjID0Y+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=F/bgtGnnHmWbOqjqsl4stubsunwDFc2pdIdO8rKnyi8=; b=aJXfJR3WHSCQqZu/Tde9GfaQyy
	tRG4RgAo2ZQxiOi7tX4dXobG76R+3L6kLm0BmLkYfa5sbA+uVVofyhkbMNvS1/vRp6nTEbLA2IBBY
	+yE+aQeZuXo0z9qa2oN8yPoUBpqSyNUee3r0Gfa9TPIn6umiQQ+rWFNVSi8gBs8+XCapojRbK90KT
	VfjuOGe6jJIhEoqtM4K9AH5pfLyoqnRKhRwzASj+fzosMuFhI5hLNdd+0/hyynXPmw8jve9WGdecj
	C+7Nj9GIWxQzo3QJRsqkLOkNevjTH+/Z6ojvNQBRpBFLWjBFv4tMpM4tSisBzBwVyn6KQpJYp/ydX
	dWnkiO5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCnx-0000000BBnm-2z4L;
	Wed, 09 Dec 2026 08:13:37 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCnT-0000000BBid-3UjB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 08:13:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g6MK+Y4H1b99QOKeGjXZcLTLvQJ/ERtoiQZefzDLKdj82Eicqs1/yJvftEFxJVb0AUNPudj4jrvaazjT00KlxGBqgWLWQv4fE0rQV4zEP2tLgCQZ7bCMG286VgvFz9x9gAuUkoIl6xZKiH/ha6TSBk0O2UqaXEwn5OJe0C8vezt+6+Wxi7LmeSzFVWXB2R8WYLYmkQQlaNwR98+gFD/R8l1HDBUkwQAP7wyDd0WKC6V+y1hfCeAJd0g4yUeqAV/iv/x2ciiUblla/aYYLPGF99d2PRrWY0VNfkQqxY7RCeA5X0wlHt4dnUw9EOYH8rXHWyENRNSLCyz41SpAY53oxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F/bgtGnnHmWbOqjqsl4stubsunwDFc2pdIdO8rKnyi8=;
 b=iDCXHF+Fv0b25SH3rNS5AIW20zwcLlaW2COhKxEFDqzibDn1URyAT1p0SVar2zJHiVVRJnfb2tY5zFn1CRsSOPeFZQDPVufKucqBuP1jzTD4cm9MbWHzrzlInIiDHdXzqgsILvxGalx4Ia06HA5f6c7BEfZnZAPaCefi1rjvexrDBTC9qDEzMQle5OYUBatxV+26Izb3o/Jt+FbMgNO7I3PrSpUL+sAOkS1OlCb1hkgpHyIk6cTuF42XEhoJdZhoTJrQBLRBlmO6GUJIY/gLXmr9tqY+TobCLuD8in5jLW2lAmPHa3HzuxVSelbr9qsX3MwJ7Uvbv67xlVZcB9I+og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F/bgtGnnHmWbOqjqsl4stubsunwDFc2pdIdO8rKnyi8=;
 b=JZjID0Y+40X9XislLfCX+NfGwr+Ecv2yZfzUwv05ihh3OuhcV3akBNLUGPI8SfwxenqiRzF/aGsArdyeGzX0dj/zjTl2HGjWU4rmdruf89dQmVBxxuxqCvHqFhG6mgPblSuhn/eGbwcwHSzT9BAP1kM9RW2Wc/Xh2m1pLMkkarn6//M28Bjl5+MPsNyAzcqH+xTSEHXmU5MsBg3JKprD30G983MGWivJMmknzgYVdzNV7XG2k55h/ZMlh+pQjxfckNJSQ2ATafKrONDmRBi+qe+IZCcve0LHfSLiVc+sfx8Er+vCoonsSPRcY7/CNreZIBaToTOt7ZYjS4hpGesZrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by VI0PR04MB11615.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 08:12:55 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 08:12:55 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	linux-input@vger.kernel.org
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	LnxRevLi@nxp.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH] Input: imx_sc_key - add wakeup support
Date: Wed,  9 Dec 2026 10:12:41 +0200
Message-ID: <20261209081241.206089-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0132.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b9::10) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|VI0PR04MB11615:EE_
X-MS-PublicTrafficType: Email
client-request-id: 382a4228-b07f-4dc3-bd4c-4f2d35e6ec97
request-id: 9172c7b0-f835-4609-ec88-08df55cc3a2e
X-MS-Office365-Filtering-Correlation-Id: 9172c7b0-f835-4609-ec88-08df55cc3a2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|19092799006|376014|23010399003|366016|18002099003|10067099003|261026121527099003|56012099006|261102123227099003|261021121427099003|261022075727099003|261009223027099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: IsCGmTuZHy+gkAy999K0GckA0VxLojukG3+QT/dorCMVXr53NyHUlYfo/2ck0GRPqIRYcCtNJClDYlLgLTqvRctLOOIVtfEMSxl0dK4709xCLa89fs5ymHfrj0gghCGdH3cAQ3NDw4FfSKskJN04GD2VVHhOuoO+zgB3oAxH3KQfD7ZXTXeNTrOH0HOrdBiU0SgZIwBvsWAAtV9ypFP2t+Nl5Zbh2HakwOGpvDMHNTTckp5QJsdxXJUG3hfyLK2ppLHoLLYBRsFKdmQ5jQYguIphZp2Z2pIfYQIjhO3rxpotDC9nDuhZyYPbfretB9kv8UG9LzWh253vpij7Vy7IDRXTR+rUkp+rfeZKjBhEUi5VKz/ID1GC+REYPQ9MsyI6PKQdhxfP2DoZLgmYgGc0yVxVTIkqsCqiFPv1s70tKEc+sGgLWoSfrN2dYGmMq+snbGxwCBjWOM7wngVfdpRq6/67BzUvZ71jbwj9wNn08f3TwK7F4CfL484FN4Dt10HgJ4Due9zLuegkcAm3vxsPB7ufhKgDS/32SfstS5KzO/8HgI7RmHsDdWsQf5K7/7LQbh8do6+Mywy1268HJoGjuXNZTTQsCSMBR34nLeudtFW0aIlGUzCXpYCB7NWrWLQ7igWFZUTnIJqc0LlgFX4OZDAQq1KihC2+2cCp498wV4g=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(376014)(23010399003)(366016)(18002099003)(10067099003)(261026121527099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?v+qGaLaxmwBHyd238OwTBn62hbUKyzw3pHng/6Mnk1PzJcot+ckHuvAj7ItK?=
 =?us-ascii?Q?9cq3leOzJoNcg/ZEF8/uQc8WKnOApEiMyxEsFwkinxCDKgIPdUGC+Tq9WWK+?=
 =?us-ascii?Q?G0mgQEq3dlafL6PLYWFP50F5vr1ZVTHweIsbfxyWe8yXb4AIg2HZXhRBkHoe?=
 =?us-ascii?Q?FDyIOyuj93/bh5w6K7gJzMETEIp/QgnYhhhQqTMpA5nIxTXuh4tXXer2vBdm?=
 =?us-ascii?Q?fEAz0FIiA2q3nx+JAmOk1CiuTocgkN2A/YyGEZ2Df/sqpnK6BLEsXPRMZ/e6?=
 =?us-ascii?Q?teJWamgsrycgCdUjy/BSoccDwMwu0JRoOWFjlS1ogXFhcIM/76tVpU/5F8qE?=
 =?us-ascii?Q?fYOjvgmYsGIVNoAtwqITKAPggP+NOy6nOOXtyNhvqeaF7j0AT33c96LVrVgc?=
 =?us-ascii?Q?r3ypq9Z2bShIAwYZb9FKwO1LbXYcwrmPyExvYsU/M/Hu4rygtcr06510v3OW?=
 =?us-ascii?Q?dzzpeWXK5QqZggCi3QYfI9TwBE00dyEGdkB1aEe1tfdj2hbt1hxdxRmvZ0KR?=
 =?us-ascii?Q?+AGAXv+oLoD6LjjE0KqrUOblYTYlyTaMgZw7WkZeJyC3twfEWsyZr12NnHTZ?=
 =?us-ascii?Q?Veh9lvoWT3wvC7zu6IrJOhO2Px14tjxCGw753ASOreo/25H5m2xtFEL/FxRM?=
 =?us-ascii?Q?KNziptY4zQApCYdEzArh/SqNMoBy906ZZ2071TajIJi+5h4ieaSuJdyST1Hi?=
 =?us-ascii?Q?2uGSlN//igLoON8rLsJVfpAYW3k4C6SL3JmAAeg6W9ccP0ebzBL82rosI87y?=
 =?us-ascii?Q?zvcQ4QdvEu6KFMt4CiO0sVAXTOcJmodr6jq1VeaSs22fd9cwcWsgK2/P/ZCk?=
 =?us-ascii?Q?QT/3CzMGsbUkEm1vzWb0xssmhN19EubYXmCZZkZW30qoaRshO7Lw8lSMhZpU?=
 =?us-ascii?Q?h4ghDFz2uiljoCSYK4DXbBID7qh65V/jTMcPBKRjtAns2Xwn7XUUHvOYx2XK?=
 =?us-ascii?Q?jD/erg1/fXqRt/TdLGoi7MO/oLpLJMARl4iY3A/2wWXm+SgaK71tdyTX8NSj?=
 =?us-ascii?Q?zeDRNk7uUwHn9YRCkkxFtLUPL+Z0hRD55ruk2RAD6EIm+6oe4ty3UiBrp4iQ?=
 =?us-ascii?Q?Hg4nWTX8dqZvC0OAEj10z8FHd2cTRqnctX84EuGkSapvrXQqviwflRen6ckP?=
 =?us-ascii?Q?35A5mTdQ/X8iOSSRSK9eSXzrHjwcAZqGa2ZyXFK/IOzXhnhTfKpmlIXOhU2l?=
 =?us-ascii?Q?Venel7msZaI96hWVmbJB+sGSyDN+r1KqwCb80osly7a+1k03UfEbUE9syerl?=
 =?us-ascii?Q?7FupHzMQzSKVbv6fLNY+nx0Cd0rnEUloAmBX6kQnFcWtLZEBof1/tAoTQEB7?=
 =?us-ascii?Q?tppQW5dSOxHtx7eyeuKASNII2x9lCwg68TUe3o4KMM2j1yTkxKUDCfio8elK?=
 =?us-ascii?Q?V4t7PZ6SieGvwLyBaZzK6PM8eZ3bPboarqEYK7riuO6w4thDWaGhw6iCfD+C?=
 =?us-ascii?Q?ox3mfSj+pMCPu9EM7WDdw5yLt8WFG+p+F45h0VtB4AuT7pp5TBhRe9MwJYqd?=
 =?us-ascii?Q?EbdaV+tKkuHLuqHVVlU0O5tgvD5Q9j9Oi+UiyU9GLuCLCtWtF+b3MJyeKmlY?=
 =?us-ascii?Q?L4erjjhD7WkWdoM8Z2DgchodrtC+uu/iqeUXll7G74P2UxGHbiFlVqTRr4q5?=
 =?us-ascii?Q?GSzvl2VFn1x16MkyZ6G15/TYZZES/ohePW6j5k6zfcNPtszw+2ZafY/Whral?=
 =?us-ascii?Q?2TKdmH7N7ZhrLPMi3oXajND+6dRidkrukpyR9fJ4Jo427qdVv6xKmkdSlf5H?=
 =?us-ascii?Q?p7NIJoEbOw=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9172c7b0-f835-4609-ec88-08df55cc3a2e
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:12:54.9209
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6/IoSZG0cyzsgYTGZ3ZyAkvNysg8Us8IoFVccbBnfPRXO1S/4w2Qlkmc3pi8fkZ23xsNJ1lJuvWzb175XCNzUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11615
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_001307_903112_6482CBAE 
X-CRM114-Status: GOOD (  12.75  )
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

From: Abel Vesa <abelvesa@kernel.org>

The fsl,scu-key binding already documents the "wakeup-source" property
and the driver calls pm_wakeup_event() when the SCU reports a button
event. However, the device is never marked as wakeup capable, so the
pm_wakeup_event() call has no effect and the key cannot wake the system
from suspend.

Mark the device as wakeup capable when the "wakeup-source" property is
present, so the button can be used to wake up the system.

Signed-off-by: Abel Vesa <abelvesa@kernel.org>
Co-developed-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/input/keyboard/imx_sc_key.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/input/keyboard/imx_sc_key.c b/drivers/input/keyboard/imx_sc_key.c
index b620cd310cdb7..418fed4b09343 100644
--- a/drivers/input/keyboard/imx_sc_key.c
+++ b/drivers/input/keyboard/imx_sc_key.c
@@ -151,6 +151,9 @@ static int imx_sc_key_probe(struct platform_device *pdev)
 	priv->input = input;
 	platform_set_drvdata(pdev, priv);
 
+	device_init_wakeup(&pdev->dev,
+			   device_property_read_bool(&pdev->dev, "wakeup-source"));
+
 	error = imx_scu_irq_group_enable(SC_IRQ_GROUP_WAKE, SC_IRQ_BUTTON,
 					 true);
 	if (error) {
-- 
2.53.0


