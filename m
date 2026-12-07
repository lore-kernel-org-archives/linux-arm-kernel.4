Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC7E606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 11:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Dhm/0h7F;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=DcvqGynU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7Ay+lHpSeOCQWs2GoeNRNHjlAvh9VekrWZIt2qOp9bs=; b=Dhm/0h7FjDHbVRUl3RHfwAgXo6
	exOx3L4ALyGmyxIBdZBBGwoOysdjIuUPGvW27BD5Eu8uu69iRO9I3nl0d1lXlYqWjnnWBVUdsSTxA
	dEYBWgBE2kpZxm/7visw66jmMZYCDjri3XP6m+Kze2IuqkaXR5UEO849VTutcoxDAn91rAQPhl7RA
	9vhzPhvB/0idpgTzMdC4kiPAdnYflumLELot2dCnVmZdt2/f/a7+W8qCt/2Dy6QOqlZdwR92ltGjw
	aHsJIaDDrb8mMWapEP04DWjKGA+ypLv2mOx7shzixgtrkSCco2dPbpmt57XpCuktD7TjWTxR90GPW
	hh0J1d7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaX3m-00000005P5y-1UpJ;
	Mon, 07 Dec 2026 11:39:10 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaX3j-00000005P53-0I53
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 11:39:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796643547; x=1828179547;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=tqFrC7J/6teIbYGmOiD6YvocxcpOfrPw/iS7ol6nYfQ=;
  b=DcvqGynU+ba5S1a18+n6W3ethKyg86sFTJ/H0NjMcV90yOPJtacRy2rz
   d3X25UUqc81vM0a8OJpTlQ3mzgBv/f9Un7vOXkl2IKnOLpIv33thGpYoJ
   RC9zW2N0gXQsvW4i2T8hTCw78uK8mL95THDuAtiPhy0cqThCiOkIaKOPX
   l3r4eaqxwKk89x+GEST7fDUIhZyCde8su8SfteinUI8OTBhln/Wo7RSo6
   gvPwssZYusa4G+DZV1DFru1NvuDaTulpyL4s0hMoBZt8K8g4Yx5ns5NP9
   /ITdPOl2qfV43Uiy0u1TMgq5zT489XRfGNadQOfjeyJk3POe2aCAEeQA1
   Q==;
X-CSE-ConnectionGUID: 2f79Aw2/TY6+NaiYHca8QQ==
X-CSE-MsgGUID: NZon2DyFRsuWTIj8K0ODAQ==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="298963778"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:39:06 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.87.71) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 7 Dec 2026 04:39:05 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 7 Dec 2026 04:39:03 -0700
From: Daniel Machon <daniel.machon@microchip.com>
Date: Mon, 7 Dec 2026 12:38:57 +0100
Subject: [PATCH net-next v2] net: sparx5/lan969x: ignore attributes of
 other bridges
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261207-sparx5-vlan-filtering-other-bridges-v2-1-4c34a3486ad4@microchip.com>
X-B4-Tracking: v=1; b=H4sIANCaFmsC/42NQQqDMBBFr1Jm3SkmrRG76j2KiySOOqCJJCFYx
 Ls3SA/Q5ePx/9shUmCK8LzsEChzZO8KyOsF7KTdSMh9YZCVVEJWd4yrDluNedYOB55TmbsRfZo
 ooAncjxRRWWpUa4zRlqA8rYEG3s7KGxwldLQl6IqZOCYfPmc+i9P/So+/SlmgQNNIamslK9EOr
 4Vt8Hbi9Wb9At1xHF9woN7H5AAAAA==
X-Change-ID: 20261203-sparx5-vlan-filtering-other-bridges-6ce769bbbace
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Steen Hegelund
	<Steen.Hegelund@microchip.com>, <UNGLinuxDriver@microchip.com>
CC: <netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>, Haoxiang Li
	<haoxiang_li2024@163.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_033907_347209_F12B0731 
X-CRM114-Status: GOOD (  19.37  )
X-Spam-Score: -4.7 (----)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
The bridge sends its ageing time from the port when the port joins, so
also take the ageing time from the port while the port is offloaded.

