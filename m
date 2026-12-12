Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169C2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 11:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k2tjOX+e;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JjuVu0fC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ICttCQyOCe2Uc5c87T+ZIuTUDPPdfPn/Zw2xIv9Byn0=; b=k2tjOX+eJe1E+P
	jzN5a0ckxakMUHTgsrp52IOBnwQR/Gwcd+OAtJD0XCUK3GTlNCZ5VibtZ4lNHAQqa9X7TPMnY6Nol
	xOJAUhPTzbGvLThyCP0frs9Jm3jslsJrq9Wn/clE9qu/qetLxIoPAe3VwuY/X045b550dB4suxTOP
	27nW1gd5mqWiKd6UxzvOpfH4WLvZH3Pgrb/WczdahVYbbyGucl364JLQOyjPbw36ap6i335F6jXG3
	QuSLWnJnMyPOIWj2k8nJBB8EcGe3ys3gkmfzzkIcgzHvFcHUX85WyD/Cil5i/tkvgLf48av1QKh6b
	2AI6wkuVdFwIJmfI6s+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLeC-00000002zdn-0vV7;
	Sat, 12 Dec 2026 11:52:16 +0000
Received: from mail-northeuropeazon11011040.outbound.protection.outlook.com ([52.101.65.40] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLe7-00000002zdF-3IL2
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 11:52:14 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l/RuqMt4qGax4SFJZaIlepums0mK3HxNaiTjxgJB8o121+tcSkofWMsFozRThsRCraxYVZs/VdtFs2I1m3ryAf8p/dUUGeqGU0S/Z55OJhC1DDY6LwFbFunLk3es97Q8iwj/eMeIz+TVDUB6PyPRBGmvfjE6+1VSaARBh0F839YtvubZWRO8/+XU6sRzCrR3WnKHEtR9bZor0rlnEKaStXQqldPQbnkfRXQKdVLtFRUmamZQYrjs4vRRvcyE8WTE365Xm1BdrgH+wtioVyrNDJSHn776itFR5D57JyR+WBE4PPR4vPO8eEpZZ2nICrAMrT26nf3DNEM+4uzbTiAjsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ICttCQyOCe2Uc5c87T+ZIuTUDPPdfPn/Zw2xIv9Byn0=;
 b=ReKsNPCJt6sKH1liSBLrDE7Jt0q0OCMy8bGhc5ddB/xOJd84EuwcuraFWzIYhCPN/Q+0u7cpvXJNuxc4H1QBE6CmofN16mMZ5dwUqgklAfjzpjjb7+qcxrBCnHddtATpN6grAovixvJ9HX13s0DmlaFqkWjK/mYr3rBYw8mL8gq//jl0WwtyIDq9zdNxDZlPPW3fBleEuXsma2RJPDSD9pdYESbS4Q0lqXcq3WXpvMOGx101B4pNQZOttTG+6ddZBKps0AS0EheMDHvJtx+xtY42KcaWZmBbSU7Jn49WEkYzxgi0rNU1ID7JiLxnrtTv8l3upmvmjp25RE7Ed599rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ICttCQyOCe2Uc5c87T+ZIuTUDPPdfPn/Zw2xIv9Byn0=;
 b=JjuVu0fCF14ahNME1yqQuZcHDmpYqTrskNvkdPslAH++gEHZjWVpawSP6X2Gw5x6mtiIm6VwLGSalHRweFBrEDaqK+HY1WHr3IlLRnkqnwO7VV8TkJEjhcYJIv7PyNk1cNkP64XJgWq64Ldcyt/yCzNIZTts9tZY7JanXQSZx4Pi4Nhe/xZ7s8tUaD64c79KoouP2JOJ+xcxErSijQmFfDkglZoEoY6F0F0pe6qTrpOkgOtZ0eyiuhOFqqQ75fqYLAS28VpfCypTW7/pJIVngAHSROOeaj43CBf1kLRQGA26LB/h3nU8Q5AePn95C3ui4xy7k8TmJ96aOVZ6AIBn/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AM9PR04MB7682.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 11:52:07 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 11:52:07 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Andrej Picej <andrej.picej@norik.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Teresa Remmet <t.remmet@phytec.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	upstream@lists.phytec.de,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH v3] arm64: dts: imx8mm-phyboard-polis-rdk: Keep WLAN powered in suspend
