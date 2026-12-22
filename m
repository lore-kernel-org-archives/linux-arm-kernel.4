Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2E2606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S94Rz8uE;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=k5oeVj/3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	Content-Transfer-Encoding:Content-Type:Message-Id:Date:Subject:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JpHH/VXIfL8VuVjnq1jiHNfKF8aWGlbEWxVHfjMesW8=; b=S94Rz8uEDoh+Q1rA2dS4ZU0SEM
	68+e83V1tbWRH9DPrkK+wWM0hoOONf7IASpLm0HBFfNj6LAk6bQursq/QNpNu5teoKRKhOCsfNrgk
	NI7+Nc0iipbg1mDmsfSWETN64XFQ1SQuWGhuUGuh0UJBVBuDS7QsM6DCbkvwjWEsspoLE62Go+e7M
	gSE8vS1QCRZK7LQvNowssDrjKyZPGwgYYX+riV4C2gWYgpnF7phN7gQiZKzrit4dcySUUkI9Piiuw
	Wm+vYb1YD2I6+zrXkx6DaQbSGeJCZjhw4arJC40CM311IzTWKloMvuYGjwSwGfsNaIrS1+KdZrbui
	sgpVJUeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvvl-0000000AEKu-14re;
	Tue, 22 Dec 2026 09:13:13 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvvi-0000000AEJQ-0Qds
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 09:13:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iG0yPqlGhW/4aEYilmNTZfF4iQp0h8ppZYSs2exB9j6ItSHGM2+jVNker6TbIWUkJf6Cj8WitiFEaBP6FB/koIReYgQk6vyt9r5K1SM4UqOiDLZiF0emwjEoPYQEeKQZSDu6xDPTjBqI6ZjAdLga4q3AZuzrA6p0qKTN72bgFpk3nBmKMimDXirSafXrjqMGtcCcqjfsglSfVJjChnQ46DjEv8SThnoRpCycwzwxc6WYZekTZrTKPWjfFM+nD21Ch+KHCpOMxwjkc6CYWVmi0B7221W/H+HbhraNJQE141yhS61ecxxkTqazW8JRz8T2pRSuIAYVHfufr6VbxKrumg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JpHH/VXIfL8VuVjnq1jiHNfKF8aWGlbEWxVHfjMesW8=;
 b=CTeOPApWau2DILVOpgrP+VX4vzW9xFJbKxeFF69Sd6MDMOC+ws1KkcyeEUbDA1xybUNhEnRjvsybfm3MCS8FZjJQsoSmsfIKjpLkseNoJAgzWgMWwqNzJtwq66X2VujYaz4ePX095h3yJElY1X3HACtbuV0Z8K6gXU7laiNQSbgJmnp7elmP3A2pXQvhvpjoFBqS9C8X+1/s3VwSavr9+Ttml8A7+pqf8UM9iZs3kn5r7qv4cB5Edv7cgBBbjde03KATCGKt0BERtDMIkv31RkN13rCTb5rTTSM7tzcHfFBDepEFvV1IDfQv0N2PnIgQ7HPBqJMpQ7ERaWFcVjwh9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JpHH/VXIfL8VuVjnq1jiHNfKF8aWGlbEWxVHfjMesW8=;
 b=k5oeVj/3thR1uSM/oArQbsjBi51UbI9tYUTfjSo5hpLZabIFbT6ZcRnPRL9nX4+gyyllIrgaTv8uiFclfoDgUUzSMliyJuUc54JvSbLMCqnfyunL//ApLUa1uXJqhf8GmFCW+oxTVYe9HTOK7CDB7n84F6WSE8FCaVL+sFF+1gou+pygrHdGxCHcLFX9cPIfw7pmpOSDjXVz+XNnG6CKGU8u2IBVJInB797yb1wDrAGmW4mKR2GjMN6PwSBT+feJmpsX46TlzYpyGMukMS+hkP1/dy4e2MYMIITCGksyjSRzPYbiTgQP2uoe3DXqdb5pBI3ioSSCc765JvgnQvk6gw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by BR0PR04MB542545.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 09:13:04 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:13:04 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Subject: [PATCH v2 0/3] arm64: dts: imx8: Describe PCIe M.2 Key E
 connectors
