Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DE1606A325
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oW7VAJJb;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FwbGo0nI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zeUwEqR4fW7uyBORnZjlbSX8ceik/9oP5vzec29O3LY=; b=oW7VAJJbCMFzYg
	NaRdI4mBBWw80Zpg+leDg8MhKuiT4CKzkSPhkqZ/kfp+H6mO8XwgTZXVGYf1YTR3DC0MjzhZvDtJV
	dPZ59mmqan/he3oiiRUwvTrJFAPTE9DE0wKgp53cMppna300v1GNp4IGHYc8fLdwJNufXQ9sSn6Fr
	gONcmr173mg57LE8XueTsUbYrOFiLbu8N5Wo49DOQXRZvPDVv9gzM7zGjnTv9DlBdcurriq5XjtZ2
	iWhIRdjk16UYw/wOjsY63chNw2ZZ2WjWKhZRsjKeND5bYyABuh4JxVrfr77o+sWdt505RfPTyIAl2
	rgBH/5Ocr0mjNx4L7Gew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIqD-00000002j3D-1j37;
	Sat, 12 Dec 2026 08:52:29 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIqB-00000002j2c-1twx
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 08:52:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x9Kl8sWufImQ/uP7Z6KrCu16R2dhwScKTxB3yaDlGjabkXGFqXB22SoU6xYkN6UAtMbE8HUGR/fD7aLfn+sQuKUiFTXcGBbq7/Q3uzv0mRUe6Zg/yDlNqIIMD0in2zXdgJ4w1aDLOSTR0dR+W3Xvy66f6iInm6uI0swaScaIqXrx5h7ja5z+xJVkCQ31Fmv+y05t9E/XAfZym2BNknJ6Sau+aLgqsEWxBgWBWIVXEkDh0qNF7UJ0WYjZy3dR/IHy9lkiAiH8QaxUtYPcKd0iKCLfBskV5vbUgQu79vKZdfR5sLfX5iAoRq9jK+oMYBTXzVTKPNeeFS6Rcatxlarw1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zeUwEqR4fW7uyBORnZjlbSX8ceik/9oP5vzec29O3LY=;
 b=h0xC3vWGwLlsjDeY2CwoHZ5PQKiSTt4ctGPvTpQsewvVjHJToALv3TaT+WkcRC4RQebZzNZsB5HehWRfxmubJcSfsmawA7muPnmcj8sAEH/M7hkZNYsiuq6ZMa8vBcSDc0q+1aR2gy0w/IHM5zs0yINV8qRUBw8zgxLZqNpR0B3pdtwDmTOJaimnTlvarCB/MEc11nsSdhfKBNG34oIkaTIzlON8jfuLU/XV2/xhrA3RY1bZIOmBZVlcMXyo+nAffNa+kO9RXfewKdAVBbH7R8vHGay3yK+V4bxTgHoPR8pPvZ0ua3He7EbFlghHrlTdND5mkFS4EyrngwxDC9ng2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zeUwEqR4fW7uyBORnZjlbSX8ceik/9oP5vzec29O3LY=;
 b=FwbGo0nILIUks3u0LLbSw+lBKoHxu345yi8Bdx9RFeRGWjLZ1Ey9Qb0Y6WTKB9LsFSw8y/mGi3m/sUxALSFv90n2eLP5rbFnPxZ0d6fiI0QuLWOqZPBjpiiqAetjlrYiSWNunDXHV0JhUHXBQhgx9Fde4WM+HFo1+A4m322Swt8irOAlmHk2UZ+ROltBDwoImYve2Bm5NicaVe/UmZj04MPdC2EgrrZvn4sVE3CSEf89LbOtfVig7+cdq2NjYWnCZJ4zs5fpQA54D5TJFj+vm8LIksgHsN1rK6JpLjkjQP8kI+VUJvshfYFe60TvdH0F0VFbz1iIXx/gcDqB+nhCmQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com (2603:10a6:10:1e9::23)
 by DB9PR04MB8233.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 08:52:20 +0000
