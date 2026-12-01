Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27719606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T3ky42W5;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pyd/zfE5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2NCLJPk2BpmoSWWs9c2KTyMtRpYXpDvYkNxx/uw0q3E=; b=T3ky42W5WuAkkxrXuYfnErUM/R
	nZrPzrdgBrfTQXAnqDdFL9FqH36n1AH7VYiU+b9ugcvjegwYsAbcuJpZ6fZfNcVn9CE5z6R+aDcC7
	Wj+gbVA7FpJS4fkCpVR8qzgHIT9JQ7NqQo7YJBHmCLx4rjvD1kUxGRcqPBsibnLmeKyGXZpB04G6g
	ksJrnWSXWbNjf9+uIJFZ/RWrYRUKO9ArwVdxJxQFJOLJwiKlB0QswdPaNabL3GPmzwaHUZz987Q+u
	brSWxDzY5k8SFKp7RVKjKKPjNk00emcWjCkSj8CVKlgPxLLcibLfpem/hMsGaZKbDtUbwLH/IkkeB
	9F8Fd9xQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYREE-00000008pst-3yPb;
	Tue, 01 Dec 2026 17:01:18 +0000
Received: from mail-francesouthazon11011055.outbound.protection.outlook.com ([40.107.130.55] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYREB-00000008ps3-44OP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 17:01:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DBzqwjPq3a8S/kLdwyjHcN7JCEl0vX8S89vm7wK9nbZYK9ViQLQs6PDfGx64EKxeC1Z1JwBFsGFNyHTfpsjEYWkMtEunohUpD9qPBhig0ETd7YbgfdxdZmf1ndCD5UxrOBzTrDVCk7gak195xTeoubvgcKCiK+J0S/rD7ujGTVPBIhyqTQEL/5pADtlPlkoAJMs0ZRzT6apJnXRXJSVZMsUs0E9UqPEtWlrLxh3UOkCQpzdx1oq72hRLvgZQtTbZ7Xb0V5EwTe7GZKXOl7PZgqJ50ps+6n+qhK0mBxhRWNHA2pvO63NQOl5UjR4SEBeNSfjWriBEEO9mZr3jz6xg0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2NCLJPk2BpmoSWWs9c2KTyMtRpYXpDvYkNxx/uw0q3E=;
 b=jhNH6FH1JY4kwNELg87yXBgprlMZuYoieyrnWUgc8bZIY7oNtXwb5uFABS5fdSp4An5DgtsWUVUzecI3mg3NOaaPBf+NSWfwRbJxx9kw1dA5LBc1ioSngBiiqh5cJMOPcSIwxQcz7ZweZwikQx00ZwZ7mP/i8bPvgXo0N2XlTuEbjQlbMvIuiY1fvv/e8oav+zDO4ZG3u8GTgtrArxWxGx1CpHtsbnkJeMdtE4JT0o5Calvlb9JOiU2WD7aSYxfntctg8ccT2xrx7bmwDPSdVKm3RVtGwbcSxrLyazqzzrl4+MZCZ2F+X1LphuXth8smf5VbrXBaFFtal+ii8Af7NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2NCLJPk2BpmoSWWs9c2KTyMtRpYXpDvYkNxx/uw0q3E=;
 b=pyd/zfE5BaCnIGUyWCtXxzfknhBnixCu59g4JW1XxSz+8g/QexZ/IWOar1VBwjEk7UJhclU793mqWcO0PQ2nKU6C6GD/niFe4GH3QFgCZZqXgFzDPE6j/AX/y7tQkFIQsvp7mrWLZiP5FGgC0ocBuxfcC+ppguOCFl7bT9w8VkInJ6Fx6yayDjlHIIZiGZKhCJmCug7pnFJgAPbxLF47CAur2mz7pvxeOxH/+sYC0tkpvQrQ4h0VP4V/+UhXNKBlfkmEry8KmDlTd1x+KMwz4gvQYRiXHz2fYbcSEb7KXqNPv99d5v4Y95cR8ID6Z3yXjlylm4lv3b73jdn5/JEpXQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM0PR04MB6994.eurprd04.prod.outlook.com (2603:10a6:208:188::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:01:11 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 17:01:11 +0000
From: Frank.Li@oss.nxp.com
To: robh@kernel.org,
	krzk@kernel.org,
	conor.dooley@microchip.com,
	s.hauer@pengutronix.de,
	dineshkumarv85@gmail.com
Cc: Frank Li <Frank.Li@nxp.com>,
	daniel.baluta@nxp.com,
	imx@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	kernel@pengutronix.de,
	festevam@gmail.com
Subject: Re: [PATCH v6 0/3] arm64: dts: imx95: Add ADLINK LEC-iMX95 board support
Date: Tue,  1 Dec 2026 12:01:03 -0500
Message-ID: <179614440137.3005118.5796956896992472139.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130061820.66437-1-dineshkumarv85@gmail.com>
References: <20261130061820.66437-1-dineshkumarv85@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH8PR07CA0047.namprd07.prod.outlook.com
 (2603:10b6:510:2cf::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM0PR04MB6994:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e485620-6459-4228-b1d3-08df4fccb371
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|19092799006|366016|1800799024|376014|7416014|11063799006|22082099003|261009223027099003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: gw43J9qJVDL0VriUZp/mn7KbIb+zpqLRd7LXh9HdynsMG6KJXVq8gsghTScRjbmenpmZyY1hOMaQfQHB/fkSuVQjQDxb44KslByONl+KUG42GgVeNt1HVbEZsAbraN5vFE8JU56Xlk0/IWdHBbuBxDsClx4n16dj/kxjX6zRIIPteyihGXeUu0wN4yigONa3u0EUgLVJjghpRKzYNpLzVbjhs7haTOhffrrg0GXuj5i2NwXg0hRVZuG8jBKvwDiBImOYczT9ZzVfCxv+JfYIm0TMnOg6TAwXiT3qPLCsc/rj7YN76QRhsmggmSLilQZKubrNfikRfbz6NM1SQgKJ2N+RISXKEo6KTcx2TjocW2SDwW7euVsHdn2bvXSBFFRvrLXdA0aqZYPJ7RIlrR4omgwgn5JHLrxYA9PhSkFq08wXxz9R1lFrmBnnHGHo+X9xL6JB2vR87Ffd+gxNFcDt/M6IFO0SsA0Lu2LIRYELtQ6eXEy6GgGsqgxDmAvpgygCBcX08p9aZkWQ9EGN6mnvbxZ4fEm7t3/Cou+fFrX5hIZFlGHAovqjX45Z0+a7Ry6LrGkgW47V7xgeiHKmrR8SM6dfAxs7eBHFzatnHE8M17zfnBHzalXqb0CMhBc99YLheimVgM+hfN9AxN5c3FmiJ8T+vWN4I84yb/qIQiof0/Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(19092799006)(366016)(1800799024)(376014)(7416014)(11063799006)(22082099003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ui9PZEs4NEtESzk5UWQ5WWUxU0dPeE03TmhvNUJaK28yS2lpQmdGeUVYS2h5?=
 =?utf-8?B?MXZxOXJydDFkdVFUUkh1NGpsZjA4ajVtWFk3K1RDaHR3aGszTEd5WUM3V0RU?=
 =?utf-8?B?ZkZPdVZWam1GSGRiWFN6VndycWlpQS9vRDNkSnAvWUt1clZSNGs2VUlDUFUw?=
 =?utf-8?B?aU9za3ViVWdEOUJmSXEvZGw0VjluQXVjTGhUR0hDeDdQM0FaTkt5Q1g5M21z?=
 =?utf-8?B?Z0ovd3FtdEpYTytQWmovc0owT1NyNGRZRFRsZEtYYSsyeEVLRlZ3NytEeTg0?=
 =?utf-8?B?QmczcHRaRm12NGc4andVTzNKUC9JeDB0ek1JTWxrTG5pNWZ6ZkFzUzZCMUlL?=
 =?utf-8?B?VTJqQTEvWVpmZW1CMXBwSFVOQzd3REFuMGdNM0FrdTNaeC9XRHZlSWFWRTJy?=
 =?utf-8?B?cTlaY1EvYjV5T1VDaHUyRGsvWlNQOE4xQWJXVTZGWW4rdkZwTlBIeUwxdlVq?=
 =?utf-8?B?VVFkOEU4L2Y2WFRaaFo0ZjdsNU53L205QVZrd0pHYUhmYUNGemNMVFVVTWRC?=
 =?utf-8?B?V2kyVUtaUXpVeFNFekV1bnQ3ZG1lakw2R0JiYklDL3pXSU5wY1A5RWpmamFa?=
 =?utf-8?B?QWFoWWc5Qk4rc25EOVJpT0xpRGRLVURKOUhFN3N4ZWsxMzJkc09JLzhuOW5U?=
 =?utf-8?B?RE9HelNiQVdrNitLR0dqY3FpUXBEQy83Mm52MFR6TkxQVGw2aGxaVXJ0cVFU?=
 =?utf-8?B?OWdWeWJqZmFBalRKYit6U29tYWZlWEs3RW5LbXZZSUpiYWw2Yk1GaDN6NWx2?=
 =?utf-8?B?TXl1My9kSWpwcDhqc20rUUZXUGo2ZUxWOTd4L1pDNUNFSHplWUVJY0pHRm9R?=
 =?utf-8?B?cUJvREhjYmFadVpDN3ZEcW9YWEt0Sk0xU2N2NmZNNGJKMXpLWVgzNXI5T2d0?=
 =?utf-8?B?ZUNIelBrMUlTa1hvNm4zYlRyZTBPRUYvSzJ4bXIxVHlPQzNxQ2NLTW03L2lU?=
 =?utf-8?B?Q1I5V0VUN0g3cTVMYUdPT0ZVd09FVlR0dE5yRDUyb0NuMnl2M0xNYXRJTVA5?=
 =?utf-8?B?WG44SWcvOUFZTVNPTnBaZUNzQzJLd0trckEyWWs3UHMveUJsNmd0enF1b09s?=
 =?utf-8?B?em5IYlpheGpnck5hWVRtYzRHOTlLcjZpQ0tzTVEyWVF0UGRab2F4NTYvVmFJ?=
 =?utf-8?B?WDZSU2RkODlmblBBQXh3V3ptSXNSb2RsSThxTGd0WlA5MWpVdWRDSDJEN3Uw?=
 =?utf-8?B?aHBTdlJVYituSnBpQzNlTWc5Z0hYSlFqaGlyaFpBb1U4YmgwaTVkS0Vvc3Jk?=
 =?utf-8?B?dGFjeHFhUTA1RjFrOU9JOGxJMzJuc3RBb0dOYkdkS2NkOVhGZ093NkNRZjVi?=
 =?utf-8?B?MjErdzJ5Uy9HYXpZTDMzWWg1S0c4TE1OSGVTZkpYTDU5Q1VIak1Sb040bUxm?=
 =?utf-8?B?cEJaVVZIVkh4dEEzenQ2YWhDZFVqWG8xaHM2U0p5aTE2alZWOTdnaFYvVzJF?=
 =?utf-8?B?M2p2dUZKOHczVlFJNFFwS3BNR2VZV1NjaTA2TjZKOXhiZzMxeXU0MStvN1F1?=
 =?utf-8?B?V0kzNTdSUFFlY3lPTmExdFY4cllTR05SREI2QmZlVGVWYVIzZCt6OEE0bnM3?=
 =?utf-8?B?VCthemhQNGkxdDhNaStaYVZFUEV5NndhcHBKY3A5UGNBL0lzdTlObEszbEJO?=
 =?utf-8?B?NmttNUY3NDl1eWNkbXpFeWFNUUhERmM2clNncjdlL3JRM3RSbTlkc0VOTmp5?=
 =?utf-8?B?bUpXUFBMZEg2Q2tQV1NPcmY1NlBUWlZ2Wkwwb0s4RFptTnRFbS9jRG84eTI5?=
 =?utf-8?B?UWpDaDhlUG1OYkE1bmZ3U0FrNG90eXZybGhmZmVTV0xmOGdWc2VvNkhiMEhw?=
 =?utf-8?B?Smg1WWpMVXFlb1pBNFZCUHBaYzdLcTZvZVBNVUVmZys3VHkzcHJ4SVlDYXcw?=
 =?utf-8?B?b21vZjYwRFNucm00QXd1VXdZbnhQUkVQZ0dqd3N5U0p3TEFQdWZ3dnVhL2tJ?=
 =?utf-8?B?N2tIdGZjZUUxMFgyTXVuZCszL3lvQjJhcE9qU1YzVTZKWERWRys0cTVRWklN?=
 =?utf-8?B?TndiU0ZLV1YzQVAxUHppTVJSWUpmalNCeThjbUlMY0JXalBaUkdKUGxWM0ZP?=
 =?utf-8?B?YkZQanJ3L3B6dFdpZ1FwNXBtK2xESzhZU0Q5WWNCNXMvaEtObE9YMTZvMFFE?=
 =?utf-8?B?ZmZiWGd6UjRYQjV2b0FrMFc1d2t0MUh0NTFuRTRuYXkwUkNzQXplZzNROXZR?=
 =?utf-8?B?dWR4eEZLTzN0eUdFaFoxT0ZUaC9CaDdhSmJ5T2NZTzlKWjJQMEFRcSt0SE1X?=
 =?utf-8?B?REdYREpOQ0lnYTVLM01YSE1vbkRmM29VZkR5Q3VVek9raFpWbmxXalNuT2hv?=
 =?utf-8?B?ZjUybDdndzl1RGxqaS85eC9ic2UrUHBmbWhabndHR3hTdHZnb0VuWUtHL3ow?=
 =?utf-8?Q?uBLPgfh78EKc5zDJQuu8oF1Xb/H/Ub/gQ0cK3?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e485620-6459-4228-b1d3-08df4fccb371
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:01:11.4527
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jE/7RO2ktZNMPiQ6IfbnOC3Y9bGcMgMTS2i27rMrcYIJmTBfVSY2qudy5/4mrUXgd7mTlk6IUv0J/pgwv66hFgpbzZisgNJk8yIJyiAWoZwfU8rjJwlZlijnEcKu0Tw+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6994
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_090116_012060_536556FF 
X-CRM114-Status: UNSURE (   9.41  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Li <Frank.Li@nxp.com>


On Mon, 30 Nov 2026 11:48:17 +0530, dineshkumarv85@gmail.com wrote:
> From: Dinesh kumar v <dineshkumarv85@gmail.com>
>
> This series adds Device Tree support for the ADLINK LEC-iMX95
> SMARC 2.1 computer-on-module and the I-Pi SMARC Plus carrier
> board, based on the NXP i.MX95 application processor.
>
> The series includes:
>  - Add ADLINK Technology vendor prefix.
>  - Document the ADLINK LEC-iMX95 module and I-Pi SMARC Plus
>    carrier board compatible strings.
>  - Add Device Tree support for the LEC-iMX95 module and
>    I-Pi SMARC Plus carrier board.
>
> [...]

Applied, thanks!

[1/3] dt-bindings: vendor-prefixes: Add ADLINK
      commit: 996410351659da0d2ca7e9e5ce3b4c51a46917cb
[2/3] dt-bindings: arm: fsl: Add ADLINK LEC-iMX95
      commit: f1d9d09fee4652dad41d3e3a81923713c54fd1de

Drop last sentence in commit message according to Krzy's feedback.

[3/3] arm64: dts: imx95: Add ADLINK LEC-iMX95 board support
      commit: e66118592efa5477cbef51f9397b6e4c52591964

Best regards,
--
Frank Li <Frank.Li@nxp.com>

