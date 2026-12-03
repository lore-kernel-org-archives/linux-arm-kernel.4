Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882B3606A339
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 05:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FyzXnO3A;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=b7Y9bfGa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kLa3GK6ueNAISkfOvOWb9nt7wSEhmlcG7+NmETMaJew=; b=FyzXnO3A3tXw/qHmLydf+Za/j0
	NC7oD4DZoeUCw7vveAJ2IkgdPlRdY8Mbk4yBwuCXQS8C4FL4CPl10v6LIYE/h8Ifna9iSs/mEAeTr
	L+bZ1q9xR7Svo/R3pGC4OAedvwhcBTqUAwa/mwTQtl/kGUPYDSPqRuS0U474gFyhvUipWrB1gUrak
	MeaWb9tH1vLXazpyHwnrDCMqE9piMbqtFydKkTX9Lp5fuUmHx+vTzQYng96FOq/qE/1gCwRtLjZll
	M8muKDdMoCiyIlTkF5ReDpf6HJzDbQB0SbfD02RUCyyMFl9084Qg3HmK8OgKopKboYmckIHyFkKWL
	ivkVukzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYz4N-0000000DYrk-34p4;
	Thu, 03 Dec 2026 05:09:23 +0000
Received: from mail-northcentralusazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c105::1] helo=CH1PR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYz4K-0000000DYr2-3p6A
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 05:09:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bvjJt8jEeCwWK+LYG2Gw8lD3wFoHGmdHxkkMsQ9/vj3XntKclO6aRWczu2HQK0BCD3iOS3off5EJTNUpDIrzCeVq+gpN6d31gRovU5C+CW43uZHnUpVkw92GlXqxAW/0WnU1M1LD+ZfIwEA1M0Tx461sbPWNEVngfN8VdM2cBRe7+lWTDi57yWRpa8xtMdaeNQQQurSd4kyPjHP01V4ZFAPtz/ySJ5kBOL6SC14yVKzTpTrAcZ4eKV8EKT9eQZ/GOxxoC/WtzzJ0jVP6NJS97fVIpOWT6/2skUuhW3JHF12LZj9fnP28X5oeRx2XUOSFZDdOqxYg3JjTaQPdQV6/Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kLa3GK6ueNAISkfOvOWb9nt7wSEhmlcG7+NmETMaJew=;
 b=Syc606GT7VdmDTEe822BEFUOSkWA1uQ8lEeXqXjZAY4Nm3skVBiTYVZn8Ibb85+F+4KgIc95kQj/rE0XGz0ZKp82DXNB4w5yGZ34boi5/bhcOX8CFe8JjjhPPcMWVqdrJFHcHoGUGL9wEanJ1JNaS11j3btK7ZAHgYKaMyuIO+04LjWNQQlumoYJ6dKCaK3vnEL3w+5Xrqne+p8gyH3SYMjBGROvt/Bbfhn8DyB5MAc/cv9JZZEML6NduczxRMG1VFojuwSJaGiYBcEt7M8dAdgbwWdLjaVBITawcs/SoKtwx0SklnkEESE/7Y9i2+qqpn30/hfM7odLX0XOy+jzyw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kLa3GK6ueNAISkfOvOWb9nt7wSEhmlcG7+NmETMaJew=;
 b=b7Y9bfGa62C1bdbHgaZr6RXtszOpPNmg8szyhPu9x13tn6YhZoUP6hbq22rR4P8Q2MlsJ4sZtaCIJFTEznp9RLdie+WXOPoHDvPwXHZPoZCd5v53bMuRY+Bluk1pNV0wuxKAFvAASd/dAB9oJxCl9Lqm/t9D7DvNy2uaYcLJ8bMHpaAiKzuSm31D9GHoZQAjUopi564/SkasD607yJEeUal2YcFHSszJGzo+jWNVcTvcvOrxzqIcF9nnpSGuz/n0zNKjqYtD8yZ5Rigma2i368/yJESutB8Q52srNE1vD2u3juxVbc4Zk1PYhWxC59oNmPnFWv4xAajHo/rO+b5xHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB6964.namprd03.prod.outlook.com (2603:10b6:a03:432::18)
 by IA3PR03MB7620.namprd03.prod.outlook.com (2603:10b6:208:50d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 05:09:13 +0000
Received: from SJ0PR03MB6964.namprd03.prod.outlook.com
 ([fe80::b965:bfa8:58fb:e775]) by SJ0PR03MB6964.namprd03.prod.outlook.com
 ([fe80::b965:bfa8:58fb:e775%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 05:09:12 +0000
From: muhammad.nazim.amirul.nazle.asmade@altera.com
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dinh Nguyen <dinguyen@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 0/2] net: stmmac: dwmac-socfpga: Add Agilex5 TSN GMAC support
Date: Wed,  2 Dec 2026 21:08:58 -0800
Message-ID: <20261203050900.32211-1-muhammad.nazim.amirul.nazle.asmade@altera.com>
X-Mailer: git-send-email 2.43.7
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR16CA0002.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::20) To SJ0PR03MB6964.namprd03.prod.outlook.com
 (2603:10b6:a03:432::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB6964:EE_|IA3PR03MB7620:EE_
X-MS-Office365-Filtering-Correlation-Id: d4c3e175-c49b-4294-7dd2-08df50fb91d0
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|55112099003|56012099006|261022105027099003|11063799006|10067099003|261022113327099003|261026140227099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: jZJkhmhAZuDf9z/5I792vRwHbyYfA3MiiVSEZU0KKQqUGJ46z6Fovvd0SKd2rbxVvWHBw9CGXAa7q/t891TUd87uf9AKKNqE3aHAW3+j1rEEpxtHTLiXSSLRhIhdlMCwXlLLM7wT+emWmkZrIGcoHyESw+GJ6PpdwdRdcTQNnUIauS668/jJJWbwUAeQM/GYdv0Egyd737i//wxW6N72rExATvMWF0FQHdtlx+Np6yWEZ1OKj0WJwfT4k1uNu1CI5EglkKawFow5VimJMv1yFd/+p4QjEmLYbogu+3Cwuw0KDFsdX7q80Hb43zopUVJBTgd3ozYIZVj9shY5nD5RqGAU3osb1URKnYkaL4xlwl94OuHp0P33rHfrK9kWgqY8Qk3+po/ezcas6TnOjqLKVopfNvGiS5dPfk2UO0rAXaDvKGcURRLKcEx/Zz0oiGrhAm/0OJCsxZfnMwxbos5GakqPf2PIOEXQBxjsFex3VQO+sAp+135tJfK+o0A3kDZHbhwAZNwcFAOxrXxT5NRLyN12gRHoZ2NEI2mUmTw3JNwF22h4GKPnNe7MRBEUb6+YmdavWYzL3WwIgSH+DfTDhocJe8q8DOBmpeUp7f2zwALtf9pMg9QkFKlkVC4mmXo0
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB6964.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(55112099003)(56012099006)(261022105027099003)(11063799006)(10067099003)(261022113327099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qAhFRhq/A6scneSbyWnqOAbAbxU1mi/JMqw1MLEhmPIuE/xpK4/3QaWALt5+?=
 =?us-ascii?Q?8ZNQpqfb+bjN3pcWAAMBf+cHkMM44muJODxliZpPPlgnsX03/QKZDZ3LIKHr?=
 =?us-ascii?Q?JNRg6+eTECUDYLbJ70KyIsy6qmWoVHKqAHSKOJjpZk47usqIa3QRFcQgFyDT?=
 =?us-ascii?Q?1eLl2EnOTTJ/b5K7nCgRD6DQ3S9O2omZwl+yVg3qdPWfmw9a8nXgER6YSfoJ?=
 =?us-ascii?Q?ABz3ORW0ZLJDe112jIyObbjGohn7V/ZrahFpoBbDkgbYs/0Uj2fcQoYAy/kA?=
 =?us-ascii?Q?lnojbYY5h3fHceTsYw6Guin9DzWiemTwhoPhikM2r47859JinJtT2jN+iVNK?=
 =?us-ascii?Q?0jtdR4tABCHuC8HcA2Y06Mf/aAMzG5Veucdd6Fi+gurE0v8Fz7hdY4ygT7bB?=
 =?us-ascii?Q?pd5lzrqar/C+GzSpiN8Zz3/Q8Ovkzl0kHaqucPpz0m3Ng4P11CQ8Oo2Wtyz7?=
 =?us-ascii?Q?cE2WM5f0JuNBT+K5UC5AFx5fGpDKRVvWDZ6mN6fqUvIVjNl+xFsgHAV1/CCR?=
 =?us-ascii?Q?cOTzzg8iDyoIDoYH9Ccb0Vq/8mwXjmiBYSNEaRLsnfBJBOEgEY3nHDycxKME?=
 =?us-ascii?Q?cJpuEmTp0A1/1tIB30LNq5P1+PLRXHIuyiWmjK4C9qR8yYl/Y3lpTIpbz+6p?=
 =?us-ascii?Q?0FwIQtz/hQ7af2AsQGuMruOIkeuilw5B8yF8snj6CghehcjVlhh7Fmz7tX7g?=
 =?us-ascii?Q?uAvRy0GdL+ILssmeCUfYenpBefqdTLbG0l5O9iLDJnpGHtPCfL27vx48FKSP?=
 =?us-ascii?Q?0PxIl9LtzFcRkv58v0GxKC1bBBeAGg8tqR6XI3oVWkre3odrtGSPnRCemSZ5?=
 =?us-ascii?Q?yDB1zNk2ix7NBd22fEyVxv4Tj4xKsPT46kFuvMekFdic5imfUVx9tWtg0dnt?=
 =?us-ascii?Q?7jZRmOwPBYaW8FafhBFBp62qaiu99XDxznJm3ebdZ9DlcUU/Y4Yd4Acaap9Q?=
 =?us-ascii?Q?XCmrT3S5CfsjLhtVQZxV2TgNTdX58Eg7Lpg4Xojwl/DYdUO6NdtgMiH/MC8p?=
 =?us-ascii?Q?oomEp83CzJ+R672x3y7pH9iYv9AoCdjDvVeQL2gZsBAUZBL/X//oNKyOKYK9?=
 =?us-ascii?Q?f5pzKl/cUYi81DjL3XhgVmNb5euf/J5eOivq/iZqu2Uo91HiCVjTdePrU6Hs?=
 =?us-ascii?Q?3JxBh1Mi7Jv6paBbF0jdAbBX3WOc+GwDuo5v5HvFpB9DNikOvWzDieMCENi9?=
 =?us-ascii?Q?nfOBgpit+LMk4HAc8wWsNcHnPT+agbeT4/J2k6u/sNhmuduo8nI/YCfkVshz?=
 =?us-ascii?Q?Yc2zNyZZZMbmD3+eOQZzhtJUTaSsC45GmDqUAmxVQvhaNqxh+45qj/zcM2GZ?=
 =?us-ascii?Q?4kqdt/LZg5rrexULVhX7gWreKN3NpikgryIFgXmsUSnt8ctjhsAXzfOElliC?=
 =?us-ascii?Q?YEJcJzCHuLTLBIcQ5sclWUllxrI5o6+aqUiwkvf3N7h+V4YXUJce5ZHmxKNW?=
 =?us-ascii?Q?2U7gnrvV38j0qFXCxgs3ZkLzWvEfRUSPqK3sfja8ncU9B5QqhMhQD41KVILX?=
 =?us-ascii?Q?ZGZARbVoBK87Yxy3pCXYRxwPPT4hD3/a39TBSKm4XCu1ZSnMDtvmijAadsZy?=
 =?us-ascii?Q?l3vRwvHDyt1ecTK8Rt2VNAsjmQLVlHviVmMzc848O9k3FcFt0gJ1ytRjj2UC?=
 =?us-ascii?Q?RX/lin2YkhvCO26j07I8/mZSJJzeeF/i5Nf9Cc4iTRGWZTYA9xcE989sHqEl?=
 =?us-ascii?Q?yyGfBIjjYyQt3DlizF4GCfUp9cB39mkFh0d+d+/pI2qY3jYLQ0pgTbR1XybY?=
 =?us-ascii?Q?in1t/5kabCXcEpgv/D/pWKDaWvNRTgIUiueyD56n43lKrZDGJDwsnZvwlt1W?=
X-MS-Exchange-AntiSpam-MessageData-1: SrPxmtq9p7Ra1w==
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4c3e175-c49b-4294-7dd2-08df50fb91d0
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB6964.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 05:09:12.6944
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1c5P94/igy7LHpc5AvCBvKZuDhobd12gXV8Nl/OqVIrLJ5c4Q3naLMW+41RmX5gr8t1mDJ/PTGpNCZa2aWUhk6Hq7OSIjiLZWosUm6bacfTxuyIClyVArIQJmD4XAEgmkW5aY4dILIfDNVqPkH/yyg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR03MB7620
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_210920_995122_297CD0EE 
X-CRM114-Status: GOOD (  12.18  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>

This series adds support for the gmac1 TSN port on the Intel SoCFPGA
Agilex5 SoCDK TSN Config2 board.

The TSN port (gmac1) connects to its PHY through a GMII-to-RGMII converter
implemented as FPGA soft IP. The converter presents GMII to the MAC and
adds both RGMII TX/RX delays, so the MAC interface selector must be set to
GMII and "rgmii-id" is the only valid RGMII phy-mode for this port.

Patch 1 documents the altr,socfpga-stmmac-agilex5-tsn compatible. Patch 2
adds dedicated match .data ops for the required interface setup.

The board-level binding and DTS patches will be sent separately to the
SoCFPGA tree.

v3:
  - Patch 2: address the netdev AI review forwarded by Jakub Kicinski [1].
    Only apply the converter setup for RGMII phy-modes, use
    has_internal_tx_delay/has_internal_rx_delay so that RGMII modes
    other than "rgmii-id" are rejected at probe time, and rename
    socfpga_get_plat_phymode() to socfpga_get_mac_interface().
  - Patch 1: add Reviewed-by from Rob Herring.
  - Rebase on current net-next.

v2: https://lore.kernel.org/all/20261104040320.18077-1-muhammad.nazim.amirul.nazle.asmade@altera.com/
  - Extend the interrupt/interrupt-names/dma-coherent allOf conditional in
    the net binding to match altr,socfpga-stmmac-agilex5-tsn, per Jakub
    Kicinski / the netdev review bot [2].

These two patches were previously posted as patches 3 and 4 of the
"Add Agilex5 SoCDK TSN Config2 board support" series (up to v6), then
reposted as a standalone net-next series per Jakub Kicinski's request.
History from the board series:

v6:
  - Put altr,socfpga-stmmac-agilex5-tsn in the same compatible enum as
    altr,socfpga-stmmac-agilex5 in the net binding, per Krzysztof Kozlowski.

v5:
  - Replace of_device_is_compatible() probe check with dedicated
    socfpga_agilex5_tsn_gmac_ops via match .data, per Krzysztof Kozlowski
    and Dinh Nguyen.
  - Drop altr,socfpga-stmmac-agilex5 fallback from the TSN compatible list
    and rewrite the net binding commit message to explain the hardware
    difference, per Krzysztof Kozlowski.

v4:
  - Add Reviewed-by from Andrew Lunn on the driver patch.

v2 (board series):
  - Replace mac-mode DT property with compatible string-based detection per
    Andrew Lunn's feedback.
  - Use phy-mode = "rgmii-id" to correctly reflect MAC-side delay handling.
  - Rename compatible string to altr,socfpga-stmmac-agilex5-tsn for
    consistency with existing altr,socfpga-stmmac-* compatibles.
  - Add DT binding documentation for new net compatible string (new patch).

[1] https://lore.kernel.org/all/20261110200844.2190972-1-kuba@kernel.org/
[2] https://lore.kernel.org/all/20260928184340.51da489c@kernel.org/

Nazim Amirul (2):
  dt-bindings: net: altr,socfpga-stmmac: Add
    altr,socfpga-stmmac-agilex5-tsn compatible
  net: stmmac: dwmac-socfpga: Add support for Agilex5 TSN GMAC with FPGA
    converter

 .../bindings/net/altr,socfpga-stmmac.yaml     |  9 +++-
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 49 ++++++++++++++-----
 2 files changed, 45 insertions(+), 13 deletions(-)

-- 
2.43.7


