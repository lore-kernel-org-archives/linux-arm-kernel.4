Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECD6606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jttXPVz5;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ntD8ljnU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=eQv6+Z7gKzsms4xnfrn70futMlZgoxcidbZTQ12M5Mw=; b=jttXPVz5bqCCNnwhCauDl3+Poy
	FEoPY7SRvKi9eKse0kqJAIFuP++zSY+6eA/5EWWcI5yGgR3f2ZnlBhFxkv2cJPlQFAfprGvKm1/CM
	+TjpUwG6kfNv510bnQ2QbgMGSOtOaGb+QRc+E4SmZodEJNR/yPCASh2rDv++er6+4nvQDIDSkE/p6
	E9EteBsbsyW54hwLVFPA/OosA19UgP0eRrmAxc0XFmrIm+xzjAjJhXoD1/8wjO00X+NEbvliu1L+3
	Pkqv4gMY/8EHRw0JtBOEEXiyyBBPR37BEhzpGy5CMtg0MK1Fx1yIv/MQ+iOfjTB8AMNQggDZrMRG3
	YO7cm9HA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7XM-0000000EshL-1ypi;
	Thu, 03 Dec 2026 14:11:52 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7XJ-0000000EsgK-09Vs
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:11:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796307108; x=1827843108;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=rYJg+E487CD+z9aZdabjUwnTvpW8C0KrblbeV2t7/tY=;
  b=ntD8ljnUBTkkvLqCYFBH5trxJuKfILkdTclXlEMO1q7uUswtR5nQeCli
   40fdM9+F7aXI7VdORy/fRwxnr+aVxT5jklVwLdTlrRTOba28hyQBMB97L
   v4kv2wKP4daAbMlOqnjeOJ6cuJ1CJgW3lIqrOEITg9Gfz9YFYJN58olij
   /aR1leq5N4NWa5ZgeZWXhAvxcY3rK94FOLyBb4VvLbC5oUZI0j2eWiNx+
   92BzH09FAiOdVC08SA+2PpHpdZuyfsyGVzk63oT4YC3K7fg/XSUvQ2wFK
   lW4ItQLRm3Z158ZqERMCXyGSGTjPNZ4l/5Rnl0h//To1J0MIkcpZgfGvZ
   w==;
X-CSE-ConnectionGUID: eEbhH4WbTSuilzmoI8Uhcg==
X-CSE-MsgGUID: IGOjZJ2UQhmbO04cHLNlJA==
X-IronPort-AV: E=Sophos;i="6.29,248,1794898800"; 
   d="scan'208";a="67624165"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:11:48 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex1.mchp-main.com (10.10.87.30) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 3 Dec 2026 07:11:47 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Thu, 3 Dec 2026 07:11:45 -0700
From: Daniel Machon <daniel.machon@microchip.com>
Date: Thu, 3 Dec 2026 15:11:38 +0100
Subject: [PATCH net v3] net: sparx5/lan969x: remove MDB entries on last
 bridge leave
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261203-sparx5-mdb-bridge-leave-v3-1-835c752ef628@microchip.com>
X-B4-Tracking: v=1; b=H4sIAJl4EWsC/4XNzwrCMAwG8FeRnK003bqhJ99DPLRp5wLuD+0ok
 7F3t/QiCOLxS778skH0gX2Ey2GD4BNHnsYcquMBqDfjwwt2OYOSqkFUlYizCasWg7PCBna58PQ
 meeFsfbaoDVW6hnw9B9/xWuQbjH6Bex72HJcpvMq3hGX1F04oUNTSaula2xqk68AUJup5PtE0F
 Depj6Uk/rZUtlC1ZKgjaxr3be37/gYYrQUSEwEAAA==
X-Change-ID: 20261123-sparx5-mdb-bridge-leave-db49b15ac354
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Steen Hegelund
	<Steen.Hegelund@microchip.com>, <UNGLinuxDriver@microchip.com>, "Casper
 Andersson" <casper.casan@gmail.com>
CC: <netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	"Haoxiang Li" <haoxiang_li2024@163.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_061149_394372_F9C739B0 
X-CRM114-Status: GOOD (  23.75  )
X-Spam-Score: -4.6 (----)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sparx5_port_bridge_leave() clears hw_bridge_dev when the last port
leaves the bridge. The bridge deletes the permanent MDB entries of a
port only after the port has left it, in br_multicast_del_port(), and
the deletes reach the driver from the switchdev deferred work.

