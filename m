Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241B0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 04:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VsLnoyx9;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=U5U6SyzF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ievG4gtIJZqbxb7kjMwt2Kt3tHlF2aOCfMJtV0YQYdE=; b=VsLnoyx9MQjbchROX28+p1WdnY
	2CoDXEbXHwY35LL4EX7+pOsTPOmN2ldEvWmw5nTcjkMxL1Ks+YbDicOM9LDkxOWWnwBbnvtEGdm5I
	yMhbZiHt4RecY5aV0yKplnreCOcDHRsfcOxOAA8iBOxZsQr3hwutghMG2KX4hrzd9QaX+Vglb1x7H
	gDWBUKmV3eUjqXbjCIjF//vVyVAmP5LuQjD9+ZV8Tnfn0famurcXyGtDLNID14If86FgGZKEkeQ7N
	AAUKPEF79FnS35cVgUzdwcGHnf0OSCyz2ygIFRfqoWQNNJK2xIduacD+j0C34SDAX1cadcQaIiq8+
	Z1KADztg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEvR-00000002UhN-18U2;
	Sat, 12 Dec 2026 04:41:37 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEvO-00000002Ugb-2Un0
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 04:41:35 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa204f7;
	Sat, 12 Dec 2026 12:41:31 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	netdev@vger.kernel.org
Cc: Quentin Freimanis <quentin@q-lab.dev>,
	Simon Horman <horms@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: sparx5: set up the injection timer before register_netdev()
Date: Sat, 12 Dec 2026 12:41:29 +0800
Message-ID: <20261212044129.2936026-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2688e616103a1kunmd70c1da31034bc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGk4dVksfSUwfHRkZSBkdT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=U5U6SyzFldcCpPvlEyW0atjsweisILoxFbyBU2Va/0QhgNO1FOgolqcjkXAuTMyphmKdNMZu4n69yfbAWUSSBSC0qkTeZdpSxOIMAN7EnIfzEXKMq0w3xWLNTrpd/W5mdxvF8pntA9jFKw9uWuwcl0jaG+E+zj14DqKlW9S+Myk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ievG4gtIJZqbxb7kjMwt2Kt3tHlF2aOCfMJtV0YQYdE=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_204134_904345_AFBA8A44 
X-CRM114-Status: GOOD (  16.73  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sparx5_register_netdevs() publishes each port netdev with
register_netdev() and only then calls sparx5_port_inj_timer_setup(),
which runs hrtimer_setup() on port->inj_timer.  register_netdev()
releases the rtnl mutex before returning, so once it has returned the
netdev is visible and the port can be brought up and used from
userspace while the hrtimer is still all zero: port->inj_timer comes
from the zeroed netdev private area and nothing else initializes it.

In that window, a transmit that fills the injection queue hits the
QS_INJ_STATUS watermark in sparx5_inject() and calls
hrtimer_start() on the uninitialized timer
(drivers/net/ethernet/microchip/sparx5/sparx5_packet.c:223).  On a
kernel without CONFIG_DEBUG_OBJECTS_TIMERS this dereferences the NULL
timer->base in hrtimer_start_range_ns() and oopses; with debugobjects
enabled it reports "ODEBUG: assert_init not available ... object type:
hrtimer hint: 0x0" and fixes the object up with a stub timer.  The
watermark path is only taken with manual injection (fdma_irq <= 0,
e.g. no "fdma" interrupt in the device tree).

Trace from a v7.3 QEMU guest with CONFIG_DEBUG_OBJECTS_TIMERS=y,
running the unmodified sparx5 driver as an out-of-tree module: a
kretprobe held the probe for 2 s right after register_netdev() while
a packet generator drove the xmit path during the hold, and the
following appeared in 3/3 runs:

 ODEBUG: assert_init not available (active state 0) object: ...
 WARNING: lib/debugobjects.c:629 at debug_print_object+0xd1/0x120, CPU#1: kworker/1:2/58
 Call Trace:
  <TASK>
  debug_object_assert_init+0x1c2/0x250
  hrtimer_start_range_ns+0x34/0x110
  sparx5_port_xmit_impl+0x681/0x6e0 [sparx5_switch]
  dev_hard_start_xmit+0xd5/0x3a0
  sch_direct_xmit+0x182/0x420
  </TASK>

Move sparx5_port_inj_timer_setup() in front of register_netdev().  The
setup only takes the timer address and a static callback, so it does
not depend on anything register_netdev() does; the failure path is
unchanged because a timer that has not been started needs no
cancellation.

Found by a static analysis of probe() ordering in network drivers.

Fixes: f3cad2611a77 ("net: sparx5: add hostmode with phylink support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/net/ethernet/microchip/sparx5/sparx5_netdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN, lockdep and
CONFIG_DEBUG_OBJECTS_TIMERS=y, with the sparx5 driver built from the
unmodified source as an out-of-tree module, bound to a test platform
device with a hand-built device node and stubbed memory-mapped
registers.  A kretprobe held the probe for 2 s right after
register_netdev() and a packet generator drove the xmit path during
the hold: the ODEBUG report and the WARNING above appeared in 3/3
runs.  With this patch applied the same test gave no report in 1/1 run
and the injection timer was only started after being set up.  The
natural window without the kretprobe hold was not attempted.
checkpatch --strict is clean apart from a false-positive unknown
commit id warning for the Fixes: tag.  The order is the same on master
b3b75d4f18c4, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_netdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_netdev.c
index b3725cf2dd44..035c0636778b 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_netdev.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_netdev.c
@@ -306,6 +306,7 @@ int sparx5_register_netdevs(struct sparx5 *sparx5)
 
 	for (portno = 0; portno < sparx5->data->consts->n_ports; portno++)
 		if (sparx5->ports[portno]) {
+			sparx5_port_inj_timer_setup(sparx5->ports[portno]);
 			err = register_netdev(sparx5->ports[portno]->ndev);
 			if (err) {
 				dev_err(sparx5->dev,
@@ -313,7 +314,6 @@ int sparx5_register_netdevs(struct sparx5 *sparx5)
 					portno);
 				return err;
 			}
-			sparx5_port_inj_timer_setup(sparx5->ports[portno]);
 		}
 	return 0;
 }
-- 
2.43.0