Received: from DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb]) by DBBPR04MB7883.eurprd04.prod.outlook.com
 ([fe80::3a91:cf25:36c9:c3bb%7]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 08:52:20 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Frank.Li@nxp.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	stefano.r@variscite.com
Subject: Re: [PATCH] ARM: dts: imx6ul-var-som: Encode Micrel RMII clock select as <1>
Date: Sat, 12 Dec 2026 16:48:41 +0800
Message-ID: <20261212084842.1569261-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261211151831.898287-1-festevam@gmail.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0005.APCP153.PROD.OUTLOOK.COM (2603:1096::15) To
 DBBPR04MB7883.eurprd04.prod.outlook.com (2603:10a6:10:1e9::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DBBPR04MB7883:EE_|DB9PR04MB8233:EE_
X-MS-PublicTrafficType: Email
client-request-id: 47788717-a713-4bc1-b2ae-09cb19925a8f
request-id: 4f31c29a-4cbf-46e4-bc92-08df582d3af1
X-MS-Office365-Filtering-Correlation-Id: 4f31c29a-4cbf-46e4-bc92-08df582d3af1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|22082099003|18002099003|10067099003|261022105027099003|261021123027099003|261009223027099003|261026140227099003|261021121427099003|261102123227099003|261028144727099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: HZK2aPOUlF4RuuKU8NoZ8WLF/VlNg9Svej3iIa658kpI19O6RKeCElW/cPHRfdvbuj7F9wgs59qee2FOtCPR4xZ4NkKRAj6awkMuixpmhKWuJeSvZqftwkiv8W4she1rcmH7/x2cr/IQr3DUXa2+/iralsRfUV1pfsjzmwaSjUJ9g5ZlrVPRNrWde86TlfyPz5IxvRjt55BrXv38kn9xb9IwWWQJpTDjmsPpFGJeRMNSRoj+gDZLMRpXpL3s8y8Yl8NKKbDWg2k5h4s3XfxkCpnlhF/hASxTrGxdvCuq4Lb4mcT4BtkDL33iv5vphdEfihhdJ3lMZd0c6fsCGWnqJ9wzV98DPCmSL6DUqX4nEDx/MGYNdRLzdH64nYB+AkRAUDAma2UGvlvAQ744kcO0nR8UcFWLtiq6xuz299iDnh4KGOcvInoxF6WF89xsJMHqjQO9IZwb/x5XoJDdv5koaCqNRlyeTsAXvcihTbafkXdBqAeQ35vWYHMLhRXDWLbYlaEUVun0RYzt8azT6HWYexolaPgzhVLf9lcCzrJd3OMVBeAgO1ocYaVDTEhsAaongj0l4LEQvVBOIoYiu1iakOxopaFDfZIjQEhyFcVD164UNseI+sq95BR8QWkvmloq
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021123027099003)(261009223027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?aXLu3EHOcaJ5XmkeIEJ5kvrO0AhPnb6igkP+ecIRoUszef3NwTnUq3sJrekE?=
 =?us-ascii?Q?M4+RVMj7PrAGTZvS/XHO+hTjbjOR9yFcxRj8cDYELRTXJn2QMJ2VIA9A0/9M?=
 =?us-ascii?Q?woFqm4Ba8h+awEAVdkdz2m6z/GNq2rOPBmJ+jYKASHxKI3RtV7/mdf7loFHl?=
 =?us-ascii?Q?wl+1fmzyIuIXJ5pFUv1cTc5gNiyYiz2dmIdZI1cr4dKB+bklH2+b3oM9kgLn?=
 =?us-ascii?Q?d9bP9ARz/W9ukCxHQNDsgeWLW3OmP+Xcx1tqESOTVdHOE72TDY24T0CtsJSb?=
 =?us-ascii?Q?Nfol8C1Umlx65uz1j/ldhEmFz0yKn4EN7Qxkvp8jh9SP0C8vvYnEm+qB7sOz?=
 =?us-ascii?Q?zM2h6VBCzr9Nyq5GKMRgLzyoPGvYv5j8cg1S+moMWwKTIZJp8nnvvo9Of1ro?=
 =?us-ascii?Q?9DZAGfLxBWasVfQmiwHX98ZZvX/umd1RjT1o4OVCNHTiAgc1l+Y8AYN0+LBg?=
 =?us-ascii?Q?eUrIK40REodpsaw510zeXUdaFMsgbOaMTg66GkrhwNY6Xa9EQVKmj65U2955?=
 =?us-ascii?Q?3aG7M9fI3qamTNFwI6w9fRp5yuPgz/tXYuOPVzZXNmyLjvMKmaYG1Dzhtjtp?=
 =?us-ascii?Q?RDRTVezIjoWEZKlvkng/1TQXiXZ2r/AXp/nAMLSpgwIITdl3cD+EGA9nJIav?=
 =?us-ascii?Q?0bWltDN3LWATdW2ggUKtd00YlLZ2VscvAYQ6i4FF5BiNTSzsKvtKx1Q4UdjY?=
 =?us-ascii?Q?2MX2kZC9upnAwSEHmHvkWswCVFVpufIR5FbdEmvCAJNbYyRbe9V2Y1h2JX3H?=
 =?us-ascii?Q?YJIW7rMrIoa/p8Iy5q9nuOZ4a7o3r8GlykmyNJvmOAlu3AsygAZ3lTkynNM4?=
 =?us-ascii?Q?0ZtBkC/w5goTm7dnWjR1zcz2rkxRcAN2QWDcyRHvHCVndqPLLtDNpnq4QUzB?=
 =?us-ascii?Q?f8E0IHan1i35GV0UWwsVxuijZM0Kz8lH25I+NuAQi1nlfgVAhPYj8igJFKMA?=
 =?us-ascii?Q?Dx9bLnb/0Mh0s/6HOhbXPw5hg2CcfsZ5Q6J/sn5gyC22lyRBqSeIY2uopxzD?=
 =?us-ascii?Q?LDt79QPdaZQbg0Ioz9menJRHtAqpFM9FVP+CUyocR4pKVg9krXq3UjPBa7hU?=
 =?us-ascii?Q?A9DrRnTVBrEYB5wSetfRAZM+7n/e5rizzP++mEH8YMzmWt1jhGsOnLjjqhn1?=
 =?us-ascii?Q?AqF+BD2JHaMo/gwbj7CEnuufaQL9LmyE4P40zE1IO6Qf9BmpmUHkSuRgNN0S?=
 =?us-ascii?Q?wnV7iYIN+yr6Vc3wJIG8o7I53f4LWBQkfjsRQlZ2LzrgZHhVr4L3wUqihQXe?=
 =?us-ascii?Q?9C7+zhhUUFSPit1/LOYA2YRY3tGrouyYMTckAYFGFF+HQUXLlL/OmGj7ARF9?=
 =?us-ascii?Q?J/XLedMKA4zVQWF5WoyIDK5Os94iIq3eMPktP+x3xyS3wYcpauau0dxtMJmu?=
 =?us-ascii?Q?sjyLQbifWYX+xC33su0vvssv9C99Q8CF5WIEnouwT3tR0nTgr2FuYuK9JxLz?=
 =?us-ascii?Q?dZlGmKHN//JXL6YXWQcPv0M8s0rc3hraFGw0b6zlEFwfsT58nSC0wbGwwPD6?=
 =?us-ascii?Q?fdNKsl4Qm1Yisr4P5USfNXE/iUU/YJkTbSqtZNgbolXgDjcCZ5GmGmoIX0DH?=
 =?us-ascii?Q?DBLmfRBNrZQ9Ug6bbHwZWG8DOgg2EVBmnjMPEHXXWytDtyu2KcQ9WEAbpjwu?=
 =?us-ascii?Q?ih9ZJOqFRpZmjt3iCm92gH/wOzxd795Tt1gGkXdWFije9DXqZDWvXp9rk3Rf?=
 =?us-ascii?Q?8+YGN+QSJD7ndKrxLuzmC78d+FZGxfmebxaTDeSxB4pDzzzI9/Hp2kIyxUaA?=
 =?us-ascii?Q?ZvNoeWRJtt5O6Wpta6XXFAXuGZy8nj92qzOzv8Jb0Oz2Ph/2fE3v?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f31c29a-4cbf-46e4-bc92-08df582d3af1
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB7883.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 08:52:19.8716
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l/BSH8P1FluoJq6DFXDT7fc14+8Zc8uvUXkFATFkMuL4SiX3Y8J19MnLqtKKGRNy6b77RG9d34zQ+AgexEvCAy88lBvUoWWQuRf60/kpnDMIm6WgVm4Cf87puVhOmpwy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8233
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_005227_498496_9E9C0C94 
X-CRM114-Status: GOOD (  15.60  )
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

On Fri, 11 Dec 2026 12:18:31 -0300 Fabio Estevam <festevam@gmail.com> wrote:

> The Micrel binding now requires a value of 1 for
> micrel,rmii-reference-clock-select-25-mhz. The shared Variscite ENET1
> and ENET2 descriptions still use a bare flag, which triggers the
> following dt-schema warning:
> 
> micrel,rmii-reference-clock-select-25-mhz: True is not of type 'array'
> 
> Encode the property as <1> in both includes to fix the warning.
> 
> Signed-off-by: Fabio Estevam <festevam@gmail.com>
> ---
>  arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi | 2 +-
>  arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi | 4 ++--
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
> index 6b1e34347bec..083a13a19180 100644
> --- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
> +++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
> @@ -39,6 +39,6 @@ ethphy0: ethernet-phy@1 {
>  		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
>  		reset-assert-us = <100000>;
>  		micrel,led-mode = <1>;
> -		micrel,rmii-reference-clock-select-25-mhz;
> +		micrel,rmii-reference-clock-select-25-mhz = <1>;

Per the schematic [1] [2], this board is not using 25Mhz for phy XI/XO.
unless I checked wrong schematic, otherwise this property and the
rmii_ref_clk should be dropped. The XI is driven by SOC TX_CLK 125MHz.

Stefano may help confirm.

[1] https://variscite.com/wp-content/uploads/2019/07/Concerto-Board-Schematics-VAR-SOM-6UL.pdf
[2] https://variscite.com/wp-content/uploads/2017/12/VAR-6ULCustomboard-Schematics.pdf

Same to enet2.

Regards
Peng.

