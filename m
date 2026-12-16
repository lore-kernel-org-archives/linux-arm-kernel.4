Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154D7606A324
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 09:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wkxFQ9CO;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=l7fmUUFV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mChSJWEi3T3cN3xEka1o5az7+aadvGAbMWIGeEpGwVA=; b=wkxFQ9COeYVifIM2wzyI9vXA3o
	e7ZK+eOeCW+djQEFZDbZ7z8IiSLOwL3IMZhT+0XDjyHmkAB2kx2PCb1h/Ys3vxVniq32lYdxa0BcF
	EV7EBBM/9zd7Bs1He9j12soKdtodZDjSFIDwLUu4Hj7mJq7MNm2FGBCEvL7miAa0zOOg+WgJ8Vbli
	a/8Ml/nzEO76KH7Ck8zv1ndLOXz5/5zY3tUe3r/jP+AEhZJAePBozHNg4gVt3zHted0L/TKA+G3fA
	kSUShcGuv0Z9H/d6diFVk9PRsjRTtpMzQiNQtjdzL20fl4ThRUIR1mb1p+YNDxY4pNIj/4rKSwV3N
	w5LO4+jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlEl-0000000D7fw-1P0V;
	Wed, 16 Dec 2026 09:23:51 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlEg-0000000D7cj-4C5I
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 09:23:48 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YGmTJdtHEUA97EfPpRLsABe0ILQwc1KIPCyqzAEm/gPq2R3nKakeHx2ICD9joKzZDSwAcLX+8RL6NbTCky4ZXLLbt4qoWoVxRr9hRE7pHYWYHSUe0djXSTpu9DsTOO03K5F3bolNQYVQ6F0sfRrhQBQYjD3oHJwVxBttpKz1olHqORQqakupH6R2Z7nkWcHrYU0GC00s4E8qqLnTRdHYEGxObokwD+8Q5wINFF0Vc5oqhWUeS6XvDgjzIKiHuQnux0TvID5/0ZVAEaydmTVDVLwQHPeOLVxo/wxU4Mt1sWAChugxNc1D7ISQcnoOKSOtJ633sCzWVPsHuPtfijKGyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mChSJWEi3T3cN3xEka1o5az7+aadvGAbMWIGeEpGwVA=;
 b=nYaAEbGhBaBeldJjvjfINb5IyC3gbstPb2hIjtvU6rKdDrcfA53/oX99g5IRmOR7TdoubJqZNYEsTcuG5i+VBlDcuxmcdS2okR4vJY6yrFo4RCUsPtOCB3VOmc07iMQhRoSGmA0yDuWSMMd3NahGeWnZcI44fEILz0NM7UHIKn91s0AtM1H8Yd4fIv6BWR/m1o93yRiSb/WOItdHzhvKu+M5rQXWyg0xbJtEQFvY8TTQ9pLfhrC3YdwWAmq2xhf6tgk1cpKOePvQJGDNtruun55Z2oPSa8sbmTkh3HqQHxmk3xXIHPj2xlsflohpsxqLvAKNizIFAxFMlqNkdUtCqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mChSJWEi3T3cN3xEka1o5az7+aadvGAbMWIGeEpGwVA=;
 b=l7fmUUFVFkmqDcnQcVA8gAzDfDaBi6Zg2VXXSHhKdgIE/QjWucPw+Kces41TgYBne1CpPaDiodN1yJ6b+veuyr6pstXRdVl4oJoXusC72ATmyV/FSulxcMxcSoK3TR9+VAtqKpZov6Js0UzYmb/Xx+6g/tWsEoXQJUtGimReUOQKjxA7+EGv1owNExBx0wjW6S66kO92zdkgQG0c4/HO0tFM8EuauHiBVxmFX1sfAqYZ1xxBufuwfNDWRnNRpc2QGlIKHvNdC6cHn7fWRW9aUN3ACzSwcTPDpcUFZ8VWRc3iGB2RtfP7ClADmVBfCtaFFqIMKJCy7tuqg+6sV8RMOQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19) by PAXPR04MB8208.eurprd04.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 09:23:40 +0000
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa]) by GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa%3]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 09:23:40 +0000
From: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
To: Abel Vesa <abelvesa@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	stable@vger.kernel.org,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v2 1/3] clk: imx95-blk-ctl: Fix runtime PM and APB clock handling on probe errors
Date: Wed, 16 Dec 2026 09:23:27 +0000
Message-ID: <20261216-imx95-blk-ctl-fixes-v2-1-18223aefa39f@oss.nxp.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
References: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AM9P195CA0027.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:20b:21f::32) To GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12318:EE_|PAXPR04MB8208:EE_
X-MS-PublicTrafficType: Email
client-request-id: 60cbe88b-3dc7-4263-9b39-f206cc08cca2
request-id: 39e3ba5b-fcd7-4c8f-8ab9-08df5b56459a
X-MS-Office365-Filtering-Correlation-Id: 39e3ba5b-fcd7-4c8f-8ab9-08df5b56459a
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|366016|1800799024|7416014|23010399003|376014|11063799006|56012099006|261009223327099003|261009221727099003|261009223027099003|261009220027099003|6133799003|261009221227099003|18002099003|22082099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: F4hGwSPJIGyMmhBujY9ppcocZ7kQwcXW/3iJqOzCyRM01VkKEJoLvqFLRc+h5pupBSjyFZ5F59g+FQLhnIntbyzmAVnL6Vh4p1k6DQhXzUNoo0XtpjcF0O+2v9Djdl1cmu4g7yNop76FMzbautUdpFk8zd2UkfL/sXAzWNzHiPqrgym0ovwrw7XnEwsPGb1J+Jd2jfG9llZ9CkQCV/rswbWNuOw0qYf9xk3hZYm6NbmqSbzcj90VvozhY2pjEtG/GfCA74wL/JWUB6+EFI2/m6OowsKWYkPZr43mBtpjLGnKgwntCo9RloUqdjP/fQIMRpLaG4nZEsLSpR7WhANSDP66UQLYlxziiZxvv1iTAWyPIYeI0gCSj3nT7bChjvj/6oG7VALx5kpvD1ZeEaEOO+WlG00r2WcvHfvIF5j2xhE4drSIeVGrozrjBtjrRLnt3XfmL6he7PG+lMnV5KmxJEa3O1UyJTxWoXRHPmM06bMzLJkF+26K6QkXTBNSe4FHIZb81afDcGZ+69wRWJgHbSbFhS8yAeUlPrg2Bv2cBre95TAP7jcd63G/xHOPzuKy0fq+YuE9wFFaGt6MG9HnHVOmz7koO80ArScy5hoSLGP/53W5eL26JPkZ+N+w4EOj74hX7AeBHFKV45F9zkW/7VCEVyDVybsN6djYLJdmXOk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(1800799024)(7416014)(23010399003)(376014)(11063799006)(56012099006)(261009223327099003)(261009221727099003)(261009223027099003)(261009220027099003)(6133799003)(261009221227099003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TFQ3ZCtZYXhpTmhpNWxuNlkwOTE0SnNjaVlhUUpEYWNFNHAwSmdvWXlVUmx6?=
 =?utf-8?B?Ky9PRWlzU1J6WDJyOXNmRGdBQnNnR3I2QlExY0pMeVI3QVJPV0NwY2VwMzEv?=
 =?utf-8?B?bUZBbEZLQXYwa0FWTzlUTGR0TUlyRkdPdThxL2pDMktRREFVWk0yYlVuRWUr?=
 =?utf-8?B?N3haR21JUkFzdU1YSDhtbnI3aVVvZG9nRVR5NDZLbXU2MjNpL1FaNUhuczRq?=
 =?utf-8?B?aGtOeWFTQ1RDcWszeThBYndjUmg0dmdPWUUxQVZKeTBBT0JRcEFTRVNpcjRB?=
 =?utf-8?B?OElCZ2hueitXYkpFTGh2dVhDZFprbHFTeVBLZ1Z6YmlyaXBnTkw2NTd1QzUw?=
 =?utf-8?B?YTR0c0N3RjBJeDRsNC94ZDhPa2V0UCtOS2ZBUlcrcmZDRHZNMmxlMm92QUN2?=
 =?utf-8?B?UnpZRlVnRkJQUkpma3A1STd0NGUzc3k5SmVUQ1Q2VWQ2aW9kajBRdjljVk1j?=
 =?utf-8?B?d1JNQXB5NG1ZQ2lTVVoza0ZobDVKcWF6a0NZdFFDejBSMUxQR2FId1o5Rmww?=
 =?utf-8?B?N2p4MXppMUh3eTBPdGlObXNiUEtpNGRkbHVlQWtQc3NqODdFNEVPNVB1eTVo?=
 =?utf-8?B?cjhYTStKVk4yU2xlTUdVeWxBNTFiRjFHV2tBaVZWeHRIY3FiazdhQkZjamtB?=
 =?utf-8?B?MVYrc2Y4UmN6WEpnUXRMS3huRVVieHo5Ly9namw2bkFOMVF2R0VxUjlteDBv?=
 =?utf-8?B?Y0ZBNG5SNE12bFlRNnhoQUdGOGNjc0ZoUW16ZU9xWGwvN2plYXdER3ljM0hK?=
 =?utf-8?B?YUVtL21VYVJPdnZmY1ZSMEJ4eTJYTm9Rem9YYnZaeHY0cnc2a3Mxb2xrTkNH?=
 =?utf-8?B?NVNlUWxDY1AvK1IxSWl3V0tGbjdwS0hnSzlhSFpjNEFyQWR1Wm8xU0ZSN2M2?=
 =?utf-8?B?bCs1Nzl2YVFoN1N5RDBacGlTdEY3RTlVR0FtTG92TzdOcTI1UjFvU1VKSjh2?=
 =?utf-8?B?N2tJVXIwQisrU0ZUUENXWFNSNFYwNk94cld6a2dHRDlkM1M2blkyQjU1ZGZF?=
 =?utf-8?B?bFF2cDB2UnBYNU54R2djUkZKMDdBSzFqV2pWL3k2RU43NnVKRTNENmxHWFU4?=
 =?utf-8?B?N3BpR2M4cm5FeUF3WFM4eW1tRnRuVG5yT3IyeWVaU20vbUtKMFFVWldQQUN5?=
 =?utf-8?B?VW5sV2ZKR1ZwalBSY1pyeUxEWEUwSFpPb2p3QVprdGtPZG5peFc3eVcxeEJi?=
 =?utf-8?B?cHg1c013UFlMcis0US9GaVlzc0tRYk82YW1mb2pwbW83OWdYaGE5d0NUeCtR?=
 =?utf-8?B?MjVoaXB5aW80UHg2OVgva21lVzl4emhuekI2eWhJQThad0tqNTFmczYvSTdK?=
 =?utf-8?B?cDZwSlFyZDN6SUwxZkVOZHVobUxIanNNSjJsbWY4QTNGZ2VsdXB1UlYzVFZI?=
 =?utf-8?B?TkR0TlZhUnR1RGJKTlBlRklOYjFlZDRRc093ZHVZZEZIR3RrV1g0ZzdWYWlk?=
 =?utf-8?B?MTZiOXVtVDJFbzh4NC9oQWpsVS9TazdUbi81dmZxRlN6N0J4eHorbEhITlpZ?=
 =?utf-8?B?Nm1wR3Bod2lnWEIvbXFPQnB4dGl6dEc5S0QvQklZbXBqQzIwZjBobGpNMHp5?=
 =?utf-8?B?eG1XMzZJMjFpeUZ6S05DV1Q1VTFwMWx4MytlcnJuUGR6MDhrM2R1MmVuWGRk?=
 =?utf-8?B?dExBb3cxT1NwYkpvUkJ6S0xiL3UvdnVSVU85WElzd0JRQjBRa3BjcFZVZEZu?=
 =?utf-8?B?M2cydzAzOUJYSzVRanJKd1dHOTR0aktxc3pDRVF4cGRTR3pGMnRRRU9BbW9y?=
 =?utf-8?B?NFBBSjRJRUp0RENUUGNnZFRycFhTMXJHZlhnOHFJU1kwSVVvaUJNYU1Qb0lt?=
 =?utf-8?B?YW53TTNNUHNrM0NBaS9nYno5a00rM1JTUm01TnNDQzVQT2tLVVQrTFQ4Um9r?=
 =?utf-8?B?WFNPdFJiRm5pN3V0dE1yRDhFTStXeERnTm0vTFVSd2tlOUlzL2krYWF6anFk?=
 =?utf-8?B?U29tZnMzanNwV1VyRGd3QjZPclVsL3hmdVg3SGh1Q0ZtYjBKcmFNOEE3a1JP?=
 =?utf-8?B?bW9KdGxpRUNXM0JrVFREbm5VSEZhYytXMnIvSVdZSjIwOVdkcDdJWGN5NGlv?=
 =?utf-8?B?c01iV2c0WDRzNXZJZGNoNmNvK3Z1RVMrNDh6RGtLWXo1S0RobEJMdUJRWkI4?=
 =?utf-8?B?Qzl0ckNoN1lZNGM4SGJwVnhsWXFJb1U1VDJ1enhFVGRuMkRlL3dNVlJuL1gv?=
 =?utf-8?B?VmFpUm56WmV6L2IvcEtLWE9lcjRha3RBTENNNWk4d3ExTGw4NWllME84K2N2?=
 =?utf-8?B?Z1hUQ2p1SlZXQ2pEZDFhODZJYnBnQUZpanRZNktzRXQ4RTN2U3IyYWhQSlB2?=
 =?utf-8?B?cjZiSlRKUjNlVCt0cDNIQmdlbFBMRFFZcnVyM2dYY0NYNTM4V2UxZDhKeGZT?=
 =?utf-8?Q?yyS3+sIga93p0cC4=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 39e3ba5b-fcd7-4c8f-8ab9-08df5b56459a
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12318.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:23:40.4785
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X1Cip5ea0XrUQVN3J7aRSX+fMBVwe1L0kyPu/u6VJxRruUtYDAE2JnBGds1llBJbGQT038tdudQodB7p/ldZFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8208
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012347_047298_39CE9C9F 
X-CRM114-Status: GOOD (  17.92  )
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

imx95_bc_probe() prepares and enables the APB clock first, but none of
its error paths release it: a failed devm_kzalloc_flex(), a failed
devm_of_platform_populate() for instances without match data, and every
path to the cleanup label return with the clock still prepared and
enabled. The cleanup path also leaks the runtime PM usage count taken by
pm_runtime_resume_and_get().

The return value of pm_runtime_resume_and_get() is ignored as well. If
it fails, it has already dropped the usage count, so the
pm_runtime_put_sync() at the end of probe triggers a "Runtime PM usage
count underflow!" warning.

Dropping the usage count in the cleanup path is not enough: the runtime
resume in probe takes a second APB clock enable, which is only released
if the device runtime suspends again. It doesn't if runtime PM was
forbidden through power/control before the driver bound, or if a child
is still active, and after the failed probe the device is marked
suspended without the runtime suspend callback running.

Mark the device active with pm_runtime_set_active() before enabling
runtime PM instead, so that the APB clock enable taken by probe is the
one of the active state and the runtime resume callback doesn't run in
probe. The PM domain is powered on when it is attached, and genpd sees
the device as active, so it stays on while the clocks are registered, as
required by commit b08217a25721 ("clk: imx95-blk-ctl: Fix synchronous
abort"). On errors, disable runtime PM before marking the device
suspended and releasing the clock, so that no runtime PM callback can
run in between. As runtime PM is disabled explicitly, enable it with
pm_runtime_enable() instead of devm_pm_runtime_enable(), which would
disable it a second time. The driver has no .remove callback and can't be
unbound cleanly anyway, as it never unregisters its clocks. Release the
APB clock on all other error paths as well.

Fixes: 5224b189462f ("clk: imx: add i.MX95 BLK CTL clk driver")
Fixes: b08217a25721 ("clk: imx95-blk-ctl: Fix synchronous abort")
Cc: stable@vger.kernel.org
Signed-off-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
---
 drivers/clk/imx/clk-imx95-blk-ctl.c | 39 +++++++++++++++++++++++++++----------
 1 file changed, 29 insertions(+), 10 deletions(-)

diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-imx95-blk-ctl.c
index 84b6609343b15..c81a3cc0bde3b 100644
--- a/drivers/clk/imx/clk-imx95-blk-ctl.c
+++ b/drivers/clk/imx/clk-imx95-blk-ctl.c
@@ -394,17 +394,29 @@ static int imx95_bc_probe(struct platform_device *pdev)
 	}
 
 	bc->pdata = of_device_get_match_data(dev);
-	if (!bc->pdata)
-		return devm_of_platform_populate(dev);
+	if (!bc->pdata) {
+		ret = devm_of_platform_populate(dev);
+		if (ret)
+			goto disable_apb;
+
+		return 0;
+	}
 
 	clk_hw_data = devm_kzalloc_flex(dev, *clk_hw_data, hws,
 					bc->pdata->num_clks);
-	if (!clk_hw_data)
-		return -ENOMEM;
+	if (!clk_hw_data) {
+		ret = -ENOMEM;
+		goto disable_apb;
+	}
 
 	if (bc->pdata->rpm_enabled) {
-		devm_pm_runtime_enable(&pdev->dev);
-		pm_runtime_resume_and_get(&pdev->dev);
+		/* The APB clock enabled above belongs to the active state */
+		ret = pm_runtime_set_active(dev);
+		if (ret)
+			goto disable_apb;
+
+		pm_runtime_get_noresume(dev);
+		pm_runtime_enable(dev);
 	}
 
 	clk_hw_data->num = bc->pdata->num_clks;
@@ -448,10 +460,8 @@ static int imx95_bc_probe(struct platform_device *pdev)
 		goto cleanup;
 	}
 
-	if (pm_runtime_enabled(bc->dev)) {
-		pm_runtime_put_sync(&pdev->dev);
-		clk_disable_unprepare(bc->clk_apb);
-	}
+	if (bc->pdata->rpm_enabled)
+		pm_runtime_put_sync(dev);
 
 	return 0;
 
@@ -462,6 +472,15 @@ static int imx95_bc_probe(struct platform_device *pdev)
 		clk_hw_unregister(hws[i]);
 	}
 
+	if (bc->pdata->rpm_enabled) {
+		pm_runtime_disable(dev);
+		pm_runtime_set_suspended(dev);
+		pm_runtime_put_noidle(dev);
+	}
+
+disable_apb:
+	clk_disable_unprepare(bc->clk_apb);
+
 	return ret;
 }
 

-- 
2.53.0

