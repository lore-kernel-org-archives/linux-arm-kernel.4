Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFABA606A69A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tdeMy5mV;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ogwrupCp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R6oVAzYwufxZ4z75GZX+cMlSGebNA1dqL8wd+Q6Syj8=; b=tdeMy5mVWW1BPmShqd+hWN7K4V
	QePpO1fIAQiVjZ62JBu6ZobocrKaiD8LkqdU3cvhfM+Nc5ns7fU5yjiOTgVtw0mEOWdYs/ZMufcBL
	QocGwlc6L755M1P5SY/kVySwv9ar9uJnwj+ZqS5Jl3IbJSf6jG5x3Pd1dsAf+piE6RzrOzHO25Sve
	QAbGR4QsAJ0MlRB6easjBcXu/s6dYwJSiboD0TVpBYS6dtgqUbM+o/6r9NH9ybQJsUTfQB+bv2+2Y
	su7tzCo7kF26ogBChXjVInghM7goMVjDg047UM0xu62BK1t7FPj/ttl2rGyAKeWsd3S3dcgbP9AxP
	8H8y37Nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay19-00000009b5C-2r1j;
	Tue, 08 Dec 2026 16:26:15 +0000
Received: from mail-northeuropeazon11012000.outbound.protection.outlook.com ([52.101.66.0] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay10-00000009b3G-1uVk
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:26:13 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XohecO0ckzyCmp/vmOpMCy8s35oEvMUIEmQe66Ow9T+XNcCLseD9TxdiEgwrZOWvQrzlPLws93ZL84DOdEsbhexNwHSKNHpW+YylBRorzVqZduCyDet9oKfHiEqTZlqna7csUp+Vl+6vkhiNPnK+KgS3XuIYgFn+4mGkuOK7Ob3A2ZkitqmvyITcsZ00ndVJXgcMgfC5c/kpiZRQ+WK7lvst9QpfcWQBj6yoQGdf9179pzUi5tEtUuvPKOH3VA0HhpGjtd3I2wYRRbet4UZozaWATbOwAMV5GKZgJgwLEQu/FIRNoTbfkBmnAGXQ72quEyU8mhBQdZpZEPpUGipEhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R6oVAzYwufxZ4z75GZX+cMlSGebNA1dqL8wd+Q6Syj8=;
 b=yndagOMoTjJlUnpKId1vQt2wLzC2bvwl8X1o5ZdYLSZrAJa8ozZ/0dVrvAFrJ5L/Bm2S1i9RJgjWf6HSxpFDQqEar9u5/UwAAqxYyKRuzoJcIzHWBpRqW23wKbNEXDk7DxBHxrCtWX/4VugCag8dCDRXErwgr3K6wZxLRbBOF93lWKx9KRXcqO8qBRt0V3Du+UkwaQDCxNTpcIu+NbTxZxadyCrsG4G3BIVBXdKP8JJuNnfO1I/+6tis3SnsAbnJQ9bkRALXrkU+sPEoyvV8TANxqTqvwrlCtUIXFKu+Dcdcr3wAWyAxKT/I0KmglLXtIusD9A5xEdqb93kftctxyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R6oVAzYwufxZ4z75GZX+cMlSGebNA1dqL8wd+Q6Syj8=;
 b=ogwrupCpv7adu+gM+hAHQ5HgWW5YlfJePEZgIBul6+5NqvAcx55kJCQjtrck4qFjjynHwjcZaBE3Km4OqQNloYxVwd5Y9tBznmBdyPL4qhmE0lAEyy/Rj8rD3WjzaW68uBZP5Oyalssun5e7dRxGEi9euzMU3D1hu4SiCcV2k/lSInc+KM4lVH+ndnKxx4kD2rZzghNEbPeGsuxTESfjcKqLmLvasQmEEG9SQXTPfMiwUDn80pE4g7tH3VDnZee7pJX4oTqcg6l4wqvsLsvVd+aHP8TFJgj7MAEsWrz9ml9YjmCKjCLDYnJWuuwmOHafxxhH+Cng8LdtEit5LsJj1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI7PR04MB593597.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 16:26:02 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:26:02 +0000
Date: Tue, 8 Dec 2026 10:25:49 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Nas Chung <nas.chung@chipsnmedia.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>, linux-media@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	lafley.kim@chipsnmedia.com
Subject: Re: [PATCH v9 05/11] media: chips-media: wave6: Add Wave6 m2m decoder
Message-ID: <axgvjQ6tiFDvTywk@SMW015318>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
 <efafef86c0e71beb49e792b2144eea1610ceed61.1796632836.git.nas.chung@chipsnmedia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <efafef86c0e71beb49e792b2144eea1610ceed61.1796632836.git.nas.chung@chipsnmedia.com>
X-ClientProxiedBy: PH8P223CA0016.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:2db::35) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI7PR04MB593597:EE_
X-MS-PublicTrafficType: Email
client-request-id: bcef8e8d-1454-4081-a973-618558596346
request-id: cb9c18fc-cd73-493c-5955-08df5547f302
X-MS-Office365-Filtering-Correlation-Id: cb9c18fc-cd73-493c-5955-08df5547f302
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|19092799006|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|261028144727099003|56012099006|261026140227099003|10067099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: qiatneo2e/dk/Ftwb8pGhMgbOJsqL3AF0Twk8r2wFkcLJ15PsqP9vwM2ebscR+56sukmPUrI2XOXIaFbFoerh824fNhLzQe/pSA/sC/rMiT7EajEZPGmesfEzQkhCz0h6QDewZRQDjHYUYUxy2JbZUvpt6dhuK4CWcwfstAmzGIPzFOL5ydqUi8YwEi7bGF8ZqFPA1URSqRWsh1dV8HkWaSABgLDRwUlfqt9ITLab6CX9RVOQKVGUhL0awfELLl/bro850xOOd/aSUhyi7zHb63a86m1zagufZvOKEaS0PRcKSDt7P0RugUsJZpchEgGsM50EXy+TbfeDB3o4xGdEe/neutCYtGx1hcUJKRiLXYsUe0uykJ40FBKPB5hj9VuE/b+XAFc99Bp0sGgnbNJz1Z4CRJGhmnRraEQcJifF3cjDCj+hpNo6ouFYLhpmsOdRVb2FSbDGK0mzcY3/T0MSucg65j7jZ7y4HIMWgn7t8j3+nYIs27VPvzee7ZPoke9rdSNi1s/RBJfOhdfbZjyJQyo2q8q5vehP4zTcyAwlr99C3pceVwgUhUR1pcp5tZYuGOeOGofNzjWSdsGwEUeusJrvra5E3wFBKt5Dd4p+AWMOo78GSdhobZ0tw7zPaSPtEpDYJZOmKqixWeodb44nff+coXYhgUgG+L0dLuK7qs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(19092799006)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(56012099006)(261026140227099003)(10067099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ikcop4o08g8TvgG8MLLOfvars8VC3NXF577UNOnlYERsspy+BmRt7QTIOWZD?=
 =?us-ascii?Q?vXLMEc8hnBCS4NPdNADKCkHHOuhcpY2QBAm6pUvMwVvnJh/AWVpCaondan/g?=
 =?us-ascii?Q?CdGqHUd2lYe1PBEsNtEDkQ3be6nB7+xMfMf4sacCXd9XhERCQ2zppVICZ0Mv?=
 =?us-ascii?Q?lgNFLf0I/CfmlFUCkOX40DX7FyCaOgi+he0nWVivvocxfq4/SgJwu8DcoVSV?=
 =?us-ascii?Q?OJszwVQU1g3m9zugkAiT/3BU316XWc3NCztCQuxGTRv3XAg5VABJJ+UTqY8o?=
 =?us-ascii?Q?Pa8XlBbVYkbUphuMOxzQoaUt4PSkfAHPOdqg8u2kp9D1gZKxMzVCXwDcFZHQ?=
 =?us-ascii?Q?xQQifWXwIhxJwyYrcrXKCNN5WIDon8k324N+ruuFEn7aIpDPKD/fVpfCYmjA?=
 =?us-ascii?Q?zCYheTfFY2cAow81LpL1xk2VUUImAh6KrGhrBvr/HTsxtvfRgoRPxXCqCvmB?=
 =?us-ascii?Q?BYdEWOqkg0zIUyBahatMmlO9FC4g3eZNnW0Ar5bRiOt+LphwsjffD69aqn4k?=
 =?us-ascii?Q?wd46pzHfHHmgYbfwOfbMnj8/1oBhgkYCliwR0rJnoqxqfKkVUszGuZNbEsDd?=
 =?us-ascii?Q?Hc7VKnS1p8ZfaAveUXvlDDQCX6+nVmb6zGah6icDIUJrmPzrF+840JrgPK8H?=
 =?us-ascii?Q?qSnxFonORx8X2SCWjeVdC7TaJiobYFssu4i/DCOvz2yz25a1OkJcpU2/mNG1?=
 =?us-ascii?Q?YMlKIf7JcO8ob9Mc39GN/+ReQUFoTQ6X2/nlzeRoggb5x5Anof/obVP6f9C9?=
 =?us-ascii?Q?NIFSYfA6cK62FCjQwFcK62qDOX/Sd9K0pVrc8sAspBLhVR53zAVohFsPUgCe?=
 =?us-ascii?Q?fU8Zo1uW6HFfLXvseg3gUAdiJv0Aj8qmxGBwjyev7dqVRooXT+bG9f5Nh8zA?=
 =?us-ascii?Q?pAFW6ORluI0tTraU0XquXnOW7crlGrAxUAKqlafGt/s9ywXoUXQq2fXvICKD?=
 =?us-ascii?Q?SgqMb7hpziY2KJ5K2g9451ufLIS+jxbYyk/QWeEFGV8nGEbgNxezSvTGlTF1?=
 =?us-ascii?Q?Z9RowrPZCzavb6kUs2PEk2c8t5TlsQofz2VoRwuu0uz82coEhPwPdgNGTejt?=
 =?us-ascii?Q?Go51KtxPLI7ukh3Oo0VvHm6rz7D2msqjGdPwIEc8oJFQvvIeI4pnbudCy4EZ?=
 =?us-ascii?Q?ZeCLPAg8E1DLfT8BCWHb2rFgQqs0N/tXultB7EJeBbiOPfKD7PAR6JOVQ4Vj?=
 =?us-ascii?Q?UmAbOyzXypZCJwo5MkzJrmn5wejpIIXg2TtZQ5jF+61Q73XTBU2SJQc9dOMW?=
 =?us-ascii?Q?x68DvNQeUlIUxeVnVWH9EmxhE0QUz0kgTJFeB5MKwISBhwPFvINm8zYk87Qz?=
 =?us-ascii?Q?/13Lci6Bx8MRQpTPe5BQeCNgS5vRAcIqmsoNbIw7kVcLV/Cx7bGBLun3cLey?=
 =?us-ascii?Q?B+QAdUFGZu5U1XayQW7UOiXSQrQAMGECtM8BqFG6P8D2j99GbrCzzXlyb9Or?=
 =?us-ascii?Q?gSUVO88DSDNeAB4KcEO1AmoYTcsPGblbFyEWRokfMT/ITXqUMlNZQqq7Ta7C?=
 =?us-ascii?Q?kH55pgOhYi7jPINPCYOvSUI84I9MDobJhw2hLLQiKU7UnNTAOA+X90B5PvH1?=
 =?us-ascii?Q?omA8NyFmJp+0PYbT7xWe7Om6UNwHAP85s+r6doDDLzOeuX0nghB7cO0+AfkC?=
 =?us-ascii?Q?ucBPdtMLJjgDi+oX3w91NEM/WzhL+WjHucbX0urvXs7Z3aioxjdq9CSXUoIl?=
 =?us-ascii?Q?cF+ZXyeAw+4aYLX98ILaewmS7M2VZ7lB/KMzXT4uOEFOh8l8pSLoUZ8JeQV/?=
 =?us-ascii?Q?eAo8e7ZgeAyGI1jWqVt6M8rMS2bwsnzQjMfTspykZv+quzKEmmRc?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cb9c18fc-cd73-493c-5955-08df5547f302
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:26:02.0053
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ysmYNgTK83IA3cz3UryTOaw/sHuFsriRWrAcmw+I9uZvJbJyaF+rzyqHA90Go7WxHNdl8+DHs3BiQLI3b2PVCo9QI5304CN859Jyl6JoSGGuUr2JOR3+PL8/aRsiNBGS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI7PR04MB593597
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082610_500314_9683A460 
X-CRM114-Status: GOOD (  13.31  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 09:43:17AM +0900, Nas Chung wrote:
> Add the V4L2 m2m stateful decoder for the Chips&Media Wave6 video codec
> IP.
>
> The decoder supports the following features and formats:
> - Supported codecs: AVC, HEVC (8-bit streams only)
> - Supported raw (CAPTURE) formats:
>   * V4L2_PIX_FMT_YUV420/NV12/NV21
>   * V4L2_PIX_FMT_YUV420M/NV12M/NV21M
> - Supports scale down
> - Supports dynamic resolution change
>
> While other versions of the Wave6 IP may support VP9 and AV1 decoding,
> those formats are not implemented or validated in this driver at this
> time.
>
> Tested-by: Ming Qian <ming.qian@oss.nxp.com>
> Tested-by: Marek Vasut <marek.vasut@mailbox.org>
> Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
> ---
...
>  static int wave6_vpu_core_probe(struct platform_device *pdev)
>  {
>  	const struct wave6_vpu_resource *res;
> @@ -265,6 +270,22 @@ static int wave6_vpu_core_probe(struct platform_device *pdev)
>  	if (ret)
>  		return ret;
>
> +	if (core->res->codec_types & WAVE6_IS_DEC) {
> +		ret = wave6_vpu_dec_register_device(core);
> +		if (ret) {
> +			dev_err(&pdev->dev,
> +				"failed to register video_dev_dec: %d\n", ret);
> +			return ret;

return dev_err_probe()

Frank

