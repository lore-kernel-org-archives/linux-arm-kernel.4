Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C19606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BuNoCoim;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=vJWfsBnQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:References:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fIHcdPaZoE4pFL2TzEf64j5SnO7lbb4pMGkmT477KtY=; b=BuNoCoimQyFdNc
	FmtlDj/mE/zoj4i87PXQ7XQ8tkYNQXMGLVtn7SOrCBm0VyCAox5Gpac95dIT9p54kC8Lf8rDgDVYs
	YJWUOwDNw7juy9Lw1RG8khE/+WLVXWjGvk69GhV3kcFC7XhO0ivGW7cOo95/2v7VeYrFvNm69CnUP
	ugFEPWO1hO3JYD0xAXwW8CfYV9uV0BhyZP0CD2dEVXpH2vRhWpv3XNH1BVpsadWvYalji0s217g2l
	hAl29c3/ifKjU+TefIVrcAQcU61I3UDx4LsSpbGSSQbnHcqXbgS7IEt0LTYmWM/hl6NfXwrtwZBJ6
	EAKdTt+3zvAjj3ezj/JA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4dI-00000001VJt-09fT;
	Fri, 11 Dec 2026 17:42:12 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4dF-00000001VJR-2TE7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:42:10 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uCX1SiI82A7QD5lryU9Brp8o5AjAKU1tKJnKrtOWAPz9K+Ip16qSr8+Jmqfkwt9q0o295mOcKsGQx5b7C/dW5uSL6vLr6CO1QcwaS3NMFHq6gBn7eGxaU/PcNaKEbfBU4YsKO5Jsim/TdE5LPtEA58v8BJ3q2T0jTrnfdwnWYVE3Kmbtv2ZR5+gWNtKzWL0Hc+Rs6C5zoXF0p0+1QF+M5jCbM4k85/oAqjySr7NhsJR3dKx64aKtWxYxlyXQer0BDCcFkbCnE65C19weAOiRwUMD2zi8vyIAiDmHRIx6SlZfbvjxG4JZvEonygRwqIe+CmcBxI5gOuUA8c1vBEkxjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E2WEYM9KfVHMRjYliQVLW7BAI34P97y2PNdZaX6V//0=;
 b=Bu7JQJJrQ8C7F5hTqTU2o3DrXs/1j9pouvRWNsHBHcZzDyEoRQMqA4qvdsKzK+XfI1I8PJYv+DUQZe/n9HfAmBTw8uwvvPLTRARo48mJo+35+4tF8oe8XcteBQU1BrbClmIdahxm549ysPQ5wNERPSr85SzMfXKDlHPjz9Gde7H2uzeRku6rMB5XDm8vWJqLB+w9Rzh0k5V0zuXmdBUKJukjG5Bi1x8+VdrgPT142El0+IYOwhnITamK1HBac6op3cbvvZmcvNYNDuhqF0V5kerTzYqIEkCa3uQthg1gY/HXbTGmCB7bj0jttu5bsoQ+55ziCKlb1jCTPShBjDKG+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E2WEYM9KfVHMRjYliQVLW7BAI34P97y2PNdZaX6V//0=;
 b=vJWfsBnQWytifestmIJnvnMh9bcl59SuYXP+drqwrDu0LtNGRXAvBYURpkYxIVsaDEOif0QsBNA6L/Asw8pBjfrfmz1vWYF1zMSJoXH5GIYnLHv+WVQifXp6806+3dZzWNwQM0C0RGefQ47t0tmu8/Yxm+J7nXKYTMmoOHkDTXuideZ4KADWDxmiCzB+kWeIIgHBF6h3ILGDCM2N1hfnWocqd9+jUJoZ3k6ENa9hGtjBpK3uWGpxuM4Y9nWGVj16Bo7lhBkBEpbw8JbXufaybX3c4CtFm+IVV3hHy9wVKB5a2gFMBU1JFayNaDZYhiAy7eTJH+6KQFxUGHtqBQNodQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB7088.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 17:42:03 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:42:03 +0000
Date: Fri, 11 Dec 2026 11:41:56 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Radu Rendec <radu@rendec.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH RFC] arm64: dts: imx8mp-evk: Fix pcie0 initialization on
 newer kernels
