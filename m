Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813F1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 18:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ga0Pf4/u;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSGpb5C2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NfhjMwxRJOonzL/bIotFes/o4xgV5MGhYolR1OVfj8U=; b=ga0Pf4/u9Pmg3ULrouZDQBcb6Q
	DUQG3HAIxdQU4AMRSebu4jBBNDQdKoCBisIOeV9q5iMzs3IaxvB+lCDQGHdT1MkyYS8frFBEZH/ti
	89zVG2/qN1nfsefrVtjq794nJmDREg6co+iVdN+CTaDFLwUcf/iwUUdx+M8WPKYPDaFtACGqC/JmW
	AqBUOpswXjRkHY3qXwl05Uw0FuqPUO+rmlnqcZ0Se54qu0cZCY0D35YgL0L0lyiOrqic/W0B/lrh5
	IO4UWPSvmKqzRV58OQ4iIvFema01DKcEpHfAMOpahGNtyoluwRj+Ov8F7D+78veXyRcpVcNlTXUB6
	ixnzR8cA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsZB-00000001AhL-1ieQ;
	Sun, 27 Dec 2026 18:01:57 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsYy-00000001Ad9-0fh0
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 18:01:45 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8072594eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 10:01:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394503; x=1798999303; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NfhjMwxRJOonzL/bIotFes/o4xgV5MGhYolR1OVfj8U=;
        b=oSGpb5C2WbIzT3rO8vyC98JvFvCHzY4lK61O2li4Kcvvg2uVcRX9A3fZB0+1DQlEwz
         j0zXZHavzcCgIihkUZ9wAh2nDdce1ByNt6vc6+lIqsvEpMlJRTxeV11ZvVlqzweyluiC
         NkVzkekMraAA1NyPGucOsMfxHk7is+PUYTeGdS5nioRxSIznPJQw/Wq/6rJisdFSLj6i
         rSrSD7ymqm1SXtRrMEWo+/LK2qRTc1GEtyFRJWZSnq0pB9ZcWf9Z3zKLkhMVSoalhVnG
         65yK5r88tTPLkpnh47BKhrCqLpid8EJoPp2P4RTTEtPDEJz6lnOTWzcgEv7FwbYMb+JA
         IGHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394503; x=1798999303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NfhjMwxRJOonzL/bIotFes/o4xgV5MGhYolR1OVfj8U=;
        b=PdS+0kP7XaEXKE2nlDeiY4HcN5/iqPsN24QNCBKiiaK2Pz/JT58exoEuknVdEgeam+
         O3ttBqzBkJAR/hja1BpRga10LQdKSD4mA2W/3XQfs4rsw7zeM0HElBkjWRbOqQUrKeV8
         CpSzox/eOQ8DEX/vKiI6PY/sk+iesk8suJJKY9MDXDX9EKapwWrL7hBE0K4rkIWanMqb
         id3zp+3H4g4SaLyqXC5nQIW+SHTrX8gJ4NSpqRL7mJ4Uay49BiRvcSXGXV9fwRNoODyo
         VEj1X3nkY/4pwqV/+jl8on13Q7KOOZN9R5ce54eAyH0RujVrxiNFTqZmj03h/BFIvRji
         pkUQ==
X-Gm-Message-State: AB4q+uGMZTB0Zwys6G+g2VHiyO7IhjroKXKE6bXJpHIuZ0aVQwtEDDr/
	PyIIMO191Zt9Y/z75XDEHKFZNigUoGbSAYrIqz8hUWNKx9kFDPa3ENsb
X-Gm-Gg: AZFdTZepeHJmHcJ1WAhKtauQ4RYMVNAYDjNEjRB5LwRs+A7DtVzqGitkxT7rPk3/2P2
	6G5ZN5NVIpK8brVEgYSvQ8wavaO+L9AP+7M1DgOzbz0aCzj4vPL+5VvNUTpOj2915UB7hEHcVrZ
	ghXZ7PwO+xU3niACf72d3ykGRUlBEi6tt9y7mO8sXsAbqHEjZDeJDoUHYUZmqZX4VLPkRIM0Yrf
	PxX66x5rFEtjUwRmqwsAa/UqDckLQBgEX0AuWpeY192omPMr2TYjR5bi62x/v5jXWhF/1ntkz2p
	gRi9DKuMvqlz3yqYQqqgC+cAO6yeLT6lht9ou7i4ka7qcSHIhykFx9LGZILX4Zk0c9F3oTTreqU
	tyVtzakbsq8XsTHWHS3Xq5XnA+SSsW8YyAxECIsDEWI+gDI9chQtJo6W+9jKgHDxzr0PqEucK0n
	sQQhRCNqezvInZMJR+LoRTiAscWYURFeIoRC1jylc7kUuDaEPkVdlNeAQi/Sxpvz9GpxjwcsXUm
	bJGGc5nm9QsmzuzDC8lVjyAQ0kAoP3WI8KFc08bzeOYnDjrDtBBocMRIDdeWdaZRbWAbJJvjV4A
	hGTl7EKX/+MeXF8gdmRcNtoxWU0y4PlZ6m1sA6g9e/toY15iln7GXGI=
