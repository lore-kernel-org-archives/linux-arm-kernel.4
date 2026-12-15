Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25170606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 07:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d3BKQw98;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=El0FGsrU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GCIh1LuGiIxz2MyTbUOSDg9enX2dy6j5qFlOYozdUP8=; b=d3BKQw98S/Y+bj
	12I72tkwrAFhc+eaCOVzELMlzi/wfGNau3ILm9ilCHIeRuA/X+YeJpYcik6ALm4jvX1RIFS90WNdO
	tzwkl2jJjndDrfMh1L3BhkGiGgHA7Zpsf06bfIRRat4DMV7pnreVRknhhPJSzsuZDbrvqmJKF7Ltt
	KmthRNhSmyfE8l1Gc4I0kRKjdbB9my1oyCsDgDss9/O0ojcyWkZtusMMFJ73cturLJqtDj2OWSFkh
	TQc+a79bxDA36sgW2ILQmf6lp7bIW8K6Rrm8319pKRum5o7f/BU6okQ3AbI7Hbb9e+3HaHyo6nO80
	mDGSsGQqzfx4hnZHEtKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNA0-00000009ona-2iPU;
	Tue, 15 Dec 2026 07:41:20 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdN9y-00000009onE-0rao
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 07:41:19 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso251462f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 23:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797320476; x=1797925276; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GCIh1LuGiIxz2MyTbUOSDg9enX2dy6j5qFlOYozdUP8=;
        b=El0FGsrUpaqkmvgeIhTB9UAbUdBMICJ6X+Rc6LlNce1WhotmKz9UA8HyW8wKQTX5by
         WBfpg6F/nMvJZDaX/EnbMFunMkWyOWgCHxH20nIps/37hnQ4muPjCVZKLfSzZRhu9JmY
         duq67Mn+ik4uThnWBRx0VVaH04eZ5Vm9AeTAZPQOQDShVYmHjA3etJMnVSP0CJQYf7Rt
         p+qgsRaCLuK3h8YLXwXaOyOHins6FT95l3fLAWUAQsdI7ObZIdqw7dSkNOPh51Ww6Y1o
         ziLuutYuGiw5/POIZczqKTPpnFzbpBgyLvMi8Wzmrk6BknhTKMbzySKKdvz05VkmH0rJ
         M5Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320476; x=1797925276;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCIh1LuGiIxz2MyTbUOSDg9enX2dy6j5qFlOYozdUP8=;
        b=aT+2NuUUuP+KdyCAJQJcacZiphfd3QCIrkBQ7lSYK0eNvfnRzn7R3hPqzesIExxsEU
         a9r7sujNCDvp0P58QnJJaBMCE+CitKPYOpVyXxNVV4oEpnKArf3qHvAnC37iNUSv4VIl
         orjrsfP4Lh0NfM0Sqpar0ArYtKA7k6iVSwarexmP9PtDSVur20fr4qLBb0BP8GeLS1/X
         3e++A3ypPXEIdRJ55f0G2owXtocmYTVC2nVnPGzWlvDtpRr68XXUfxvgRgWA50d1GMh3
         VZm9s2doXntWpEtHLe3HioHJXoloupSGJfral+jfuv/QdABshni/FPCxZFznQQuPWwmx
         NSIQ==
X-Forwarded-Encrypted: i=1; AL+hErFqbkf+L2p5beFPgsSwD9PwrEu12g9SyyXcnoWOR4IATomi0MQKH6C6RZ1h0xsioD6PsrxArdlb+RvLGD1Vwl88@lists.infradead.org
X-Gm-Message-State: APuU4Z9PAE3Q2awl2Ciy+FEXs7foOTlcFreFaH2NDuKtHwyg4l4T8ttI
	0KM5gRpfe9VWix1L3NGZdIitgpKK0A3BH0biqhTRd7CgrI/e+16Ft88J
