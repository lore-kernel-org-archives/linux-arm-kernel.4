Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7330606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 23:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AulU5MZW;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=BNZ4tJdx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=w4wisNu3hwjblU71dyYZf226SxZPJoY8tjRAMeBKtO0=; b=AulU5MZWlKFFmtpHLqm8T02gYr
	HdngotGoS2XIvTVebCEZxvcqLlmt5oARYYQBHGDLyRXadgHMIAIUYAutWx1vg8EMZo5Ikt3/KBm65
	Lj5qqT4BNVeTt73lBj+0ftaukPQOEwmGwMveicGjgQlGKz8uzx11Ur2NJEsI2DmPepxOS0S7MGYwi
	H3pHw9L5iEs7QCHm8nM8O/hBmzfFK8ei9K77XPfscOib5HcpnWuXgX8FiSWCptNZfPtEmLvsCxTl3
	p+sfgKDo6MdREpjyd4KfTgTyM+xfOW8r73G/m99JwkO/PWHSrBeCi0fsyhnLtInvSPM6gx1ZXrIJ6
	w51GW3Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPXJ-00000000clx-3Gpu;
	Thu, 31 Dec 2026 23:26:21 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPXH-00000000clZ-1s0P
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 23:26:20 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-49d05d51553so59041965e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 31 Dec 2026 15:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sartura.hr; s=sartura; t=1798759577; x=1799364377; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w4wisNu3hwjblU71dyYZf226SxZPJoY8tjRAMeBKtO0=;
        b=BNZ4tJdxHUSKnxyvJoJmO6Y48vspe7XMoEVgqyB2xnYeOh1CGPJDUKvBqc5V8jPihb
         aqaE89ey1gKOriHCFSR8Y+GABH0hFl1nHdFgMSlV/keFgEGXWEf/Eku+Wsn197HEHNcQ
         aeLqqiE1XheOTe3jLBx7cH8mY4Gk4Ca7r9IW/uJK1ot6kCbMdx4YHAZWO2wcyhdfQfcm
         +sd3Hpe1IEiiO12ZfY2xqAY4MjGHYZxH+1ZIq9AkWH53XxUEEPVoVH9WWcRenw6HNHII
         EMOfee+AwUCvyHWuoXDuhOEEzNBO0ncg3A+sgjKEZt1Hf2G3jGJDfC2rv3ZRdULg8JmI
         GNNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798759577; x=1799364377;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w4wisNu3hwjblU71dyYZf226SxZPJoY8tjRAMeBKtO0=;
        b=VW85N+rBUlKKGAQD3IOB8a9L/GcFLQKy7uyJQEYKInUVceUr4nfvQauGVYlGldSWpD
         aYe2M+qYV7GKyZbnl5XLdxGDYAm2U0d4sUhkeT/6JOt3Zq2ApKfIyevv6/0fb6pLwYK+
         CaRVeTK9fIpnvD4OvzaKDrfLEt78b0hHBy2LA4IFkWZ0knFfgKiwyN9IFvLXBcW57giU
         IYP5VY6y9xzxcT1YUEuz/J/HS8Dpg82vJZ+39ZWO0KfRMDq/TjX9DSouMz9tz189mTEP
         oEtvYLA/cvsrtgSGtshxeaFYJNmKD5zmPDGnd8A6vVdH4+ghcfbGNECozHeah06fdEq8
         vuaQ==
X-Forwarded-Encrypted: i=1; AL+hErEsp6/KwrQOZtE+5L4man7TsiCiPXuEZ6dRYBAqHD46sgZ+xJ3GKGPzvvg9vqY6HCfGghpJJ2g259hnmKue9mju@lists.infradead.org
X-Gm-Message-State: AB4q+uHNdnF+Ewqi+IJ3t5L1OJqrUBESNK2+MWsQ0cvsK5EfBIBRz+Zx
	sAsW0r6oq+2r9uY2th7xv+BQTNGQqYo6AIMzIJ8mU0LvAisUOn9EgrA0i1qsO4l+mpI=
