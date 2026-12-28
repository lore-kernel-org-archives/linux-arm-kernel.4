Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACF2606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 06:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lpgtpvqG;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Crg8IJBF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yWIP4e/1zn0I6GXk0lczDqvXveAI5mE0VkC9SlnZXs4=; b=lpgtpvqG2jG5MF18itNDrRJK3B
	wypsZHs02X1neFYDPaCh7Y1fTvEtLzQG5w9PePU0uTcxDLZJu/UXpawIacvami349XL7EVKW8o+o6
	g1Gxq6YGE/njwjxeJ2FPOIHwS4UoO+YjtQFAejk2YvVt98detp1ssoJcy2fvqZT4ummwYJLGC//Vm
	Vgw0EaaHjmj2pK1gmGawhyDzBwUZswu9kZxUYZyVFVV05j+/yjaI55R5ie6xmFChIOgHEN47TxbQj
	04rmn23g/TzJ6xbMiox5ovXtTEdNEWDkdVrrPvMfHHaRYWlqhY2ZcH9wcexSOxfTE97AmFnGPEBla
	lf3hfFDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4Nq-00000001i09-3KLk;
	Mon, 28 Dec 2026 06:39:02 +0000
Received: from mail-northeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c200::3] helo=DU2PR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4Nl-00000001hxz-0YCx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 06:39:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kq+BSxSoSMWHqnB28/4i/PG0SoiGKqXhtszQ+WLELbMoz1LFdlvKKtSwgJhc3RB6FTXaIN6il27/jPGTvJljDm4SI6LeohU238Jw76dZqFPIrYIRQqWgiGfldz1bhVSrEjbXolbHALB7VqxMp2m7xydHMWNlqDF017uNgxgWjzfr7VvjUSOcc9L5LgP6VugrjwvDszNcJvkivmyRe9l5D4cZB+9AuiiKyOcx2t4LIpS7+cnd1VEeFJvQ5Uv03exY8vtoPn8Oq/01INEw3RH8VpIUsBH183eb7QwkGtesGBEMEiAAMV+IIjQbcaL+3C97UxJ17xt4/AQ+fvkGPQXonQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yWIP4e/1zn0I6GXk0lczDqvXveAI5mE0VkC9SlnZXs4=;
 b=ii5hMvOR22Bc6dXUuU0gE6v9Q07mgfBD8zbAsZTMBqZ6h0ypNgbdtZ7VblhXZLBbEROxqEUK7rsaC83EEPDt+ZV4JXC0FOCzA7rLhFTb+Jxh/WAParKv10nRCSkrxrL23w4zmvXRce1qLVdH3YGSTbGtkXDYyqT2Zp0ZRRpdBruFpscBQC8juoN/iTZuUo6gZKMK6AltB9Aj2gcMALsrs5BfsSnYtIjG3XRkgZkHmQvurMoZ2e0RiZGqYdjB6Axgw7MjIazWhcXpMWdbLi7rpC9womtUjOsYL8CPY0UJTE2SizwnznjrpKJzgXLGXnjNBm32fySsJFJFSciEG5BwVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yWIP4e/1zn0I6GXk0lczDqvXveAI5mE0VkC9SlnZXs4=;
 b=Crg8IJBFL93A0/ES+41Hhh6NOKsJt2bQQDzlHgfggOH6oCwVuKpZABFvjRIfK4NgQ3oxEociWzZQdJq+B+EDKDyOGmQCfq8FWoDvVT26wCP1soMOjQXMstKj9qsiDOvSurTLAqETKUrItqO7k/SnrbjgddsSIhjFS0H5L7KZO/1NFdm0FXqPlQQGvn91D9d/WuZ5Qs6z/nNln+c6P/ivcWdQMDQ4i7kdga83jTBOyjTEzglpswY6ZefPl8StQpK6ZUzxFptc+ZDA2WPERGyQ7Ha61g2q7LALgK6vGpekBR7/7dnmQXWTIHy7A/lcmcRgwYsHuYuz5UTg+GBJrLA4DQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com (2603:10a6:102:1c7::19)
 by VI0PR04MB10391.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 06:38:49 +0000
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d]) by PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 06:38:49 +0000
From: hongxing.zhu@oss.nxp.com
To: frank.li@nxp.com,
	l.stach@pengutronix.de,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] PCI: imx6: Enable clocks before COLD reset on i.MX95