X-Gm-Gg: AZFdTZebCGfkkEI42ktYIy8xM6Y68cghvoEhDt6/1KlgABmlPnyGxAj/ZpzVxjBmkj4
	cXeylL4Edhn4Io5ScIEa5hyvpZFmqah+DO7Qng54IgUvWlHKl2zYrug+0fShmLKK04Mgl9efwSE
	vpUdlH67LLHm8uYvwsLZjoy9QKYV/fVIUDIZsnMzlGhjKkhG7e5f0jc6+EyQkTGnIL1nX+S9UIl
	0xjVig5CrlsocIeIJbV4+xL5askiy2oiyAsHtRYenYbwlmQ9L2nY5kP993BSYt2S8VuXhdP58GL
	GUotaPfqa+GBZ+2kjxyaDetQn9oxB4A0UQ0+94L0WA73v9pyfl3qyQthjbnYv0lR5PHlHF8FWm2
	X5wXJyhze2shMHZ4MClM08ZKxHWDEK2Feoq5QAPbeXZcgRsuAoPwUBpKzNvEdIJm4BCz+Rwsn6Q
	X/Bg9hbK/BMXjYSIT0LvyzXeYh68M3ycHSdyXa1K0EOXyb43NDjCqC5UdsGbjFze7jKdwCU8633
	nzA8DCrPploBLbjLdR1BriNPOkNrpe+iZro/BDgcsWx96CH2a8n5mZZVvglCyw3hrs8c2foJkO+
	qwC8V8PLN5NwO+Dkv+J3UfZmAyhgGnDUNbrtLqz4NJnxNhZ7CWgki2UYsIpZ/3XF92cnfQzE8A1
	kkUdfVEksoTs8CehPwTFYgqHK1+o4x6OGsJQMfW9s/8f5Sbtxb/gB7Pp8rJxFuM0ZnrF1Tw+xbd
	J25thdoZfTQyxwvaW+
X-Received: by 2002:a05:600c:3511:b0:4bb:fb24:c500 with SMTP id 5b1f17b1804b1-4bc368c4387mr163463155e9.20.1797320475940;
        Mon, 14 Dec 2026 23:41:15 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm375530635e9.3.2026.12.14.23.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:41:15 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Junyang Han <han.junyang@zte.com.cn>,
	=?UTF-8?q?Stefan=20D=C3=B6singer?= <stefandoesinger@gmail.com>,
	Felix Fietkau <nbd@nbd.name>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/5] net: ethernet: zte: zx279128s: offload flows to and from WLAN interfaces