X-Gm-Gg: AZFdTZd/7Cpji9L7zRESuDB4xRtdtT0g9F6qYmQfJ/SbfKnx5+ESVoATWt+vtU4Oh8c
	452pzFfG6sSfk2yO9AY5IRD6jCfcTkKqyrYak0XCH9b1MjBEX43B/60Kr7aIYExjnpxp85Hp4Al
	1ZUp1sl3oX7htR/dqf3rv0BuOW1vDavfimhG7/3TQjVOBhQc7x4y85rSv55KPrx7CSVxQDQBlaz
	tfN0hUfvPG6db48/iIAwPj8e6rPAwsGb5Og4ewTLpPOTEu8XnYH4e4MwhWbnc4BiidTzmftNcRs
	cOdkRL7TiK5q1U5/TJy1RUcy/eb4NV49FN6j47UDv77zRtgDt0dcuDvYDcDRz/n2XMyCYJcs8CG
	ZTQfn1pq2R8Aoc0KFgKkXClCH0TthRMXRPqciPhOFrSrQGVMyBaBctE1Lp+Y/7Ill+pMzcVeDpO
	JGEs1X/uvCa79BepIukRxTG1A6qTGioum7RHDpTFYZfmwK1LPTGRQ/loJibfYvRZ0+yy6utrDsF
	//S9j5+0DquMFUhmqYfbf0lWB0xQ7ezwKEf1tdQU4tYGbACdqpAvX9az8l78hrstM3nSDJu/60V
	WoWOJ9BahY0rZouQWkAApvilhMdwd177Zg/lxN2pLUsMEUL5yK52rD5AyqCVD5bipf5ElvyOUjN
	/YVIjp98C5ixXfcnc86HCsEViaQCVJSMXSPLqp9+bq5gHrfRkIYThiUHkAvmq/ejTklwQqtEpaL
	sdUjcvKvTlOLQ59f4QbV9SM/ubGa36dRC9DMYlKubI24ey
