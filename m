Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36811606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YmQVKX7q;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=qS3XQaCx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eTOkhUzU8oJFoiQkX0kiGdJB2NfvHo2lv+M/9DNVfW8=; b=YmQVKX7qW53zrh
	ydKLaDCFzg5EfNt6VVWcB2gNYPWIVaHD0r32nmAcwm8+IfTDFejao0dD+64V8BxExx66/jGXAYfK5
	FzfX11zqErr1FKsOo3o5ZLfTCQW5Z37S74PXfNhSnUIqAkxkcAZRkm/fnLTEe6dmaU90bAsYY/X9B
	Lqyxe22IkBWzNjlK6jUA+cVulK0X5p3x5y8YJI5Ho6ek6C+ZT0wV7o/AD1gUb8Ekm0dhUxbuukWAc
	LaMQo9RRbzRdinsk69gfShNpgt5Vv6J1tgqRnfHYr5Rihw7ebiLdFt4aXdqXaCu3OJwhHbd/yXbGl
	bVsIKvIR1t6LF20rCf3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajK8-00000007rS5-2Ro2;
	Tue, 08 Dec 2026 00:44:52 +0000
Received: from mail-koreasouthazon11020076.outbound.protection.outlook.com ([52.101.156.76] helo=PUWP216CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajJV-00000007qmi-3OzQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 00:44:17 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jU34EKkjKXv2YIDcQgkQ3qbJJ/dOP3KyBpntJeeMh4jSJxLhyA80CvK2Np45oW0WghDrH/JRWymAzLKGMaHKiifBoFfJyneIBeELIU1P+l8MIjKe9c+wG4TICr/RRz3xYkpK0kE0VspJ95XvjZ3fYuffZLRJcWbqihhc2n3vjID/AnDgI8FAkH1ncXtPQQ/CSMGOive0yQL495ZM03T1EaeoB37rwhzYijkAmimtdCvZnjNi+y6SUCe4O8Q0WKYWK/d38gVcIA4GCE5w9gO4M+ZjQbLkotgpoZ0cg3Oo4ssHv95uPL+l5r5jJbMNRNLnLLa8bWOxXy5LXURG8mZ5GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eTOkhUzU8oJFoiQkX0kiGdJB2NfvHo2lv+M/9DNVfW8=;
 b=SQyiZMCMOUvYaArOhFIEYuoro/r84EwoKayzblok7ZSWRZbw2/LzH1JtuMmSmyBiQbs4bf3pkvf3j2+JwRd3UmGM+aFREhjc+hsR9/hEWFg3Wh3+krqLhiWZdSyuSX3Ph4B0KfqGZWhsZDi/8xrKYOFx7wVXdjsZaQ/9uFmBvMtTR2pMwgmjieKzQHt10WxlS8Wc6GdqLrokxBuZhW89svi4pDHc0VC4hNynqGFDFQRyiQ5tXKIR7zVBuqWrgHzodztAGOh/iK8lUa2JBAGx3I/r62Ehr91/Sj2Zp7O7qhWOoucX4KfbQ0ykstuSOj5G56rq37lCZcUxDPMwM1TrPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eTOkhUzU8oJFoiQkX0kiGdJB2NfvHo2lv+M/9DNVfW8=;
 b=qS3XQaCx8W+IKIQQ2eKZIaqovRW/nVESFW2d9Mh8MQrp2Yw0EbpIBmFpryUrDZYJlzYqM8nMjDJKSz9JjB+OQHqqu1gqR/G9vDMY8/ebtlqg9bNmf9WkPsxtrG48isAD9Hbwmczjxii6Ue99vox2e6+J3ma2qkdeDqMS9UH4TaHei+Up/fkt3I3c3uJQMos46dxNBY/pM8B2Ftq8NTV/dJSjUKHs8CSDqywvKkReX3ak+Xziv66PDlaKxmD9NP/up4P7uDQw0rMA/7WZeLVTmLg7lIUa6bJhculIFBplyFHZFEAa9SxrZCfc8yk7h989cohvAP8JujVuiA49xiZ30g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM (2603:1096:101:1b9::8)
 by SE2P216MB2851.KORP216.PROD.OUTLOOK.COM (2603:1096:101:28e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:43:48 +0000
Received: from SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232]) by SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 ([fe80::f234:3bc6:9197:8232%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:43:48 +0000
From: Nas Chung <nas.chung@chipsnmedia.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	lafley.kim@chipsnmedia.com,
	Nas Chung <nas.chung@chipsnmedia.com>
Subject: [PATCH v9 11/11] arm64: dts: imx95-19x19-evk: Enable video codec
Date: Tue,  8 Dec 2026 09:43:23 +0900
Message-ID: <b9df11eee11a3794ba8b8dc5d968630c36733a8d.1796632836.git.nas.chung@chipsnmedia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796632836.git.nas.chung@chipsnmedia.com>
References: <cover.1796632836.git.nas.chung@chipsnmedia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SEWP216CA0139.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c0::7) To SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:1b9::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SL2P216MB2441:EE_|SE2P216MB2851:EE_
X-MS-Office365-Filtering-Correlation-Id: 73fa2a66-1173-499a-a5f5-08df54c45277
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|52116014|38350700014|10067099003|261102123227099003|56012099006|261021121427099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: DiXfFmQM4e0YkjIbzn7zKlxD+C8++SSDvQsfedyH40FtjEIgfEhfl+KucsOHrpm0nswQXCr3r16CDhengBtE+y+5fftF9zENh5pWX1nuSOci9d+9K44CnqJgUnJfTAD7N9mTX2sF6tsjeaPW7lKZKKrwjD+bxwQxBX2JM69aPk6QO13WZJvauHhVnbZr6zkX/sPmT84uwqBMsYS8CBKUM244uesD44p5D2lclwWYTByr71EANQ03KOocFauRaefhk5quqHkwSP/N1zXSVHGWAoiiRCqL/HW7zFFVcI6r6dufrxFnaM8tOOEIrZkLtDCH52vxh/3d/JDZ1jBsrm6leXFBLuKdATdVft86Dvm5zeUXWDQIms9kUUUk5y3TAtJoTwxn1NrtDERdsoTRIOrn5cn6BumJvYC6PFVhcHJakE/5MizLF1lHZn0gzO7PLcvy2Wqv4VZknV483hLGe14j0k4zV2qME+irLmMfrNClKLXQj5fUbmMR6enNxEqpwKHDhy/aFF66l1jhqTUv2LIim6jUOCWCRd2JWsTC7IQE/4Y0+x7XoXtiugoVqczT4j4xdxJYh3ulIJ9QZnWZ25pyCBvxRdkh6uO8irAmWJOf4QmMW+BH3nf0+zjVC7gMrY5fBA0/P8y5PxIj+kQz1PcU/BkE/Yz5WdSMy6sJGIrS/fkLqsXO1bhm2pMHhbwyrqrYPsQ08aKOR72DThlwglt7H+3WGTelntBw/2R5odiBoeI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SL2P216MB2441.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(52116014)(38350700014)(10067099003)(261102123227099003)(56012099006)(261021121427099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tmxQV0gTBw4h/NsUioVts+s+OujBuiiSsv/U8+gadwIyvcQiWE62YJlcNxQq?=
 =?us-ascii?Q?9RC4Kaw/lrx9XEhwkDgHJVGfIw6MRP7JgzhrU5NX3ycB9yuN9timhQSCXNCf?=
 =?us-ascii?Q?/HYCuyYHTZXdls94RC0K7yKl7DUfCrYLk34lPWBgyuWBe5NMhnc9IxXN5Dc0?=
 =?us-ascii?Q?yI2Rg/lQbh23ZrvsX6GNxaRRUEL9YgpT2kCY4CbRVgzfFyOGE42MrCvobQgD?=
 =?us-ascii?Q?Ix2JJ7IsEAbef3HfjHcvJomUKk8tHb+wGeaO7Uy9KbqVBIvhldBPxhnEN2/N?=
 =?us-ascii?Q?RPYoxm218GNF4LTLv5aER6/tRv0nRFogJzFF/ID6OXLkuiWT5vDlgzwj07bb?=
 =?us-ascii?Q?MWjAm6T/6uKA7WiZ/J1HtWp3kD2zKAayB5Fe4NN0Mv6yyWXq11LIVLtTwrOn?=
 =?us-ascii?Q?XEr1taF6zeJN9A//cr+2FmxumosByQyFbqVmNnoigmwI1IAXdcw/IRxMh4Hf?=
 =?us-ascii?Q?C827g2z4Ir/xelZVmzssg9YB+/ePDwgvAkYmP5qoBq7RqXAMw50pXkcO0Ccf?=
 =?us-ascii?Q?ujCrhGAL+7FiVsL3fVtTlrBj5KMDS1uqok4P8mOVcbWvDpe1wgo+kgFsr58g?=
 =?us-ascii?Q?MIfBR8qFDmkzYivJR/COUEcQPZaC15iYg8Hxzs+EnNaLdbW2MHslmwSR50AK?=
 =?us-ascii?Q?bKmjbvS2DzKL23pSFiZF9QI/wjRkjOEUCqCZWAVITVZS55hBih3PcqtYj2pk?=
 =?us-ascii?Q?EZaFlvS8izvIQenIofqRMxQTTgHqW+2fVPNompWqmJrb0+ovWvJQP95IY+rz?=
 =?us-ascii?Q?2AN7F8c1nu4y79NmwOa0iGQ+we3FKajWlUdlfU8CUMb2aAl4wfdA/B7m6yBg?=
 =?us-ascii?Q?nmphmv8VUeB514GOODmnepfGr1mZKgMfMOM8c4SiQr6BykSXlz8Ap+p8KKBP?=
 =?us-ascii?Q?2rolmgpWKOZyAP1LkXhP1qcsQKMh+HJ/8ft9khrWKiQBl1wI7uWn5xb8I2uD?=
 =?us-ascii?Q?qVzBF5D4kbv/qcmPojIvBcfaV+9dhTH/6FIQkcQvwq46bmEs1moH3vEV38AU?=
 =?us-ascii?Q?PI/hxkdAmoOCtiIYcHBTjfva/eKi04eBDmxQqXB3BGk/+aOqIIVsD93A8+y/?=
 =?us-ascii?Q?2Phdfkjieu91t4aBw+UC6FQC0eux8tIiBUbIymRx/JCcEACYprIqFUb+4dmm?=
 =?us-ascii?Q?UG+U24xoSeWw4999vN3ll/C471X87m1mK9Es/rb06nywZo3LZbkNMNbd9y8c?=
 =?us-ascii?Q?G8hc+V4umr+pZ6vOJn4aBAWPZoVeDEXc0Y4VhsXmtHS26Eic3DGXET+P1Zf8?=
 =?us-ascii?Q?EJpxZ47ku1j90VqLhqSxDvwdXrFaw5/uhZVbENprjaFuqhhacva3wYMpB2/a?=
 =?us-ascii?Q?Nl+NY2EAL96Cw2IDvQtlZZfh91QIqayCwtzJF+dA3CnumkaQ1J80thkXWr2h?=
 =?us-ascii?Q?Dt3+pA61bm0gTYnOIucTYfUoAGxpmT/tVdQnj61dDnBC7c2n8T41s7cV6HiF?=
 =?us-ascii?Q?k0op1MZsxICgy0TxuSoJOHuGBF4jt3F6Dq9Jo9p6Xs2zNXuqDIWXZYif/icl?=
 =?us-ascii?Q?YWR9jp9TGeXhj5NxUOi5OPaI3XYx1GPA/I4MTxSiaQJ+j+FqdBD64lwdr+V+?=
 =?us-ascii?Q?YVzS5tJcpnmF5nBrXqU1Hk9OfjZqRkgDGtJZK3Rdw3yVw3+HS3rLRvW1s3BL?=
 =?us-ascii?Q?ZtM+k8W/QONaWBZ4yFidK12S/iros8yU9AmrQkzKCIWu5ItoySFO4mRKo1L5?=
 =?us-ascii?Q?SsiYU7o+WDPJDNR9mVsL6ArB2u+J4Hmv0mNJQ6MLDjgAgOhhG2kx8zkdqsT5?=
 =?us-ascii?Q?lGXPIMFUT9Pyc1B1UVc5kTaG8JbRLog=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73fa2a66-1173-499a-a5f5-08df54c45277
X-MS-Exchange-CrossTenant-AuthSource: SL2P216MB2441.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:43:48.5519
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kO3KiM7twszi0sqaeUHyAqRXiqRZkEm75qmnmeuE5eT9SNlXP8vcsmrvzgW7BFIZodSLa+yCsqri+KCcfYPjiD+iXm99Gt1yP6E/RESNMes=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE2P216MB2851
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_164413_875977_B48E7D87 
X-CRM114-Status: UNSURE (   9.55  )
X-CRM114-Notice: Please train this message.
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

Reserve 1 MiB at 0xa0000000 for the Wave6 firmware code and enable the
video codec.

Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
---
 arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts b/arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts
index 47ed0ef67611..a15d5b471708 100644
--- a/arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts
+++ b/arch/arm64/boot/dts/freescale/imx95-19x19-evk.dts
@@ -143,6 +143,11 @@ vdev0buffer: vdev0buffer@88020000 {
 			reg = <0 0x88020000 0 0x100000>;
 			no-map;
 		};
+
+		vpu_boot: memory@a0000000 {
+			reg = <0 0xa0000000 0 0x100000>;
+			no-map;
+		};
 	};
 
 	flexcan1_phy: can-phy0 {
@@ -1225,3 +1230,8 @@ &tpm6 {
 	pinctrl-0 = <&pinctrl_tpm6>;
 	status = "okay";
 };
+
+&vpu {
+	memory-region = <&vpu_boot>;
+	status = "okay";
+};
-- 
2.53.0


