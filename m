Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E5C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 16:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n3WJtCko;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=INqRTZDr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3O2eBMUKndwc/fojsykN5o9lYlU3ieuHEHzeJmTDum4=; b=n3WJtCko/FFWsnUD3MF9YasOLg
	XYUYUPZKis0EJhVFn3j3aF8oMk4qOBSNHgIEK3acjNrNevesMbc/40YFYpydHHU1yB/i5FSNJnDyu
	RG0Co0no7zMMcjMDVxaRqxMWHGaF/cMJHlqLVcvnUiZ80QtcKfWvO2Z9jd/Wv7/5Nf9Ws/xL2kwAS
	D4P5bd8/Mx7D8r446qqqCJ4wLaa20n5X7WEUQvZ1RHfzOP1cbmANl4tOuhwBncaeHqmYcOrzeAxAH
	i4rCux2r3d3wJBzype6ko3AnbJFZRX/hCc5Ri66CWd08gzdhvw59xmIP8GVJBW2tlTzqfh/eV7cDd
	bUo0PdqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVWb-0000000BBjk-1KlO;
	Tue, 15 Dec 2026 16:37:13 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVWY-0000000BBiV-3mSF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 16:37:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bm7Lqh0utSwVGo9iKFEHxzbCRr6E0RHr8sUUuE+AIqALtmt0KabfJR2/Pn4Z2w6KQucTQVgfIb/zJXAJ1krou6N9RA5tudxYxRAgw8gZDk82Z3Q7OtseHu2R+CsGslil5AAHa0T3wq1/RpxkflalqZ9k0n0pFulTSjgZ47xtwgrNgG2LB1EPNX5KWDVhINkwRdeFMAlcv3L17BI84yqdrWAXkhYNG/hV+vxXTS2qNZO9isz19/LNY4M0nMhoUXDsAVv0Noto/YORtmrhezZD3sxZK5Aw72NNzftZva4uKzrEBQwOLEjZCAgiSLNWuZu4wiC3oueC9Dv9+WsqReiKEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3O2eBMUKndwc/fojsykN5o9lYlU3ieuHEHzeJmTDum4=;
 b=sAxIB1cEtEodszBhk2d3oghIsXGOB3gw2bDdo4BBwN7nUtwU4eMI2QAGm5wPdD4tpsqrP0sNOsF7kRIw3zkj1tmqMqDsPpKweFrjfcn2xo9poFNCpL8fvKykUTZ2X1JG7z3BDk32kWF+nCzwFAQ0FVAsSVxP1vOSZ5SdmNUeMCq9+CzgbEi6ST9WTUpFTxzKtuxdo6D98SyEQdFifMMucidcf0vCK8euY9Ld/PfKdU97B+sRESPzT/9T8lpWFCWDwL6DFmAxiYjxbrayVoIW+kakwJmDY7bVWmfJm7pw6lM5EndXk4dj3hYKYacVctQBVgVC1s0andDoViKrY84pDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3O2eBMUKndwc/fojsykN5o9lYlU3ieuHEHzeJmTDum4=;
 b=INqRTZDrtC7qDO7RnXLHSPe4RddV3HCM2P2e8SLyukC1asL6hZGKwPaYymNgsSEoMX3nSAnZl9WRd47xy8QgvpWiZl4hnhkH/ctmzd2LJanEUvXc0K+ndQcJr/D18pLehpc41FH+lApZNHynjEjZz3JbflnO7EnCf225gr9AaTc+gUsZgLpuvCWQvU+fshuVynrnxW0AuIp8NOuFe3SySLvO2dWd0Tmq0aOIkTJbRdcfU3GVj29ysTcvUwAxtihhwehx4ZVchaxhYmkxh8ckx21EKLcM5HEP3hig6juwCcaIpTiKD9UYQKrnXC6j1ancJHEiRePKPvGaFxHRb1cq9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from BR0PR04MB755739.eurprd04.prod.outlook.com (2603:10a6:2c8:5c::9)
 by GV4PR04MB206982.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 16:37:01 +0000
Received: from BR0PR04MB755739.eurprd04.prod.outlook.com
 ([fe80::84cb:5d9b:dce:2492]) by BR0PR04MB755739.eurprd04.prod.outlook.com
 ([fe80::84cb:5d9b:dce:2492%4]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 16:37:01 +0000
Date: Tue, 15 Dec 2026 18:36:57 +0200
From: Ioana Ciornei <ioana.ciornei@nxp.com>
To: Josua Mayer <josua@solid-run.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Haiying Wang <haiying.wang@nxp.com>, 
	Stuart Yoder <stuart.yoder@nxp.com>, Roy Pledge <Roy.Pledge@nxp.com>, linux-kernel@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] soc: fsl: dpio: Unlink the notification context on
 registration failure
