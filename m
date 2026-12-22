Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9778C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NUp9cxYD;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nWT9+RXs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+fkQRAuW7c1I8IXprxyyVBrcfISAPJsWQr62MZj04bY=; b=NUp9cxYDkdR+0RH5kSuP8jKPCo
	IiUtSXxDD8GFyms960pyX+N8fqYqyXNDkZPH0vQJjeyZyka8F5KE1tLLxtlKbPnmhzH5QrjuXFhcd
	1l9RbLk6rl/3v8Xlt6LIs/FFTZiuhkIoHZXUeuuJaSNllKkrHri6yn1UcpCXv0yk373rP8yZewS6j
	E592sRQElWo0/QmUAJIWRokoCRRcbS3MoMJLq8WMYX14siSKxGCxRzX+VjQZnOqFff3zbwmYa+mVx
	h+LLN/GQR4/92dUKBe/6e9S+2IARI699z0uSoBA0gWiQSOxQZWWi2PIAaVd5aReyXZEgEzUuqI50U
	r5L/ErTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvvy-0000000AEO0-2gAJ;
	Tue, 22 Dec 2026 09:13:26 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvvj-0000000AEJT-1hBF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 09:13:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XVHD5ozNOX0qpJMTixxFFzt+/5XUpVTYvHLU02YHWQP2CYK51HK61Fj9mYVGE95sxe5An4UIewjH+ndpruSGSbKtiky2oFCxjJxDncGP3hNpTdyMjs+cxolhiXsFXxAX5xLrmTqWG9w1/GyygcGLJarTVFYoQRxO9aPJ9JjPBwhyBidTLUnBfnJ7I4fHSYjXndyUvTAxi5n0Scy4M/MEcd4mvilru7eYzBR2EzQNlYAFpeIaQyYDV1knYxi15oMNEgu/uvel3IRTXOIljr1zBa52bai0i3QK14Br08WSugkf4yeIcg9+a/FHJbqHAb8A/oKnY7y6Cgq2Q6XrbnuJNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+fkQRAuW7c1I8IXprxyyVBrcfISAPJsWQr62MZj04bY=;
 b=OX42UYPlhzvMrUa/iUsS+cJXwmFiipqOI9+lR61MWdCDvLNzJ4D1SR313DTbqXyhKuoMDW1xfxGX5owvC5iK1lspscHfBgN0bgZtuxmlODmOENUIgp7cIImw9RCIUZPivAjDUHI/w1SVeFjG3oaL4lipRseyykdQqPMalXjA/7GEieU5NEJAlijpap06Bri9soyrVqiKDSv/4+AbgXlenBL8hthNVnz9B30qmN2419cOmnfSH1UnkLiWkgGhS39iDQVrCH3mRuevI02wDo1J9NXrpa7H1y764d83h4fap27nIfFXHzGrAC4IWvyeT2NWYPtCBacxZUtIPr/MLKUDsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+fkQRAuW7c1I8IXprxyyVBrcfISAPJsWQr62MZj04bY=;
 b=nWT9+RXsuwD7UkfyQ+5+ZYvop9KW9tJ9pzEzHHabiY/FF+Su0K0amivNsTdahDLnzTk941JQ2AAgV9M4o3pjzRIfAS8pQuBKopx0zvRFocWR+JaYA5tY17c/xPRyq2SEE/5D71wWW/q2++i8Qjt4GdnsFaIGkHKS5nm7QQ8XM1WYOQ/qcKdfSPsoeKlj0+BpXAAH0fEthj95ckb9XbS54bYdBsneX451B/rgk74Eyro/hX8qWDwDc1eEsrH4+7bwQAlYJSLnZ4zF3bymqwvbUefG1KQAxHoiC1cBRrT3dILUnnHqZP+BSwMT55fY9EXtX61ndiqhfd9N2fSDoC9SEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com (2603:10a6:800:296::7)
 by DU4PR04MB11457.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 09:13:05 +0000
