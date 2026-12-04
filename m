Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81538606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 12:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sx//N5pn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=I6PUzPOw;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=gcR2e6gl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qUlMir1FOvGSIlMS9oA2IYFoppFy2sSYgAx87pF8HWQ=; b=Sx//N5pnjiLAiIeuPSpzAznwrk
	/LP/WtiTP15phaGN7oBQ0BDsMm/CTjPNWfecm8IKLmLiDnAqWk1jo+57xs1kCgEYHXIqtG7sjR1e/
	iHy+++YDDpB6BelsXGlRe02hOpB9qUYkKW17FBjbDLGLozId/PYvbzOAb1cTrAe0GIfmPbofWFcYG
	liWedxwhiXrIWAtETt1fDUla792gd+zXrdX12l6MGOpyWneNOl5AfehgFLwDvQO06c19MMVC8lC50
	A/HeXyAtTHc87H08Wck0xpyIo4wXEWh3hcq42ITTQ1z7jvyTsgcOpHzhmdw6Y8GfbbVwnV6sDxgY8
	o7mxOQSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSXp-00000000Ihp-0nKv;
	Fri, 04 Dec 2026 12:37:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSWS-00000000ILx-1tYp
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 12:36:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=CC:To:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:In-Reply-To:References;
	bh=qUlMir1FOvGSIlMS9oA2IYFoppFy2sSYgAx87pF8HWQ=; b=I6PUzPOwXEPxoHML2Gsj8tKEDd
	T+O+Vwqlvt8d5ioeWifY2vwGG9mbMWJHA7KmK4oDvb/YmedZ5+A42NCvDsKCK1kQXFFlfgFrQPIEQ
	C1tirNQefEzpOCwW/rw3KH6Eq0KV6SxNlbWHONAY5EMZTDC88VOJyJsDgnlPvXebSFSfMZkquqh5r
	54+PFk9xQxmIHsxRPqTkGueaIFAvz20clebtqqEmgEPzzkgejH03Dza1dD02JtF8ZFBmpOHgJEvKq
	tsueoCU7J25Xx5o39WsNev68D3pnBWEKrzioyw9WEWGCDgtMW3xuwbCMffo+X18llmKkwD5MrWEUy
	BCgljMLw==;
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSWP-0000000EOI1-1j8k
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:36:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796387777; x=1827923777;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=BBvU6fnAq33TwCfJG/XmoEtko15oFgBIg2gaj54azoY=;
  b=gcR2e6glJYfuraFTkhw4EpQIeZoNm/rFV+VyRbc5iNQV8QZ7r8kwdnWF
   P4dD2SMBDeRgQOqvAOclc07AqKUc0WtNcAHZ4biM9by1qvth1znGQ2+75
   1GHwgF0nIYJO9NraXnh5ZwoNd7sxeXWTNBeNVX9l6M9UNnS/r3zvEL/oH
   vuPbYUqD7KLR91hRwg4BCnMXUAbK3MGcohKOlk7n5zl1sE3I8X3jZP2FR
   vvELZaR4k4NEWHteh5LCDHRA+8pjdjJRtrUdebUjDMISjun9boqH53vzq
   bXZRn8zb2Vx9XDBvD8uw8yD9N+1Q0d0ICbgS5dL4VBMBzS+pMffoTIw2v
   Q==;
X-CSE-ConnectionGUID: 6LEg+JR7SnakBCKlX2sajg==
X-CSE-MsgGUID: CyYu9WccQzmRyZqYbzcfHg==
X-IronPort-AV: E=Sophos;i="6.29,78,1794898800"; 
   d="scan'208";a="298872386"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 05:36:15 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 4 Dec 2026 05:36:14 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 4 Dec 2026 05:36:13 -0700
From: Daniel Machon <daniel.machon@microchip.com>
Date: Fri, 4 Dec 2026 13:36:11 +0100
Subject: [PATCH net-next] net: sparx5/lan969x: ignore attributes of other
 bridges
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-sparx5-vlan-filtering-other-bridges-v1-1-b72e9562019f@microchip.com>
X-B4-Tracking: v=1; b=H4sIALqzEmsC/x2NwQqDMBAFf0X23AW1NKX9ldJDEp9xQVbZBAmI/
 97Q4xxm5qQME2R6dycZDsmyaYPh1lFcvCawTI1p7Ec3jP2d8+6tPvhYvfIsa2m6Jt7KAuNgMiV
 kdhFP9woh+Ahqpd0wS/1fPqQorKiFvtf1A+XssEh/AAAA