Date: Tue, 15 Dec 2026 07:41:11 +0000
Message-ID: <20261215074111.741074-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111144426.1321237-1-isasmendi.agus@gmail.com>
References: <20261111144426.1321237-1-isasmendi.agus@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_234118_341788_27969D8C 
X-CRM114-Status: GOOD (  51.24  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Agustin,

I read all five patches and ran them on my unit. The results come
first, then the code comments.

The short version: it works on my H3600 too, after one small fix for a
setup you probably did not test. The fix is at the end of this mail.

My test tree is v2 with the device tree changes I promised for v3 and
your traffic manager and BMU fixes, on v7.4-rc1 with the L2 cache off,
booted from RAM, plus your five patches and Felix's nf_tables patch.
The client is a PC Wi-Fi card on the 5 GHz AP (80 MHz, about -67 dBm),
the server is the same PC on lan4, the router does NAT, and the
flowtable has lan4 and the AP interface.

My first runs stalled after a few frames, in both directions. My test
puts the AP on its own routed network (10.20.0.0/24 on the AP
interface) instead of making it a port of br-lan. A station then sends
its routed frames to the AP interface's own address, which here is
08:aa:89:4a:54:0b, while the switch ports have :08.
zx_update_mac_tables() only puts the ports' addresses in the ONU MAC
table, so the fabric does not treat the injected frames as routed. They
never reach the classifier entry, and they are not trapped to the CPU
either: wlan_state counts them as injected with trapped=0, the CPU ring
gets nothing extra, and lan4's MAC counter only counts what the CPU
sends itself. The other direction works, but without the station's
ACKs every TCP flow stops. With the AP as a port of br-lan the stations
send to br-lan's address, which is in the table, and your patches work
as they are. I guess that is how you tested.

The fix adds the address of every AP interface bound to a WLAN port to
the ONU MAC table (not to the trap table), and updates the table when a
port is bound or released and when the interface changes its address.
It applies on top of your patch 4, feel free to fold it in.

With the fix, 20 s TCP transfers:

                          towards the client   from the client
  CPU path, no flowtable  146-148 Mbit/s       173-176 Mbit/s
  hw, AP routed           162-163 Mbit/s       281-301 Mbit/s
  hw, AP in br-lan        192-194 Mbit/s       281-290 Mbit/s

64 MiB transfers have matching SHA-256 sums both ways in both setups,
a 5 minute soak (32 runs with 16 MiB hash checks) had no failure, and
the kernel log stays clean. Taking the AP down and up tears the flows
down, and they go back to the hardware about 2 s after the station has
reconnected.

I also compared three ways to forward on the same kernel with iperf3,
AP routed, 15 s per run: cpu is no flowtable, sw is the flowtable
without "flags offload" (what the OpenWrt driver does with Wi-Fi flows
today, it declines them for the hardware), and hw is your patches.

                               cpu    sw     hw
  TCP to the client, 1 stream  150    151    162 Mbit/s
  TCP from the client, 1       155    258    270 Mbit/s
  TCP to the client, 4         135    147    160 Mbit/s
  TCP from the client, 4       173    268    298 Mbit/s

Router CPU load at a fixed UDP rate, both cores added up (200% is all
of it), three runs each for sw and hw:

                               cpu     sw         hw
  130 Mbit/s to the client     133%    79-85%     81-88%
  200 Mbit/s from the client   127%*   96-100%    66-75%
  * with 9% loss

So from the client the hardware path saves about a third of a core.
Towards the client it saves nothing I can measure: delivering from the
ring to the AP seems to cost about what the software flowtable costs,
and in hw mode most of it is on CPU0 (59-72% against 14-24% on CPU1).
I have not looked into why yet.

One more thing: in hw mode TCP from the client had 25 retransmissions
in 15 s with one stream and 100 with four, against none in sw mode.
Maybe reordering when a flow moves from the CPU to the fabric, I have
not checked.

Your coherent setup works here too. With the L2 cache off the CPU path
gets 144 to 159 Mbit/s towards the client (130 to 145 without it) and
170 to 180 from it (165 to 171). The MT7915 firmware loads with the
coherent DMA ops, and the 64 MiB transfers match both ways.

As I wrote before, this will go on top of my netdev series. These are
the parts that will move under you there:

- The switch binding will use ethernet-switch.yaml and ethernet-port
  like Rob asked, so your patches 1 and 2 need to follow that.
- Your traffic manager reset and your BMU fix will be folded into the
  driver patch.
- There is a new zx_sw_init_vlans() that fills the VLAN table of the
  bridge block (see below).
- zx_eth_probe() will look different, the DMA is started at the end of
  the probe and the error paths changed, so the hunks there will not
  apply.

On the code, mostly patch 3.

zx_wlan_port_of_egress() and zx_wlan_port_of_ingress() look up the
interface under rcu_read_lock() and then use the pointer after
rcu_read_unlock(). The reference is only taken later in
zx_wlan_port_get(). The flow offload work does not hold RTNL, so the
interface can go away in between. I think the reference has to be
taken inside the RCU section, and netdev_hold() with a tracker would
be nicer than dev_hold().

zx_wlan_is_ap() reads dev->ieee80211_ptr, which only exists with
CONFIG_CFG80211, so a COMPILE_TEST build without cfg80211 breaks. The
ingress hook also needs CONFIG_NETFILTER_INGRESS, without it
nf_register_net_hook() returns -EOPNOTSUPP, and the Kconfig only asks
for NETFILTER. Maybe the WLAN part should get its own Kconfig symbol
that depends on CFG80211 and NETFILTER_INGRESS, with stubs when it is
off. Then the plain switch driver does not need netfilter at all.

The marker in skb->cb[40]. mac80211 clears the cb before it hands the
frame up, but then the frame can go through GRO, and GRO keeps its own
control block in the cb. So a frame from the radio can reach the hook
with any byte in that place. As far as I can see the worst case is
that such a frame stays on the CPU path, so nothing breaks, but I
expect questions about private bytes in the cb that have to survive
other layers.

zx_wlan_rx_deliver() calls ip_fast_csum(iph, iph->ihl) with the ihl
from the frame. It only checks that 20 bytes are there, not that ihl
is at least 5 and that the whole header is inside the frame.

zx_wlan_trap_rx() finds the start of the frame by trying offsets 0 and
2 and looking for a valid ethertype. The comment talks about two other
layouts but there is only one other offset. Is there a bit in the
descriptor that says which layout it is? Guessing from the ethertype
can match by accident.

Two small ones in zx_eth_rx(). The 15 in "port >= 15" and "port - 15"
took me a moment, it is ZX_WLAN_PORT(0) - 1 because port is the
hardware ingress number minus one. A named constant or ZX_WLAN_PORT()
there would make that clear. And zx_wlan_trap_rx() reads the buffer
before the dma_rmb() that the normal path has in front of its memcpy.

zx_wlan_flow_held() walks all 128 flow slots for every TCP or UDP
frame the interface receives. That is fine for an RFC, a small hash
table would do later.

About VLANs. The VLAN table fix I sent you writes VIDs 2 to 4094 with
only the five switch ports as members, not the WLAN ports. Your hook
only injects untagged frames as far as I can see, so it should not
matter, but did you ever see a tagged frame go through the ring?

On the design question I cannot speak for netdev. From the driver's
side I am fine with this living in the switch driver.

When you have a version on top of the new series I will test it again
on my unit.

As with my series, I used an AI coding assistant for the debugging and
for the fix below. I checked the result and tested it on my unit as
described above.

Best regards,
Navid

-- >8 --
Subject: [PATCH] net: ethernet: zte: zx279128s: list bound AP addresses as routed MACs

A station sends its routed frames to the address of the AP interface it
is associated with. When the AP interface has an IP network of its own
instead of being a bridge port, that address is not one of the switch
ports' addresses, and the fabric does not treat the injected frames as
routed: they never reach the classifier entry and are lost, without a
trap to the CPU. Offloaded flows from such a station stall after their
first frames.

List the address of every AP interface bound to a WLAN port in the ONU
MAC table, next to the ports' own addresses, and update the table when a
port is bound or released and when the interface changes its address.
The trap table keeps only the ports' addresses.

Signed-off-by: Navid Ghahremani <ghahramani.navid@gmail.com>
---
 drivers/net/ethernet/zte/zx279128s-ppe.c  | 56 ++++++++++++++++-------
 drivers/net/ethernet/zte/zx279128s-wlan.c | 10 +++-
 2 files changed, 49 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/zte/zx279128s-ppe.c b/drivers/net/ethernet/zte/zx279128s-ppe.c
index e02d6bfbddd9..c4aaf15ce6d6 100644
--- a/drivers/net/ethernet/zte/zx279128s-ppe.c
+++ b/drivers/net/ethernet/zte/zx279128s-ppe.c
@@ -652,35 +652,59 @@ void zx_update_traps(struct zx_eth_adapter *adapter)
 	spin_unlock(&adapter->trap_lock);
 }
 
