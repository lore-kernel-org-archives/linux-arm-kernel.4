Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE0E606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u2nxnNX6;
	dkim=pass (1024-bit key) header.d=toradex.com header.i=@toradex.com header.a=rsa-sha256 header.s=toradex-com header.b=fioMk/LH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:In-Reply-To:References:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B+FS6VJ6x/SSZ6DZht4waJEbE5usjDruig5C9X1hzl0=; b=u2nxnNX6cDnhNg
	6B1T15ZZOhQLz3UmRv95rkND83Z1/MRmgA3f+f/yLlHkw8rspRhEHxVTqCT5KVcWEK+6JgQPZAgtP
	JOQ8s/x5AAhhxoVkDwMiaBfXonhV93Kb6v9yceLSnzfp39tP27C85FkpusG3ib1bDze0I7YjFlk3V
	VM4U6mMGIUntb1H/Q2PkKaj2zIsQ1/wCnpw9yHe6YPXmhcTTCrofxzY9PiUQr2SLvl0+W76udtDQy
	DuEn5KrfBPbmhpXzlqkmBkh25ooYQHb3FHfEXq33RtJ/ULFr0LpRoU3ulZV/Z/+jN9AJL7c525Z9S
	/GVZY7F9Scz1aq9OcTVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab8r-00000006Kx0-3nz4;
	Mon, 07 Dec 2026 16:00:41 +0000
Received: from de-smtp-delivery-113.mimecast.com ([194.104.111.113])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xab8n-00000006Kuj-2xw3
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:00:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=toradex.com; s=toradex-com;
	t=1796659233;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=B+FS6VJ6x/SSZ6DZht4waJEbE5usjDruig5C9X1hzl0=;
	b=fioMk/LHqianig2cQJYZtpX6V2CbBNJ1jqxby8yB1aYIXc7APDwOGU5oWLH73ahdUDPejE
	9TFHllphgWQqq50G3vwJqgGKN+v3s5ptX+Nb5KE7PMKXdPUWsPWgqrQpqC1wldTv8iZdg8
	JchNMCg+As7qVVuXTruNYqOk73WMVn8=
X-MC-Rep: binary re single
Received: from GVAP278CU002.outbound.protection.outlook.com
 (mail-switzerlandwestazon11020113.outbound.protection.outlook.com
 [52.101.188.113]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-86--cEqfiNlNz-WcQ2Nx4xbZQ-1; Mon, 7 Dec 2026 16:00:30 +0000
X-MC-Unique: -cEqfiNlNz-WcQ2Nx4xbZQ-1
X-Mimecast-MFC-AGG-ID: -cEqfiNlNz-WcQ2Nx4xbZQ_1796659230
Received: from ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:2e::8) by
 GV0P278MB0034.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:1c::13) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 16:00:28 +0000