Date: Sat, 12 Dec 2026 19:48:26 +0800
Message-ID: <20261212114827.1635347-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261211060857.3998466-1-andrej.picej@norik.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0024.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::12) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AM9PR04MB7682:EE_
X-MS-PublicTrafficType: Email
client-request-id: 00a6298d-3ca0-4dfe-b096-e88d61a1e1e3
request-id: 91cc13c2-c6c8-4b09-4bd0-08df584658bd
X-MS-Office365-Filtering-Correlation-Id: 91cc13c2-c6c8-4b09-4bd0-08df584658bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|7416014|56012099006|11063799006|18002099003|22082099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: Y+R+UmdR/7TGA9VstxK7NHwvZ7k+6uyP2mwe8zeAcNRfo3JjPiBkWICSemszXW9Uu58vw2ddDSHgKH3KWAA4v5i2K6eDwirrpLZCamhlf4N2lmY7QHfjjOemTSneXTC5mPmWtS3pKIjuYtxlQMXE0LLxFK4U0VmrfCOmGDnQLwLkhlw2ljJuF8Nvg7SPYvrMACc9DIUwA6x7VRPxN90r5xa4UeA1ZdXrJyA84XNZ6apXmZ29ZD3Owews3UGwVv/NZvODhW8qzXh8ZjPNU+BHT31fJxZcWJn8T4p971ci64BMvKroR3U+FPlQhm2I73TxXTdJZIvNKaupHXkaoM7sv8EH3x8nYlzLwLLGaK9XxmpWU1sbV6TlM9OjPJzO/XZNLT0jxAz2T4W855K9hM254VbcnzghiAjT4R+mfLrwxyO7qFZvw3lp+ZWEZ+tlgENCQxV3fuZOtucCSGeFRCk9QydENdDhNImw6l5jFbVHeAZ7pAXNYRyZay4GziGxQjZH9BNaNmPWfxjhDU6QMQHBX7Dtm66a2LAS5B26qoRcL/MQ75p5nbKA0YJ2RTCYccUWAle4wnI29CX1zg3UYgpsbYMmRoI/TrZfUfy0cfVq2J8QVYihxPEX/xr/wc6bo/jXZqdvSOaSkdFmIBZ5SPxg53kRBbQWUBq6glYnhp22gnw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(7416014)(56012099006)(11063799006)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?W5Zg9+9FMBvI49Kp0HmjmVROJVgA7emwzY3KP1xPsCfzLqCygt+UtuygAjJL?=
 =?us-ascii?Q?R58KQiquXXoKvOW+zj33owAfZq7UTuvBdcBauQjBNtOxHfyDNcEhLosM1YcA?=
 =?us-ascii?Q?Ix2Ox0twKomNyiEwHNjp9n1qxjANM6ezIaID94cCDhiko9X2Z/gHz16Qy3Qf?=
 =?us-ascii?Q?69gHPoIGCK9ao7AcvPC86ClJikPXQHz4BHxJK4wsFWACMXyP1By08lRgtooE?=
 =?us-ascii?Q?awuCRgKNLwN4QkYSc4IOQpIQVvxp20vTKTw4MEXHn55NFSWAbqcBgaMUl7OX?=
 =?us-ascii?Q?dfgLSI/zv56wjDf/bv2tX5+/IeST8sc3kxxs8T4TrJqORWCAaAni5XgCsGJr?=
 =?us-ascii?Q?lyCGdJgTRV+U9P2imX0WAcKufpbcK24nBi9dVWr7fCHoU/WzBnn3Lh07CKrZ?=
 =?us-ascii?Q?HDzfM9Bg/7s338G0B2Kx8VZZJjucfcskGfwBdmDtJb2HOkprmV2OGA4ihgNl?=
 =?us-ascii?Q?+E9L7IEEv7qsZnfVIxH2VnmQSzu5hZjwGL8G/Zx+GgNVZlJmUPvo4In/itjw?=
 =?us-ascii?Q?9bKHnaxAaPoAwqD3Nxsjr5DIL9UiRo69b00zWNgNaeD5LTexPKB+wdC/QvqK?=
 =?us-ascii?Q?rbDw0KlU3aiQ7jZkoV3AFE6f5ZZpjDG1K70R+AWuyzsPdv161RgYZn276Hr2?=
 =?us-ascii?Q?Sjw3p8H5WTf7gy8gnGaV+UWNAkfiJFQ1yDtLBB1Qe426MAriWFpxwgPPQH7F?=
 =?us-ascii?Q?i9/TMbm95bOBda+tgdVpRhnQPuoIXRpWUsrxiRA/d0Q2tKpcyndAdreGFTGv?=
 =?us-ascii?Q?+0RDkhn95m6/COfAhCD2uNRHJizo390k4eCn2UHHsjLYiyGF2Z+WwEDGZ4lh?=
 =?us-ascii?Q?5+SbtqEqVld6PqxgdQy5oWKMG0hLjYln8itqr8cI3PC/2MmlesTR0VdNCfn6?=
 =?us-ascii?Q?04jX0TdDyvtGJg0c8fJyUEgWd44H8rtdlc3bMwMc8QqRzfZLEx5eHT7xxSyN?=
 =?us-ascii?Q?Ze9c+ma6pb+4mq2SS4SwfDeSsOLsse3IWfdGkUsOT6o6A6PEkIw6ISHGV9vu?=
 =?us-ascii?Q?3rTXg9leZQm5L0laH5PDCeszY5rRTsahH+VGn4NgGIojITYHS97RqsKOBsAb?=
 =?us-ascii?Q?Y4COTdwu03W6TY4oFk9Dd2igRkUd6AGKaJHO2CcxaCpaLGFvfaEkBwm6gQOI?=
 =?us-ascii?Q?76ilkt4/hyMDvPOrP4mDvO2Uxx8YdFXMhQf9EoRFWJnozK3f1qa4cWy9ADxS?=
 =?us-ascii?Q?c90Yf3YDeGy2arhvHUm9VmCvBjG9uUqZTxWPbd+crnAAHFGDHiR7E5k0/QX0?=
 =?us-ascii?Q?ZRLnmIaPag5FURf54XE/D1cT7IyGqwb18rIS8EoqGF8Le7FOCd6nVX2ttvOQ?=
 =?us-ascii?Q?t3zF15f7Zw7QE3EPuJDSl3N35m6xwZhMgovWkdso2xT+sWTAbyZjuSJPSKgk?=
 =?us-ascii?Q?l2uSYFf2Kk8ABiYVS35HmFF+DetWp1OUPuhb4BAG0/iV3Jtz3m/NVgvMaYnG?=
 =?us-ascii?Q?s+AuF1O5A2qsaVfOHXQxWxjxMiKnac+5yEdl3GrexIRjkQr7RlUqC5HHxgZA?=
 =?us-ascii?Q?48zVBKbmJoALBkAlAGK+cITvIet+QnOHV2MBzzqfgbLW9uKfveNNc0Emnz3K?=
 =?us-ascii?Q?RG/yy2Sc0q7MwZYh+N53iZsKZrbo+monrTpl9jQa1Czn6LTugZFds9CCts5+?=
 =?us-ascii?Q?YrCQcZTgUoQUPbDEGqmeJRtX6tog6QXIE4DEvQ6IMmfYYVqyUaCa57tooP/6?=
 =?us-ascii?Q?pjXbpcIMz9P7+hPvJH0FLknbKs6YqK92NzA/BwAl8tsl0HFvtslK2PfcSl7e?=
 =?us-ascii?Q?aLIOanYc4on/DyJ6HvdlxDM7f6cL0mshwR+4fmLzFlcwKHPjUZWw?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91cc13c2-c6c8-4b09-4bd0-08df584658bd
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 11:52:07.2379
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uL0gtge5jF8r2qpRaCFBbz8Fbx64vtZlTN/vOawKQInDQVe8w+g14TsusU/JO3QzKNYUVf/zOIan3A6EGW6qmUJ/Iu7gYEssSiBBu3ZmES+NmTc0tpJRHvt2Q7POokhi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB7682
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_035212_430997_FE804A9D 
X-CRM114-Status: UNSURE (   6.82  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 07:08:57 +0100 Andrej Picej <andrej.picej@norik.com> wrote:

> Without cap-power-off-card, brcmfmac keeps the WLAN card powered during
> suspend and requests MMC_PM_KEEP_POWER. usdhc1 does not advertise it, so
> mmc_sdio_suspend() warns and the card stops responding (-110).
> 
> Add keep-power-in-suspend to usdhc1. As the card stays powered, also keep
> NVCC_SD1, the I/O supply of the usdhc1 pins and WL_REG_ON, on at 3.3 V in
> suspend.
> 
> Signed-off-by: Andrej Picej <andrej.picej@norik.com>

Reviewed-by: Peng Fan <peng.fan@nxp.com>