Message-ID: <axw15OH1F69w2pRb@SMW015318>
References: <20261211-imx8mp-evk-pcie-gpio-v1-1-f603e8a2d6c6@rendec.net>
 <axwLkS5ZadCC4ElF@SMW015318>
 <e5f8f1994ed233e7b9a8566f3032739dd74c0760.camel@rendec.net>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <e5f8f1994ed233e7b9a8566f3032739dd74c0760.camel@rendec.net>
X-ClientProxiedBy: CPBP307CA0007.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB7088:EE_
X-MS-PublicTrafficType: Email
client-request-id: f34e4486-229c-42e8-a1cd-b3ce085a3e48
request-id: 4918dcba-8f3a-4925-7933-08df57ae113e
X-MS-Office365-Filtering-Correlation-Id: 4918dcba-8f3a-4925-7933-08df57ae113e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|19092799006|22082099003|18002099003|10067099003|56012099006|261021121427099003|261028144727099003|261021123027099003|261022075727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|6133799003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: dEBsr3Ix2oyHdOuz6oULTxW1NCQArwdAMn6hdMylEuuqOSOTDHbMTsoKEhTmF+x1NllTLTjiode2YFemZ/q670hmIbvmGsI822Fn+As1+OvbBRH+Q4LkSZPrAP3kKbgT801+6h7z/8nrsCV1FmOgRdc6TOc8pHT7zJRBHkf6BiTMzZeCswe/3wSFny2bvrxWnaDRPs0kH6ZyJ1WbsiakXgCYk8VHHuxw+/vGZZD2jqLTgci71uMdxOHKrtYWbam3GrqfeEAeARC4jgyT//MXhhc2KrrmlTigJaEzM6MROMq8D8vkwO1ijhI3ELscxB6pE8M+wFT1+ejdkIyCVAlbIR5fScz5Ib0AFv5Dp1EfT4yS9kJ+gk3z8CFaQrzecPQ10HlUCH46WoKvSXMMIkOrE3cS31EgvWDtENhr9ctWVFtb9ygrYd6gTJJgpjOZzeMMkSkF5CZeIGEOeza/J0LL+7xKBAeGu52ACOn+zazOBuDPJlu7FhYW9SkdMX+ZQOpZ9yfnzIzZXIGkbOatImi2MU8+TJKp1Ebu43fyFEZtbMVD9lCALsK9FYDF3vHk3+VsD70N7+EbT8/tebDa+R9bJZzp0OMulvbHwegiRZZKjrR3aGTTCWncml2ZHhfihC1t
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261021123027099003)(261022075727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(6133799003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?3TxTF/EGt24kTjfusIXMxdCbrE+eMQaxu5ZfzHsKT5LDUK/JKOjJ4eJ39A?=
 =?iso-8859-1?Q?8rg28UK0AisX0w4aUXzlp7ZzGccjUYUtvY+21Agwd+CJHKLY9YlquJc7R0?=
 =?iso-8859-1?Q?rJkeTIxu/h15Tqqx7XvAqc9YDNJ1VyDgXP3AtQg0IyuHHZgks7BDnb6Pra?=
 =?iso-8859-1?Q?ZS9/zr4AvsAizgoqwR64Jf3A6YXQz71VFClnShz0ISYdmVqJNyD42GvuU0?=
 =?iso-8859-1?Q?13Va6hSbJwREPiEO9k9uDECVwi03mj+shabOuHv8eBDQy8mJioyAb4ZUP7?=
 =?iso-8859-1?Q?bFv7nxJUAdYvJJFr/Ovc9P3eCMyU2wmeLMsBeCmIjbMhotA0GJ+5gJbrdr?=
 =?iso-8859-1?Q?dAtCIzEl5n8dORhlZne7plsBrwkm9ljkxz+6EPJqeDrutB9WtDPjbnK/2i?=
 =?iso-8859-1?Q?eg+oDb7cwwQ7mLj4bRwdarb8qj1WqqXygXqCYhb61BFoHDdVZkEj420Bqm?=
 =?iso-8859-1?Q?ql5ITeMCjkOfQI3n+GjxnNryxMQPhi84mcQE8XjuTsdP3WI0Re7tVjnnRn?=
 =?iso-8859-1?Q?DTqDHVU4YJKhC7Ru4upmqRcccvk3L1rHiDExEbwnBKy1g/j2pWaG9DGFuj?=
 =?iso-8859-1?Q?JH6Ct85PlKf9EQ6+YIl1zD64SqMgXWwce7x8T4nsl4Uhf0JL+lszlyZu48?=
 =?iso-8859-1?Q?U1l3fJ1R/Jr+dfSR5yxh8wnUAHdqbzaNRyOJoUHYDmSg4iyUXrfLB77nQ/?=
 =?iso-8859-1?Q?yHwxDsF91jeJPnNeoxw8p63QaIyIdqDT5UOBpy7iOI0mdRuScLWZy8NSYG?=
 =?iso-8859-1?Q?LPTaQcpaRrMa7r54tOItklyfAypZzNoXx/RAI/pLyQxrwuKz8nHiZTGNX4?=
 =?iso-8859-1?Q?d8KFLwUw6MPfbo3QV8P+uHeRgp6IqUeFLahckyP4j51NfjSg8xhSXRKh7l?=
 =?iso-8859-1?Q?Xi2ZJp6vjorOCK1PZOdo6sXwshssM9nLE9+K1Hugab6QImQeNTxgfmzjHw?=
 =?iso-8859-1?Q?nv34zWy14SbK2LTnEr6Vos1YhP4NCrDyN4fkWNJZ679cyVH8ylscHBrQ82?=
 =?iso-8859-1?Q?ZALkuBq45DrRrTyHVkQu5YgClM55r7ltFRLWATnfANckf45x3HWzowqqFN?=
 =?iso-8859-1?Q?qNdC3Rc0bVEV+mEwZDv5c8SPRl13UTpiDDkTrSgPskTu3HQBkH15gzDUKI?=
 =?iso-8859-1?Q?Sb+EKVHh2WbFD0M6hbF2Hg90C5tusNerqzI4YDnGL63KKAsPIC/zIsRgF2?=
 =?iso-8859-1?Q?WNE021S9DJvS4iyA27iqgws9LKRT/O/6GuTup/GSrr8q76LNznNbdsgGp0?=
 =?iso-8859-1?Q?8bub2okNuJAcBgPKCKTJYrgR+9YCAgaN3SG3S11haf0yJOBUw7QaNC8+62?=
 =?iso-8859-1?Q?r/NDOp56icRxKdzvPowy5UXg8N0i/BhRFOogZtqswYCKcGAUCQRb90HdpX?=
 =?iso-8859-1?Q?RIiqajl9dUWne1kmOuG0Co9CNEDmS6wMB8x+KivUjN+uJz8M2B5trJ3Xkr?=
 =?iso-8859-1?Q?iSo4LEyXCiqB0H2vxEpx2EhxDSoK9/wUm8qPNw9By/Au4wYw500lZEr+i7?=
 =?iso-8859-1?Q?OlTMGkk+xSWbY25EPv8HfpZEsX9TNSlSEp7sVE0z7sKHez7+V+ak4hZ5vZ?=
 =?iso-8859-1?Q?2JNZpyq+hlCRnXrPbSJOp3ot0WPTfYUzeOH1U270ZO+EmniKrn4SCd1Kzx?=
 =?iso-8859-1?Q?HXlhuu9gpgYbVChVerU+fcw3jIzs+NjeWoWsZvxXQtYmeb3G1D6N7EgdIX?=
 =?iso-8859-1?Q?xoR5W7QRNu/H8BKkCYNLtn6tIs8wwl5K9NPRhAYhEMvWaBtFNXWiu/sfL4?=
 =?iso-8859-1?Q?ieWPdknNg7Ynq4JSVxolA9eOHdLGOYUp9EE7YSRfucROTaZicAjOwbowqn?=
 =?iso-8859-1?Q?qrtnKJRgPDAzKGqsgdKd/eiOJgNHPzoFhAHWYJYrVtPylYSylU5I?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4918dcba-8f3a-4925-7933-08df57ae113e
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:42:03.7409
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jLiDUUXffhVZkQjhK6BiZrVvovfj8jkNqWmRS3V5ToGhCVCnXbXyNJTJDF1wL6/gQ3ssfxBY8dVenjH7RM+CC7pX9za4gQEUNfA7w1bAF0rOqwulCBq/rYVO2pcfvWI5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB7088
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094209_629026_300319C6 
X-CRM114-Status: GOOD (  40.52  )
X-Spam-Score: 0.2 (/)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 11:06:17AM -0500, Radu Rendec wrote:
> On Fri, 2026-12-11 at 08:41 -0600, Frank Li wrote:
> > On Fri, Dec 11, 2026 at 08:08:11AM -0500, Radu Rendec wrote:
> > > Commit 396fbe9a028d ("arm64: dts: imx8mp: Add Root Port node and PERST
> > > property") added a root port node, including the "reset-gpios" node,
> > > which is now present in both the pcie0 node and its nested root port
> > > node.
> > >
> > > With more recent changes to the GPIO core, the pcie0 initialization
> > > fails. Because the same GPIO pin is referenced by two different nodes,
> > > the GPIO core assumes GPIOD_FLAG_SHARED and takes a different path,
> > > which fails with -517. The error is propagated through the return path
> > > of the whole initialization stack, making the pcie0 initialization fail
> > > too. For the record, this is the (failing) call stack:
> > >   gpiod_find_and_request
> > >   devm_fwnode_gpiod_get_index
> > >   devm_fwnode_gpiod_get
> > >   pci_host_common_parse_perst
> > >   pci_host_common_parse_port
> > >   pci_host_common_parse_ports
> > >   imx_pcie_host_init
> > >   dw_pcie_host_init
> > >   imx_pcie_probe
> > >
> > > Remove the legacy "reset-gpios" node immediately under the pcie0 node.
> > > This breaks compatibility with older kernels.
> >
> > I think we have to go through this way.
>
> Thanks, Frank! Sashiko's reply [1] suggests that if the GPIO proxy
> driver (controlled by CONFIG_GPIO_SHARED_PROXY) is available at the
> time when the PCIe controller probing occurs, the device tree as it is
> today (with the duplicated pin reference) should work.

Yes, we already use it for some phy's reset pin


>
> I don't know anything about how GPIO proxy is supposed to work, and I
> haven't had a chance to look at the code yet (will do tonight and
> follow up here). But if that's true, making the GPIO proxy driver a
> prerequisite for this board on newer kernels may be less horrible than
> breaking backwards compatibility.
>
> By the way, can someone please educate me as to why Sashiko replies
> only to a subset of the email addresses in the original message?

It's depend on a yaml file at sashakio, difference subsystem have
difference reply policy. Some subsystem maintainer only reply to author
and maintainers.

Frank

>
> Thanks again,
> Radu
>
> [1] https://lore.kernel.org/all/sashiko-outbox-263497@kernel.org/
>
> > Frank
> >
> > >
> > > Signed-off-by: Radu Rendec <radu@rendec.net>
> > > ---
> > > I'm sending this as a RFC because I'm not convinced it's the right way
> > > to fix the issue. Clearly the "reset-gpio" was kept in its original
> > > place to preserve compatibility with older kernels, which is now broken
> > > by the fix. But I don't have a better idea.
> > >
> > > One thing that comes to mind is that perhaps the GPIO core should not
> > > set GPIOD_FLAG_SHARED if the same pin is referenced by two nodes where
> > > one is a descendant of the other. But that sounds more like a hack and
> > > it can easily create confusion and/or problems when that scenario is
> > > intentional and the GPIO pin really is used by both nodes.
> > > ---
> > >  arch/arm64/boot/dts/freescale/imx8mp-evk.dts | 2 --
> > >  1 file changed, 2 deletions(-)
> > >
> > > diff --git a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> > > index 7bdd641292fb61d11acd488837c387c7d97a7b7e..8986a0e2d727089b4989e4985e187d7a2406f5fa 100644
> > > --- a/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> > > +++ b/arch/arm64/boot/dts/freescale/imx8mp-evk.dts
> > > @@ -819,8 +819,6 @@ &pcie_phy {
> > >  &pcie0 {
> > >  	pinctrl-names = "default";
> > >  	pinctrl-0 = <&pinctrl_pcie0>;
> > > -	/* This property is deprecated, use reset-gpios from the Root Port node. */
> > > -	reset-gpio = <&gpio2 7 GPIO_ACTIVE_LOW>;
> > >  	/* This property is deprecated, use power supply from the Root Port node. */
> > >  	vpcie-supply = <&reg_pcie0>;
> > >  	vpcie3v3aux-supply = <&reg_pcie0>;
> > >
> > > ---
> > > base-commit: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
> > > change-id: 20261211-imx8mp-evk-pcie-gpio-67ebb1f92d9f
> > >
> > > Best regards,
> > > --
> > > Radu Rendec <radu@rendec.net>
> > >
> > >