Message-ID: <zkwxokeuu7ggjohospgavaq43lprnvcruzwmh5vyf6d2etca3a@xhrulmducwzc>
References: <20261214-dpio-notify-ctx-unlink-v1-1-7290298d033b@solid-run.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-dpio-notify-ctx-unlink-v1-1-7290298d033b@solid-run.com>
X-ClientProxiedBy: FR2P281CA0029.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::16) To BR0PR04MB755739.eurprd04.prod.outlook.com
 (2603:10a6:2c8:5c::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: BR0PR04MB755739:EE_|GV4PR04MB206982:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4ef744c7-aa40-464c-a85f-999265ff6e59
request-id: d4f11cf9-bf1a-4420-69b8-08df5ac9a4e1
X-MS-Office365-Filtering-Correlation-Id: d4f11cf9-bf1a-4420-69b8-08df5ac9a4e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|19092799006|23010399003|1800799024|366016|11063799006|56012099006|7136999003|261009223027099003|18002099003|22082099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261021121427099003|10067099003|27256017;
X-Microsoft-Antispam-Message-Info: qsS6GqDeNA0l1i295DuKvBBT17PQTR1cHX+n6GxBA0Zgml649LyoqB2Ef8pmGy0U2n4aY86tfpvsHbYnFoBKegBb1dSmHDKCOA1GGo2Qe8+yz8VxLYxQYdx+zXSGbZN8meehGF1UWrr0uOjjxIEdLeJg3V2CM0S00FiKOTtV9m8dTgu7DHvbTjUM+tR3UiaINDSZq8s3j6BJv2FUy2fhOffYT6wj6VGWGgElvWKioxdd58bV+v2YU5R+emDzCUnMEjRTxkMUQRqO64wfvB28XDokTbMzTi8WgqqRNmffFcc7gzpV978uJpZ+KO7HF5P1rHoc8b58K0ZIzR3/h3Tdb53f6VnNwtZgn7Orku4RNCT1L0DOFfIYJKVl2iNfnH0xwaddNBBqQ0nkKnhsWEclujlbwtsnugifITpPEPsuUcR26ScyGABcTDnA1uPr0g7AW4vzL23F0cWw24u+J/qlyjcI1p2Gs7nt0mPEnDzENAb4AojaHkvG/mUVdRQjiCZ6nsXI2G2D96HkFtiL4MJAKbBP5HkZnDHINxDuB4XO1lBUncyacdOUxZsd33UBW4c93ny0iGPW9rurjnBCEhW4/bPpQypxj+PPKt/QH9cSowsXvvAls5/EF0vz0fkaRDTYTsNwiaBjReQEbP4izJgiTyY4iBlI2A49dtApz8PV1YQvjnZy6m9OnR+OddhncVBgjRsTJgOTld90Fnmp+7RJxXax51Xp+/vaewxrRGBiV4w=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(7136999003)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021121427099003)(10067099003)(27256017);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?NWodfIS+v8on4sRVVUcjrfu15mvFRRxPoBSTiMotCX3T3WvRfNdH5nF2Guku?=
 =?us-ascii?Q?1edfABzElQsAj5TUet9Re724voPx/gqAGDCfiffx3qx3McOFNewt/Ls8q+Zh?=
 =?us-ascii?Q?OeVLzy4hr29WPge/Hw16Y0gwK7FLNT48SL34PKKRfdlFkSo0SHb5CvJzHy00?=
 =?us-ascii?Q?6ZUQKOaNcO+uTLEJbOzdo8fm9P9JvhORT9CocGQRAyv+0W1+mI3rcJPiaRVS?=
 =?us-ascii?Q?AQwVhTJ4EyLDvG8jDQpL7Y1YktLKjPopDy753cZHLPULyjHbJaB1flck3q8x?=
 =?us-ascii?Q?FoRduWnyXeajgG44uIwnmQ4HqgDxIhgFpda7nsUd36NtUPybim0TUFgXLSNB?=
 =?us-ascii?Q?WlUacV0bY90ht7x8OrpQ2xtLNtbstU4o91ruIS5CQaRv4FtKQXv9ELX2s92O?=
 =?us-ascii?Q?d6QvaV5OrScFQDxHnVxFgPbE7GnDfrrp1Nim7bixpiXR0ogddbS9EoLsrjIa?=
 =?us-ascii?Q?nFsObsiyvVWh7Tyrid4QRAPB1bM67ilFAeRDQrxZdjz0EF7Cy591cuIsMSG2?=
 =?us-ascii?Q?OAIz/EtW9ELTPgDASQIjbHL8jp7eZ9v4Sk4SwVv/JWX3rTCGQVKLLp1F1SJb?=
 =?us-ascii?Q?WKtBu+zRCPwWurCAp/GxPADItPhSWy3EnafouYHfIWKZSJaNe37P5LOwEcmd?=
 =?us-ascii?Q?CCH2xH4lCYR8qFnOvu/+euuommLLJT98fpnK+HAM22G9xwL5qID8r2J6U9Aa?=
 =?us-ascii?Q?a1cx/l1+KDqrTmzSuAcq6eS4vriZzsu9Och0/uP8Cx2u7TnI4eV9Plcq8bDV?=
 =?us-ascii?Q?okAuNdP3mrwXocSK7M6fxCRlEYH02V41Mhk0Ebohikl1A7A83cynZHIKF+V7?=
 =?us-ascii?Q?ZFmd7YR9ME3pYJaomXR6FPLSvlv9PlF2Bt/6Gdtm3YucMR5ifPm8sbDT+1oE?=
 =?us-ascii?Q?DVW8xPqH1+sVfRS2xr1hW2uM4pQa8UTI3lrHUUEswqd0+LWJPk7/iwgxcxLA?=
 =?us-ascii?Q?ym8uHuOophN0NhN/3m08MlJgSEBIs4t4IFQ4TcwWcVLgLn4fLR//ek214y2e?=
 =?us-ascii?Q?yZdWVOTFU8cKkihF+ESYkrQnW+LK8zw84yeen/4dCBvfiHKn4BLELKAqSly0?=
 =?us-ascii?Q?PjZmaURIDU5wMYThYZLdsoQf7aUMrasFk/LZv8IvvZidktzJLZUlWSUgkZCy?=
 =?us-ascii?Q?1fumWdginEu2eOzO5ydHrUT5ysoX4lTKhh1LZ1iP/NrcPhVboBqYYIXDBzzd?=
 =?us-ascii?Q?OGcjetXAxpEg019at2RzEWBgLzlOCz4uNhw/xm+Uun3C+XNpEKcqUHmx9b2h?=
 =?us-ascii?Q?31ejdG1dvCS+6C4YwZHhDMiAdarT8WPopvdLdLIvHYXLJanjEWoYSMrBbHc5?=
 =?us-ascii?Q?WpziqnIcrYhm7107kkddFFbkEVwdGVgBEi1GzBNYuq85gX3UUey8sYEq3N+P?=
 =?us-ascii?Q?lPW4QXfOXYEvZppgFGU9atCt57XulJcGEg2Hs1TiELl9oifS2nmYAXSSUOya?=
 =?us-ascii?Q?itV0BricLkn4RnTWyHxOPEjG4sIIqN/T58sCVCz9qBUsbPVD+ia9Pn73gUA5?=
 =?us-ascii?Q?N6ONOv5iHNY/lEJTv4PT2ZGcK2EqCfUB0/kkZYtzDEmZLvdF7spoY2b3iY2+?=
 =?us-ascii?Q?v1CGxcxIU3dyrjV9Oz/teYiLEl0j3Dxv8LuS54WbY6C07nMf5pHyaiuGYRj/?=
 =?us-ascii?Q?rA2aMB01nLokWN+OH5fDNaX2n0RqTpdjDxlCZUOHYQxNJOWFY+rYf5i7P2lf?=
 =?us-ascii?Q?wbZ7ENQl3b4h4DN19NJw4yBQKSj+xNHDdfoqoDXKfmGCK0OHU+vre0vDXgoM?=
 =?us-ascii?Q?A5ijhskG2Q=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4f11cf9-bf1a-4420-69b8-08df5ac9a4e1
X-MS-Exchange-CrossTenant-AuthSource: BR0PR04MB755739.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:37:01.2549
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fFWQnxZNj0jXXeLysf0eX2j4oxKWziFGOkso53A44vVf8dJPR9MHZ4h1UbRJwS9ubmcwV+Z/Ahd/0B9eFD1VFw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB206982
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_083710_975907_067337F0 
X-CRM114-Status: UNSURE (   9.42  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:41:56PM +0100, Josua Mayer wrote:
> dpaa2_io_service_register() adds the notification context to the DPIO's
> list before enabling CDAN generation. If enabling fails, the error is
> returned with the context still on the list. Callers such as
> dpaa2_eth_setup_dpio() then free the channel that embeds the context,
> leaving a dangling list entry that later list operations write through.
> 
> Remove the context from the list when enabling CDAN generation fails.
> 
> Fixes: 780b626323d7 ("bus: fsl-mc: dpio: add the DPAA2 DPIO service interface")
> Assisted-by: LLM
> Signed-off-by: Josua Mayer <josua@solid-run.com>

Reviewed-by: Ioana Ciornei <ioana.ciornei@nxp.com>