Before this patch, sparx5_handle_port_mdb_del() then calls
br_vlan_enabled() on the NULL hw_bridge_dev, so deleting a bridge with a
permanent MDB entry on one of its ports crashes the kernel:

 Unable to handle kernel NULL pointer dereference at virtual address 0000000000000c10
 Workqueue: events switchdev_deferred_process_work
 pc : br_vlan_enabled+0x0/0xc

Remove all MDB entries when the last port leaves the bridge, before
hw_bridge_dev is cleared, and ignore MDB adds and deletes while no
bridge is offloaded. Disable the CPU copy of a host group before its
PGID is freed, as sparx5_pgid_alloc_mcast() does not reset it for the
next group.

The flush also removes the host groups, which the bridge keeps. Have the
bridge replay its MDB when a port joins, so they are offloaded again,
and ignore replayed objects of other ports. Flush again if the first
port fails to join, as the bridge does not undo a partial replay. As
the replay calls the blocking notifier block directly, set it up before
a port can join.

Found by an internal test. Reproduced on a lan9698 EV board by deleting
a bridge with a permanent group on a single port:

  ip link add br0 type bridge
  ip link set <port> master br0
  ip link set br0 up
  ip link set <port> up
  bridge mdb add dev br0 port <port> grp 239.1.1.1 permanent
  ip link del br0

Fixes: 3bacfccdcb2d ("net: sparx5: Add mdb handlers")
Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
---
This is fine to take through net-next instead, if preferred.

It conflicts with the sparx5 router legs in net-next ("net: sparx5:
keep router legs in sync with the bridge"). The resolution in
sparx5_port_bridge_leave() keeps both flushes:

	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS)) {
		/* L3 offload has no datapath left on this bridge. */
		sparx5_rr_bridge_legs_flush(sparx5, bridge);
		sparx5_mdb_flush(sparx5);
		sparx5->hw_bridge_dev = NULL;
	}
---
Changes in v3:
- Set up the blocking notifier block before the netdevice notifier is
  registered, so a port that joins the bridge during probe does not
  replay to a NULL notifier_call.
- Rebase on net.
- Note the conflict with the sparx5 router legs in net-next, and how to
  resolve it.
- Link to v2: https://lore.kernel.org/r/20261201-sparx5-mdb-bridge-leave-v2-1-127cacfcba6d@microchip.com

Changes in v2:
- Replay the MDB when a port joins the bridge, so host groups are
  offloaded again when a port rejoins the bridge.
- Link to v1: https://lore.kernel.org/r/20261123-sparx5-mdb-bridge-leave-v1-1-40b50d7b7a1c@microchip.com
---
 .../ethernet/microchip/sparx5/sparx5_switchdev.c   | 53 ++++++++++++++++++----
 1 file changed, 43 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
index dac4dd833127a..5bd5d3474e54a 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
@@ -172,6 +172,30 @@ static int sparx5_port_attr_set(struct net_device *dev, const void *ctx,
 	return 0;
 }
 
+static void sparx5_cpu_copy_ena(struct sparx5 *spx5, u16 pgid, bool enable)
+{
+	spx5_rmw(ANA_AC_PGID_MISC_CFG_PGID_CPU_COPY_ENA_SET(enable),
+		 ANA_AC_PGID_MISC_CFG_PGID_CPU_COPY_ENA, spx5,
+		 ANA_AC_PGID_MISC_CFG(pgid));
+}
+
+static void sparx5_mdb_flush(struct sparx5 *sparx5)
+{
+	struct sparx5_mdb_entry *entry, *tmp;
+
+	mutex_lock(&sparx5->mdb_lock);
+	list_for_each_entry_safe(entry, tmp, &sparx5->mdb_entries, list) {
+		if (entry->cpu_copy)
+			sparx5_cpu_copy_ena(sparx5, entry->pgid_idx, false);
+		sparx5_pgid_clear(sparx5, entry->pgid_idx);
+		sparx5_mact_forget(sparx5, entry->addr, entry->vid);
+		list_del(&entry->list);
+		sparx5_pgid_free(sparx5, entry->pgid_idx);
+		kfree(entry);
+	}
+	mutex_unlock(&sparx5->mdb_lock);
+}
+
 static int sparx5_port_bridge_join(struct sparx5_port *port,
 				   struct net_device *bridge,
 				   struct netlink_ext_ack *extack)