Date: Mon, 28 Dec 2026 14:42:09 +0800
Message-Id: <20261228064211.1087073-1-hongxing.zhu@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2PR01CA0198.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::7) To PAXPR04MB8096.eurprd04.prod.outlook.com
 (2603:10a6:102:1c7::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB8096:EE_|VI0PR04MB10391:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2befe6a9-0752-4462-9f0e-a6699497d366
request-id: 113003fe-5cda-41ae-b088-08df64ad3aa1
X-MS-Office365-Filtering-Correlation-Id: 113003fe-5cda-41ae-b088-08df64ad3aa1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|261223233116899003|19092799006|366016|23010399003|1800799024|11063799006|56012099006|6133799003|921020|18002099003|261028144727099003|261021123027099003|261022105027099003|261026121527099003|261022075727099003|261026140227099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: tw7ljfFC6tzEH5eTTtAJeNNOR8V2UiIT0Qfs6kx/gwHqKJVFdBMDb491k10ITcRmL2Oma6ky6jgBf6rh+V/GakNxOcLDgiFdfvjbjmtSDZYqYgbp3yW8jS3K+BMfXbKd9nT5eqJiogDTFDo14gMHMNx45UhEdk2ExekdbFbb55eo//LCJ4O+Jae+NzL/0Sm5NB//QOM6qtTRbqg/YiFWSQBoRpZlPvTu5eyA8xh6RMO3shejMcihYjY0X+U5/7Mf7YSiyqz7lTxINM/Q99pD3+LBtVgVcN5YajH8iIcqOTKzggPNnPxWFR53mFfDOqiSug1RVOvfDtYl3Q+TI5dAZgf6Uf6xco9UiFdzcLOkvsyArm8pvavOfBQhtAcCD8SsPgLZhG9wAy29lATuVbFhtq0H12Kw8gTKwR4ydrxHGhS2o7Kdir7zxCEyTDre3W84uCJtAMg4O7edKpFm/cdxRnQLL8odb3EYDt9JU/SP7wBSYc2DGpiHF8EK/pHDQea/TpfPySUfBamRUSWqEJtEjXLzamLiL/AcIYCJyIkLxeuRt1Ns6CIxMToq28s8nQXemIaLC2VSl90T2B981YEc13DYl6j6cbvYwHD+DtXe73fiZKWy70gvIoliuIW9lr0Bb2Qj9E59OEGCyFPLIRmdV+QcoNIjJlaGilKS9Watd6qgY8CVzeaFWEODiim6QtYJ1JePK2/zUi8dI3dM8elFPA==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(261223233116899003)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(6133799003)(921020)(18002099003)(261028144727099003)(261021123027099003)(261022105027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHpFaGR2VzlQN2VEbTIxZGxhUkZXRCsrd3dhRm90V3ZLdTAzWWwxbVpHNWdC?=
 =?utf-8?B?Q054NVdNRVVrSzhpTnBqcFNLdXVnajZldXk5Ulo4NWRZNHZqem9KSFpLbHQ1?=
 =?utf-8?B?emU1cHBIS0ZYTFdWTG9NdTVHc3JKUWNwc3dwaTh4K0QxaG9lM0IraUJCUEov?=
 =?utf-8?B?QlpId3IzN1lVYitUcGwxM3BoTVBpcm5uTjhCOExTM0NrYTVLbmVONDIwMVF0?=
 =?utf-8?B?WStXZ0hkOTIzKzB4NDR5UzFaS0N6cVQzM09aNjZxaG1OMzA5UFFuZ1U5bEE0?=
 =?utf-8?B?SHVQSmwzYksvSHl6Z21DTXl5QWlsRi9NRG5vQTRPOTlkQzM3S09rWkVnSmlo?=
 =?utf-8?B?VlJxV21DZUZzcFdRcW95dU9KTDl2K2RJS1IzUUJUSWJxd3pDTGhuWXhkNnZz?=
 =?utf-8?B?NHFZaUVZaEhCWkcxbGpnYmNRQWptT3BFck9jdlRmVjZMK3dMQXJUVVhMRnM5?=
 =?utf-8?B?V05QSE9QbU85NG5MNkJOMHo4UnVqS0ovTmlrRDFhblVRZUNTNDdoWkVnUHgy?=
 =?utf-8?B?YmxPaWxmLy9EM0NJNDVWOXBtci81VGxhbkdWWFA0OWlLb1ZIMGdsaDZiNVpn?=
 =?utf-8?B?ajViM2NXOXdlRlI3YnVtY2RJdXRpNldac1JvcXQrUmJSY1Z1S2h2eHBZeVor?=
 =?utf-8?B?UjMvcGUxQUdhdDhGOE4yVXE5a05UZzJRZERNSjlqRURSclFucHdJSFNHc2Fz?=
 =?utf-8?B?RU0vcFA1b3hpNy9helk1dDQyR21pUGx2U0J0Y3JGRHNRMVhRR0JMVHN2TFo3?=
 =?utf-8?B?ZlZvR1A5UW44NkYyTDdrQ0RrWnFMU2F2MVVtRkczVXFBdlloNTlTdk9tYWdV?=
 =?utf-8?B?Y3lOZFRQQkhnTW8yUUZPdWo5TmRwV0FVUWlsaE5RQzFXNHpMa0pMVWx6Q1FO?=
 =?utf-8?B?elByR1ZwZHRuN05OaFdzTWg2czQ2VTYxbTlqaVZWcnByUnczeUZhaXlxYlM0?=
 =?utf-8?B?UmkrdjFSSDBJRVdrTGNVaVRHVUFkZVNxNnVnblZZampYdGRianBkVmxjL2lN?=
 =?utf-8?B?S3BRV0N5S1doYkNueHV1U0xtaEtwM2JlZi80QVRZaFdONEJkK21oMUNPajJK?=
 =?utf-8?B?ZlBvMzZ3SGpzZWk2LzBrT1B5NHVUdDVxbmxzRFA5dk4zUCs4eVc4ZE9zc2o3?=
 =?utf-8?B?aS8ySjM1bkpya2tPbTlJb0JqWDNXbElEQVR1SVBINE9JZGxrNWRNYzRZNU5H?=
 =?utf-8?B?cS9lazFNRkQwTmpvQWdLNkZOc1UxVTJQajFtSy93WU5UOEg3NFVRZElaUlQr?=
 =?utf-8?B?Qkdrd1J2ZnVhSlpXekh2Y0ZXTVdlbHJqeUhvNjdOZ1dwVXF0VUhOWkNNN3Vm?=
 =?utf-8?B?bHE3cnNyaFlVMTIvZ2xtUk5TNUVTN3Z3ZlBkK3BaaXpTVHYxT0tSR3hEWTUx?=
 =?utf-8?B?NlY5eE1Bb3hPNTJ5U1NyRDI1YllyVHYwSDNOR2NLcHc1T0NsbVAvV2VpNTJu?=
 =?utf-8?B?Qi9MempKUVlqallhNTdjUDQxeUxCOUFiNlg2MUw5anF4WXc4d2Q0WXdZZUwv?=
 =?utf-8?B?WXk3ZitOb2hhSUo1YVZOckV0M0FRY2xFNkR2TUtKenJzWXE2V20rNTBneWxp?=
 =?utf-8?B?UjAwSENPVzVvektuY3J1S0xqNXQ1KzNBQ2g2UnFUT2dkSEZJWFJOM2hRQUd4?=
 =?utf-8?B?S1VTam9tdG1jQjZ2UWpHSXlRaTNZMzJLZ3lwNXJGZjRwYUhiYlVINi93UkJ3?=
 =?utf-8?B?NTgvNVhWdU05MTRGcngxSExmbWVGZUtlUmdBYk8ybHpMcHQ5OHpRZTgxeERt?=
 =?utf-8?B?YktIUjJKbEY4YmQwOHZiYWZGQVN0MjFRbWUrL3YrMGRwRjAxWCtWdHhBQm1i?=
 =?utf-8?B?eFQ3T082THJRKy9rT2NsQzF5YmJTZldNQmZFWU51b2k1VVJ0ZDlyRzlFRDRh?=
 =?utf-8?B?SytaS0FUd2t1SnNJdkxYeVVHcUZ0TjlUWGpBVDc5dHZweXdpRUs1T0pIdnhk?=
 =?utf-8?B?MUV5UnRlTk11dkFtaHNKQllVM0lnYllURjB5SWhUSEZsaDRFNEk0SmRNT20w?=
 =?utf-8?B?ZXY0MW5LbGhmQlNSaXZqbHV6SmNhaUozc0MyeUszRENoR2pITncvRHdLMElO?=
 =?utf-8?B?eUtWTkxWdFVPTmdnTkM4VEI3OFA1R3Z2NkFBRXg2NEN2VDFHVjQxbDM1R0VU?=
 =?utf-8?B?Q1N2dlNsdU1pRFlCWERvazIxRjJ1SnZZWFlKM2EzdjZtdUVvSGwxSm1iVks4?=
 =?utf-8?B?RWYxQUIybjB2dHF1NktyZUhnWXVnVzZDZTREZnRPRTB4UWFjdHN2WXFRNXFy?=
 =?utf-8?B?Mk9ia3RhTHhlTzgyWUdnWUxJM0dIbUd6cmJXWmRuN0thT0E4WGRZak1ISEo1?=
 =?utf-8?B?YkxBTzllbnM2YlRlZlRLWlhUSFZpTVZPQzBna3hhVU90UVQ2V0MyT3Z5cndw?=
 =?utf-8?Q?Wn4KTID09tA2OoIjsODCieZCCARaV9yKceHlf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 113003fe-5cda-41ae-b088-08df64ad3aa1
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8096.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 06:38:48.9456
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XIPmz+0y4JkabYrorvQkbMd5rHbS1zNmeZ/X8GJ0ydQbmle/s/OcReqwC++U2qM4QhbNiJ3zk44WOWYt20c74D2l00YzlHcZsiXJG1BYh+JuGFIHV6hsAIdd8hy0iiYq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10391
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_223857_177264_93F3DCBB 
X-CRM114-Status: UNSURE (   8.21  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The i.MX95 PCIe controller must have its reference clocks running
before the COLD reset is asserted and before the REF_USE_PAD bit is
configured (see the “PCIe initialization sequence” chapter of the
i.MX95 Reference Manual).

To comply with this hardware requirement for i.MX95 PCIe, decouple
clk_bulk_prepare_enable() from enable_ref_clk() and start the clocks
early while keeping ref_clk_en low until after COLD reset.

The first patch makes enable_ref_clk() a void API to simple error path
and paves the road for the second patch.
The second patch removes the code duplication in v3, and lets clock
enable and teardown logic stay centralized in imx_pcie_clk_enable() and
imx_pcie_clk_disable().

Changes in v4:
- Make enable_ref_clk() a void API.
- Regarding Sashiko' reivew in v3, remove the codes duplication, and let
  clock enable and teardown logic stay centralized in
  imx_pcie_clk_enable() and imx_pcie_clk_disable().
- I’ve removed Frank’s “Reviewed‑by” tag for now because the patch has
  changed quite a bit since his review. I’ll add it back later if Frank
  has no further concerns.

Changes in v3:
- Don't break the callback symmetry.
- To keep consistence and compatibility, remain the delay after
  enable_ref_clk().

Changes in v2:
Regarding Sashiko' review comments. 
- Add Fixes tag.
- For i.MX95 PCIe, decouple clk_bulk_prepare_enable() from
  enable_ref_clk(), start the clocks early while keeping ref_clk_en low
  until after COLD reset.

[PATCH v4 1/2] PCI: imx6: Make enable_ref_clk() a void API
[PATCH v4 2/2] PCI: imx6: Enable clocks before COLD reset on i.MX95

drivers/pci/controller/dwc/pci-imx6.c | 81 +++++++++++++++++++++++++++++++++++++++++++++------------------------------------
1 file changed, 45 insertions(+), 36 deletions(-)