X-Received: by 2002:a05:600c:354c:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdcf8cf479mr539251485e9.19.1798759577386;
        Thu, 31 Dec 2026 15:26:17 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-125.globalnet.hr. [213.149.37.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1248171745e9.8.2026.12.31.15.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 15:26:17 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: daniel.machon@microchip.com,
	UNGLinuxDriver@microchip.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Steen.Hegelund@microchip.com,
	jensemil.schulzostergaard@microchip.com,
	lars.povlsen@microchip.com,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>,
	stable@vger.kernel.org
Subject: [PATCH net] net: sparx5: trap STP BPDUs and LLDP frames to the CPU
Date: Fri,  1 Jan 2027 00:23:47 +0100
Message-ID: <20261231232607.2686523-1-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_152619_532560_FE2951CF 
X-CRM114-Status: GOOD (  17.29  )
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
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sparx5 only programs the PAUSE discard action in the BPDU capture
register. The switch can flood STP BPDUs and LLDP frames to other
ports instead of delivering them to the CPU, leaving the Linux bridge
unable to see a superior root bridge.

Redirect the STP and LLDP destination addresses to the CPU and keep
discarding PAUSE frames. Leave the redirected frames unmarked in all
three RX paths so the bridge can forward BPDUs when STP is disabled
and LLDP when requested by the group forwarding mask. Other link-local
frames can still be forwarded in hardware and must retain their mark.

This follows the approach taken by Jens Emil Schulz Østergaard in the
Microchip BSP[1], but limits the exception to the two trapped addresses.

On a LAN9696 Tactical 1000, the bridge elected itself root instead of
the MikroTik CSS610. With the fix, it elected the CSS610 and forwarded
peer BPDUs only with STP disabled. LLDP crossed the bridge only with
bit 14 of group_fwd_mask set. Networking selftests were not run.

[1] Link: https://github.com/microchip-ung/linux/commit/c25834542b70c9951533

Fixes: d6fce5141929 ("net: sparx5: add switching support")
Cc: stable@vger.kernel.org
Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---
 .../microchip/sparx5/lan969x/lan969x_fdma.c   |  4 +---
 .../ethernet/microchip/sparx5/sparx5_fdma.c   |  6 +-----
 .../ethernet/microchip/sparx5/sparx5_main.h   | 19 +++++++++++++++++++
 .../ethernet/microchip/sparx5/sparx5_packet.c |  7 +------
 .../ethernet/microchip/sparx5/sparx5_port.c   | 12 +++++++++---
 5 files changed, 31 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c b/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
index 4123455e9bfa7..181978a469a4b 100644
--- a/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
+++ b/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
@@ -149,9 +149,7 @@ static struct sk_buff *lan969x_fdma_rx_get_frame(struct sparx5 *sparx5,
 
 	sparx5_ptp_rxtstamp(sparx5, skb, fi.timestamp);
 	skb->protocol = eth_type_trans(skb, skb->dev);
-
-	if (test_bit(port->portno, sparx5->bridge_mask))
-		skb->offload_fwd_mark = 1;
+	skb->offload_fwd_mark = sparx5_skb_offloaded(port, skb);
 
 	skb->dev->stats.rx_bytes += skb->len;
 	skb->dev->stats.rx_packets++;
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c b/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
index 6c6387cb8a505..86e3c8a44c7ab 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
@@ -181,11 +181,7 @@ static bool sparx5_fdma_rx_get_frame(struct sparx5 *sparx5, struct sparx5_rx *rx
 
 	sparx5_ptp_rxtstamp(sparx5, skb, fi.timestamp);
 	skb->protocol = eth_type_trans(skb, skb->dev);
-	/* Everything we see on an interface that is in the HW bridge
-	 * has already been forwarded
-	 */
-	if (test_bit(port->portno, sparx5->bridge_mask))
-		skb->offload_fwd_mark = 1;
+	skb->offload_fwd_mark = sparx5_skb_offloaded(port, skb);
 	skb->dev->stats.rx_bytes += skb->len;
 	skb->dev->stats.rx_packets++;
 	rx->packets++;
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_main.h b/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
index a5bcbfc67ecf2..44347f426a254 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_main.h
@@ -10,6 +10,7 @@
 #include <linux/types.h>
 #include <linux/phy/phy.h>
 #include <linux/netdevice.h>
+#include <linux/etherdevice.h>
 #include <linux/phy.h>
 #include <linux/if_vlan.h>
 #include <linux/bitmap.h>
@@ -116,6 +117,11 @@ enum sparx5_feature {
 #define XTR_QUEUE     0
 #define INJ_QUEUE     0
 
+/* Last octet of the reserved 01:80:c2:00:00:0x destination address. */
+#define SPX5_BPDU_STP		0x00
+#define SPX5_BPDU_PAUSE		0x01
+#define SPX5_BPDU_LLDP		0x0e
+
 #define FDMA_XTR_CHANNEL		6
 #define FDMA_INJ_CHANNEL		0
 #define FDMA_DCB_MAX			64
@@ -843,6 +849,19 @@ void sparx5_mirror_del(struct sparx5_mall_entry *entry);
 void sparx5_mirror_stats(struct sparx5_mall_entry *entry,
 			 struct flow_stats *fstats);
 
+static inline bool sparx5_skb_offloaded(const struct sparx5_port *port,
+					const struct sk_buff *skb)
+{
+	const u8 *dest = eth_hdr(skb)->h_dest;
+
+	/* The switch redirects these frames instead of forwarding them. */
+	if (unlikely(is_link_local_ether_addr(dest)) &&
+	    (dest[5] == SPX5_BPDU_STP || dest[5] == SPX5_BPDU_LLDP))
+		return false;
+
+	return test_bit(port->portno, port->sparx5->bridge_mask);
+}
+
 /* Clock period in picoseconds */
 static inline u32 sparx5_clk_period(enum sparx5_core_clockfreq cclock)
 {
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_packet.c b/drivers/net/ethernet/microchip/sparx5/sparx5_packet.c
index 14c9ae673e354..9bc0222a91c42 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_packet.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_packet.c
@@ -148,17 +148,12 @@ static void sparx5_xtr_grp(struct sparx5 *sparx5, u8 grp, bool byte_swap)
 		return;
 	}
 
-	/* Everything we see on an interface that is in the HW bridge
-	 * has already been forwarded
-	 */
-	if (test_bit(port->portno, sparx5->bridge_mask))
-		skb->offload_fwd_mark = 1;
-
 	/* Finish up skb */
 	skb_put(skb, byte_cnt - ETH_FCS_LEN);
 	eth_skb_pad(skb);
 	sparx5_ptp_rxtstamp(sparx5, skb, fi.timestamp);
 	skb->protocol = eth_type_trans(skb, netdev);
+	skb->offload_fwd_mark = sparx5_skb_offloaded(port, skb);
 	netdev->stats.rx_bytes += skb->len;
 	netdev->stats.rx_packets++;
 	netif_rx(skb);
diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_port.c b/drivers/net/ethernet/microchip/sparx5/sparx5_port.c
index 87aa0b7841359..9ece8a0ac5883 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_port.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_port.c
@@ -24,7 +24,10 @@ enum port_error {
 	SPX5_PERR_IFTYPE,
 };
 
-#define PAUSE_DISCARD        0xC
+/* ANA_CL_CAPTURE_BPDU_CFG has a two-bit action per address. */
+#define SPX5_BPDU_REDIR(slot)	BIT(2 * (slot))
+#define SPX5_BPDU_DISCARD(slot)	(3U << (2 * (slot)))
+
 #define ETH_MAXLEN           (ETH_DATA_LEN + ETH_HLEN + ETH_FCS_LEN)
 
 static void decode_sgmii_word(u16 lp_abil, struct sparx5_port_status *status)
@@ -1156,8 +1159,11 @@ int sparx5_port_init(struct sparx5 *sparx5,
 		 sparx5,
 		 QSYS_PAUSE_CFG(port->portno));
 
-	/* Discard pause frame 01-80-C2-00-00-01 */
-	spx5_wr(PAUSE_DISCARD, sparx5, ANA_CL_CAPTURE_BPDU_CFG(port->portno));
+	/* Redirect STP BPDUs and LLDP to the CPU and discard PAUSE frames. */
+	spx5_wr(SPX5_BPDU_REDIR(SPX5_BPDU_STP) |
+		SPX5_BPDU_DISCARD(SPX5_BPDU_PAUSE) |
+		SPX5_BPDU_REDIR(SPX5_BPDU_LLDP),
+		sparx5, ANA_CL_CAPTURE_BPDU_CFG(port->portno));
 
 	/* Discard SMAC multicast */
 	spx5_rmw(ANA_CL_FILTER_CTRL_FILTER_SMAC_MC_DIS_SET(0),
-- 
2.98.0