+/* Add @addr to @addrs unless it is there already; returns the new count */
+static int zx_mac_list_add(const u8 **addrs, int n, int max, const u8 *addr)
+{
+	int j;
+
+	for (j = 0; j < n; j++)
+		if (ether_addr_equal(addrs[j], addr))
+			return n;
+	if (n < max)
+		addrs[n++] = addr;
+	return n;
+}
+
 /*
  * Frames to the ports' own addresses reach the CPU through the trap table,
  * or with flow offload active, through the ONU MAC table, which marks them
  * as routed so that the classifier sees them first.  Addresses beyond the
- * trap table still reach the CPU as unknown unicast.  Called with ppe_lock
- * held, after an address or the offload state changed.
+ * trap table still reach the CPU as unknown unicast.
+ *
+ * The ONU MAC table also lists the addresses of the AP interfaces bound to
+ * WLAN ports.  A station sends its routed frames to the AP interface's own
+ * address when the interface has its own IP network (not a bridge port), and
+ * the fabric drops an injected frame to an address it does not know as
+ * routed, without a classifier lookup and without trapping it.
+ *
+ * Called with ppe_lock held, after an address, a WLAN port binding or the
+ * offload state changed.
  */
 void zx_update_mac_tables(struct zx_eth_adapter *adapter)
 {
 	static const u8 none[ETH_ALEN];
 	void __iomem *base = adapter->base;
-	const u8 *addrs[ZX_NUM_PORTS];
-	int i, j, n = 0;
+	const u8 *addrs[ZX_SPA_ONU_MAC_NUM];
+	int i, n = 0, nports;
 	u32 w[2];
 
 	lockdep_assert_held(&adapter->ppe_lock);
 
 	/* each distinct port address once */
-	for (i = 0; i < ZX_NUM_PORTS; i++) {
-		struct net_device *dev = adapter->ports[i];
-
-		if (!dev)
-			continue;
-		for (j = 0; j < n; j++)
-			if (ether_addr_equal(addrs[j], dev->dev_addr))
-				break;
-		if (j == n)
-			addrs[n++] = dev->dev_addr;
-	}
+	for (i = 0; i < ZX_NUM_PORTS; i++)
+		if (adapter->ports[i])
+			n = zx_mac_list_add(addrs, n, ZX_SPA_ONU_MAC_NUM,
+					    adapter->ports[i]->dev_addr);
+	nports = n;
+	/* then the bound AP interfaces, for the ONU MAC table only */
+	if (adapter->wlan)
+		for (i = 0; i < ZX_WLAN_PORTS; i++) {
+			struct net_device *vif = adapter->wlan->ports[i].vif;
+
+			if (vif)
+				n = zx_mac_list_add(addrs, n, ZX_SPA_ONU_MAC_NUM,
+						    vif->dev_addr);
+		}
 
 	for (i = 0; i < ZX_SPA_ONU_MAC_NUM; i++) {
 		zx_mac_words(adapter->ppe_active && i < n ? addrs[i] : none, w);
@@ -689,7 +713,7 @@ void zx_update_mac_tables(struct zx_eth_adapter *adapter)
 	}
 	for (i = 0; i < ZX_SPA_TRAP_DMAC_NUM; i++)
 		zx_set_trap_dmac(adapter, i,
-				 !adapter->ppe_active && i < n ? addrs[i] : none);
+				 !adapter->ppe_active && i < nports ? addrs[i] : none);
 }
 
 /*
diff --git a/drivers/net/ethernet/zte/zx279128s-wlan.c b/drivers/net/ethernet/zte/zx279128s-wlan.c
index 29970db47a41..47ce44e1755d 100644
--- a/drivers/net/ethernet/zte/zx279128s-wlan.c
+++ b/drivers/net/ethernet/zte/zx279128s-wlan.c
@@ -594,6 +594,8 @@ static int zx_wlan_port_get(struct zx_wlan *w, struct net_device *vif)
 		netdev_warn(vif, "no ingress hook: flows from this interface stay in software\n");
 	dev_hold(vif);
 	WRITE_ONCE(port->vif, vif);
+	/* its stations send routed frames to its own address */
+	zx_update_mac_tables(w->adapter);
 	dev_dbg(w->adapter->dev, "%s bound to WLAN port %#x\n", vif->name,
 		ZX_WLAN_PORT(free));
 	return free;