X-Received: by 2002:a05:693c:2d91:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38b2795c505mr28127963eec.31.1798394502903;
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm84192936c88.8.2026.12.27.10.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:42 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH net v2] net: airoha: ppe: program egress MTU across all PPE instances
Date: Sun, 27 Dec 2026 10:01:36 -0800
Message-ID: <20261227180136.75068-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_100144_201615_DE46CD47 
X-CRM114-Status: GOOD (  14.14  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Each PPE checks the length of forwarded packets against the MTU
configured for the egress port in that PPE.

Commit a7c6debfec17 ("net: airoha: fix max receive size configuration")
replaced the initialization of all egress MTU slots on all PPEs in
airoha_ppe_hw_init() with per-port MTU updates. However,
airoha_ppe_set_xmit_frame_size() only programs the PPE selected
according to the calling netdevice's LAN/WAN role.

On EN7581 with PPE1 enabled, packets received on WAN enter PPE1,
whereas a LAN netdevice only programs its egress MTU in PPE0. On a
Gemtek XR1710G (EN7581) with GDM2 as WAN and GDM4 as 10G LAN, the
MTU for GDM4 (slot 7) remained zero in PPE1 after NPU PPE
initialization, causing WAN-to-GDM4 traffic to fail hardware
forwarding with EXCEED_MTU.

Program the egress port MTU on all physical PPE instances. Read
sibling MTUs with READ_ONCE() to pair with WRITE_ONCE() in
airoha_dev_change_mtu(), and serialize the scan and packed
REG_PPE_MTU read-modify-writes with a dedicated spinlock since
airoha_ppe_hw_init() runs under flow_offload_mutex while netdevice
MTU/state updates run under RTNL.

Fixes: a7c6debfec17 ("net: airoha: fix max receive size configuration")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
Changes in v2:
- Program the port's egress MTU across all physical PPE instances
  instead of aggregating MTUs per PPE. Hardware testing on EN7581
  showed that the ingress PPE checks the egress port's MTU; with GDM4
  used only as LAN, v1 programmed PPE1 slot 7 to VLAN_ETH_HLEN
  (18 bytes), which still triggered EXCEED_MTU on WAN-to-GDM4 traffic.
- Read sibling MTUs with READ_ONCE() and serialize the scan and
  packed REG_PPE_MTU updates across RTNL and flow_offload_mutex paths
  with ppe_mtu_lock.

v1: https://lore.kernel.org/netdev/20261225025717.103336-1-yyh94306@gmail.com/

 drivers/net/ethernet/airoha/airoha_ppe.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index e1f7a90ec..b50f16083 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -20,6 +20,8 @@
  */
 DEFINE_MUTEX(flow_offload_mutex);
 static DEFINE_SPINLOCK(ppe_lock);
+/* Serialize REG_PPE_MTU updates across RTNL and flow_offload_mutex paths. */
+static DEFINE_SPINLOCK(ppe_mtu_lock);
 
 static const struct rhashtable_params airoha_flow_table_params = {
 	.head_offset = offsetof(struct airoha_flow_table_entry, node),
@@ -104,9 +106,11 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 {
 	struct airoha_gdm_port *port = dev->port;
 	struct airoha_eth *eth = dev->eth;
-	int i, ppe_id, index;
+	int i, index;
 	u32 len = 0;
 
+	spin_lock(&ppe_mtu_lock);
+
 	for (i = 0; i < ARRAY_SIZE(port->devs); i++) {
 		struct airoha_gdm_dev *d = port->devs[i];
 		struct net_device *netdev;
@@ -116,15 +120,18 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 
 		netdev = netdev_from_priv(d);
 		if (netif_running(netdev))
-			len = max_t(u32, len, netdev->mtu);
+			len = max_t(u32, len, READ_ONCE(netdev->mtu));
 	}
 	len += VLAN_ETH_HLEN;
 
-	ppe_id = !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
+	/* Each ingress PPE checks the MTU of the egress port. */
 	index = port->id == AIROHA_GDM4_IDX ? 7 : port->id;
-	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
-		      FP_EGRESS_MTU_MASK(index),
-		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
+	for (i = 0; i < eth->soc->num_ppe; i++)
+		airoha_fe_rmw(eth, REG_PPE_MTU(i, index),
+			      FP_EGRESS_MTU_MASK(index),
+			      __field_prep(FP_EGRESS_MTU_MASK(index), len));
+
+	spin_unlock(&ppe_mtu_lock);
 }
 
 static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
-- 
2.43.0


