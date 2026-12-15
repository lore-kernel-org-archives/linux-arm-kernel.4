Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711D8606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eJVyqsQS;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=TIfv6qer
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XRfDojG3C/GUfm0Rw5Jw+GKSTt9x++DMHgobukx64ss=; b=eJVyqsQSrpBPuvgU7lYlHFtACL
	qZ+q70/OIcVzH3Ov62MAnNThQCG+bVqB1DhqM4iI0c6unMzRA8bN25B0wIuuZxgqiweGkwllPZEtN
	vzsvfboLeZEPPKdTTwdMAldhHT5APeHs5k7DJegYi57mgxnB9nwr8/MYx2G+e6SCQmCAWXGaIMVac
	ermv253SNE8YXK+18tJE/Me/mUGs0Ym/N/sy4L3pgcS7RdpQs0MLemN1PS8TA6KHmYc02ZybHpXH2
	/h1Ojs14WY2xySoUFgzWLO4KY79xeDqzHsKZnQ/YB2D2jsfUg6nrKVhTHrMBVMgyR+KEa/1m/eTII
	kl422D0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRzq-0000000AYPd-2PNN;
	Tue, 15 Dec 2026 12:51:10 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRzg-0000000AYJ2-1XbT
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:51:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I5Qss6vhcdEwhJW/EWyJZGL2yszwEjUmiJ1CLx5EPRlKTQNhC7aBP6QwhfdlhzhfxfQKWlOw5SdNRTsgx2+RdhzOyAN+UgNpGWRjOz6471OjFssTr5F1vZ/oe0hdtratvuHIcIHNKQbcs2paxYSFFIHE/i7oRY6FjW1MPTbscKjry4RufOX7h7ncoXydn+KsZMOOr1b3I1xqGu5HM0F5GtfPWGJI0M/SLJgNuIfXFecLSko+D3xqEc+6lMvgLG4mv3o8VYN/0VL6YjH72Xk1/x1Mua6YxvbipL/UkbJ4HZe2OjxQMxHzbL2X4ohsgB082qrFGibrFnYVFYd66hln5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XRfDojG3C/GUfm0Rw5Jw+GKSTt9x++DMHgobukx64ss=;
 b=X9MQSG7jvWOlrr1WpElohGh9/CegFfjruFZwZPQBAnMSnTGF3ddGioCA2tyMAJoCiAMRkt2e/wyuUyQ+iD+lP0L042w+zdHlZHAUi84N7tpK4nsn+tPkRraAtsBqxzy6uLfhm0888qb/jRS0wr3s5AHgSUNJjDgxXGB5ybQpwhkgVEzMYwl2504LIRTbV2QWm7QbjkTC2JDReLuS6Rbd7hahUKTqRIifO90z6gPv851pqmGbL7rTCwS8Jz22Nv4zKPPs/FmqN0Q8PeSgvesxTjxtOoraQIxqgr6WnbruXq+Q6G0NbNeALrftA3Hf/4g1USAge8bIuTkw+xXcQOJp0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XRfDojG3C/GUfm0Rw5Jw+GKSTt9x++DMHgobukx64ss=;
 b=TIfv6qerCGi9ICSvMBeNyoE9i1itqimip/4ynz0iUTvj3ZuReg/996PATfamey1I7ektIGfnbCxDZ5b9yGsR9xdh5OkqCM8WeTlBK3iXELV9v/STEvjYTX+J7coULczyktiErcAkCDsGJbwFHOWpAUIrz6zUbs+uuNwP49HnFs8oOWLxB3yu9BK6dWgZADjqMES2TaA19XfQEzQzQm8A0gZ0aSIHcnT9yIW/k0dgfWUGr/BpNRe6vk65utB4Y00XpUwdn4N+S+JgSj/ui/xNfaPwAXki5oTK7JREHtBeavxXIeOEaGsgG85sNe8Lbb528hXyZDEdr9/P4+fXHRjE/Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by GVXPR04MB10150.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 12:50:35 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:50:35 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Frank Li <Frank.Li@nxp.com>,
	Frank.Li@kernel.org,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Alice Guo <alice.guo@nxp.com>,
	LnxRevLi@nxp.com,
	linux-watchdog@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH v3 0/3] watchdog: imx2_wdt: Allow deferred probe
