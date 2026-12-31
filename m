Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE02606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 03:54:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dQqYfwPx;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=N5b4rqdY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RlI5byz3Zg4m8+p0QQaFSy0NJry10GTdbUN82SAAkGg=; b=dQqYfwPxhRrho4xqpZpvgOfNqn
	ISl9jWnVDtcDlmwHzXk9sEMMj6QLrjlM4p5TO56OAI2M6e62pW2QSIxVcJrRgdOiV2EJO68XoAN+1
	j3m87cQ5ZH+FckJtKIeToK0jpozxij5pkpvIYdGZzHpaIpJPX+Funuv8BDoCnaNsglhAY26Nl+Xjk
	n9WSKouZ4KmVdM2nDJ7dXL/4viHZkX8PGfhxtJQeoYrH9O65efiINRamqcaPoXrmPuVOsMUsoPmQo
	2YsUb27OMUXUOJy1h3FSwZ2z+QpWax/xWtQYq66LAkLYlBie0sCrVL1VGOyeNPDnmlOpl/f97yaCf
	kL9kYXoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7F6-00000006qOc-3OgF;
	Thu, 31 Dec 2026 03:54:20 +0000
Received: from mail-westeuropeazon11013041.outbound.protection.outlook.com ([52.101.72.41] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj7Ew-00000006qMy-0C8h
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 03:54:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ycVylZmetzmcygJyNnucrNwHaP8OgG53QbN5z4IGs+dpsXS4m6DYKpne/M05JYRKd53ox+w2Y5LeK+zIK0xYcv6CXUOSvR352IwDMGBduS0J2NQCkx2Z968bDoGKDW3BTj9gid/29FPRf1B3sQD/vk57Al47QnbcVNd+ytp/zQoNX5ZgRpGO/2hK8qfwT2mXK164qYaxlDqqaLY/4eWmfiPR258jxvyHj9IpoJcpk1kCu3U9/MCJfqaiAWsFLuOrmauHOw5DdZM1nYgqQV3wRpB4OQGtKirusZPUgDj1M5cALzvoC1zm+yTusQxVORguYkFmXohBrYEsS4k1Igv7KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RlI5byz3Zg4m8+p0QQaFSy0NJry10GTdbUN82SAAkGg=;
 b=tRwvsjCIUCARRO4JqzXPmrcA0UlooTANTNMNytSuiaf1DmrQh28QZWiTC03EndKVnHxoaoprdBXLT/Z0I2pmVP4EekiUoAvpJ/wUM1viWSinBJ+dQneYvGLRabmywX5JeulcY/0Gf8N9NPJhMAjGt//vpeyn5hdrKd3UjD+AvHCKr17VjtDHPS41x2F3seJ+1gm59Aaxb8f3tunoSg3R8hVJX6N45ARTOQU1wSpZq/JwaxAoAkInCdg62+F2TGC818pOk1+nDAvgdxudYFGRB+ZDYWrswDhWpcGJ/NvnFccTznmEWAid0NSDLGUkHxolex2ke8maaoBNRI/I8Q9HyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RlI5byz3Zg4m8+p0QQaFSy0NJry10GTdbUN82SAAkGg=;
 b=N5b4rqdY5O2oH9HjaIPUs+nYFdHJxP+S4yA9jgZZIMywKTRPzwPkqkyq7r96ZQHfKyhu2oYd0CdeQ5GPc3exjLtI7z7z3S82QmU2lqg9DwIw8etqOB7nnUwGFG91KQmwcBTNAr/qDKulr4d3twvwZuX+TlszHEK4V2w83RnMaZA=
Received: from DU7P191CA0001.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:54e::20)
 by PAXPR06MB7709.eurprd06.prod.outlook.com (2603:10a6:102:12f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 03:54:03 +0000
Received: from DB1PEPF000509EF.eurprd03.prod.outlook.com
 (2603:10a6:10:54e:cafe::3a) by DU7P191CA0001.outlook.office365.com
 (2603:10a6:10:54e::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.9 via Frontend Transport; Thu, 31
 Dec 2026 03:54:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 DB1PEPF000509EF.mail.protection.outlook.com (10.167.242.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Thu, 31 Dec 2026 03:54:02 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Thu, 31 Dec 2026 04:53:59 +0100
From: Johannes Schneider <johannes.schneider@leica-geosystems.com>
To: Ding Hui <dinghui1111@163.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghui@lixiang.com,
	xiasanbo@lixiang.com,
	yangchen11@lixiang.com,
	liuxuanjun@lixiang.com,
	fujiahui@lixiang.com,
	zhoujing3@lixiang.com
Subject: Re: [PATCH net v8 3/4] net: stmmac: restore RX descriptor buffer addresses on resume
Date: Thu, 31 Dec 2026 03:53:59 +0000
Message-ID: <20261231035359.2680496-1-johannes.schneider@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <52672e4d879760b1434a92e12f3c7d5b2287e086.1795096430.git.dinghui@lixiang.com>
References: <52672e4d879760b1434a92e12f3c7d5b2287e086.1795096430.git.dinghui@lixiang.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-OriginalArrivalTime: 31 Dec 2026 03:53:59.0978 (UTC) FILETIME=[9158A0A0:01DD98DA]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509EF:EE_|PAXPR06MB7709:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: d890b377-9dbb-40ed-fec1-08df66f1b528
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|36860700016|23010399003|376014|261223233116899003|82310400026|1800799024|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info: jGx5liffGNILe58SCuFuu0sLe0m9+j/sxlj3SYjLOCiy+1ZYCimKqAE239J2Wc+vxgyE/9tGpL42aCJVsaNrAoo/AcSgJGzsgHvCHhkb/9KlQJJfdS/7CHb1JlkIN/aQpif3Cc4Bhe5k9SXUxeI57YYka3jfeY6Gpi45y+BIAcmvqlpu++jWGYK0ylxgfMj1Tr/89sPXjqQ+yuYX1OIQH4zlAYyPLGJrDkdm8sMc2qxJLeRb9II7dfuJOIrw2mCwGlbO04OZUP/BAIsRdO2yXxmpZspFrCxlgCRLEvE7ZMN39jNPrZ5DqSPT7YDCf1cDVYDUdWulhtghvbMlLYcyHNQ+3gRVQgk8PjpchXgPAA5yEA+pN1Knsc4dq/YNuSI5u8UJxsra73m7bvXEgC9EwNgIARGWEYrOlQXVa9p6UAa243iyXRVdv838i3Uq/NiAQUV5KD/mZvJ5x99tZK4fj5t83mnALfYn5LYqogExDOPFt7VDqthTTwW/nAfkSNjHd9o0GsbEPLCrKv7NRgQgfw6ixVtgw5rIoawtRobP3AM6KKcKKg7TpsUKJ9L8VTeuyJzFpcxPVPVCDg7t/HPDWz0EBV/oYqNDFgLcnNiEZ/qwbQFx2J5yB75BInyY84AZjiMJEHsrsPglQYyoMjZeOhd1kHTF59xWr+TLTI1y9QpPee30chAaMDY/3S1nIot9EnWHR/vBLcWJjwyV8JsUIg==
X-Forefront-Antispam-Report: CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(376014)(261223233116899003)(82310400026)(1800799024)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1kGBj1wh3nrZth+3janSCFnHo9KsumG4E29AAYK+SvT5sUnJeEPCSfZXzQfHMeAu9yo0hQr438cc+q5PFk6LnkrLD9lV7s7G/A2fD64vTZSrRCiAh4nTxHaLPRQcDuM/eVpEx88L6yIb8/HDne2CuBO67lq0MHFs3Yzren4Rblsxjf1UJgeKSH+wBn0B8OoS7QvHWHZSIZA+jWH5rd9KE4oBLvWqnUxBMGn+XWCk/c0MUvruTAmHGcPdvRRGQu2BQwiJxU/E85diYnTtXHtQg0PE615OV8jtDN8Xs+5GAU33GSFmcAzhiPuS0zWOaQ4YnFzOMSbl/f62ltT16OoVmPq0MPaYbDHVG/F2IwRpoRhWIpXMZCDGtwkuQKDM1DECeiXkCgOOd/xCTTThL8C/jKsKd3xe662//yVKBcbltYRZqYGZTFzAkQVgyQq8RX7G
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 03:54:02.1777
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d890b377-9dbb-40ed-fec1-08df66f1b528
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509EF.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR06MB7709
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_195410_089792_F98AB9B2 
X-CRM114-Status: GOOD (  12.90  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ding Hui,

I tested patches 1-3 on an i.MX8MP board (dwmac-imx, RMII, DP83826 PHY,
100 Mbit/s, no XSK), backported to v7.3.9. 1/4 and 2/4 applied as posted,
the refill-loop hunks of 3/4 needed manual placement.

Normal path, all passed:
- 30 suspend-to-RAM cycles with ~20k packets/s unicast RX running across
  every suspend and resume
- 10 hibernation cycles
- 40 further suspend-to-RAM cycles
- no bus error, no RX stall, link back after every resume

Without any RX address restore the same board fails, at a rate that
depends on the RX load during suspend:
- ~20k packets/s:  3 of 30 suspend-to-RAM cycles
- ~140k packets/s (64-byte frames, 100 Mbit/s line rate): 6 of 20
With the series (plus the one-line change below) at ~140k packets/s:
0 of 20.

It does not show as a fatal bus error here, which supports the review
remark that the commit message frames the bug too narrowly. No DMA
error interrupt is logged; shortly after link-up on resume an unrelated
allocation oopses, 13 of 14 times at the same place:

  Unable to handle kernel paging request at virtual address ffff8000811f6ed0
  Internal error: Oops: 0000000096000047 [#1] SMP
  pc : queued_spin_lock_slowpath+0x418
  lr : _raw_spin_lock_irqsave+0x74
    refill_objects
    __pcs_replace_empty_main
    __kmalloc_noprof
    usb_alloc_urb
    usb_control_msg
    hub_ext_port_status

That is consistent with RX DMA writing through descriptors that hold
write-back status in place of buffer addresses, i.e. memory corruption
on a platform where the stray address happens to be writable.

For patches 1-3, with the caveat about the backport:
Tested-by: Johannes Schneider <johannes.schneider@leica-geosystems.com>  # i.MX8MP

Failure path of 3/4:

The Sashiko review of this patch asked whether NAPI stays disabled when
stmmac_resume_descriptors() fails. It does, and the close hangs as
predicted there. I forced it to return -ENOMEM once (a debug module
parameter, nothing else changed) and suspended to RAM.

1. Resume returns -12 as intended ("PM: failed to resume: error -12").

2. The next "ip link set <if> down" never returns, and holds rtnl:

     napi_disable_locked+0x128/0x180
     napi_disable+0x30/0x60
     __stmmac_disable_all_queues+0xac/0x108 [stmmac]
     __stmmac_release+0x70/0x278 [stmmac]
     stmmac_release+0x48/0xa0 [stmmac]
     __dev_close_many+0xc8/0x200
     __dev_change_flags+0xbc/0x1f0

   NetworkManager and a kworker then hang on rtnl behind it; the
   interface needs a reboot.

   This makes the close return (tested, one fault cycle):

     error_unlock:
     	stmmac_legacy_serdes_power_down(priv);
    +	stmmac_enable_all_queues(priv);
     	mutex_unlock(&priv->lock);

3. The close also warns, with and without the change above:

     called from state HALTED
     WARNING: drivers/net/phy/phy.c:1670 at phy_stop+0x128/0x188
       phy_stop
       phylink_stop
       __stmmac_release
       stmmac_release

   phylink_suspend() stopped the PHY and phylink_resume() was skipped.

4. With the device left detached, "ip link set <if> up" fails with
   -ENODEV after the close. A transient allocation failure at resume
   takes the interface away until the driver is rebound.

Questions:
1. Should error_unlock re-enable NAPI as above, or should the failure
   path close the device (dev_close()) so that nothing is left half
   suspended?
2. Is the permanent detach in 4. intended? Re-attaching and refilling at
   the next open would let the interface recover.

I can test a v9 on this board, including the forced failure.

Prepared with help from an LLM-based assistant.

Best regards,
Johannes