Received: from VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be]) by VI2PR04MB11276.eurprd04.prod.outlook.com
 ([fe80::60d7:a8e5:eb88:9be%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:13:05 +0000
From: "Sherry Sun (OSS)" <sherry.sun@oss.nxp.com>
Date: Tue, 22 Dec 2026 17:14:57 +0800
Subject: [PATCH v2 1/3] arm64: dts: imx8dxl-evk: Describe the PCIe M.2 Key
 E connector
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-imx8-m2-v2-1-32493e4070a1@nxp.com>
References: <20261222-imx8-m2-v2-0-32493e4070a1@nxp.com>
In-Reply-To: <20261222-imx8-m2-v2-0-32493e4070a1@nxp.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: devicetree@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930928; l=3386;
 i=sherry.sun@nxp.com; s=20260723; h=from:subject:message-id;
 bh=I7DUlYdH8FAhHp87L4uBH+VGjKpuhvmf9uKEOPtOpPU=;
 b=VBwdSh27llUxjLj2ZekTT8PJzoIvBeMa6BA4qcKF/SalJs+q81GxvJmmPvsm7FACl1OF9Av7J
 P72AtOpKBIuDo/drE22yEy+SRU6B3ViggDXbzvTJKPBs6d3UQ8n4dBz
X-Developer-Key: i=sherry.sun@nxp.com; a=ed25519;
 pk=YnYnIFJ2l+5v951x9shBVfHhminNi+3LTfFa3PxSdnI=
X-ClientProxiedBy: SI2P153CA0036.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::11) To VI2PR04MB11276.eurprd04.prod.outlook.com
 (2603:10a6:800:296::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11276:EE_|DU4PR04MB11457:EE_
X-MS-PublicTrafficType: Email
client-request-id: b3b68991-4dc9-44b3-8eda-a47c46a49da7
request-id: 51721ba3-a6ea-4b8b-6b8c-08df600bb69e
X-MS-Office365-Filtering-Correlation-Id: 51721ba3-a6ea-4b8b-6b8c-08df600bb69e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|11063799006|56012099006|18002099003|22082099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261021135927099003|261021123027099003|261009223027099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: A+aebqo24TC2ooRXHeuoTUaH0z9yWJGIlFsIPqdrpuEHWYjdtVNTGLFcS+NfOJqwi/awy8zKcfA6IoOjWw/KwRPBV5bGfHupQjiajOyzn0GzdgSXScDu2HAWYF9l/foozAKg+q/6AFhnB/wmpJ/MNjGqSwK3kTlOMdtAFPsAvEMywrQPMfpQn5tieE5iqjzSQ38Mek3Ix94WNJTBwEWz0EAVk3yZJvi55VKceIDjH5RCuU/9vOi5V/t9J2h8H+2NryIjJgggkDaAkCOa//+rqXR0X2n0S62w6j0+PRnEtunQ50sbDVn8mIoCQtp7CkbVnNwCjPQbCBiRRAbGAQ/HZD5bgyIuaUgBJe3T386kIDnPd+nYBEjCya5D59r108rplgXzgMfQ9x1IeR3zjXCiH+7iGa2DihP8XnReD/sY2EKmx/+yEksnDox5zNZlNSKLTPPioxP1mXUnNA6LQxY9sL3HMw14qgeN6VygdGvvTztqCiXWB/jq4wtRVUOxprluuSKrzNCecSSYLuhs+yqby/qqO/nB+d3n0T+1tAqMQVvNp2YE+//4B0H3meSKdUF/Cg/fRUyn/tgn319eyJYx14gKjop1S1MkBnu6Pu08aGYLR3YEdaql3d8o5nVTWR9lhAqKR4KH5Qqn/Ugzmk7xj+LS/Ap9nll/aIu8+ELgKLc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021135927099003)(261021123027099003)(261009223027099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WHdZYWNkWU42UkZ3QUZDbUIvL3BzNUpTSHlCSUtRL1pFQzhFaFVaY2JBL3hQ?=
 =?utf-8?B?MmpObHJwdXVmZk1SSEpJbnlkVTFYQzY3Zk1ZQ0svVVVPMmVURHFWME1WOVJ3?=
 =?utf-8?B?b0NRYjdKQ0toQ3NEMkVIeUFqWU8yRTJOaEJFWEVHVFMxb1hNbmJmai9lRmxD?=
 =?utf-8?B?T2d3Mk5YcEZiT2hKWGFpS1duSFpOQjcwT1pqZHBnTW1SYWdITWJISmNVV2No?=
 =?utf-8?B?b1FUYVB5eGR5dC9BYkpacHBFQURpTi84YSt6Y3N5RHVEcEpqWlVSek0yVjhy?=
 =?utf-8?B?MTdMWGYxUFdCRU11SXBwTTRUa1JJVnRvQ2FiRVNpRVNaOS9XNUFuUGlaRWVK?=
 =?utf-8?B?anlHeEptaHVnZ3ZLRXVCTUVOQjJ5eFVQU3Z2SEZpdGp3QVdaZUR4NVJwZ0NC?=
 =?utf-8?B?akwzbVFoeHEwWUVVWTMvMEx6a0RDZldXNndGeGhaZUFGUDdWM2Z3OUVxdkky?=
 =?utf-8?B?WDhhS0xEOVZWYSsxeVZxWUdubHhrTlRLdzc0MjVMamtOSVJoS0FHaWoxUU1v?=
 =?utf-8?B?bHJEYkppS21nYjNETjRtRXd5Ni90WXVqVDlFVUhVOWlqaDFGNm8rMWN5ZnF5?=
 =?utf-8?B?VjZIaTJETHhjMUoveDFBS2J6ZkdRNWc0aEdkSnBTaktUSk05MFdPWHlyUUlu?=
 =?utf-8?B?V2I5WmpYYlhTZkhaSjB4T0NvQnJ6LzF0VSt1eEJXUFN3U3drMmZlU3ZCVkIy?=
 =?utf-8?B?QWhWSmNpY2MrWmE0bnB0QUpEZnY4ZTJQTzJqUExTRTJHQlJMMUdaWExoQWtp?=
 =?utf-8?B?cVNVakFnVFNvUGk1dkFWYjJrMmU4cS9xVjFjeVR6cUJyOVZMMEM1NlZieFJm?=
 =?utf-8?B?aVNqa2RhazhwRkYxb0xsV0hpTnQyUkE5aTBhbGtIREorK3kzaUVQaGJGdW9N?=
 =?utf-8?B?NmtVcTZwRDVKQStkakR0MlpQcFRaQmdlNFRzb0lZeWczNlRGRXBsNEdJeTAy?=
 =?utf-8?B?MmJZdDZjekFzejZnU0JneTFRY2w5R2dUNXdTaEVvRG40NlJ6MDdiNVpxZnpT?=
 =?utf-8?B?eWZYa1hSQUhBYitHQTFYUE5ncDN6ZC9DYkUxZHFKNnR0ckdycEhXNEtHUlY0?=
 =?utf-8?B?UzVxVkhVRzk1V2twWGw5ZFZramp4TE13WENIYkxSMFRhMXNPU3NUTll1Y2tK?=
 =?utf-8?B?eWFIdVBtZThVNjFnUG9WMFlqYlB6TjFveTlma2sycTA3aFIxRDdtQzRpcVRw?=
 =?utf-8?B?MDRJalRNaFEwS1FKQ3k3U2I3U0tsK01sQll6L2ZVa0NtdXhRSlMwb29YbkRa?=
 =?utf-8?B?dmg0NHBNeWsyQ1JSQjJqMjI1QS9mbG9WTDNyQ3JZL3BpVjh1ZlhnVHduMkhQ?=
 =?utf-8?B?YWRzekUzMUF6TkpvV0RqMS81UWMyRmd3T3Nxc2ZnOGZhOEVKYk5ySk1PdTRw?=
 =?utf-8?B?ckJPUVhvU2Zsby9nUTQ4YllyRmZVMzFZVFRJSkZDWXBOZU9CSFBtQTVBM1lm?=
 =?utf-8?B?Z2pLTlJ1VVBhcmU0MldsZy95Ymk5T1d1Y2RQZXdpbGxCZkdTSGlBMkQ1SG8x?=
 =?utf-8?B?NXJtTjhiblY0NVdZdHBaTHdBaHV5dk11RGxXY20xSVZETEJiRGhJQ0IyNEZK?=
 =?utf-8?B?WXRHU1FPdnFqdU1JRGxKcVFDMklpODlUcld5YUFJWUZUZVdoZzhTNXh1VDRM?=
 =?utf-8?B?MmJQTWNIVDVrOWFzV29FUmxoYWJxSEpFTkV6NG94UEdNanMrUFlodC9OdE9W?=
 =?utf-8?B?SmpWMGtZWlJIdU5XaDhKT3kwcHVEOXRuZXBRT2VOUHdMVHNpaVdkVjdGNGRn?=
 =?utf-8?B?aGVLRFp4NVNVTTgwWTJscklyMW9kSm5pVWhzNFhiWGZucWlXUlQwRTYzZjc3?=
 =?utf-8?B?bzlQUE1EKysvQm0vR0hJaVc2STZWeDdSOE9PVVoyTkY1U3ZHemdWN3RDL0pD?=
 =?utf-8?B?Qmkwbk9xQm0yU1M5SzhtaU5abDZKZXVaOUtoSTcwOVlOSzdJMU83THBmQTJB?=
 =?utf-8?B?YVp6NDlqQ3NhMHpDRGh6NTkrWkhLL0l2RE5qVStWbXJpVS9rc3p3UjBCS05H?=
 =?utf-8?B?NEpraGpOT0xqWUp2OW54Sm1lWUFERUNTT3ViRlFwckZLWmk2ejRmdVA4REh2?=
 =?utf-8?B?Q09nR0pEYldJcSt2QzFIL09teHhFN3pqR1liYmQ1dmJaci80UmNHeU9Qc1lO?=
 =?utf-8?B?NXN0TXovaHRQY2RaY1pUSHppeVhwelJXWHNpanRGQksvMHhCMnFYL3dDM1h4?=
 =?utf-8?B?ZlI3RlpyTnNLRVBTdG1BYmYxclRWcGdHT0pjNjNBc0pKdHVqa0gvdmJWRmJC?=
 =?utf-8?B?MU1LejAwRUNRRnZ4UGtkTjBWSkVrZ3BNc2RYVlhOMHhvSmVhUXF5Y2ZBUkRq?=
 =?utf-8?B?dlFpZEZuTGxwRE1NK3FUeFAvazg0QkFFb2JOVDBLSjlsYS9mZm1xeHBsMWd3?=
 =?utf-8?Q?bCCNjaAbQDBOU5Xrdfy101jQloanP8s0Oza+W?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51721ba3-a6ea-4b8b-6b8c-08df600bb69e
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11276.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:12:33.7518
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vjCerMIIeekKfVtTCt2sBnVski9YPQFBZfI5UxTov4CcRfoR/aAcphgVSAuwnPi+kqFZC6L5XSkclfzJM0BkXInDyzIAf3TI1QjOGhdoFKTN+DWxDyEzKxFdpsYMN0h8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11457
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_011311_452943_923D8C98 
X-CRM114-Status: GOOD (  10.75  )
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

From: Sherry Sun <sherry.sun@nxp.com>

The i.MX8DXL-EVK has the PCIe M.2 Mechanical Key E connector to connect
wireless connectivity cards over PCIe and UART interfaces. Hence,
describe the connector node and link it with the PCIe b Root Port and
LPUART1 nodes through graph port/endpoint.

The M.2 Key E connector is powered by a 3.3V fixed regulator
(reg_audio_3v3), add a reg_3v3 label to avoid confusion.

Known other user (U-Boot) doesn't enable PCIe for the i.MX8DXL-EVK, so
this change won't have any side effects.

Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx8dxl-evk.dts | 61 +++++++++++++++++++--------
 1 file changed, 44 insertions(+), 17 deletions(-)

diff --git a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
index 71eff3efa6d3..b71988086a08 100644
--- a/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
+++ b/arch/arm64/boot/dts/freescale/imx8dxl-evk.dts
@@ -42,6 +42,39 @@ memory@80000000 {
 		reg = <0x00000000 0x80000000 0 0x40000000>;
 	};
 
+	m2-connector {
+		compatible = "pcie-m2-e-connector";
+		vpcie3v3-supply = <&reg_3v3>;
+		w-disable1-gpios = <&pca6416_1 13 GPIO_ACTIVE_LOW>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <0>;
+
+				m2_e_pcie_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&pcieb_port0_ep>;
+				};
+			};
+
+			port@3 {
+				#address-cells = <1>;
+				#size-cells = <0>;
+				reg = <3>;
+
+				m2_e_uart_ep: endpoint@0 {
+					reg = <0>;
+					remote-endpoint = <&lpuart1_ep>;
+				};
+			};
+		};
+	};
+
 	reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <2>;