An ignored attribute returns -EOPNOTSUPP, as from any netdev that does
not offload it, so the other bridge handles the VLAN upper or the bond
like a software port.

This is in preparation for LAG support, which follows in a later
series.

Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
---
This does not fix a regression, so it is targeted at net-next.
---
Changes in v2:
- Also take the ageing time from the port itself while the port is
  offloaded. The bridge sends it from the port when the port joins.
- Rebase on net-next.
- Link to v1: https://lore.kernel.org/r/20261204-sparx5-vlan-filtering-other-bridges-v1-1-b72e9562019f@microchip.com
---
 .../ethernet/microchip/sparx5/sparx5_switchdev.c   | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
index 322806fbfe2bb..236ab7edb1517 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
@@ -140,18 +140,46 @@ static int sparx5_port_attr_set(struct net_device *dev, const void *ctx,
 
 	switch (attr->id) {
 	case SWITCHDEV_ATTR_ID_PORT_PRE_BRIDGE_FLAGS:
+		/* Ignore it from a bridge port other than the port itself. */
+		if (attr->orig_dev != dev)
+			return -EOPNOTSUPP;
+
 		return sparx5_port_attr_pre_bridge_flags(port,
 							 attr->u.brport_flags);
 	case SWITCHDEV_ATTR_ID_PORT_BRIDGE_FLAGS:
+		/* Ignore it from a bridge port other than the port itself. */
+		if (attr->orig_dev != dev)
+			return -EOPNOTSUPP;
+
 		sparx5_port_attr_bridge_flags(port, attr->u.brport_flags);
 		break;
 	case SWITCHDEV_ATTR_ID_PORT_STP_STATE:
+		/* Ignore it from a bridge port other than the port itself. */
+		if (attr->orig_dev != dev)
+			return -EOPNOTSUPP;
+
 		sparx5_attr_stp_state_set(port, attr->u.stp_state);
 		break;
 	case SWITCHDEV_ATTR_ID_BRIDGE_AGEING_TIME:
+		/* Ignore it while the port is not offloaded in a bridge. */
+		if (!test_bit(port->portno, port->sparx5->bridge_mask))
+			return -EOPNOTSUPP;
+
+		/* Ignore it from a netdev other than the offloaded bridge or
+		 * the port itself.
+		 */
+		if (attr->orig_dev != dev &&
+		    attr->orig_dev != port->sparx5->hw_bridge_dev)
+			return -EOPNOTSUPP;
+
 		sparx5_port_attr_ageing_set(port, attr->u.ageing_time);
 		break;
 	case SWITCHDEV_ATTR_ID_BRIDGE_VLAN_FILTERING:
+		/* Ignore it from a bridge the port is not offloaded in. */
+		if (!test_bit(port->portno, port->sparx5->bridge_mask) ||
+		    attr->orig_dev != port->sparx5->hw_bridge_dev)
+			return -EOPNOTSUPP;
+
 		/* L3 offload requires a VLAN aware bridge. */
 		if (!attr->u.vlan_filtering)
 			sparx5_rr_bridge_legs_flush(port->sparx5,
@@ -173,6 +201,10 @@ static int sparx5_port_attr_set(struct net_device *dev, const void *ctx,
 		sparx5_rr_legs_reconcile_schedule(port->sparx5);
 		return -EOPNOTSUPP;
 	case SWITCHDEV_ATTR_ID_PORT_MROUTER:
+		/* Ignore it from a bridge port other than the port itself. */
+		if (attr->orig_dev != dev)
+			return -EOPNOTSUPP;
+
 		sparx5_port_attr_mrouter_set(port,
 					     attr->orig_dev,
 					     attr->u.mrouter);

---
base-commit: a7814419a0d14b744e01cdb6f3b5ca79fff15c77
change-id: 20261203-sparx5-vlan-filtering-other-bridges-6ce769bbbace

Best regards,
-- 
Daniel Machon <daniel.machon@microchip.com>