Received: from ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 ([fe80::88:6821:13f5:a5b2]) by ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 ([fe80::88:6821:13f5:a5b2%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:00:28 +0000
Date: Mon, 7 Dec 2026 17:00:26 +0100
From: Francesco Dolcini <francesco.dolcini@toradex.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Francesco Dolcini <francesco@dolcini.it>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, linux-bsp@toradex.com,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: dts: imx7-colibri: fix UART_A CTS/RTS SODIMM pin
 comments
Message-ID: <axbYGhtltvvXr8PD@francesco-nb>
References: <20261207141340.300206-1-francesco@dolcini.it>
 <axbTU2Emyb7dJFzs@SMW015318>
In-Reply-To: <axbTU2Emyb7dJFzs@SMW015318>
X-ClientProxiedBy: ZR0P278CA0057.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:21::8) To ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:2e::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZRAP278MB0495:EE_|GV0P278MB0034:EE_
X-MS-Office365-Filtering-Correlation-Id: c0645e98-bd23-4c65-887c-08df547b3648
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|4143699003|261021121427099003|22082099003|18002099003|3023799007|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003
X-Microsoft-Antispam-Message-Info: VM4I628NsKIFgqxc07j4QMedtMmtTn9T5bRXebi0beJ+W/2QTPQn68k2RLS3vQ9h0MuVWgJi3rK2jCZPSJRTwGy1/wJgG1X7Nrouz0H8Tn/xqrCqnSVklf5Q40hEvoszjZYAPJRkHrwIhcH50GE5GPpTjmmaeTy4zxvX91eckB6AIx3p1ggGQ1BvCNbeHgo84beiMJLbUyzJwI0LKYaRuY0G6uqUDUVf78Hnd6oVoIAr3zGCZLLUelIsGCpAL3UAy4gLFaOx1nr5OqHnojpxATc3xZHhCyKzFU6prLNuzwHhKILqfzelfb/A3k6m985K++ONT0JsZjnAw5hDUTwEf66vCeAJVU8PDQblpMi2xCECLy+2kAmCgubnSPCEhQz5NdywA1aYPheq4ORD4W4t1w/1lYYjX1+e7J/AiU1epkXrV0R/g6Fc+bgoim51EsALZHXb/1+IOPa4xviU4ejD0j6OpsCdMgK6e72SsFypmUDNmh+ZrXY8LA0cJgLw0pb/dtP9tt09mm8EsDEwg0LCLcEiTOmXxPcQNlKMZHswg72QujXr9r6lQtha2y/RRcA9xEaKGtF977cCYJDDWR+NPf6WOm0K1FOkgmaa805DUriYASWVSmLtC44TlUBK/aogthMP3skYoyYZGCzrRX4Opa7pLEj81nZdzSmCWaTnGGk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(4143699003)(261021121427099003)(22082099003)(18002099003)(3023799007)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8iAE7rBjLUYKNFc63kij0qR/aS78OTbNqiwPv7W30MxWB3Eske+V9zPjZvIn?=
 =?us-ascii?Q?GD5jkUUeLz0GTZW60Iv+wVLSJb7P+9fb5PD39xGeFoS744VKyLlyJtuucaF3?=
 =?us-ascii?Q?IDucbnMM4UCF68iskJyryJ6/i9/cXJSsZlMrNIrsI8DYoMLLhUA5cGzgtLhm?=
 =?us-ascii?Q?A58QB3wG1gTc0hwU5XNZ9ToVDzW4QmRNGYViL6tV8OKFRm3b74eEH1FlSBV7?=
 =?us-ascii?Q?MSTIZugnW5zzE6hirkfvCgv+TK63FKCPd0EsoCrrdtSDJFEs7I0jylFgmwR0?=
 =?us-ascii?Q?eIgqBQHVozBmgYpDIG92W5bV8cMdqr2o6Aa5ei6d4rQ4UukxhgeadMJUovj7?=
 =?us-ascii?Q?DWLvYGO29tBaJdWxRyoCOikPzwpra8Zz6xpjfAv8jcvOC3X5rP5l3q6M8L4r?=
 =?us-ascii?Q?cx3iVNEG0bXaELlyRgRG9+Tgq6TXKzLqcZLzP+8TVFqkcVIOB3w8VxzjszdL?=
 =?us-ascii?Q?mO7Ln5vB4PZT4MvcT5vLkhBrOHeNBTuRZjrHL24orXx270INLOS+ZqlWSZcn?=
 =?us-ascii?Q?2FSVj8WUgDKz7B6zyUAVH0hmYuWsZTPgCXfPqPy1LGhqYba7lp2jtASKn6bm?=
 =?us-ascii?Q?Kc8GTMfzLtfrNhuNTzkSdVkx0yJ7SMPeKdGfpn4xMbTBig0Z2ini2irU4kEa?=
 =?us-ascii?Q?kr265OY9Wc/yXOG/vIBGMb5/8iman0VC9j5nVr+QZP8cWq98ypaxaCFCSRQy?=
 =?us-ascii?Q?lTbN46+Fo4a0HIdZVTgzhXYQdgufYAW5Xmk9k0VwGviDplnZB5sQq88okju+?=
 =?us-ascii?Q?0Z6Q+6grFhLlKWG6FI98WnSpEMjR3iElNgOboFMLCVBg+I6MtXnuSUduuU60?=
 =?us-ascii?Q?uKndUNG0XI/DrZB9GKcbtlN8jfg2wXRZvPvbhdydZu9O/doOAgZbFjc/O17h?=
 =?us-ascii?Q?/C6T/I/8y2Tg9RXlP1e4vXAKvKNTd8OsXHY4Y43d3OxF8hRfrXcbKL4RwRZu?=
 =?us-ascii?Q?XUaxQn1PRe4KxT6ScRVL2xf+mrvV3+Vbko32hFyr1yGvyEl04uKLgVtnHQ36?=
 =?us-ascii?Q?lvk6uxAtRGD9hR4tyQjFMYLEadmZy4XZUMDK/BBfQ/BG71KcqA2mVUQ6rIrL?=
 =?us-ascii?Q?kYXQSTQlFkGJRvcz+u1GsPmhxq/wtT0I8ECmYUc+LhPMrpPZQYMoKwTZRL6i?=
 =?us-ascii?Q?TOdkzBmf6SK6ODKv5yKEFZq9uPgu7qDeIhgIpiGD62tV9ciy7EggGQQLMcVP?=
 =?us-ascii?Q?QavAnaILO7enxibwkrokZe+c0nBZO69uq3xg9Z2JrNWyBzmtMZEyAMPi8Mr4?=
 =?us-ascii?Q?+N99fan8TsilBBlFHPgOLqOBMct9yQxxI5C955EMVMtLhvZa0PKgE4Epb5q4?=
 =?us-ascii?Q?hnmaHPLmYvwtbvqMMCRQyP7yXzeB+ggYqSOUo6H4Pj52Q6tfkpUxYQWovBdt?=
 =?us-ascii?Q?HIL26cojejk/D7Y+GG6KxI+a0zQSexYKmNQRpkm6j4iMXw0ZcAeMTL18jXZN?=
 =?us-ascii?Q?uSQ+Y2Ul+E79AH7pJkXogB2pY5drTQSOwBUEnW88gG5DSQsEkIcQcnp2VJAR?=
 =?us-ascii?Q?3lrec2EsrXSDLYN7aR0W5zzYS5325+PW0ImzZ/e+72/7Sj/kzGvWhmd5lgqB?=
 =?us-ascii?Q?qg8PkvHuEysPg0e+yn+E6izRsDeqlmsIjeqfw7UfeMJW6mVSPkIPtQ4TrvRX?=
 =?us-ascii?Q?j5EUrG5XSiM8b8bAwQosD5f2Dm9mdfYriH/I0yz+3/RJN10FUJzIJpN9resb?=
 =?us-ascii?Q?qD7Xj3K69EHGM4GFUm47cbLaaiewJir4yyH6bGJvjvtLcL5yQ4FF+uy1kra0?=
 =?us-ascii?Q?0ka9BXB4Fv4EP5BE5qanzqpY9fIGIX4=3D?=
X-Exchange-RoutingPolicyChecked: iyexembAH/mWj2zcw4lZ8NbS84gPUZdB73zn1YoxcLb3H/ST8Db5s+1NzJJaKnY1ZkFnal5Sol6Qs4Y0i0qCtEbmJjmFLCcQJ6wLl+uKo2z5P/ixT6cGjYFETMHTiqKTenBTZ7soZDCHD8/CQThSOQqMT1NzSsDaIwRljbCe8ahVlG69rZ8Kua2ejhKSbNVSHEf2hny/AVObTrgEUhIpvODV0xl5eIo6xyOa2WA7NiPa8W3dAufR6K10EPalqX8GppXN7IBj6YvJYZz96HjZ9UadxRMRaYqn2333j7HH/m5YCrsvaeqt5J9nYXX56KBiYyRNFQfKqzI+x9CH+s/vOg==
X-OriginatorOrg: toradex.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c0645e98-bd23-4c65-887c-08df547b3648
X-MS-Exchange-CrossTenant-AuthSource: ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:00:28.0300
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d9995866-0d9b-4251-8315-093f062abab4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I+P7wiHYrnqy6AlDSk/VRLAVaPUEETEC+10A4fUD8Akvwv21ss9xUW6eR3Nm+eyAzE84mv2tJqjYEn6Dkytv9RZyudWyFxucRqGH0Mcil9k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB0034
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tf0uMjoCRUuzBbihR1-KTracf9ZtTI0gWi-aJOwtoL4_1796659230
X-Mimecast-Originator: toradex.com
Content-Type: text/plain; charset=WINDOWS-1252
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_080037_915378_ED7C7977 
X-CRM114-Status: GOOD (  12.27  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 09:40:03AM -0600, Frank Li wrote:
> On Mon, Dec 07, 2026 at 03:13:38PM +0100, Francesco Dolcini wrote:
> > From: Francesco Dolcini <francesco.dolcini@toradex.com>
> >
> > The pinctrl_uart1 comments have SODIMM 25 and SODIMM 27 swapped.
> >
> > UART_A RTS is on SODIMM 27, connected to ball D8 (SAI2_TXC, muxed as
> > UART1_DTE_CTS, which is the output in DTE mode). UART_A CTS is on SODIM=
M
> > 25, connected to ball D9 (SAI2_TXFS, muxed as UART1_DTE_RTS). The gpio6
> > gpio-line-names already match this.
> >
> > Fixes: 12c8aa9b8d41 ("ARM: dts: imx7-colibri: add clarifying comments")
>=20
> I think it needn't fixes tag because it is not user visiual issue.

Ack. Do you want a v2, or do you remove the tag yourself when you apply
it?

Francesco


