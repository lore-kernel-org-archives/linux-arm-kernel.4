Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 684FE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IRWbv6s8;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wZkz5oSk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QSnba9Dio6NdpAQgXk+EZ3uQD1/mI4TjV4AcEtxBumI=; b=IRWbv6s8xWNPKQhJcrS0ZXFOwh
	8I6LCJx0j2JNXtSufGVsOzf0do1M19ls4ohcArq3nRiExxlGDavnXVQZPrwlK01+sXH+Hb71Oembq
	0VyTU70wruQKdfTrVlgxsNoCsda+bOk32L2CQXEKwLRemyPqiZgPehdhk06nAB7llld9GWvi8MGt0
	PWAV/lWB7PjsdUaXpQBPNFTyLTHgmsyRpC6bB+3LKKOSVGcPp3Dd3ByQWZ3ueo/8HJ8xVMwqaDb8u
	MXGp5cDlqDeeqypjo24NDc5TI98ywrCxJMQqfpCIeM4B1YWPST2GyoL0JETUCJDKUL4PFlszUr4en
	9I3PMM2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsJy-0000000CtI6-0Jz7;
	Wed, 02 Dec 2026 21:57:02 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsJv-0000000CtGs-1tRx
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:57:00 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kk5svuOBNL93dtRZ60keHDAS7+L37zdnwAtDuHPQEY+oZVBGGBbPk6e0qk1euT/WB0/l54cak8qRCspnkODA6it/KO3R5OFtD91HOiMe7E63/Ij4a5dx6V6lJlA45x1mzZ3lIh7QO/JhMZdrWwzpafYjjTE9RDehFUHZkz4B5ui3ENjjjH4kFF2zHHbnmbL7HlPk91vzuVk78j05SldfhQmegyXDmAg5bkr1N+TyoV2D+Ix2YMnRDlkcogdt0rIv5BZ7coYwZEC1BZvecG55IeUp8MQPBLKVEBRiumXzDr60pfKvv9WsNIemeeW0SIHxGpnH01SdgA25M+wxZqPOXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QSnba9Dio6NdpAQgXk+EZ3uQD1/mI4TjV4AcEtxBumI=;
 b=SvjtZT7AjPH5JA9/hf8kw0ornquGHayf3XAkUd/tV8O09wN25+WVKQSl3AiqsHpG8WkyptMQ7thVr4tAQ6kv1w5M1Nds/tivSEJZMUjdnfCnSjQniiQXyh/wSFLzpUbQI5A4L+zRrJ03xMSxL2bJvYT/BmgkUr7GwU9AS24AciFSlHzucdIKEOZmj5aFA95qk0ipnZDFtd7uIj4mfLiHSCpzZnFORcDFk7YTHoNK//bq0FhkBN1UAOy/HSFbgUeWohmOrdMOBsFva3Y55v3A+XOi/KYTUZ1vWpKnsr2CdQ9w/+Pz04+PZwob3xASXH8o5KV8kD64osMSxcRvE8O4zA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QSnba9Dio6NdpAQgXk+EZ3uQD1/mI4TjV4AcEtxBumI=;
 b=wZkz5oSkmdRrPCHQnjR+J3QRSQDrh5f15Gk/tkwVtRutqR4L3/YCAXENtFc52DtE5jYld480gkSvkWd3gqXTVl7n6py4mFnybDB3N6zDCBSJ8GWv8WdDHQitozCbi49wq3NLvoUG2XfFzT/w3lGCLbBgqtveETfxbSyZauAmjKlRab6yMx7m8DUGq8ZoXVvlc1+gl6Ozp+fC9mgdQqI+pPygb2Hg1O3hezOdqMv7rn7f/6jCYkpuBiTsgyyDZ990/TIWK81Q0v06tjVSsJ412fOQVHgJK7mYuWhTfTir3DLcPK2FFFjAtpOVY+lW2rWQqF5kaQraypPJ9TtdgPDNuw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MA9PR04MB102108.eurprd04.prod.outlook.com (2603:10a6:250:101::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 21:56:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:56:54 +0000
From: Frank.Li@oss.nxp.com
To: Francesco Dolcini <francesco.dolcini@toradex.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Vitor Soares <ivitro@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	linux-bsp@toradex.com,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: imx8mp-toradex-smarc: Add PCIe WAKE# GPIO
Date: Wed,  2 Dec 2026 16:56:47 -0500
Message-ID: <179624859438.67673.6852430442798821308.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201083839.25423-2-ivitro@gmail.com>
References: <20261201083839.25423-2-ivitro@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH0PR07CA0059.namprd07.prod.outlook.com
 (2603:10b6:510:e::34) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MA9PR04MB102108:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d4b7ca2-45c0-4e8f-c6a8-08df50bf2d87
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|56012099006|10067099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: GHpRnMv1jC1rLhhD/4IzE8RNZLVBLqfFJRKLKRwS9szaUYJcXY40vqmtTVbWQZSman/Zqj0l6PZMAxuzTBcuKaTHOBLsr24MPJdANyAkDzpM64bkCVTWxXGRkS2vHy2t+1uVI9WX15eiAlrdMcFlbYAHpCG/ivBBN11Nvi+hmXxAd6+X4ayASHwIxTd6AoxGBEbdDDyeFtupSOqu/OeUtGz0UcK1AYyG1PB5CPON0K+VCCgKxeC0Cbk1HYOmz+zJiV1XEz93sjaxFaDFaAG9WiXRZJ5O8/n1Ft8uRAHDB4I80+Rq+zSDMfi0Fk7Edgeqp7IMBczdGto3lk5xfpmkCMNuQTdV2+tueC3fuyG8pUVNmTj6a00FTceOCCsJCgbyfF08jVhXgssWibbc6KpFEeBP+OhpFYIUM/bv62Kwp2w2svepKLGoGK6ynNKq+/jFXr4LURsBz2K+Jsmxh9gyDl9XirVyEpW2evEKhZTBi4SJFaAVnyoyrBv8PxmqP3lpq3f/VZBBc42Z47WudKzZM4YkqnR6BOFAALYl9/E3TO2k8tr3hRXociakc1xChTQ400ekRgdEi6/g/AP0UPMu5AiU3tEZZUr2oVNq8i+4zQWSRCJJyZp0TxUjspoE84FrjY6TjroclF4DETkSCcuIDg1ODtshcSF2M0ds/NY5PHo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(56012099006)(10067099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OGV1L2YzY0ZOVG1mSzhpaE9HSmxDYi8yWHpsc3lnWmFaMnJZRk9HK2M2MTZO?=
 =?utf-8?B?U2JtcXBsekNoc2QwOTRoa3NSVUM4bFdTc2FLOXBsQndER0wxMlJlazlyOE5H?=
 =?utf-8?B?eFJaZ2ZIVGdqalM0QmUrNEMzY3lFQTNNS3BhT2lyWi9KQ1BQZkoxNkN0b2pZ?=
 =?utf-8?B?TVpkSTF2ekhacy8wNlM0WDBVMXNTYnJqSG9QVEhpSEJuRkx0NEtjQ2VmQ1k2?=
 =?utf-8?B?L1k0cXVTRDBOYktEWmhSMWJ3VmVxS0FmZ1RpV2c0eWJweE5EbXJJMGhyNG9O?=
 =?utf-8?B?LzVWVWhkSlYzbmk1c3lhSXhhR01sbU1KbUVtT01Vazl4bEltR3RvRG9FRnBI?=
 =?utf-8?B?Wlh4TGtQSVZvS2ltT0lLVkJiSzFKVjhya2RaM3phUzFKaDRRNVJ6b2RkbkE4?=
 =?utf-8?B?SGdtOTlNbHJmbHpLV2lHTDBZRUNsTkNiam5LaG1yS1laSU9kRFdFK1ExaURz?=
 =?utf-8?B?b0xXbUJYdis2VHdFWnZLOC9JMlpocHI0QXo5M1FzeGV2azhTTHRuOFR0aHNO?=
 =?utf-8?B?SE90S1liM0JFakQxektiU0ZPRWRnZG5rOEtYVHNQVFNxekpoeHQwSzV3NWNE?=
 =?utf-8?B?WWtoQWtWakJ4ZkYrVzgvQkN1SGJKUm03MUp5aEdmUW9Fa0x2U2Z3L1VJT1dx?=
 =?utf-8?B?WVU3bmxBRXIrRUQrN2ZNZWNqeGZ1TW1hNVdPTDhWWkhVSzFQK05scGc2R21j?=
 =?utf-8?B?bGNKTENXY0xTTzg5TjlmbXZ0UFlkazRzZDhqREVjNUU4VEVQUWE0WHRlRW12?=
 =?utf-8?B?L2FTNDBMTGJ4Q1R3SUh5aUt0K005MHBPSCtpRVNCa2xIdENGS0lqRW9HL3Zy?=
 =?utf-8?B?Ryt6MkgzSmxzYzF0UFdiVnIwN3BSdXZpb3ptYW0rd29Nak1KZUFjeWFmNmNh?=
 =?utf-8?B?ZC9DaXJoSlJjK3NNUGo4OWhqNVRpRS9Rb3BYcnFCNGZoNk5Na1ZudzJ6Sy8r?=
 =?utf-8?B?VDl5cmMyb1lCN2J4VHR4VDB5RXBmb1BYQ01TYW1qUHNjanliZ0hVQU1jWkJ3?=
 =?utf-8?B?cndIbEFiV09NMHJmMU80MWJPTHhEcmZuM2dTd1dFVG5rWGZ6b29pTzBuREwv?=
 =?utf-8?B?S292d3A3dzB1TUhKQzZWUzdONktLS1JKSFJYNG5UWmFDV1lmUCtKSkxxbjBG?=
 =?utf-8?B?Wkt2SjQ2TmFYcUdoaFlSWHNrWkJPZE1OdCs3WGZjODlkUDNxdms2ZUh3d1Fh?=
 =?utf-8?B?aWtCd0h1RGIwZ3poRkNzbkduQm1nV0o3NWozMHZ6eGt4aDlZaGxjWE9IbzdW?=
 =?utf-8?B?NytIS2ZqcUVlUVM0czdrVkJrbTlTaHh6YVJScGNvUUFMeC9hMzdyU2xlNWZW?=
 =?utf-8?B?Zjk4dVN3V0plckZ6VUljamh1WUpkQmtqU2JTeWRHUXhma3dQTlhMa3hzWDN5?=
 =?utf-8?B?MTFWZlZGS0llQlA1YjNXVnlMbC91ZDBHbkVJVUx4eFFXSm9odEx5Y1JiOE1K?=
 =?utf-8?B?WFk0R3dVQXJRZzlOMjBmVTQ1dEhTendxNXNTV3hvRWs0WlF3REQ4U3V5YlBE?=
 =?utf-8?B?OFBPbno4Nzl2alBsNThXYkxtOER5ZFhENGhuYlVVNWZvYVpCQ3pCNm5pa0lX?=
 =?utf-8?B?a1BZUUFFcWdrd2hjTDc1NXFIVC9XOFpJNGJLVithU2hVcXhHN1RSc2QyNldT?=
 =?utf-8?B?S0NvekQ0OXhsWXJNc3hOYnR3RmI0M2F4ekpaVjRROVVRcW1yVE5NYm8rTkhz?=
 =?utf-8?B?TXpFTnRWV3dJM1pmZERPc2RqcDhxeXlrRElXNGFzeXlxVjcreDlPZWlsRFdp?=
 =?utf-8?B?c1NscUpMRGRWVlo4Vm1rcDI2aVRUT0I5SUhsOTZNWHkwbmJBcCtXbFVjS3ZW?=
 =?utf-8?B?amdBNUxVYzV5K0Z5NXYrRmZGM3RGMUJRVVJPdmVKbFhJaWIwRkE0b1hFRU1I?=
 =?utf-8?B?dXBGN3NyWk15eFhFRDBmb3MzRUJPY29CZTU4V29wU3ZlMXNSZHBHM3NhQ3l2?=
 =?utf-8?B?Qlc3YlBacU1Nd3RlU3RETU5tZGZpSTZaUmJOWEc2UURBNXlTdWpRYnZlNzBN?=
 =?utf-8?B?ME5naUtCNVhIMlZJU1RaQVVQV0lETTRhcS9EVXNYaGg4djRIZEwza25vYVo0?=
 =?utf-8?B?NitmR2NuYWxmazVaWnJ1enkrVmNBaTJHeGp3Z1duYTVKUDI5MVJmQVREOUJa?=
 =?utf-8?B?TGt5OUZqN0VvSG1xb2s4RmVWWmNGNkpnQ0FoNElwdXpBY09JWHp0Z3p4ZnJ4?=
 =?utf-8?B?VUxzSUNuc2FUdGxyWjVaUENaY09temdZTjhkUng5K2E3cEo4aVdQaFY0QnhR?=
 =?utf-8?B?NFR1NjEwME1rbXhlUnVRMGFyRzA4NGF3bENzWWc5UUVzOVBHNUJuVmJ2VHpV?=
 =?utf-8?B?YzJoWXcwYi94ZFcyRjhHN2lUc0hxSkVSVkxPQ2huMWdmOG51Yjd6c1Rmb09H?=
 =?utf-8?Q?gAH9Qr98BdA6BqeqLcGpetUyojIlcByriYnQf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d4b7ca2-45c0-4e8f-c6a8-08df50bf2d87
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:56:54.3535
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J8t//yuN5593LRJjdT19uG03Tr8q/t0J17/AtRZxPHDLnX1o9OPHzfLGZuNXb1p1/3EuWTFRD6BA5+WonA1A8fdhtxPhgH169oW0F8Oq0X/+4wnEaySt7c/lWbpd9EHj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR04MB102108
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_135659_496668_B471A5B8 
X-CRM114-Status: GOOD (  10.16  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Li <Frank.Li@nxp.com>


On Tue, 01 Dec 2026 08:38:38 +0000, Vitor Soares wrote:
> Add the wake-gpios property to the pcie0_port0 Root Port node,
> describing the SMARC PCIE_WAKE# signal (S146) routed to GPIO4_IO00.
> The pin is already muxed in pinctrl_pcie.
> 
> This allows the PCI core to use WAKE# as a wake-up source, so a PCIe
> device can wake the system from suspend.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: imx8mp-toradex-smarc: Add PCIe WAKE# GPIO
      commit: 531bed7a02b8b640be04d0672f6e5214e722b71d

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>