@@ -608,6 +610,7 @@ static void zx_wlan_port_put(struct zx_wlan *w, int slot)
 	if (!vif)
 		return;
 	WRITE_ONCE(port->vif, NULL);
+	zx_update_mac_tables(w->adapter);
 	for (i = 1; i < ZX_PPE_FLOWS; i++)
 		if (w->flow_key[i] && w->flow_port[i] == slot)
 			zx_wlan_flow_set(w->adapter, i, 0, 0);
@@ -705,12 +708,17 @@ static int zx_wlan_netdev_event(struct notifier_block *nb, unsigned long event,
 	struct net_device *dev = netdev_notifier_info_to_dev(ptr);
 	int i;
 
-	if (event != NETDEV_UNREGISTER || !zx_wlan_is_ap(dev))
+	if ((event != NETDEV_UNREGISTER && event != NETDEV_CHANGEADDR) ||
+	    !zx_wlan_is_ap(dev))
 		return NOTIFY_DONE;
 	mutex_lock(&w->adapter->ppe_lock);
 	for (i = 0; i < ZX_WLAN_PORTS; i++) {
 		if (w->ports[i].vif != dev)
 			continue;
+		if (event == NETDEV_CHANGEADDR) {
+			zx_update_mac_tables(w->adapter);
+			continue;
+		}
 		zx_ppe_wlan_flush(w->adapter, i);
 		zx_wlan_port_put(w, i);
 	}

