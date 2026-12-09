Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC65606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WArjhNMv;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=E9LSkERQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wSMjco86mPK0zkr+EmS2JM05PJnPMVDHB7xyFjIQVus=; b=WArjhNMv7Y1eq1elNuiIFgMCba
	jufybIuW5CBWDGsNcSDIOg22p18YPqmMj+NdNlOLriC/Z8zZsmzwHDF8r5ZIPR5v/0TEQf2qHiTMA
	c6lVbOL1ItDOjGXrw3WSIox9Z+yGoJIgk836NRdqmdcIRaNT57QNP2nnGWoQglfgYDpySdmQ4u1AT
	A9UfrWhwB4QYKGdz8NQxGPS6LnrMQG8M53PIEMtCfkduwyxRLZoOSL+EdYHq0wU1WvKGixpEHzN8q
	kRITrktUsKqHBqPGV2tr2zzkggZPYn6KM2OMCzoQce9/PzIX4VWu6qAH3B1GY27w8qME9nbubSs5X
	ditndcwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEt5-0000000BYSZ-16vM;
	Wed, 09 Dec 2026 10:27:03 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbErW-0000000BYN3-1CZp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:26:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jiFlSnBdHmpRaXPAEFkoKTIqrjntHGjA2F52tEIIA+gh/UX8/suQjJQCx8OuAuz96yeWl3vrFvkJQuWfqP0VwN0ic1k/eeIdzRCZyyKg/bePvpKlmNwcsMOzsGw3Nb6Cs0+1JLMnikfR3oxqUpA6L/A1XBa768QA+TrfhRiloNskPjnf12PO57WbdWjrUHelZxCglpPTbdtdB9L5PqY7iUWjxSELQwbRJdLKn+c4rr8PB/C3bBHEoLoAwf8mpfRtqEJH5GFDdBUytK8+LG5s9ij1QTE2scFVikHFmYLJuICGnZCq58SK+3DXP1TLYeGnwr50kmrZBcQefLCs8q5T1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wSMjco86mPK0zkr+EmS2JM05PJnPMVDHB7xyFjIQVus=;
 b=M3dawRtwQ/UlCTvqzSeyumWwryf8WFlgTRo7aGimZTpks2/4NMCdrm2Oo2n1Sk0B3PJ45k26ihMYWmnqOoEpw3uNbftQQ17wLWZLKD1BQMx4mp6zE70fFSoouFPJZV8RsH5h7dNbt46Pu/GvrRwpkjpg1e07Qz4n6jd0qYCmUH1ZJPm6CPfEkRYRA3SfNJbzQ2L7Dl2aiItlpxfs6hwcDBR4CfCoyQB49zwLX1ZfU8htpghBXa2I9yDSdonMYpgXwROvjLi149bo/YILJ0qAVXCPNulCwKmfXdItfZYOia1sCOmLSb2r0NUcTWp3a1DHLu0XYOus67pIM/+0o3LQwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wSMjco86mPK0zkr+EmS2JM05PJnPMVDHB7xyFjIQVus=;
 b=E9LSkERQ8DxPzNH3Z+8LDj9x9M0YPY28kwVopMzn+xnR/0r2wUMGWGmMXKMVqqslqq2PwuLVVo08pyI5xvDV1Ibvn/1jXcX9tGzeq+Cu9+MnUlvy0w7YWwJJPd1w5C8rUuq4gpthBVzfMfI5VV4tjWIePXHqp/lo2gwwkasnCS/sXBJD/a0GWmxQszaI43bj7WIVggWQPJqAToulKe6yJKRcGSszh/0unAGOlvQPvRHS6NJcw8cw69UA/1jsx6dT1Ho7xePr+ML9eoHSGizHxZMs31h24uOhiydINxuQUtz4BGi631gN4MMhgdUR6qQ3028AuE2okJZ4AZd/mQHF/g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by AS8PR04MB8231.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 10:25:21 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 10:25:21 +0000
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
Subject: [PATCH v2] Input: imx_sc_key - add wakeup support
Date: Wed,  9 Dec 2026 12:25:08 +0200
Message-ID: <20261209102508.253777-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM0P190CA0004.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:208:190::14) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|AS8PR04MB8231:EE_
X-MS-PublicTrafficType: Email
client-request-id: 3b8a5e0e-0fba-47c7-a256-3f8bd359005c
request-id: c37457bb-107f-4ad0-5add-08df55debaa6
X-MS-Office365-Filtering-Correlation-Id: c37457bb-107f-4ad0-5add-08df55debaa6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|11063799006|56012099006|5023799004|18002099003|261026121527099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: fBK2f6MD08VqDh+1Bt1jGb9vZTcRSliCEDDrxU3TsM+DBPtSWP7F0EOZWgMc/yfCqo0VajekAV7rYQgYUo4rHustGdcLBESLmoV8OUFyySC7+zS7clK0cUyHlOPhfiouRzvkE82FmPfh0f0L5Ki2L3vuoXTjgc2jDbSSVvVxl9tU4KYBrYxFFT9HvcFhIbDTFx9UHNLOMIxMHN53K3tCrgqv3FGEP7ULvIYYpDBbqHlb+2f5JRjXDqHR7wVWBuvLEoTM2mcfoIuxDYF3BYi/pklarSHRW16SlOKPatoYO8ujSOpRbeIcghDTM/OtCTEylDeOjT8c8lETU/OETvpDHSmF48fwuRr3q9SaEJpVg3nbgWQR6nyQzSPrfoICGizZ/J6HkJu4hjKH0IixxInNTVVSQ8rhZJa+c5RyRob4HqYS2OAhVPUjidNL3bLRjpVmJ1A5Fzv1PMMQWkch/OLf5Xo0rVWnHmQEiEc1HpswfVDDI8m2tulmtFvvwm7s/0WHJ7CjSD6xc/W5eHAJtxXPMTM2D5AIB8G2XYcQl5wMNSbROl8tHRrM8Mf+v1AdFrSOdcOIouBcfOs8NmEcDdmzTjjcotUop65emPQhQxEiBuTnKgouUzhnWTgWzz5VDriBWNQpybmcc+XsHnJtGMueOkemboqXJtE08eQRRjWaBMk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(5023799004)(18002099003)(261026121527099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dtrHlJ14cR3gi2KTx9G79xzyYNXw+lYODIuxZJzFOSrk59oa12YwFIzbUF3X?=
 =?us-ascii?Q?/AOyJ70nJbq0wTWc4mOALU7dvYxvQAXI8yM6uWUYARDaKDKlrj7DwU50uCAj?=
 =?us-ascii?Q?bfTIkHVGT/3uY4hmkBOjRCyJvDYYWwWpGgXhJuek5aYA9Q+NzofX5gKXq3M7?=
 =?us-ascii?Q?E6teuYNiB2jd75/qhYUW3fnvHl2h0jnYWnY5F+yRcdSbKeEwl3Ehyr94oes8?=
 =?us-ascii?Q?n4iY/gwShHDRVxoNswvjAH92I7s1z5Ojw0ohcuSFTJPN0RyKsx0RQJ6ldaPz?=
 =?us-ascii?Q?Z1MuAU6DuSCVp8AQ0jAmoeLY5rYIgiOZpearXwSERBWherFvNLjcHiz3SYgg?=
 =?us-ascii?Q?ouB1bo/RfhaWezNnXzigpazIlCOyeKzqAsN5EKZYBnwpyMLqSHw4B5Cxdol9?=
 =?us-ascii?Q?rLLaFTCDH+JR+lAm42Yan1U5mDEA9M0iUSgqsmDeoDjX98gg4YjyO+jJo61S?=
 =?us-ascii?Q?OqMRI4y9YdLzZdNIMjdzJSiqEls/4OHneLN/T9auBRw2L+iM9+ksbilN0YRO?=
 =?us-ascii?Q?06kMwYnL3kgkc6MzBtcjeRyrA1VWYyp2fxy4icKboR/m4WUifD6J1H9nDMR6?=
 =?us-ascii?Q?w3MySw5I5ZTXHzb5PKov5J2BcJFmg3XVdcVZ6cL8KQZlEoyW1I1c7W6LD6wu?=
 =?us-ascii?Q?bNvmm1d9bqUeZgsYtXjSUPJMyYiHyswlG02OSmMi2LXMMV2D+ysvvXhwsO+X?=
 =?us-ascii?Q?K0EVdSW3ce7RZuvUlTult/84LP3BpBX8mh0zv0ww7JoGf4AJEXa/cZhD5R7H?=
 =?us-ascii?Q?hK+8BY/uUHm5yRAo3C88424aHZbtNhH2TKqnSbMsJ90nQwIDc3D5ORIbNq4A?=
 =?us-ascii?Q?hA0Q/Ddl1Xu+y+dw2uspDNkjDeNukDRE+WhQ6yG5PMbuTgGj3px6AKtu0h+r?=
 =?us-ascii?Q?Ln71E0noROBh/tsuU/ipLet1F/iD/J60ngzUl6i55xvrvbCLxE0WeCZBrmo8?=
 =?us-ascii?Q?j2dcRSrrp4ROxyh27TEHBDQODWZYYzVBCieVfZLCrHljw3v4UJBdtzHE9Z8m?=
 =?us-ascii?Q?RoeUJokSp0+VZO5JoIrZvHisDpJOxUuzUtskAVw3lrHWnwFrddlGJvjYqSs9?=
 =?us-ascii?Q?NPeoPRzoKVxufa8NBqOFderCt1T2CJWYSwsX8SnK0cMLyejUqb+5DH7H/uIS?=
 =?us-ascii?Q?TQrMzvFFCJ3kHzp1FUrT1TOOEDy4Fp4MR0Od9NKFT2e6SDFhoduz/chXcGDE?=
 =?us-ascii?Q?ui5klmr3p14uBjRenFmUGPNpXGeP0JrT6IbAYI0pN92PrXGghnTxCXbKYwxl?=
 =?us-ascii?Q?iZRiEMsXKsDca9MH+YyJFQIxP7DoaThOHDwbzthiGBjNqlaO6rGZTmbmBTFQ?=
 =?us-ascii?Q?8WZqiJoX/2PHr5afbZi0GdDeKZYG7tW4RT7As6mX/SYnmb5lK+RsCM2XIoJH?=
 =?us-ascii?Q?eGpAikZCZW4JrgP79F1yxdL/9trcDf3uyyRa7f99q8HNkP8m3ViRRFS3WKNN?=
 =?us-ascii?Q?ItNUNPV1AKh/OxKMxxC7bBjZe8yUcO9QWZH7AX1EbpguHLo0tZY0jLMBAivO?=
 =?us-ascii?Q?6pVs96RlKcxyrgQdbexbqkPlN5GYd62VkE7A648+UgI57AsE4K4LOCrfW0N2?=
 =?us-ascii?Q?hGAsrw+mLin1CcdDtiMUbnI4Z7p3qs2KfZ5eHPtosC923WrDj40uUrr2CrDO?=
 =?us-ascii?Q?Q5BvBrDPGIRkVp2Go1O/ikbddHaThf8CzfDR4fCxRSR7rSfScMpVptymZmPX?=
 =?us-ascii?Q?CYlvsjucxFFISC6A3vBgLqg2shuD/C3wG7DGe+8P+UQvL9gGpFs+P8C5Vlqa?=
 =?us-ascii?Q?WNMtPWPeDg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c37457bb-107f-4ad0-5add-08df55debaa6
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:25:21.4362
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: da7se/4KAPlnX7bz9Zqpg9fmtXSJolz6kUQ3h/sUMmMEXhb9nuuKina2tt8PMsSXfmXUbwD+MlKTT6nC3NnUFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8231
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_022602_310693_8D7C6CAE 
X-CRM114-Status: GOOD (  13.59  )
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
Changes in v2:
- Use devm_device_init_wakeup() so the wakeup source is released on
  probe failure and driver unbind (Sashiko review)

 drivers/input/keyboard/imx_sc_key.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/input/keyboard/imx_sc_key.c b/drivers/input/keyboard/imx_sc_key.c
index a575e4d787b07..e22c330114056 100644
--- a/drivers/input/keyboard/imx_sc_key.c
+++ b/drivers/input/keyboard/imx_sc_key.c
@@ -151,6 +151,12 @@ static int imx_sc_key_probe(struct platform_device *pdev)
 	priv->input = input;
 	platform_set_drvdata(pdev, priv);
 
+	if (device_property_read_bool(&pdev->dev, "wakeup-source")) {
+		error = devm_device_init_wakeup(&pdev->dev);
+		if (error)
+			return error;
+	}
+
 	error = imx_scu_irq_group_enable(SC_IRQ_GROUP_WAKE, SC_IRQ_BUTTON,
 					 true);
 	if (error) {
-- 
2.53.0


