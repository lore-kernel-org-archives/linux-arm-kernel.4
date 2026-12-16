Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97825606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mRlSMFJ9;
	dkim=pass (1024-bit key, unprotected) header.d=moxa.com header.i=@moxa.com header.a=rsa-sha256 header.s=selector1 header.b=KsF1rgCZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q1qGsIyHhjdpEzgV7XcgKEdhoed2FaoF3YAoj89JUCA=; b=mRlSMFJ9hO0hgd5EHLAFE8TrWW
	niICYsnOci5jvMZFRRZ8DjJ3ZVqMv5en5OzKyxyw6pZbTG5jfLfM2Gs6OpcOPo0Snf9iJ6UzUx3jq
	WGCIOZUYR6CzIzsCA4LpjvttTk7dUXRILPHhX3x2hcxak6+CpbzD7W4vqZ2ExMZF/zR1xfr0FNx/f
	0YPM/9Ckglrgbqpu9rtsgN6cBPeQqGuD+8bIjmjCfN9Zj9U5y3ok4UMvkAaBLx2DpGJewh3D1dPfK
	0HRgj4HIDjReuhgEqBca7CrO4hSD2Ka8envdRab0HC9aEnyPut85as8uloPa8jWenqMdY4AIKsaIq
	UUgX3Gfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddaB-0000000C1jf-1iE8;
	Wed, 16 Dec 2026 01:13:27 +0000
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdda5-0000000C1fJ-3RzC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:13:26 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UdtxhSPODVZi959CHK6Vwj9w4XZEDppLXbcaMMa/qcsI5kLwNeQYM4L9SCfFLIl3B4LB72qRdNevmjoPY6eHR0Mh201/w7pQGGKEW/epLraGs1hsfbKBnUpuXiTwaRoqseZEb4q1DP1zkW88/oRAwNF46vSMcjiuMBIxAUk2iaQgJSZOMPpb6TzuPhu/obRDny49yjNgVILb6al6Gt/iF3iNUt8pSTSvOGdEGm+w1S9HORsqy/m2Ron+ExWAld0O2QkLVRFbLgWw/0A0Se4a77w+3aEyN+N21m/fyU8dN+UlZTSG7YVLU0QCIsxBbYxJ4jHmOvWHT5Zi5gL7XKV/ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q1qGsIyHhjdpEzgV7XcgKEdhoed2FaoF3YAoj89JUCA=;
 b=LovWjuX+RDekoNQ/UnFzeb7PRDL3WVvSq1Okw9OMaFk8H2RgBommfmAXVdfism+YTgmQvTE9X+879WwiXCLG0Ee8elLrveDKYCTm6YHR2m/MmuJrkVWjGUJxYz6MrE+jVfUt0joyVIZ6XOnFH7ixUmRTGH95pxSmAvN44w6+uVKS5kiiTAl9HcsSTwdZZyvvUUhV7zkV8Soh4ObhbHmnmEVd+TDmb1+2OIYJDXKNHPjAd1junYmUl5Qxwy1WUOuKYYAYEJ9ToNJDWM6pN8tpn2m0DGJWI4iduzD3uQGPt01LDDI/2S3S5hBHwZq48jXhvlYOWyR2N2JNaDFgD2SkWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=moxa.com; dmarc=pass action=none header.from=moxa.com;
 dkim=pass header.d=moxa.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=moxa.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q1qGsIyHhjdpEzgV7XcgKEdhoed2FaoF3YAoj89JUCA=;
 b=KsF1rgCZQxok25IKCk/bgoNK5zZXF8sZI4n+4R7VYM/cvBUbPssB5IkwCUHh7OX8WhxvRb2KLS5Tm8XGwUzBAgBiWyt4k+QBod67m0HAVn1/EcOtVKQkKELzmu8h0+uHOkr8kMh5VkgZa5Uxut32j9Hw586ZE+wZfbSpHot7vpo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=moxa.com;
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8) by TYZPR01MB6002.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 01:13:08 +0000
Received: from SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f]) by SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 ([fe80::9fb0:b4b4:bb57:e95f%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 01:13:08 +0000
Date: Wed, 16 Dec 2026 17:12:53 +0800
From: Crescent Hsieh <crescentcy.hsieh@moxa.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Christian Marangi <ansuelsmth@gmail.com>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v13 04/12] serial: 8250: widen RX trigger byte counts to
 16 bits
Message-ID: <ayJWFdKyQoDu3iUp@moxa-ThinkCentre-M90t>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
 <20261214-submit-h616-uart-fifo-v1-v13-4-e5ffcdff34d8@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-4-e5ffcdff34d8@gmail.com>
X-ClientProxiedBy: TPYP295CA0030.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:a::16) To SEZPR01MB7265.apcprd01.prod.exchangelabs.com
 (2603:1096:101:2a6::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SEZPR01MB7265:EE_|TYZPR01MB6002:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1cea5c25-c617-4571-9892-9f11863523de
request-id: 793f788d-f315-48fc-e285-08df5b11becb
X-MS-Office365-Filtering-Correlation-Id: 793f788d-f315-48fc-e285-08df5b11becb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|52116014|376014|22082099003|18002099003|38350700014|10067099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|6133799003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: kFH4IxK4hGFzpNE1tCLqmQ8cUPBhvuFfJlZXon2snMz29zn+/6tYEAQNZzUcr/IPk3OTTpgCJVnZNywhPAjLdJ2LIu8R7jzuyYn8koba/CTvSkQ5KC/FH6ffFHIeVhfsni3R/5YzQ3DEO4b1RwDH1LQcRr+i409d1CcK7JwuSilOluwYGQzz28lEaYckFVIu1BOmg+ABOZpx4SzLEEY6X1Sqba26ux6pPfuh6pvEKdbbOBcufAcG/1QlgSPuSz/LCjcVb3n7m6exfPiZIJZBaGc1pJtZxAPWHX8ptf2eYPMIJA0p6PWh5qf6KFz6mzSytkDsAXkKUlw29uMMJpIb9pFwPvsZkh7Xkov2umbjEKTDoWjD2IxmkXSKSf8srodEZqo/2goYj0zcRcN8ziJ0paYgVJRmaW7W4tG8zU/RnnWQkIAkTyWhi39fCXea3mNwXozI8n2Dw0Gww0A5SR1+ZmsHwm7VLBnD2NQyeo6VxNoo56Aobr9GkCoEp2dKjOYpqLZK9+ELxgaMKDy6E3ev+Sfa91j72NtqeyjJzNq7j4A1amo6Tvc7W9YKxonFXRZ7BjGiS5/os8vqaWY9GGL3CV1Sh+4Ff34gMvzeSTV808nSTauId60r0iXPQdOK79mHZ9UgvGCgjsaeXv71weTilivJc7NV8o7QPGJzNTV8rkLXRJ7HlwldfUPciK5yp3CPAtFe33Oq34qLLSCZ3AVIiQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ia//lltneMqvgr2TsjR1ZLAH+4sDFRgsGv8C/xoX3u9qjePlWnz1X/zBfPI1?=
 =?us-ascii?Q?30niLRmnttJpSyAfKrWfHGDKQvYAlck9bmKe+ZviQOvhjUi9NvzNhAk1oS16?=
 =?us-ascii?Q?9F0425sA31htNsdMIfdN1EV3YihK9gF+m+D0vfNvD1ozvWB2ec6fdIGe/K7b?=
 =?us-ascii?Q?FCpjwCh0X9t1O4kQlj6BRc8X1yndTONLokRstPWfv4BHLxxgmvWATCnBLLLo?=
 =?us-ascii?Q?MQDRdjkwpZjhqvTJqOwDXWJPOyXS0acYimD5EE7mwhhyCcquFoXAWT2A/kez?=
 =?us-ascii?Q?3z4vfN5bGnc0GAJ3K2jn6Pcl5d2eKQeN46z55dBLYAHg7WJuzw8RtpDzg0dV?=
 =?us-ascii?Q?UWG0RZgsxnptUIPU5oZnoX6+NKomG3b5X1Ge71TjJXfAFpJ9z5rAK2pJOIhg?=
 =?us-ascii?Q?xscL6tc5SpZa82AF/xZS1bV7PHFVwgPZv8rwIVg6GTqMvvtuelRSYA3OL9Z2?=
 =?us-ascii?Q?QA9A6pgnF56EOGQHuZ8ycbEyCcYU0W7bmPWGgHE4eKtpIkHto++6sjnt/+Cz?=
 =?us-ascii?Q?NVCEcdzduSGNFdDxIjLqp2ucuHrD1AKnVFdLpI+1JNmqwXpoyCpyzCUntWcJ?=
 =?us-ascii?Q?4F2RuFQh8h5cEpxjLdrRnoqBx51v5lxfBSuRz10IFOpPeZT/pMy4wx7ejc3Y?=
 =?us-ascii?Q?yRt/orll+zFhrKfM47hsq9bx3zomp8gxKfpE7jLf6aH78+3yjr/U3uGG1Vyr?=
 =?us-ascii?Q?ib0u2vGjTz4k58QYPY07Eu9E85/3KdNHCk2lhflhhforlF+xQ9an66wG3EvZ?=
 =?us-ascii?Q?71uGp6iH6onHC205ZtMknD2h5WF/l4vEeGTFUk9kLobHfmi+PUi816ca/1AM?=
 =?us-ascii?Q?QsRq20+sPD2wV5b9oo/KaJlfpz1GHb6bTlC2/wVX6+y/ZLz12gdCk6hTHcuB?=
 =?us-ascii?Q?0g3zhIrQdKmZ0Qt0VZBc6waJMh+uVMeV2zafRamhVlnKGHgo6B9dz0JVYT6s?=
 =?us-ascii?Q?/Q9djujsBW8I9JcAMxNZu9kOcihpSM5vI1XAf6IzN2hT1ZT8wjbig+gzkcbB?=
 =?us-ascii?Q?STUFErd635CIW1wUhXBojy2og8Hp7pVlBVhtKLcqutLoJaGJq4OOg172dLyu?=
 =?us-ascii?Q?Ep8dft8FRr1bFn602O2M8uGR7DMgIWbKMRav+L7HQwuoSbrtReQMfCCj3e6W?=
 =?us-ascii?Q?y3ssJFTc+SS3gM5kc7wK2OjyenJ4Ki1hMWeKqUWbTVmpjBMm5gKzSf45T9on?=
 =?us-ascii?Q?td1xlDjcNdMKeFJ2s5T546COtPTCIhkB0d4Q1Q9uyI9XqiXyvVUTQkWbHdAd?=
 =?us-ascii?Q?MYL0gIGMIKqDVqpPnum8Bkm2qOwpZMOzx/6qnYOrWwhPkZo46CCKbgHollAH?=
 =?us-ascii?Q?pax0Wq3riC4TmIED+nHPoNNgnSy69FVENeiG9vP5Y44H6/CQnwtRYX140lbK?=
 =?us-ascii?Q?zdIn0F9D5G/tFMm40RUOvAFXursd+chSzri4bmOH00YMmPsSCoEzjF/hnxo4?=
 =?us-ascii?Q?P67HKHESXPNu7jYVM/G381Bjhy4NfxY+XgMS4B0Vl1LnIgi2vnbm5NqUBTyU?=
 =?us-ascii?Q?WL+jzgg6dFRZbBo9GBHSIa+AinrUyASxnw8TGxf8LIG5zGWH7sEVUjD8DfPR?=
 =?us-ascii?Q?fNuMxiE00lV0ReMPzvHR/up3BJ8gqKaTkqIKfglBJZ2qsw12mSrk/VjH9mX6?=
 =?us-ascii?Q?RK5Ro+nQtS/qLCwxyddNzwZpinrOA/hVW2Ni0vNHBWhpUfBGHiSqX7HOmIdt?=
 =?us-ascii?Q?RXKlndaHKBSyJa0LDL6pD4Z9rSXwWMDqiWh3RBkwHmZpeS/5C5YsrUeLi9rr?=
 =?us-ascii?Q?J6fTjUcskyEzxXIMKJVOdBx1yHKqfCA=3D?=
X-OriginatorOrg: moxa.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 793f788d-f315-48fc-e285-08df5b11becb
X-MS-Exchange-CrossTenant-AuthSource: SEZPR01MB7265.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:13:08.6333
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5571c7d4-286b-47f6-9dd5-0aa688773c8e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /Um/sJGx1LaZsLtvJbwWw/+qG73mMgxjGSx7vwhyjZQtf3MGJZNkX5oC/uI0l8B1zvUGr22/vZ+HZzPwywovP64hxXyzIfVeXWvja8tjrQ4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR01MB6002
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_171321_892036_09F97F81 
X-CRM114-Status: GOOD (  13.08  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,
	DATE_IN_FUTURE_06_12,DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,
	DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 01:42:19AM -0700, James Hilliard wrote:
> Use u16 for the threshold tables and byte counts throughout the 8250
> conversion and sysfs paths, including the uart_port callback interface.
> Keep the FCR encoding byte-sized and preserve the existing threshold
> selection. TIOCSSERIAL can change the configured FIFO size, so check
> the Moxa trigger against both that size and its physical 128-byte FIFO
> before writing the byte-wide register or updating its cached value.

Since TIOCSSERIAL can already change port->fifosize, the existing setter
may accept RX trigger levels beyond the hardware FIFO size even before
widening the RX trigger byte counts to u16.

Could we address this existing issue in a seperate patch before the
extension?

> @@ -257,11 +258,11 @@ static int mxpcie8250_get_rxtrig(struct uart_port *port)
>  	return serial_port_in(port, MOXA_PUART_RTL);
>  }
>  
> -static int mxpcie8250_set_rxtrig(struct uart_port *port, unsigned char bytes)
> +static int mxpcie8250_set_rxtrig(struct uart_port *port, u16 bytes)
>  {
>  	struct mxpcie8250 *priv = dev_get_drvdata(port->dev);
>  
> -	if (bytes > port->fifosize)
> +	if (bytes > MOXA_PUART_FIFO_SIZE || bytes > port->fifosize)
>  		return -EINVAL;

Since TIOCSSERIAL allows userspace to modify port->fifosize, wouldn't
it make more sense to validate xmit_fifo_size against the hardware
capabilities in serial8250_verify_port()?

Validating xmit_fifo_size before updating port->fifosize would allow
drivers to rely on port->fifosize without having to check it against
the hardware FIFO size at each point of use.

---
Thanks,
Crescent Hsieh

