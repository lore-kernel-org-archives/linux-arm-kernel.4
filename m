Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5633606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 20:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bI5sQv/G;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Hc8LDl0a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wzSpSJEZPTWambCm9K2MUKCRTBIOiIVAWy+AnEbP46E=; b=bI5sQv/Ggb/OMD5LmvTLyylFlH
	hzPj19HgC8GNWfXkUy/m7obrV+VhWjhMMetH3yg7z73cc0QntmC15uu1YBplv02ybQ3BITN9U6KWr
	tuqAs0UXajzn6B7Am6JvIPDc3fh+/IL3fUBi9fe9Ouv8FKuVKo/vaGQZwV4cRnDWG+bruX1muINGu
	KrbZZh6Bqj1SRoZTaMOXOvEbTCvqLVnc/v+jAjn9weVIfzkYQ81PNFye1EBWyxK+TCqQNvPlZTlgt
	IAEN6oarNEvj0KGOucrDzTqPLfIMKxnnybIerRDlmuBXq/WPJnY7vpnzW17EDLpYRz3vfGQNFVHhV
	vTb/AYcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqvg-0000000CjWJ-3May;
	Wed, 02 Dec 2026 20:27:52 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqvd-0000000CjVe-0aS9
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 20:27:50 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v3mHYjfZuj+di4PWzwxLmPeKEMitbjFV4nnWgOYTBruAfiZjLedDg7phBlx/g4SKFXB57dVU5J9ZqORiVBu++IvRTVZhA0x8fIGkRyfKXEZ8NcxBPW24a2xP9immLgVYx/B1StMMk806JLozsvIlQ+uCILieWZp8cuuK9Foexe9xAmWHN7Lex1cXw3SvSLRhnnc47wl7yts7qaZ/GhsvXka+aOk8okPNNHewSk/zlzLDQHqARTJ1bQ0myTH9V7fQoJNIPDBX+7Xl/hec0x3fpBEwLAxE2bC7qzd4XqhyY+pt5bifGFrdhBJFhpExbpzIRx0jFaLGS+t8TLVlQNFiag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wzSpSJEZPTWambCm9K2MUKCRTBIOiIVAWy+AnEbP46E=;
 b=J750BUogk6Yk/0Odyt/wjgF5EeukuPspFDKKsMD/pBKzvo37emZdPd50Xw/H3RLG0KXyzJ7qRTmqFsJNsnd0Ox5HC6kYvgBs2HXejh6mGBCCmj+s4/+AJuC7wKRlKkjOg9VUZybAYQSaR2ZZ1eRkVfLJaV1QgSksZOpFHqQqC+3flVhGFB7SIecx0dz+ozRnkXmPIYNDdFJXOCLgoXg3vRbhgAjFRamoG/55q20I2AwgGkNwyslPygXGiPATAxbiItWw81xSsZM/7vnJ4U4CpB9z8mNSxjab206PmbbbEk2KLwH8qT0hwbwA8EzUhgv6qQtzcChdJSaTgF1L52kEnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wzSpSJEZPTWambCm9K2MUKCRTBIOiIVAWy+AnEbP46E=;
 b=Hc8LDl0agb00lTTe9S+0LvqYX+ZX1Qrz1ZBbs8iYfcM/sN09iNhEutBxTQeuZfjNgcokyeeWejoduVaeyJPDEfhM24T8lHoMngLtSd0SPlGGpNNiTbdI0aAsLGf1uMjVo7Pw+/vSNoPe2Y7ChgGq5o+81gx8So5RymDjiOhbqbTuXQFhHCCp24wcK8EcRjImCPR7DF2WvubKIpA0/xKTMQOWWs/jNYL9Wyrd7GZHd68alala74PsCnl9hWwJ1GUNSV39oQ7LY/QKiFS57/KLND7aTKU7tcEMwx9fXYbeyg37s8JCiUox5VyVW2DIp+MRwixb8GofQQH/lKG9vEKMIw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by CPH1PFA6FB18329.eurprd04.prod.outlook.com (2603:10a6:388::3d2) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 20:27:44 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 20:27:44 +0000
Date: Wed, 2 Dec 2026 14:27:34 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Prasanth R <ragaprasanth@gmail.com>
Cc: Peter Chen <peter.chen@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-usb@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: chipidea: ci_hdrc_imx: link to usbmisc to fix NULL
 deref on unbind
Message-ID: <axB_Ng1bKQ0pg4RA@SMW015318>
References: <20261202082820.3764321-1-ragaprasanth@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202082820.3764321-1-ragaprasanth@gmail.com>
X-ClientProxiedBy: PH0PR07CA0011.namprd07.prod.outlook.com
 (2603:10b6:510:5::16) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|CPH1PFA6FB18329:EE_