Date: Tue, 15 Dec 2026 14:50:21 +0200
Message-ID: <20261215125024.2253228-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0435.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::14) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|GVXPR04MB10150:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8ffd95cd-cd84-499c-b652-07aa9de1777d
request-id: cff3ffa8-e4fa-4693-a546-08df5aaa033e
X-MS-Office365-Filtering-Correlation-Id: cff3ffa8-e4fa-4693-a546-08df5aaa033e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|19092799006|18002099003|261009220027099003|261009223327099003|10067099003|261021121427099003|261021123027099003|261009221727099003|261009221227099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: oHSBfihOXkGGhjHNtWz/XYBv4NHcXS65W/PSfIom3oO32j9fViXeaqGOb6bWJ4yhVzp/K8KDpsRe9/HenRFY2nrtDPynPzrwHXUGJefVycX5x8ALcRNYWK/Vixu69bZsdD7U9wfdIJnoRj+wKh+tYzvYyqIptY5M+iOTHGdIF64IfjAbpgAkbxpPf/xGRLrQCfeW5yU4UJbeOy6nl3RfDxCa+IW9ixpzl9jYygFbFiFeqDrJQ+O39JeUZYFUutT0K858edqXHcYfunTYircvAouBPCUBnFsLlrbkMal1DlWBX+DjVKM2ulLJLYR0wOmDNBGhTZcdNyS6DLHQsixkysUJM99OWLc+JpJUc9Ts4fDUDqsjy1leSJqsCUNRCv5f7QOBIlI1iLwk7cjhqBxlOcMHe8vS/5bKKSzpbbB7Qfl3I6V35xKONs/zAybvDrpdwUlyPi+QVqfA9q4IvbOw0nmRS9e4kxFW0rncdY7U4aNRbNaC2+G+x/CI+DbRsKUVveNl6wtK6EKE/dMDl4D6m0EYUYe3vMT9QSWi8BvvGu1DLoK1oYAO/aYRTAZHuW84G+sJHiwuVfOen66D/qslAXb/JB6v4kof0TPOxL7xki70GjaRcDab8frmjuGW9kUg
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(19092799006)(18002099003)(261009220027099003)(261009223327099003)(10067099003)(261021121427099003)(261021123027099003)(261009221727099003)(261009221227099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?WhHtRMwMN+OMLUzMDXBHr64kpHuAcARdhfO0OBPmg0oy/q2jdUZgm+e6WhxS?=
 =?us-ascii?Q?0kZBKz/3IsbZaN5qV4jXa0wqSYTgaAIl8fBkveVVtQplWVIPkfT6iDsYmln5?=
 =?us-ascii?Q?CtPUYEQed7L8Q2QCHceC2pSo8jVmfD7Lf8mTesNtKdD1mB3tzyyC84fJ9Km5?=
 =?us-ascii?Q?/XqxBYIR7QPwHIyrv7BXI3+A/jiiSX0hkKrxjbFkHoCRL1aI83Lbh2wOfORE?=
 =?us-ascii?Q?Hvz/LLYpwntlDXkqDooIN8enKeF5P76P9zSceRyD1y+F4a+siw+j6gsOH5nV?=
 =?us-ascii?Q?RMKwTZzDjw/lByIVByRkdKXJwyDM82LcklJ2pDfrGfYXHjbLCBT3h56k3519?=
 =?us-ascii?Q?FvA8DdIQLfLA4DOxAR9lR6DPO6Ua8rVg7JJzS7cmTT0W5LQmAoQbLwLwvtxd?=
 =?us-ascii?Q?16nrv43hhtQusJPWL3KxIhNoRq7uZxF9oQfTj6sqJdKEGzPhqzTU4cDjMr8V?=
 =?us-ascii?Q?SwPCfvutKY/KDh0dqLcRiHkAkUOCz6dI0DwFJTe81cZHXAFkoTfzhGPyJ3ft?=
 =?us-ascii?Q?wxP133Tk2LepWh+HWhnZ5fmU2Y4bgmk7dwKV8DqwoZ71nxWZSaCK5cx3tn0L?=
 =?us-ascii?Q?vv8HTrDbOYho14RzwGAIOJJUc1H7iB7hgTf68iJ5a4tEumaeSvDLPVrqJQQi?=
 =?us-ascii?Q?sbmmzqGrnjCR8RYsSExJiQFN9nHCfW0U0lDIqYh3UK9fZPL6bHj9TT7tq542?=
 =?us-ascii?Q?PBJ9rsYjuThvjf2Fyv2186SLXyUyVy/ayLyGnj7sajfVgMLFnxZlte6dH1ai?=
 =?us-ascii?Q?vUkJYWuHB3z4xD6GTRnCTHTKbC2OtNVkKWhvj54yZpH/P0lGZCIAZKgyZ13R?=
 =?us-ascii?Q?wZ6YmGFF9ezfb0yqSMqgDjr8y2wre8ng63cyIp7M65INBIsJRmUOkGDcLUY1?=
 =?us-ascii?Q?CUN0TJLw+gyxHnx5haJfG1x+NFlaIUVKxFQKVpMQSP+V2VIfPpK+03+IVIr+?=
 =?us-ascii?Q?NVFvy/z4flbuCmIUgOKtJVR88PbVqye+toedMxuxP9LT+YjnPeGVinFT0eaq?=
 =?us-ascii?Q?Zcd7XIX+5g7oJHMU03R3Hy4H8wr1eBLSr0GwFpCZwC3ASCUl2jPo1zRfLXVI?=
 =?us-ascii?Q?7AOzmE0YU8sSOhw8CobCOHEnvJQ3RAs9iXIpRw+4q9+Gg3QD3PTBZVKvGH7F?=
 =?us-ascii?Q?bKk6vN5et6VFMEqzhRIK8mzgwViWTqz5paLd0eUaKsNQEkSVvaogn16Njkii?=
 =?us-ascii?Q?obyAkgZWj5r5ilgz8D9Y68cpwIoUEI7i1ZnpnVLf4qIPJusGUpnS4UkCmruR?=
 =?us-ascii?Q?8z5SnWkzmJQyzxU1B+OCLvlqv5hzkSdaljuZ/AsYbNZc6gwIO9dCyMumjaDZ?=
 =?us-ascii?Q?dWsRyQGrxTcafobbWMTuSt5fxbAS5uM80WNZbblL+v2Vb8tnIc7017n3vhIS?=
 =?us-ascii?Q?aI4PB+YGaZWKe0qnL+vLS0LFWWD19eb7rfibowCimHDQHUTTifJ450hUV33x?=
 =?us-ascii?Q?2mplDZt9+q+h3uNvLn53wJRs1eA7LVDY9J1fRakBFU8cb6cKxh3n+y/PmWIk?=
 =?us-ascii?Q?1Q6j2GUewwJpm0TMmu+/m6LfYJpunGrixzpp36RQ4tAeF6JH3yga6C20C5Pc?=
 =?us-ascii?Q?hKzHD0Uqk2KohC8IwEZP3DMzzvRQD4Y/wNab9tNfYmB7VH5xbldCLNHQJ63y?=
 =?us-ascii?Q?uQEIfMCZ6EZF+0DYeWZE55lxW4uteBLDUB3ZTRLWkbtvnx2MFHD59q6auqCg?=
 =?us-ascii?Q?gUQNLTIiNl0GDLV4xNLcOoyuQ++0sXuC1d12Qk35gS2sgtwagiUJ0P85T90M?=
 =?us-ascii?Q?Qz1K3EDepg=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cff3ffa8-e4fa-4693-a546-08df5aaa033e
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:50:35.7417
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B8173ZbuTJ+inP7oKliPacuTy7s2tUfjYwqh92WtOEGyCiBduj3mfKQLAi7y3t8L4j1GtLUGAUracU29RDU0/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10150
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_045100_433970_953AFBA8 
X-CRM114-Status: GOOD (  11.64  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The imx2_wdt driver is registered with module_platform_driver_probe(),
so it is never re-probed if the watchdog clock is not yet available
(-EPROBE_DEFER). This is seen on i.MX8MQ when the CCM clock driver
probes after the watchdog driver.

Patch 1 switches the clock lookup to dev_err_probe() so that a deferral
is not reported as an error. Patch 2 moves the pretimeout interrupt
request after the driver data is set, so a pending interrupt cannot hit
a NULL pointer. Patch 3 switches the driver to module_platform_driver()
so that deferred probing works, keeping sysfs bind/unbind suppressed as
before.

Changes in v3:
- New patch 2: request the pretimeout IRQ after enabling the clock and
  setting the driver data (Sashiko).
- Patch 3: keep .suppress_bind_attrs = true, which was implicitly set by
  module_platform_driver_probe() (Sashiko).

Changes in v2:
- Fix the Fixes tag to point to the commit that introduced the driver
  (bb2fd8a844d3) (Sashiko, Guenter).
- New patch 1: use dev_err_probe() for the clock lookup (Sashiko).

v2: https://lore.kernel.org/all/20261215121708.2242505-1-stefan.ghetu@nxp.com/
v1: https://lore.kernel.org/all/20261214092625.1991339-1-stefan.ghetu@nxp.com/

Alice Guo (1):
  watchdog: imx2_wdt: Allow deferred probe

Stefan Ghetu (2):
  watchdog: imx2_wdt: Use dev_err_probe() for the clock lookup
  watchdog: imx2_wdt: Request the pretimeout IRQ after setting driver
    data

 drivers/watchdog/imx2_wdt.c | 29 +++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)


base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
-- 
2.53.0


