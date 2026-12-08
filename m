Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D27E606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 02:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KvZsZcIv;
	dkim=pass (2048-bit key, unprotected) header.d=axiado.com header.i=@axiado.com header.a=rsa-sha256 header.s=selector1 header.b=ZvwtImDl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=F+QbkMbzWwEy5xfktaTXkAmMRlrXUStW1ztR2pzWQvI=; b=KvZsZcIv8DHaKysc3KEciFP7Br
	qAuP2RPOXRiMxmHU0JryLo+zrsFrq3k2vUk9u1B78Agd1nfjyF+z0O3BHyNTuB/Bn+zzDXnm3PzLA
	RA/tHKwMgRfLHWvsJyhFTml5hEdq2J+qhY6xnmdyCexeG/YcJFTGzPVhnznwgQE+m9HTg7DPl96nr
	9uxK0T6+R5RzacU2F1otM4Z3GO8akY4t/dlrHg4VZixMqflM4jVWC2ihGUmryS9ExtHLnwqDeWzq9
	fvM5nzLfec/+S5WQow74nKIUQFMyCW/a2dAPQc3X5h4iHJAW545kVIHzFmRnxxJ00QU/OoMWaDTFo
	BO/p6X4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xakfJ-00000007xIl-1EZi;
	Tue, 08 Dec 2026 02:10:49 +0000