X-MS-Office365-Filtering-Correlation-Id: be9d6bb7-9a15-4336-28dc-08df50b2b8b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|19092799006|261102123227099003|56012099006|261028144727099003|10067099003|261022105027099003|261026140227099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: CCGI9R5LQJOKqpomoLqY+UgQYkYkRfYfxpJUy+she5NkERkyI41w/5pKtBhDYprFm4tSGgR6zp0GTPO8JpHcuHa3WtwcBKRjBUqHDjskWyZXN8vBiKuOkxRdQF1h7/78lBmexou9LSUMNINhqJhAzgBzEKcLvTzWojFqIiNoCocfsKsz0sq8T5oyfYB+DcT03dZcRL5sPOK1zfsoEA8zw+jFUteOFyQY17FCWqrD1FVl5jsHBfkbUojNEmU/Vf7a+5iTwPCYWxQNCIAJm3cSPRo2KR+SCPRwvoYRXv5LBL0AIJNg/P1BJCcG5MR1T7Cek/YavVNU9pa95T5By09D+i5jjUIHUOcb4dsq46VKEkyVd6P7/IvV0ePK5qp1i76D44B1WHU4P2wPg/Gdt8OOfYnGkaK9xD9TOGcqmb1gKb/8VSQVX073ukTt5gKleIq7tqlJYDSyRI4x1QzpgVtL8U+fRtygwQ3qdnmbmsMVwsmxIgpdTpcFW66hid2/HbCOq9OtrMpgq1ktm535mQLyQ+9enL+vf+/M4/wAzA7AfhRuvHxIUfN7ysgNZBVKi1UnWAUJevezdM9iC12TiQsHPBPqZ9g+M0OA/WMB/2Jh+9il/3RuwMZACirs+jyB/A6Bgv7WLZ6C5ycqWBEBsY4i2JsSLcZfOTV3m2qvdjUpkQI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(19092799006)(261102123227099003)(56012099006)(261028144727099003)(10067099003)(261022105027099003)(261026140227099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mQNOMucXSqx5zz8Kypm6GfG6aPsUXBRXwYFGdngcl2qFWREoYp92O+eScFPK?=
 =?us-ascii?Q?OIfUIWPmMXcJxX+IQwkXwlBsVeIMN+6DTjKHRmN/KtceGed0MfI4oujOrWLE?=
 =?us-ascii?Q?8cLRNQ66N5su3OjzRtuKTGGmLD/0Kws4lUZ3gcwg81+Y+K4KZ8hhKIaLTQrO?=
 =?us-ascii?Q?XBBVhzC8Os3Vl7PQBf8reRvwh7IL6RLYiYxjqvrS7qEyzDots3RZ+rj+kVqF?=
 =?us-ascii?Q?B0kpxS7pojA5cBsPt7hWPHx6CxAd3QlWvFdQQJuk7Vzj0wyKCq6XHVn2AJtB?=
 =?us-ascii?Q?C9PlWMZgo425gf1CrT0q8A1faw/BjCVGFgXNvQ6juivwUu1wIXwrOeDMIHe6?=
 =?us-ascii?Q?fI5246mtuhXd9+ddB2f5jj7EqXLpmyPRNBKN5N4Bjp0h/Ch5i+8lPIV2Pw0V?=
 =?us-ascii?Q?Sm2HLRzV53QZ9rwjR6ddd+37GVCYy9SyoWGv5Du3MU4YYdYDidf52ewDpMWR?=
 =?us-ascii?Q?6MdKA0y/+tm6BxVZgMHQTyWiinrAacSu/oBPuG3q1MfaXy+H9uWDiWmfPIa7?=
 =?us-ascii?Q?k3BkzbBE4sXDXRsttF1oW7GapejQH5ovZPIx7XvEjiSQ1+l4fpDXpLcaThGw?=
 =?us-ascii?Q?73W74/jO03lZHrxV6AxARUBqVpv8zrvhN+0MAiP26xBrZn07jen5fK5yJyJO?=
 =?us-ascii?Q?YbzPH5EFfPIyyMXTJLSjhXDTNaWNnKI0irY90U4VEt0UpbtTBYJ/6TLaZscS?=
 =?us-ascii?Q?fzto1c6T1XM6Et8QMgekkD38c5ggASVvVIxzqyHKTHRQr/mE68osv0Jv/rUA?=
 =?us-ascii?Q?OonvrNwlG65lcbHVO29SaYBOLathqylGtz6l5DDJMpbDphqmUYqbZDg90B2w?=
 =?us-ascii?Q?aayWAzjDpxd/obzg6yy4EuEwjczso+Yl4ZcS/+p6KwxH7I78c+ALufalR1m1?=
 =?us-ascii?Q?L8VclUP3Q9AtBfyUwtnlnnTpGix7UQ0PniqzPr9VjBBcrARKH8bIbfTRxaAm?=
 =?us-ascii?Q?+lmIJ9DLZaHA858LRNUSe3DhfexGkRvE+bTi/0+GPwLyO6Spc7zEfjTqglrT?=
 =?us-ascii?Q?A/X0NmbOZDktFWBpNHfxvSMPcAHr57qwNGauY4Dz2h+bfIrHngA++REPDh7w?=
 =?us-ascii?Q?akH+vjBDGelk1VsNl9yRyKFAjn1JhHm8eBbOfE9mQzoANFpDDs9YdR0PQ7ZT?=
 =?us-ascii?Q?vi9hvDzuLJh3HIAfuREvp1xv5OldVbRkldq5nbIhkp5ME+gV8xI6FVBykdKc?=
 =?us-ascii?Q?F9Xx5b8Fuwh2mU/Ow/XXSmbMe5M0APIQtivpbVxneSiADv3R5oi634vFcKNm?=
 =?us-ascii?Q?rRXJEt3SfZWbZIOAp9qx6+SlymwTGg9QHvqlmbdcs/LyhZNyKFUgbYJ3VN4p?=
 =?us-ascii?Q?pqAIYrjNqUgqjUMR0OxdaZcgKnNYl5BSne+SV2s7prTt7hTs4FtUdP0v758w?=
 =?us-ascii?Q?qjpoDLa2UfKuWGUsDdIGjTv4u1nIRFpwDCF2ABzb2ED1JQAp41vmP8nkmZy8?=
 =?us-ascii?Q?a4H6sDVEWNLxS8VU6udJ0RqRcFzhW9nxz4pAvh2BYpjqGbSnsvTS9OIzXTWF?=
 =?us-ascii?Q?VphFNdvERgdojfcz19rhaIPO9hiGhsV2LhnhG4Q2K+AVpUMFDK03JFJjxm8Q?=
 =?us-ascii?Q?8HjPW1+J6u+RzHHAqvoHEdT+Che4HjHi/EgKEfYDk+db+qNdFUYPuCEJDBJZ?=
 =?us-ascii?Q?z0V24T+kB6pXlLaItDthw2+Fwokil9s35G7rjbt8IDCNKSEH3OiMdp84jVvQ?=
 =?us-ascii?Q?7rkX/QSLBFf7qV+bBj5oRx6Lr6krkavpD5GtgVHSExf6vlv9qRtZkF8+IiKO?=
 =?us-ascii?Q?4w5qWTlye4TQ482qGh6WtOo57owyj1ONQh2+p45EPfH1u8cBQgtV?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be9d6bb7-9a15-4336-28dc-08df50b2b8b4
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 20:27:44.5110
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3C+WqaPy+YmQoVo4P2vx3ZUcqxq4A39mEm4C8Az1Vw5oFSSQHwVyAAIczll2CBvpEWBBn9cHhWxM9RI5sZ2ponSY/M6l9QI2a/St0VYZDVw7Hd6tbYVFKTmk/Vg6P+R+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPH1PFA6FB18329
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_122749_180299_94236469 
X-CRM114-Status: GOOD (  23.86  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 05:28:20PM +0900, Prasanth R wrote:
> ci_hdrc_imx uses the usbmisc driver data in suspend and resume, but
> nothing keeps usbmisc bound. After usbmisc is unbound, its driver data
> is NULL and the next resume crashes. On the i.MX6Q SABRE-SD, with the
> USB host port runtime suspended:
>
>   echo 2184800.usbmisc > /sys/bus/platform/drivers/usbmisc_imx/unbind
>   echo 2184200.usb > /sys/bus/platform/drivers/imx_usb/unbind
>
>   BUG: KASAN: null-ptr-deref in imx_usbmisc_resume+0x34/0x2b4
>   Read of size 4 at addr 0000000c
>
> Add a device link from the controller to usbmisc, so unbinding usbmisc
> unbinds the controller first.
>
> Fixes: e14db48dfcf3 ("usb: chipidea: imx: add runtime power management support")
>
> Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Tested on the i.MX6Q SABRE-SD with KASAN: no crash after the fix,
> and both USB ports bind again after usbmisc is bound again.
> Suspend to RAM and resume still work.
>
> I used an AI assistant (Claude) to find this and write the change.
>
>  drivers/usb/chipidea/ci_hdrc_imx.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/drivers/usb/chipidea/ci_hdrc_imx.c b/drivers/usb/chipidea/ci_hdrc_imx.c
> index 282314eea..af5485e1d 100644
> --- a/drivers/usb/chipidea/ci_hdrc_imx.c
> +++ b/drivers/usb/chipidea/ci_hdrc_imx.c
> @@ -170,6 +170,12 @@ static struct imx_usbmisc_data *usbmisc_get_init_data(struct device *dev)
>  	}
>  	data->dev = &misc_pdev->dev;
>
> +	/* Keep usbmisc bound while this controller uses it */
> +	if (!device_link_add(dev, &misc_pdev->dev, DL_FLAG_AUTOREMOVE_CONSUMER)) {
> +		put_device(&misc_pdev->dev);
> +		return ERR_PTR(-EINVAL);
> +	}
> +
>  	/*
>  	 * Check the various over current related properties. If over current
>  	 * detection is disabled we're not interested in the polarity.
> --
> 2.34.1
>
>