@@ -182,15 +215,6 @@ mii_select: regulator-4 {
 		regulator-always-on;
 	};
 
-	reg_pcieb: regulator-pcieb {
-		compatible = "regulator-fixed";
-		regulator-max-microvolt = <3300000>;
-		regulator-min-microvolt = <3300000>;
-		regulator-name = "reg_pcieb";
-		gpio = <&pca6416_1 13 GPIO_ACTIVE_HIGH>;
-		enable-active-high;
-	};
-
 	reg_audio_5v: regulator-audio-pwr {
 		compatible = "regulator-fixed";
 		regulator-name = "audio-5v";
@@ -200,7 +224,7 @@ reg_audio_5v: regulator-audio-pwr {
 		regulator-boot-on;
 	};
 
-	reg_audio_3v3: regulator-audio-3v3 {
+	reg_3v3: reg_audio_3v3: regulator-audio-3v3 {
 		compatible = "regulator-fixed";
 		regulator-name = "audio-3v3";
 		regulator-min-microvolt = <3300000>;
@@ -623,8 +647,10 @@ &lpuart1 {
 	pinctrl-0 = <&pinctrl_lpuart1>;
 	status = "okay";
 
-	bluetooth {
-		compatible = "nxp,88w8987-bt";
+	port {
+		lpuart1_ep: endpoint {
+			remote-endpoint = <&m2_e_uart_ep>;
+		};
 	};
 };
 
@@ -677,9 +703,6 @@ &pcie0 {
 	pinctrl-names = "default";
 	/* This property is deprecated, use reset-gpios from the Root Port node. */
 	reset-gpio = <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
-	/* This property is deprecated, use power supply from the Root Port node. */
-	vpcie-supply = <&reg_pcieb>;
-	vpcie3v3aux-supply = <&reg_pcieb>;
 	status = "okay";
 };
 
@@ -693,8 +716,12 @@ &pcie0_ep {
 
 &pcieb_port0 {
 	reset-gpios = <&lsio_gpio4 0 GPIO_ACTIVE_LOW>;
-	vpcie3v3-supply = <&reg_pcieb>;
-	vpcie3v3aux-supply = <&reg_pcieb>;
+
+	port {
+		pcieb_port0_ep: endpoint {
+			remote-endpoint = <&m2_e_pcie_ep>;
+		};
+	};
 };
 
 &sai0 {

-- 
2.50.1