Date: Tue, 22 Dec 2026 17:14:56 +0800
Message-Id: <20261222-imx8-m2-v2-0-32493e4070a1@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJA/KmsC/2XMQQ7CIBCF4as0s3YMoEJ15T1MF3UKdhbQBgzBN
 Nxd7Nbl//LybZBsZJvg1m0QbebES2ihDh3QPIaXRZ5agxJKSyV7ZF969ArHp3PC0ZmEvkJ7r9E
 6Lrv0GFrPnN5L/Oxwlr/138gSBTqjhZnoZNyF7qGsR1o8DLXWL6vIPwecAAAA
X-Change-ID: 20261218-imx8-m2-abff0fc4c069
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930928; l=1507;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=e9er2rFkw+aPPzvAjTNls1TlGMszK1Xf5hg6YUKrwE4=;
 b=Ao1rBqN3rOLJfECzZpD8W5sIvvh73NrwfZIUTqxmzWJvS/oIcb5JPJWFu50DVAs2foT7dDN6N
 AP3HJvLBw5rA9gd2tanbdc3yUWBemo+xOZLZNg6g6MTdVqMhllDt68i
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SI6PR03CA0004.apcprd03.prod.outlook.com
 (2603:1096:4:285::16) To VI2PR04MB11276.eurprd04.prod.outlook.com
 (2603:10a6:800:296::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|BR0PR04MB542545:EE_
X-MS-PublicTrafficType: Email
client-request-id: 717f0d8a-8aa0-4625-b5e5-5cd59779f128
request-id: 04a15e9c-626c-413f-91f2-08df600bb298
X-MS-Office365-Filtering-Correlation-Id: 04a15e9c-626c-413f-91f2-08df600bb298
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|56012099006|11063799006|6133799003|261009223027099003|18002099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: +0uDEhqzEkxurc72J/C5iJIAxZAZeYuQszyKR07ac4VPgmSFEeQvlRTxOnU6cnzG1iEo49BBYf2nipYq6/VPbzWo+rHaxgmjsK1iyUsZHfIQtQtC+Aqt7ylwo51OxAD1rPg4wOpkHq9ejwqIQviE13gPqQt4A8eBrj68tNJK/oiQA9eExTfRHQQLyjlHFfKTesIoBGfoF3cUNrsSZWqa3AUYFOX4YR9yRLGHPKs9SbLNtOgMNQArJ8b4ioGUIIF2Gxoz+KvQpCPefm0ZzAc7LscWWMC4KJcNxaxKRZYapkD47Y+vq1r2DE4gsmUzGoS6fEGt7HiJiKJjIKOC0qguNKDtTA695MYI8905X5hCW3P3usahp52lJJgVHqiXC2AF+rk7ls85pbHbKXDF9hHmAtBwQeXRU/8hs7ZR7aUBcsiKWSJFi3h2B9RW9kTSw5HMhmvdmhuDbxyouB5FC+Lj72svqYdqAGSh88RiUuxYH711oXWNNSpT24jS5xXeiiqpjBYLYUuH7Ya/e/HRhBm2NTFEhyoNv+NQfJlnOSoLbuXrTFGnRWj21BEq4LaNxVoNdHsxQQGwrht6JfDbIB63G6MoxiNZgfkCm3IZKsc8MEU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(261009223027099003)(18002099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFgrZWM1TlpjTzFIVHo5SlUzT2ZIVGJiZlQySFRKckdDNjhTZEJEM2FNWHRL?=
 =?utf-8?B?bFc4KytZWkV4cmx4N1RYcUtoaHN6MEIveE1RcENXNlRDb3BweGwwR2ZMNE9H?=
 =?utf-8?B?NWloN3JQV1E1OHNFVkVXczRpWEsrRXZzV1o3djN1d1Fsc0dYU29pNlR6Snpq?=
 =?utf-8?B?TkR4cTZaOVVMTGlFU0V2S1ByTm5MZVlaS0R4YjZ3ZlhHVit6eExRR2d2MW4x?=
 =?utf-8?B?bjQwS3BzTUVySTRPQ0kwOHlYaGkrMXFmYVZLdzQrL1NaK2FtUlNxUEoyZjI0?=
 =?utf-8?B?cXhLb290Vy95SzhvWHNiMDlpMjFkZWRyd2N5TE5QaDJLWldVMTNuSEZaVmFk?=
 =?utf-8?B?emNsdFVEbmlOQThtMHpSS2lhSFJpQnZoSy9mWTBoS1RYM3BRdUZ1czI0eVlQ?=
 =?utf-8?B?eFAyb2FQU3pmMU5XUGhiYnR2R09OZU9MSXpEeWFMQWM0eCsyWWRZenRmZHVk?=
 =?utf-8?B?dSs5L0RSNzYzdmh6QnJHbU5lN0wrNU5VaGNWSlRkNGREVmNYMFlPd2VOOWV4?=
 =?utf-8?B?SUw1dWVVUDVyVmt2TDRGTjZCQXlOQVpsZEcwVEt3ODBwT2Vxbno2aFhEVlRZ?=
 =?utf-8?B?UnFyT29GVGJhSGdzN25zT0VKQ2I2V1ZTdmN5U3hMclpwNmRXSkNnM3A5NnRM?=
 =?utf-8?B?ajJCK3Z0RjA3TFUyendtMjJOYjlSL2JFbHlqRlRoMU9QaGFzTHhPWmt4SXpX?=
 =?utf-8?B?Y3kzQnNLRXRPUUcyakdaUGhWNURTQWZ1aFVpWFBscS9ycE1BcDRiWkd5dW9J?=
 =?utf-8?B?c1ZPYmVIK2hjNkRPM0EycjcwbC9sVDJzbDM5SjUrdGY4MCt3djg1RzduS2pa?=
 =?utf-8?B?clY1UTBpMDFMNU9lU2NTKzBYalFNNG5va29ITEFiQnpKaXg5ekZlcEpTcmtY?=
 =?utf-8?B?STdHZXV0VGFxRTRMVEFCNWE5bGF0NkF0ZUNaNUEyMDl6R0tQdktmY28wcy96?=
 =?utf-8?B?OW8zZnJXMWxlTUUxTUNFdGlnN2k3N2ZKbFRsZXBsOERtQXUyRUQ5ZXRRS0NE?=
 =?utf-8?B?OCs5WFdjeXk0dlRkUk5Fa3ovWFZTRUlWemZGN0lHY3VKZUhvVDNRVndnWXFR?=
 =?utf-8?B?L3RocW9jaWtKcnpIbU9XRjRVMHQ0VkZIcnRIWlZVZEhlWCtiek9XdlV2ZzVk?=
 =?utf-8?B?UEhsS2Qrdjd4a0Q5V0grQ3hEYnRWMTJHWlhtdGlGSjJCQ3U0Q0Z6SnRiTGFH?=
 =?utf-8?B?L1ZZSWgrS2krSkZtbjM0MUVlVUxWTEhiYUkxTlJGYnJjbFRTa3VsaFJhTzd1?=
 =?utf-8?B?NThHVWlDR1BYTUdCeS9qeXpNM3hDbyszVy81dXJjeHgxSXIwNHl3VWFCRkdN?=
 =?utf-8?B?ajlhanN1SmtITENCUjNoUDB0UytQcWdyRVl2WGd4VWFFd2UyK1JkTFc3SVVS?=
 =?utf-8?B?RThwWVU1UkZXM2dWWjFjcEc1UHVTbHdUTkhySWF5NnBadUNadkpmZnlML2px?=
 =?utf-8?B?RTF5cVRBbXdYSk1mNDRCUEhwQXNNK1E3U2J2bG9OT1RaL3NEUjgxUVNVR081?=
 =?utf-8?B?cnQyVmhzSXQ5NHlLNTIxQ01pVTBmYkx0Q2dGVlBhd2pnUXV4QTEvdERFWmw0?=
 =?utf-8?B?Q3RwU2dZeVI3OW93SEkxTHVaMFpRQ3pHbWplQjRZVk9nc1RiSEs0NmpTWEJP?=
 =?utf-8?B?Tzhnc1RkMHFQUTRLVitneExZd1pFT1ovODEwUk5UdzNWSWdCci9MVS9JUlZp?=
 =?utf-8?B?V1ZTb3poeFlwZmNYMzZJekJKZzgyMVYycHhoS3FONjFLRm1heGZiYjJhUTIy?=
 =?utf-8?B?RElQU09QMmxxaEtxQUxKODhSanZwbWpyQXcrVWZWVnJJOTIxa240S3J4UE9I?=
 =?utf-8?B?Z1BnSEQvZVhhMVpKaUphVEFjTW4yZTU2UVhiVEJWQlYwM1JlU3RVQTNkNU0y?=
 =?utf-8?B?UGcvL1dwVmppK1k3ZVZkZVdScXZ4b0RLUnFOQUZnZ3BabmpJVVlkcnpHVFNM?=
 =?utf-8?B?S1lJSFFZb09qNEVZUUxBZXRjWFUvOE8wNXUzM05MRFpZa00zaTAydDZicUVO?=
 =?utf-8?B?MHBpbENISVgxSDdUQlljMzBNYWJmNjM4S2tFYVlBanoraFVJT01oQUVVQU8r?=
 =?utf-8?B?cTBhUHdzQ3d4L3lsam5qVCtzeXBPMytQM0IvR3FyWSt2MTh4RHJUR3czUUN2?=
 =?utf-8?B?VVR5cGtXT3ZOUUNmckpvSWF2ZWRsb25GQVBNSGx3d3p1MUxaVk95aG94Ky9y?=
 =?utf-8?B?UWtzQWM4TGtTNUdMOURHUCtySFBnaFFRUisreHd6ZjlmSTI3SENlNmx5UWxo?=
 =?utf-8?B?SVdVQlJEU3F6L0x0QzROeVZUNWFWOVBaL3lYeUdUK1JKYmZjdEJJbVpKNklo?=
 =?utf-8?B?KzRBbXdGcjhzUERSanMrRGw1dmMzYmRzdmNUSjBoam9EQi9ta01UMkJueXVI?=
 =?utf-8?Q?cYObYf0BIbyuqSxcB1GpRHN1DTyufWx/79jN3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04a15e9c-626c-413f-91f2-08df600bb298
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:12:27.0740
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oj7BqjA3bZnQyv/j0AJod0F3vesrdnIvS5JsKzMpM3hJuyoRIHdfSMF/a7knjKmoifksrwGicpSCOaaBW1SGOQroBASuq/ZZIe8Ozjt2JX4FMfNZAt7TesQ0BaPLCiEY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB542545
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_011310_152305_B2E0A6EB 
X-CRM114-Status: UNSURE (   7.61  )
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The i.MX8DXL-EVK, i.MX8QM-MEK and i.MX8QXP-MEK have M.2 Key E slots
for wireless cards that use PCIe and UART. The current device trees
describe a specific Bluetooth device on LPUART1 and model the slot's
W_DISABLE1# GPIO as a PCIe regulator enable.

Describe the connector on each board and link it to the corresponding
PCIe Root Port and LPUART1 through graph endpoints. Reference the
board's fixed 3.3 V supply from the connector and describe W_DISABLE1#
as an active-low GPIO, which reflects the actual slot wiring.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
Changes in v2:
- Add empty line before the m2 endpoint child node for all patches. 
- Improve the commit messages for all patches as Frank suggested.
- Link to v1: https://lore.kernel.org/r/20261218-imx8-m2-v1-0-f7607dc37f5c@nxp.com

---
Sherry Sun (3):
      arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key E connector
      arm64: dts: imx8qm-mek: Describe the PCIe M.2 Key E connector
      arm64: dts: imx8qxp-mek: Describe the PCIe M.2 Key E connector

 arch/arm64/boot/dts/freescale/imx8dxl-evk.dts | 61 ++++++++++++++++++--------
 arch/arm64/boot/dts/freescale/imx8qm-mek.dts  | 63 +++++++++++++++++++--------
 arch/arm64/boot/dts/freescale/imx8qxp-mek.dts | 59 ++++++++++++++++++-------
 3 files changed, 132 insertions(+), 51 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261218-imx8-m2-abff0fc4c069

Best regards,
-- 
Sherry Sun <sherry.sun@nxp.com>


