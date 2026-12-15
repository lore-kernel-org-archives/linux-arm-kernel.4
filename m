Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA534606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=czaacRJy;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=LuVyaMg5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VlzB6lBi66vn+oGRPFx89vyBJv5dTfv+OeLdUeYZ1T4=; b=czaacRJy2Nt7SX
	ZfSYz3YXGrSdRIeJiiXDgSfWXpjqh+yA6wgIBnJ0mZprX/QQifEeQToL0lB1sWVR4vRwuD5gOiA28
	+MC9jCdrSeGoFWGEXTbsBul0bB4aMsBWYT94ed7S7n9PGWUilNDcfgaPOyxGm1HPX5HzcS176TUK/
	hR8oX0J1PsBs6ERxVtQj6451ieMM/PDPajHwyubHFuUJLzGx12w23nTvmEamHufW0L5BVo1Y9Ld4u
	5ZGN8K9RIJgDDmQ+fn4met0CvYGaRruUMZyJ1RZRd5vXdTOFimjybgxPw9dej7NANj660Rck+bQ1s
	V0Zrl6eZXRtx/z9pVGEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOZD-00000009zMW-31hv;
	Tue, 15 Dec 2026 09:11:27 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOYz-00000009yyL-3Cn7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:11:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797325873; x=1828861873;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=6q5snzqtZmNMGdpgVFazd0BhgJv8pfSHWNnQ14Vu/Wk=;
  b=LuVyaMg5Z0p+rZsH3Rzi2AOl5bHNo68UextnHgjFaj9IVJgNa9M7Z4hO
   7xiS3tuyuetRs/PBQt/hJFFjEY2RoHJ+5IBOOy+MUHdPV1QhMxJp/BckG
   gUEeE6j45sFhplXuMEyQd4yE9hAniTqGhO7weaDqA6n70G6TIrQa9cLSD
   VqAnowPPX+0FcUBUrXyHvPuaphkzpSyA8dib3mtnfiCMBu5rM34JiHmBn
   UdnBxpU6sCLAFrxXKziR1EL8WTLULGQJ1gRxQHv85vsjnTaM8TcBFpqrD
   o/zg2aU7otPWQV5ve5HhvFKhcxPawWCZooezM91tKmdlsVV4SYtWcjYdc
   Q==;
X-CSE-ConnectionGUID: wjGuT6eOTRuTqj76QbS1tg==
X-CSE-MsgGUID: +iZDMZHRSL6umbD0cgEjAA==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="68129992"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 02:11:13 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 02:11:13 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 02:11:10 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Tue, 15 Dec 2026 10:10:10 +0100
Subject: [PATCH net-next v3 09/10] net: sparx5: trap tracked FIB entries to
 the CPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261215-sparx5-l3-fib-tracking-v3-9-5f6325333bea@microchip.com>
References: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
In-Reply-To: <20261215-sparx5-l3-fib-tracking-v3-0-5f6325333bea@microchip.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>, Daniel Machon
	<daniel.machon@microchip.com>, <UNGLinuxDriver@microchip.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Horatiu Vultur
	<horatiu.vultur@microchip.com>
CC: <linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_011114_009126_71D4238E 
X-CRM114-Status: GOOD (  26.82  )
X-Spam-Score: -6.0 (------)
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Program an LPM VCAP rule for every tracked FIB entry. The rule is an ARP
entry action with an all-zero MAC, which the chip treats as a redirect to
the CPU.

Local routes trap so that traffic addressed to the device reaches it
even when a default route is configured. Prohibit and unreachable routes
trap so the kernel can answer with the right ICMP error, and blackhole
routes so the kernel drops the traffic. Unicast routes trap as well:
forwarding through a nexthop is not offloaded yet, so the kernel
forwards these frames, and for a directly connected subnet it resolves
the neighbour on the chip's behalf. An IPv4 route with a DSCP selector
traps too, since the rule cannot match on DSCP, and so does a route of
any other type, such as throw, which the kernel resolves through the
next policy rule.

Every rule is the same trap, so a replaced route keeps the rule it has. A
route whose rule cannot be installed is no longer tracked, and the kernel
keeps routing it. It has no rule, so its traffic falls to the covering
rule. The warning for such a route is rate limited.

IPv6 link-local traffic is trapped with a fe80::/10 rule of its own, so a
link-local destination is never caught by a covering route that does not
trap. The rule is installed at router init, before the FIB notifier is
registered, so routes cannot take its place in the LPM VCAP.