@@ -193,7 +217,8 @@ static int sparx5_port_bridge_join(struct sparx5_port *port,
 
 	set_bit(port->portno, sparx5->bridge_mask);
 
-	err = switchdev_bridge_port_offload(ndev, ndev, NULL, NULL, NULL,
+	err = switchdev_bridge_port_offload(ndev, ndev, port, NULL,
+					    &sparx5->switchdev_blocking_nb,
 					    false, extack);
 	if (err)
 		goto err_switchdev_offload;
@@ -215,6 +240,10 @@ static int sparx5_port_bridge_join(struct sparx5_port *port,
 
 err_switchdev_offload:
 	clear_bit(port->portno, sparx5->bridge_mask);
+	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS)) {
+		sparx5_mdb_flush(sparx5);
+		sparx5->hw_bridge_dev = NULL;
+	}
 	return err;
 }
 
@@ -227,8 +256,10 @@ static void sparx5_port_bridge_leave(struct sparx5_port *port,
 	switchdev_bridge_port_unoffload(port->ndev, NULL, NULL, NULL);
 
 	clear_bit(port->portno, sparx5->bridge_mask);
-	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS))
+	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS)) {
+		sparx5_mdb_flush(sparx5);
 		sparx5->hw_bridge_dev = NULL;
+	}
 
 	/* Clear bridge vlan settings before updating the port settings */
 	port->vlan_aware = 0;
@@ -528,13 +559,6 @@ static struct sparx5_mdb_entry *sparx5_mdb_get_entry(struct sparx5 *sparx5,
 	return found;
 }
 
-static void sparx5_cpu_copy_ena(struct sparx5 *spx5, u16 pgid, bool enable)
-{
-	spx5_rmw(ANA_AC_PGID_MISC_CFG_PGID_CPU_COPY_ENA_SET(enable),
-		 ANA_AC_PGID_MISC_CFG_PGID_CPU_COPY_ENA, spx5,
-		 ANA_AC_PGID_MISC_CFG(pgid));
-}
-
 static int sparx5_handle_port_mdb_add(struct net_device *dev,
 				      struct notifier_block *nb,
 				      const struct switchdev_obj_port_mdb *v)
@@ -549,6 +573,9 @@ static int sparx5_handle_port_mdb_add(struct net_device *dev,
 	if (!sparx5_netdevice_check(dev))
 		return -EOPNOTSUPP;
 
+	if (!spx5->hw_bridge_dev)
+		return 0;
+
 	is_host = netif_is_bridge_master(v->obj.orig_dev);
 
 	/* When VLAN unaware the vlan value is not parsed and we receive vid 0.
@@ -605,6 +632,9 @@ static int sparx5_handle_port_mdb_del(struct net_device *dev,
 	if (!sparx5_netdevice_check(dev))
 		return -EOPNOTSUPP;
 
+	if (!spx5->hw_bridge_dev)
+		return 0;
+
 	is_host = netif_is_bridge_master(v->obj.orig_dev);
 
 	if (!br_vlan_enabled(spx5->hw_bridge_dev))
@@ -647,6 +677,9 @@ static int sparx5_handle_port_obj_add(struct net_device *dev,
 	const struct switchdev_obj *obj = info->obj;
 	int err;
 
+	if (info->info.ctx && info->info.ctx != netdev_priv(dev))
+		return 0;
+
 	switch (obj->id) {
 	case SWITCHDEV_OBJ_ID_PORT_VLAN:
 		err = sparx5_handle_port_vlan_add(dev, nb,
@@ -748,6 +781,7 @@ int sparx5_register_notifier_blocks(struct sparx5 *s5)
 	int err;
 
 	s5->netdevice_nb.notifier_call = sparx5_netdevice_event;
+	s5->switchdev_blocking_nb.notifier_call = sparx5_switchdev_blocking_event;
 	err = register_netdevice_notifier(&s5->netdevice_nb);
 	if (err)
 		return err;
@@ -757,7 +791,6 @@ int sparx5_register_notifier_blocks(struct sparx5 *s5)
 	if (err)
 		goto err_switchdev_nb;
 
-	s5->switchdev_blocking_nb.notifier_call = sparx5_switchdev_blocking_event;
 	err = register_switchdev_blocking_notifier(&s5->switchdev_blocking_nb);
 	if (err)
 		goto err_switchdev_blocking_nb;

---
base-commit: 9d71a9bfd9cb92614d171af1b95b83db6a5d1d25
change-id: 20261123-sparx5-mdb-bridge-leave-db49b15ac354

Best regards,
-- 
Daniel Machon <daniel.machon@microchip.com>