X-Change-ID: 20261203-sparx5-vlan-filtering-other-bridges-6ce769bbbace
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Steen Hegelund
	<Steen.Hegelund@microchip.com>, <UNGLinuxDriver@microchip.com>
CC: <netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_123617_655155_E15A3AD5 
X-CRM114-Status: GOOD (  17.67  )
X-Spam-Score: -2.7 (--)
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sparx5_port_attr_set() is called through switchdev_handle_port_attr_set(),
which passes the attributes of a bridge and its ports down through the
uppers of a port. It applies every attribute it handles, without
checking which bridge or bridge port it comes from.

The port then also takes attributes from a bridge it is not offloaded
in. They reach it through a VLAN upper of the port that is a port of
another bridge, or through a bond with sparx5 members that the switch
does not offload. The port takes that bridge's VLAN mode and ageing
time, and the STP state, flood flags and multicast router state of the
upper. For example, removing the VLAN upper from the other bridge sets
the port to the disabled STP state, so it stops forwarding in the
offloaded bridge.

Apply the port attributes only when they come from the port itself, and
the bridge attributes only when they come from the offloaded bridge.

An ignored attribute returns -EOPNOTSUPP, as from any netdev that does
not offload it, so the other bridge handles the VLAN upper or the bond
like a software port.

This is in preparation for LAG support, which follows in a later
series.

Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
---
This does not fix a regression, so it is targeted at net-next.
---
 .../ethernet/microchip/sparx5/sparx5_switchdev.c   | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
index 322806fbfe2bb..9e85a746414c4 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
@@ -140,18 +140,39 @@ static int sparx5_port_attr_set(struct net_device *dev, const void *ctx,
 
 	switch (attr->id) {
 	case SWITCHDEV_ATTR_ID_PORT_PRE_BRIDGE_FLAGS:
+		/* Ignore it from a bridge port other than the port itself */
+		if (attr->orig_dev != dev)
+			return -EOPNOTSUPP;
+
 		return sparx5_port_attr_pre_bridge_flags(port,
 							 attr->u.brport_flags);
 	case SWITCHDEV_ATTR_ID_PORT_BRIDGE_FLAGS:
+		/* Ignore it from a bridge port other than the port itself */
+		if (attr->orig_dev != dev)
+			return -EOPNOTSUPP;
+
 		sparx5_port_attr_bridge_flags(port, attr->u.brport_flags);
 		break;
 	case SWITCHDEV_ATTR_ID_PORT_STP_STATE:
+		/* Ignore it from a bridge port other than the port itself */
+		if (attr->orig_dev != dev)
+			return -EOPNOTSUPP;
+
 		sparx5_attr_stp_state_set(port, attr->u.stp_state);
 		break;
 	case SWITCHDEV_ATTR_ID_BRIDGE_AGEING_TIME:
+		/* Ignore it from a bridge the switch does not offload */
+		if (attr->orig_dev != port->sparx5->hw_bridge_dev)
+			return -EOPNOTSUPP;
+
 		sparx5_port_attr_ageing_set(port, attr->u.ageing_time);
 		break;
 	case SWITCHDEV_ATTR_ID_BRIDGE_VLAN_FILTERING:
+		/* Ignore it from a bridge the port is not offloaded in */
+		if (!test_bit(port->portno, port->sparx5->bridge_mask) ||
+		    attr->orig_dev != port->sparx5->hw_bridge_dev)
+			return -EOPNOTSUPP;
+
 		/* L3 offload requires a VLAN aware bridge. */
 		if (!attr->u.vlan_filtering)
 			sparx5_rr_bridge_legs_flush(port->sparx5,
@@ -173,6 +194,10 @@ static int sparx5_port_attr_set(struct net_device *dev, const void *ctx,
 		sparx5_rr_legs_reconcile_schedule(port->sparx5);
 		return -EOPNOTSUPP;
 	case SWITCHDEV_ATTR_ID_PORT_MROUTER:
+		/* Ignore it from a bridge port other than the port itself */
+		if (attr->orig_dev != dev)
+			return -EOPNOTSUPP;
+
 		sparx5_port_attr_mrouter_set(port,
 					     attr->orig_dev,
 					     attr->u.mrouter);

---
base-commit: ffd713dc373629317dc374f71690dae61060ead0
change-id: 20261203-sparx5-vlan-filtering-other-bridges-6ce769bbbace

Best regards,
-- 
Daniel Machon <daniel.machon@microchip.com>