A prefix present in both the main and the local table gets a rule for each.
Both trap, so whichever rule the lookup hits, the frame reaches the CPU.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
Changes in v2:
- Say IPv6 in the comment of the link-local trap.
---
 .../net/ethernet/microchip/sparx5/sparx5_main.h    |   7 +
 .../net/ethernet/microchip/sparx5/sparx5_router.c  | 306 ++++++++++++++++++++-
 2 files changed, 303 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_main.h b/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
index 2826202b5c31..a5bcbfc67ecf 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
@@ -580,6 +580,11 @@ void sparx5_rr_legs_reconcile_schedule(struct sparx5 *sparx5);
 void sparx5_rr_bridge_vlan_clear(struct sparx5 *sparx5,
 				 const struct net_device *bridge, u16 vid);
 
+struct sparx5_rr_hw_route {
+	u32 vrule_id;
+	bool vrule_id_valid;
+};
+
 struct sparx5_router {
 	struct sparx5 *sparx5;
 	struct notifier_block fib_nb;
@@ -589,6 +594,8 @@ struct sparx5_router {
 	struct notifier_block inet6addr_nb;
 	struct notifier_block inet6addr_valid_nb;
 	struct rhashtable fib_ht;
+	struct sparx5_rr_hw_route link_local; /* IPv6 link-local trap. */
+	struct net_device *port_dev; /* For VCAP API. */
 
 	struct list_head fib_list; /* All fib entries, for teardown */
 	struct mutex lock; /* Global router lock for all shared data. */
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
index 06c6ff7830dd..e204e8a0f255 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
@@ -19,6 +19,8 @@
 
 #include "sparx5_main.h"
 #include "sparx5_port.h"
+#include "sparx5_vcap_ag_api.h"
+#include "sparx5_vcap_impl.h"
 
 /* The main routing objects are
  *
@@ -31,9 +33,24 @@
  *    creates a fib entry for 6.6.0.0/16. Every route in the main and
  *    local tables gets a fib entry, except IPv6 multicast, link-local
  *    and source-specific routes.
+ *
+ * Every fib entry owns one rule in the VCAP LPM, used for UC IPv4 and IPv6
+ * routing. HW picks the match found at the highest address in the VCAP LPM.
+ * To ensure the longest prefix match we make sure to order the entries
+ * according to mask length, with longer masks at higher addresses.
+ *
+ * A rule is an ARP entry action. If the DMAC written to HW is all zero, the
+ * chip will trap the frame, redirecting it to the CPU.
+ *
+ * IPv6 link-local traffic is explicitly trapped. Only frames that matched an
+ * ingress router leg reach the LPM lookup at all, which the leg base MAC
+ * together with ANA_L3_VLAN_CFG.VLAN_RLEG_ENA and
+ * ANA_L3_RLEG_CTRL.RLEG_IP6_UC_ENA decide, so link-local traffic switched
+ * inside a VLAN is not affected.
  */
 
 #define SPARX5_RLEG_USE_GLOBAL_BASE_MAC	2
+#define SPARX5_LINK_LOCAL_PREFIX_LEN	10
 
 struct sparx5_rr_fib6_entry_info {
 	struct fib6_info **rt_arr;
@@ -79,6 +96,24 @@ struct sparx5_iaddr {
 	enum sparx5_rr_l3_version version;
 };
 
+/* Order longer prefixes at high addresses. */
+static u32 sparx5_rr_lpm_prio(u32 prefix_len)
+{
+	return 128 - prefix_len;
+}
+
+static u16 sparx5_rr_lpm_proto(const struct sparx5_iaddr *addr)
+{
+	return addr->version == SPARX5_IPV4 ? ETH_P_IP : ETH_P_IPV6;
+}
+
+enum sparx5_rr_fib_type {
+	SPARX5_RR_FIB_TYPE_TRAP,
+	SPARX5_RR_FIB_TYPE_UNICAST,
+	SPARX5_RR_FIB_TYPE_PROHIBIT,
+	SPARX5_RR_FIB_TYPE_UNREACHABLE,
+};
+
 struct sparx5_rr_fib_key {
 	struct sparx5_iaddr addr;
 	u32 prefix_len;
@@ -87,8 +122,10 @@ struct sparx5_rr_fib_key {
 
 struct sparx5_rr_fib_entry {
 	struct sparx5_rr_fib_key key;
+	enum sparx5_rr_fib_type type;
 	struct rhash_head ht_node; /* Router member */
 	struct list_head fib_node; /* Router member, all fib entries */
+	struct sparx5_rr_hw_route hw_route;
 	struct sparx5_rr_fib_info fi;
 };
 
@@ -133,6 +170,19 @@ static int sparx5_rr_fib_info_nhs(struct sparx5_rr_fib_info *fi)
 	}
 }
 
+static u8 sparx5_rr_fib_info_type(struct sparx5_rr_fib_info *fi)
+{
+	switch (fi->version) {
+	case SPARX5_IPV4:
+		return fi->fen4_info.type;
+	case SPARX5_IPV6:
+		return fi->fe6_info.rt_arr[0]->fib6_type;
+	default:
+		WARN_ON(1);
+		return RTN_UNSPEC;
+	}
+}
+
 static u32 sparx5_rr_fib_info_tb_id(struct sparx5_rr_fib_info *fi)
 {
 	switch (fi->version) {
@@ -271,6 +321,48 @@ static void sparx5_rr_fib_info_to_fib_key(struct sparx5_rr_fib_info *fi,
 	}
 }
 
+/* Build the little-endian mask a VCAP u128 key expects. Caller must ensure
+ * 0 <= logmask <= 128.
+ */
+static void sparx5_rr_inet6_make_mask_le(int logmask, u8 *mask)
+{
+	int byte_prefix = logmask / BITS_PER_BYTE;
+	const int len = sizeof(struct in6_addr);
+	int rem = logmask % BITS_PER_BYTE;
+
+	memset(mask, 0, len);
+
+	for (int i = 0; i < byte_prefix; i++)
+		mask[len - 1 - i] = 0xff;
+
+	if (rem)
+		mask[len - 1 - byte_prefix] = GENMASK(7, 7 - rem + 1);
+}
+
+static int sparx5_rr_lpm_rule_xip_add(struct vcap_rule *rule,
+				      struct sparx5_iaddr *addr, u32 prefix_len)
+{
+	struct vcap_u128_key addr_key;
+	u32 mask, iaddr;
+
+	switch (addr->version) {
+	case SPARX5_IPV4:
+		mask = ntohl(inet_make_mask(prefix_len));
+		iaddr = ntohl(addr->ipv4);
+
+		return vcap_rule_add_key_u32(rule, VCAP_KF_IP4_XIP, iaddr,
+					     mask);
+	case SPARX5_IPV6:
+		sparx5_rr_inet6_make_mask_le(prefix_len, addr_key.mask);
+		vcap_netbytes_copy(addr_key.value, addr->ipv6.s6_addr, 16);
+
+		return vcap_rule_add_key_u128(rule, VCAP_KF_IP6_XIP, &addr_key);
+	default:
+		WARN_ON(1);
+		return -EINVAL;
+	}
+}
+
 static struct sparx5_rr_router_leg *
 sparx5_rr_leg_find_by_dev(struct sparx5 *sparx5, struct net_device *dev)
 {
@@ -332,6 +424,35 @@ static void sparx5_rr_fib_entry_remove(struct sparx5 *sparx5,
 			       sparx5_rr_fib_entry_ht_params);
 }
 
+static enum sparx5_rr_fib_type sparx5_rr_rtm_type2fib_type(u8 type)
+{
+	switch (type) {
+	case RTN_UNICAST:
+		return SPARX5_RR_FIB_TYPE_UNICAST;
+	case RTN_LOCAL:
+	case RTN_BLACKHOLE:
+		return SPARX5_RR_FIB_TYPE_TRAP;
+	case RTN_PROHIBIT:
+		return SPARX5_RR_FIB_TYPE_PROHIBIT;
+	case RTN_UNREACHABLE:
+		return SPARX5_RR_FIB_TYPE_UNREACHABLE;
+	default:
+		return SPARX5_RR_FIB_TYPE_TRAP;
+	}
+}
+
+static enum sparx5_rr_fib_type
+sparx5_rr_fib_info_fib_type(struct sparx5_rr_fib_info *fi)
+{
+	enum sparx5_rr_fib_type type;
+
+	type = sparx5_rr_rtm_type2fib_type(sparx5_rr_fib_info_type(fi));
+	if (fi->version == SPARX5_IPV4 && fi->fen4_info.dscp)
+		return SPARX5_RR_FIB_TYPE_TRAP;
+
+	return type;
+}
+
 static void
 sparx5_rr_fib_entry_fib4_info_set(struct sparx5_rr_fib_entry *fib_entry,
 				  struct fib_entry_notifier_info *fen4_info)
@@ -403,6 +524,7 @@ sparx5_rr_fib_entry_create(struct sparx5 *sparx5, struct sparx5_rr_fib_key *key,
 
 	memcpy(&fib_entry->key, key, sizeof(*key));
 	sparx5_rr_fib_info_init(&fib_entry->fi, fi->version);
+	fib_entry->type = sparx5_rr_fib_info_fib_type(fi);
 
 	err = sparx5_rr_fib_entry_fib_info_add(fib_entry, fi);
 	if (err)
@@ -424,11 +546,110 @@ sparx5_rr_fib_entry_create(struct sparx5 *sparx5, struct sparx5_rr_fib_key *key,
 	return ERR_PTR(err);
 }
 
+static int
+sparx5_rr_lpm_arp_entry_create(struct sparx5 *sparx5,
+			       struct sparx5_iaddr *addr,
+			       u32 prefix_len, unsigned char mac[ETH_ALEN],
+			       u16 evmid, struct sparx5_rr_hw_route *hw_route)
+{
+	struct net_device *pdev = sparx5->router->port_dev;
+	struct vcap_control *vctrl = sparx5->vcap_ctrl;
+	u32 priority = sparx5_rr_lpm_prio(prefix_len);
+	struct vcap_rule *rule;
+	u32 mac_msb, mac_lsb;
+	int err;
+
+	sparx5_rr_split_mac(mac, 32, &mac_msb, &mac_lsb);
+
+	rule = vcap_alloc_rule(vctrl, pdev, VCAP_CID_PREROUTING_L0,
+			       VCAP_USER_L3, priority, 0);
+	if (IS_ERR(rule))
+		return PTR_ERR(rule);
+
+	err = sparx5_rr_lpm_rule_xip_add(rule, addr, prefix_len);
+	if (err)
+		goto out;
+	err = vcap_rule_add_key_u32(rule, VCAP_KF_AFFIX, 0, 0);
+	if (err)
+		goto out;
+	err = vcap_rule_add_key_bit(rule, VCAP_KF_DST_FLAG, VCAP_BIT_1);
+	if (err)
+		goto out;
+	err = vcap_rule_add_action_u32(rule, VCAP_AF_MAC_MSB, mac_msb);
+	if (err)
+		goto out;
+	err = vcap_rule_add_action_u32(rule, VCAP_AF_MAC_LSB, mac_lsb);
+	if (err)
+		goto out;
+	err = vcap_rule_add_action_u32(rule, VCAP_AF_ARP_VMID, evmid);
+	if (err)
+		goto out;
+	err = vcap_rule_add_action_bit(rule, VCAP_AF_ARP_ENA, VCAP_BIT_1);
+	if (err)
+		goto out;
+
+	err = vcap_val_add_rule(rule, sparx5_rr_lpm_proto(addr));
+	if (!err) {
+		hw_route->vrule_id = rule->id;
+		hw_route->vrule_id_valid = true;
+	}
+out:
+	vcap_free_rule(rule);
+
+	return err;
+}
+
+/* After the lookup vcap_del_rule() cannot fail, so the caller always
+ * drops the rule id.
+ */
+static void sparx5_rr_lpm_rule_del(struct sparx5 *sparx5, u32 vrule_id,
+				   const char *what)
+{
+	int err;
+
+	err = vcap_del_rule(sparx5->vcap_ctrl, sparx5->router->port_dev,
+			    vrule_id);
+	if (err)
+		dev_err(sparx5->dev, "Failed to delete %s LPM rule %u: %pe\n",
+			what, vrule_id, ERR_PTR(err));
+}
+
+static int sparx5_rr_fib_entry_hw_apply(struct sparx5 *sparx5,
+					struct sparx5_rr_fib_entry *fib_entry)
+{
+	unsigned char mac[ETH_ALEN] __aligned(2);
+
+	switch (fib_entry->type) {
+	/* Ensure kernel can respond with correct ICMP packets. */
+	case SPARX5_RR_FIB_TYPE_UNREACHABLE:
+	case SPARX5_RR_FIB_TYPE_PROHIBIT:
+	/* Trap traffic to the device, even with a default route. */
+	case SPARX5_RR_FIB_TYPE_TRAP:
+	/* Forwarding through a nexthop is not offloaded, so unicast
+	 * routes trap and the kernel forwards them.
+	 */
+	case SPARX5_RR_FIB_TYPE_UNICAST:
+		eth_zero_addr(mac);
+		return sparx5_rr_lpm_arp_entry_create(sparx5,
+						      &fib_entry->key.addr,
+						      fib_entry->key.prefix_len,
+						      mac, 0,
+						      &fib_entry->hw_route);
+	default:
+		dev_warn(sparx5->dev, "Fib entry offload, unhandled type=%d\n",
+			 fib_entry->type);
+		return -EINVAL;
+	}
+}
+
 static void sparx5_rr_fib_entry_destroy(struct sparx5 *sparx5,
 					struct sparx5_rr_fib_entry *fib_entry)
 {
 	list_del(&fib_entry->fib_node);
 	sparx5_rr_fib_entry_remove(sparx5, fib_entry);
+	if (fib_entry->hw_route.vrule_id_valid)
+		sparx5_rr_lpm_rule_del(sparx5, fib_entry->hw_route.vrule_id,
+				       "route");
 	sparx5_rr_fib_info_put(&fib_entry->fi);
 	kfree(fib_entry);
 }
@@ -444,6 +665,8 @@ sparx5_rr_fib_entry_fi_replace(struct sparx5_rr_fib_entry *fib_entry,
 	sparx5_rr_fib_info_init(fi, fi->version);
 
 	sparx5_rr_fib_info_put(&old_fi);
+
+	fib_entry->type = sparx5_rr_fib_info_fib_type(&fib_entry->fi);
 }
 
 static void sparx5_rr_leg_base_mac_set(struct sparx5 *sparx5,
@@ -561,6 +784,35 @@ static void sparx5_rr_leg_hw_deinit(struct sparx5 *sparx5,
 		 sparx5, REW_RLEG_CTRL(leg->vmid));
 }
 
+static int sparx5_rr_lpm_link_local_create(struct sparx5 *sparx5)
+{
+	unsigned char zero_mac[ETH_ALEN];
+	struct sparx5_iaddr addr = { };
+
+	eth_zero_addr(zero_mac);
+
+	/* Trap traffic to fe80::/10 */
+	addr.version = SPARX5_IPV6;
+	addr.ipv6.in6_u.u6_addr8[0] = 0xfe;
+	addr.ipv6.in6_u.u6_addr8[1] = 0x80;
+
+	return sparx5_rr_lpm_arp_entry_create(sparx5, &addr,
+					      SPARX5_LINK_LOCAL_PREFIX_LEN,
+					      zero_mac, 0,
+					      &sparx5->router->link_local);
+}
+
+static void sparx5_rr_lpm_link_local_destroy(struct sparx5 *sparx5)
+{
+	struct sparx5_rr_hw_route *llocal = &sparx5->router->link_local;
+
+	if (!llocal->vrule_id_valid)
+		return;
+
+	sparx5_rr_lpm_rule_del(sparx5, llocal->vrule_id, "link-local trap");
+	llocal->vrule_id_valid = false;
+}
+
 static struct sparx5_rr_router_leg *
 __sparx5_rr_leg_alloc(struct sparx5 *sparx5, struct net_device *dev, u16 vmid,
 		      u16 vid)
@@ -753,6 +1005,7 @@ static int sparx5_rr_fib_replace(struct sparx5 *sparx5,
 {
 	struct sparx5_rr_fib_entry *fib_entry;
 	struct sparx5_rr_fib_key key;
+	int err;
 
 	if (sparx5_rr_fib_info_should_ignore(fi))
 		return 0;
@@ -763,15 +1016,22 @@ static int sparx5_rr_fib_replace(struct sparx5 *sparx5,
 	sparx5_rr_fib_info_to_fib_key(fi, &key);
 
 	fib_entry = sparx5_rr_fib_entry_lookup(sparx5, &key);
-	if (!fib_entry) {
-		/* Holds refs to kernel fib_info */
-		fib_entry = sparx5_rr_fib_entry_create(sparx5, &key, fi);
-		return PTR_ERR_OR_ZERO(fib_entry);
+	if (fib_entry) {
+		sparx5_rr_fib_entry_fi_replace(fib_entry, fi);
+		return 0;
 	}
 
-	sparx5_rr_fib_entry_fi_replace(fib_entry, fi);
+	/* Holds refs to kernel fib_info */
+	fib_entry = sparx5_rr_fib_entry_create(sparx5, &key, fi);
+	if (IS_ERR(fib_entry))
+		return PTR_ERR(fib_entry);
 
-	return 0;
+	/* The kernel routes whatever the hardware does not hold. */
+	err = sparx5_rr_fib_entry_hw_apply(sparx5, fib_entry);
+	if (err)
+		sparx5_rr_fib_entry_destroy(sparx5, fib_entry);
+
+	return err;
 }
 
 static void sparx5_rr_fib4_event_work(struct work_struct *work)
@@ -787,8 +1047,9 @@ static void sparx5_rr_fib4_event_work(struct work_struct *work)
 	case FIB_EVENT_ENTRY_REPLACE:
 		err = sparx5_rr_fib_replace(sparx5, &fib_work->fi);
 		if (err)
-			dev_warn(sparx5->dev, "FIB replace failed, ip=%pI4h\n",
-				 &fib_work->fi.fen4_info.dst);
+			dev_warn_ratelimited(sparx5->dev,
+					     "FIB replace failed, ip=%pI4h\n",
+					     &fib_work->fi.fen4_info.dst);
 
 		break;
 	case FIB_EVENT_ENTRY_DEL:
@@ -918,7 +1179,8 @@ static void sparx5_rr_fib6_event_work(struct work_struct *work)
 	case FIB_EVENT_ENTRY_REPLACE:
 		err = sparx5_rr_fib_replace(sparx5, fi);
 		if (err)
-			dev_warn(sparx5->dev, "FIB 6 replace failed.\n");
+			dev_warn_ratelimited(sparx5->dev,
+					     "FIB 6 replace failed.\n");
 
 		break;
 
@@ -1505,6 +1767,20 @@ int sparx5_rr_router_init(struct sparx5 *sparx5)
 
 	sparx5->router = r;
 
+	/* The VCAP API needs a port net_device, any port will do. */
+	for (int i = 0; i < sparx5->data->consts->n_ports; i++) {
+		if (!sparx5->ports[i])
+			continue;
+
+		r->port_dev = sparx5->ports[i]->ndev;
+		if (r->port_dev)
+			break;
+	}
+	if (!r->port_dev) {
+		err = -ENXIO;
+		goto err_workqueue_destroy;
+	}
+
 	sparx5_rr_port_fwd_update(sparx5);
 
 	/* Enable routing and global router options */
@@ -1531,11 +1807,15 @@ int sparx5_rr_router_init(struct sparx5 *sparx5)
 		 ANA_ACL_VCAP_S2_MISC_CTRL_ACL_RT_SEL, sparx5,
 		 ANA_ACL_VCAP_S2_MISC_CTRL);
 
+	err = sparx5_rr_lpm_link_local_create(sparx5);
+	if (err)
+		goto err_router_hw_deinit;
+
 	r->fib_nb.notifier_call = sparx5_rr_fib_event;
 	err = register_fib_notifier(&init_net, &r->fib_nb,
 				    sparx5_rr_router_fib_dump_flush, NULL);
 	if (err)
-		goto err_router_hw_deinit;
+		goto err_link_local_destroy;
 
 	r->inetaddr_nb.notifier_call = sparx5_rr_inetaddr_event;
 	err = register_inetaddr_notifier(&r->inetaddr_nb);
@@ -1574,8 +1854,13 @@ int sparx5_rr_router_init(struct sparx5 *sparx5)
 	unregister_inetaddr_notifier(&r->inetaddr_nb);
 err_unreg_fib_notifier:
 	unregister_fib_notifier(&init_net, &r->fib_nb);
+err_link_local_destroy:
+	flush_workqueue(r->sparx5_router_owq);
+	sparx5_rr_fib_flush(sparx5);
+	sparx5_rr_lpm_link_local_destroy(sparx5);
 err_router_hw_deinit:
 	sparx5_rr_router_hw_deinit(sparx5);
+err_workqueue_destroy:
 	destroy_workqueue(r->sparx5_router_owq);
 	sparx5_rr_fib_flush(sparx5);
 err_fib_ht_destroy:
@@ -1608,6 +1893,7 @@ void sparx5_rr_router_deinit(struct sparx5 *sparx5)
 	mutex_lock(&router->lock);
 	sparx5_rr_fib_flush(sparx5);
 	sparx5_rr_router_legs_flush(sparx5);
+	sparx5_rr_lpm_link_local_destroy(sparx5);
 	sparx5_rr_router_hw_deinit(sparx5);
 	sparx5->router = NULL;
 	mutex_unlock(&router->lock);

-- 
2.52.0