Received: from mail-eastus2azon11020092.outbound.protection.outlook.com ([52.101.56.92] helo=BN1PR04CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xakfG-00000007xIO-0yls
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 02:10:47 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q+OGC/Dzf9/v69MfEYT7S5RUWqxafuTwscLjZKBibvT14XOt0FH8zzPBhfvf3aplsraTGik0+z12Qd8231GR+nfbeRp0LXfK5aKMCx2Od/+j1IPr/0CvtiEv/WrhGGdtkaxwGt4GgjhuJFgzDFcSNcLsrov/7GBYGJ++fGQHDRgxpGgJwcopQyl0py62WrAHDbuoFosSzeRdXewhSX1o6XMs+19oX7Si4Onz9prgu0OTYlGmS8b4jV1I7IEVtphD7nTsA5ezAdiE475+d8EzUZWMEFMFdo08UUVCPJBfGF072aruxMySvqknyjsEdDxtSjJyk+l6kY6oD4lAX3dWbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F+QbkMbzWwEy5xfktaTXkAmMRlrXUStW1ztR2pzWQvI=;
 b=sfa2Btkru6w0kOOPbnqg3Me3xkcsjwbcMqAd0EaeyvhZBWtlcM3MOItl/X9EKTeqZOKNRWyQKEI/jZljLn7BlFjrxrcrlGdOiu0RZerHJwkVu2Vc13bGCS1XJyqrIFCQtmxSRL00Gx/U44wvkNfvaHqqqkdOn3KQNOM3wsoiNnBVuHZer/1W09qK5lHsv17c3n4XPc6M9VKQVZLKrWdYwYoKbNzZcFRKGaanGHQEooQh3KJ01SINRsO2C9/zupnmnU4y4Kw5SalPlGbTZwMFxMM/QuYL9rpgi+RAmHv+G2NhpiqABgKPeF78tC4y8Zs1hhlSUQmD7+D+1H0hRIfkfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 64.62.143.114) smtp.rcpttodomain=amd.com smtp.mailfrom=axiado.com; dmarc=none
 action=none header.from=axiado.com; dkim=none (message not signed); arc=none
 (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axiado.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F+QbkMbzWwEy5xfktaTXkAmMRlrXUStW1ztR2pzWQvI=;
 b=ZvwtImDlBBSCVB8v2O3jzHRbuh18kwyqpGgQ0iIMtGd26axhcWn7JTfPbKLwT2ldL4qXuIOyRuLAzzBpxgruiefsxs/q+lTzjEbED2vWsRgFgiSAuRab9IGNXE+TzSiP95sm7vIBIgwUI2nOEVsm95S0Jw6xfSaSe+djWqDIpzomqnKrtJve7GpTlSv2IJLeWKgMjzPjfotevT6qmLEISGsYD8qOV5qaK/1PaMFefjJXZjKQZPWQmgGbEN4H/q/SbhkIZgNw2fVBqvT1NtYlLWn0jeMPyN05jgQrAMONpgsHdvHFljmFOJa5/++uBTPSxwy6Ef+bblrLHNlJiG/J/w==
Received: from BLAPR03CA0133.namprd03.prod.outlook.com (2603:10b6:208:32e::18)
 by CH3PR18MB5570.namprd18.prod.outlook.com (2603:10b6:610:1a4::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 8 Dec
 2026 02:10:38 +0000
Received: from IA0PEPF00000042.namprd04.prod.outlook.com
 (2603:10b6:208:32e:cafe::c) by BLAPR03CA0133.outlook.office365.com
 (2603:10b6:208:32e::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 8
 Dec 2026 02:10:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 64.62.143.114) smtp.mailfrom=axiado.com; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axiado.com;
Received-SPF: Fail (protection.outlook.com: domain of axiado.com does not
 designate 64.62.143.114 as permitted sender) receiver=protection.outlook.com;
 client-ip=64.62.143.114; helo=smtp.corp.axiado.com;
Received: from smtp.corp.axiado.com (64.62.143.114) by
 IA0PEPF00000042.mail.protection.outlook.com (10.167.249.164) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 02:10:37 +0000
Received: from axz-uw1-build-vm02.corp.axiado.com (unknown [10.14.1.22])
	by smtp.corp.axiado.com (Postfix) with ESMTPS id B1B3F4186B52;
	Mon,  7 Dec 2026 18:10:36 -0800 (PST)
From: Swark Yang <syang@axiado.com>
Date: Mon, 07 Dec 2026 18:10:31 -0800
Subject: [PATCH] i2c: cadence: Preserve control register settings when
 clearing slave FIFO
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-cadence-slave-fifo-fix-v1-1-6b111a1cc8b6@axiado.com>
X-B4-Tracking: v=1; b=H4sIABZnF2sC/x2MQQrDMAwEvxJ0riC2wYd8pfTgKqtEEOxiQyiE/
 L2il4EZ2L1ooBsGLdNFHacNa9UlPCaSvdQNbKs7xTnmEOfEUlZUAY+jnGA1bY4vp3fRJArRnMn
 Hnw7P/+Pn675/gLUJKWgAAAA=
X-Change-ID: 20261203-cadence-slave-fifo-fix-3baf3cfecf66
To: Michal Simek <michal.simek@amd.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Wolfram Sang <wsa@kernel.org>, Chirag Parekh <chirag.parekh@xilinx.com>, 
 Radu Pirea <radu_nicolae.pirea@upb.ro>
Cc: linux-arm-kernel@lists.infradead.org, linux-i2c@vger.kernel.org, 
 openbmc@lists.ozlabs.org, Swark Yang <syang@axiado.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1840; i=syang@axiado.com;
 h=from:subject:message-id; bh=e7K2y+JAm2Jxf2PF18Dd3ZHJiATf96gGaHeE4rHuCUM=;
 b=owGbwMvMwCHWlWK8+EozbyzjabUkhmzxdJnQM4l3m0/397Zy2YuGXZt964P9ZdG2lVX354Swr
 Wd6kODTUcrCIMbBICumyPJV51v+yVzte517V5bCzGFlAhnCwMUpABNR7WRkePhW4Ej0DrNrxxbf
 yOCX+x++letczdS3vlIlfAt23riyZTPDX9nbiaW75iw2kcvcbC1rJRzmru93/MuWLddVNnR1HJ/
 /nwkA
X-Developer-Key: i=syang@axiado.com; a=openpgp;
 fpr=F52CF66FC96D2BDE89BDA9758A6433A3D4830D5D
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PEPF00000042:EE_|CH3PR18MB5570:EE_
X-MS-Office365-Filtering-Correlation-Id: add99273-e5a6-484f-e4ef-08df54d07372
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|261009223027099003|261009221227099003|18002099003|261102123227099003|10067099003|56012099006|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: qnkurI9UirPyqvQub5EajNec+vixVW9d5VSpHIdyUCATEwfRKpA8Z1dX231Fm8Ytd5Zv8zky9bx4+jd6A2VNZieVa0zdDPcqVyyHtuCqI8lspgDCN/PlEeCpWdgeNxBiKMJkVeVrLIXof0LftoEPpf3xG/m3O77J7xdy8Qr/wEPKKYABiyjsM/n+Sim2dWAg/duvObaOllBUAnx40s56AfhBos1j7QV59Rm4MIxjkrWsK0y7lUu8F0c5sKrD74hQpe0uTErUOKM2GBEdWg0wganlREFNef7Ogcloyk7RU8GCyNNrxhVhh48+nLswAgF10yu9Ip2c7mesphCVNBR+0SpGc5ud7seWwn3VNGZRG+BloTthlK+Rd7ZNLCd5f8LLA6jK6pw97etWXx/+uOSgjTn0SB18pjz5Tn5DSqnm3a8N3EAxpCd5kz6sONKBv/otmLtSA4IqLS0sul9asKRqOyaUski/fUxrJRIpRcQMnft6LWnO5X17TD7g3LFML11eMhBqRQ0lnPIyCPprHQ8dw4BB6MsTm3VDOVfC2F8zzeW6PUYUPQwYWr3XqlvoRPjku6SLxOB4X+JWw4o71nGdcIKJSk+LdFMPa7p7lCB/IIr+08Z6DADKiX2Xcx8CmxTdlqAlmALjVzBnOpLWj5LO36wfM68xdLr2ngLIh6pNN/HPddIcoLCcSG0fvSgi8AP2
X-Forefront-Antispam-Report: CIP:64.62.143.114;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:smtp.corp.axiado.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(261009223027099003)(261009221227099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: kXN4+EzEfJCUhOLkYuN1hYWdMM2U6PWtmNS0uA8yDS4ZBN5QAqQCu8a69BKAYTmOmETpDON8kFzStjnctHMUSTZNEI/sqbifdPHMv+fqfRc+9AY27w7WYPcaC0ggYsAreCclijcCnMZvMbIoogfulrTiZeBzwPAP3ouy6FbDvFjpoPKw24QIYlegzlgLXijQtsdPJcBuurLTStHmPmoKP0TFhjUW86fN/NtWZI+WQjaPuUudL6gYTh502poVhscqBkOdTSqC17WJO20vL+jkmB5Bu3HTPIPuPMjgfiONGCuSik7DhT1biTwsd14c69k6ncsV/I8UkFNAGlXwhFlnDiLgrE1j0M/nXz2cYN/yo3VWQHOF0SkR+Xt2yr3QqUBtQdcgh5GnWOwvac/fsJxAYrX/a/IZz+/qh/Nvf0JQim7wfT/B9QvHcD3E6fCodvJN
X-OriginatorOrg: axiado.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 02:10:37.4974
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: add99273-e5a6-484f-e4ef-08df54d07372
X-MS-Exchange-CrossTenant-Id: ff2db17c-4338-408e-9036-2dee8e3e17d7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=ff2db17c-4338-408e-9036-2dee8e3e17d7;Ip=[64.62.143.114];Helo=[smtp.corp.axiado.com]
X-MS-Exchange-CrossTenant-AuthSource: IA0PEPF00000042.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR18MB5570
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_181046_296799_E3DE132B 
X-CRM114-Status: UNSURE (   9.96  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the slave interrupt handler sees a NACK or a FIFO overflow or
underflow, it clears the FIFO by writing CDNS_I2C_CR_CLR_FIFO to the
control register. That write replaces the whole register, so it also
clears the DIV_A and DIV_B fields that cdns_i2c_set_mode() programmed
when it enabled slave mode. The controller then keeps operating as a
slave with both clock divisors at zero until the next mode switch.

CLR_FIFO clears itself one clock after it is set, so a read-modify-write
of the control register is enough to flush the FIFO and the transfer
size register while keeping the divisor settings.

Fixes: 1a351b10b967 ("i2c: cadence: Added slave support")
Signed-off-by: Swark Yang <syang@axiado.com>
---
The slave interrupt handler clears the FIFO with a plain write to the
control register, which also clears the DIV_A/DIV_B clock divisor
fields programmed for slave mode. Use a read-modify-write instead.
---
 drivers/i2c/busses/i2c-cadence.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index 0c6887da47d1..9861ca6582f6 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -444,7 +444,8 @@ static irqreturn_t cdns_i2c_slave_isr(void *ptr)
 			  CDNS_I2C_IXR_RX_UNF | CDNS_I2C_IXR_TX_OVF)) {
 		id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
 		i2c_slave_event(id->slave, I2C_SLAVE_STOP, NULL);
-		cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
+		cdns_i2c_writereg(cdns_i2c_readreg(CDNS_I2C_CR_OFFSET) |
+				  CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
 	}
 
 	return IRQ_HANDLED;

---
base-commit: 956c5bf1c83eb222b603187cf5ded87215db7cf5
change-id: 20261203-cadence-slave-fifo-fix-3baf3cfecf66

Best regards,
-- 
Swark Yang <syang@axiado.com>


