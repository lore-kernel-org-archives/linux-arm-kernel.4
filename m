Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9250C606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 12:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z0RHKHnE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=bgrBsAFU;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=h7WuxeRA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2PMEFJAsyHquqVU1UCMzTBhAqBpdAstKfFqGwqJRTug=; b=z0RHKHnEkY1zUo0yrOshbP+Z8s
	LFzo7DrUK4nwDupl6fAM+FhAT8AqHC2CfWO8zORnfwEE5sSH8TMkHt8Plh/PvKSJjN68Rw8GV/eRc
	3Zw3+ecDurgdik4YnCZD1OzTm2nqrRJdwOsGbipxhOCwJyw3rbFba1vweOplXbThkLcx07b9qIuG1
	IThSglA0QZzM6fyxMpOFnZBOjHcfWIrCTjzMKaATMFp0IRdTXZr+Uh1EvR6c/LS4CMJRcTB643kt0
	+Ef90m82DRzje9pwt8pDPJyXp9OxGzG8nW91sfJ3rWwC42BD3mmiY9dB7KXpYQjxwTLyQzNx4sia1
	Gtm/QYWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSW8-00000000IKK-2C5y;
	Fri, 04 Dec 2026 12:36:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSVf-00000000IDW-0tEj
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 12:35:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=CC:To:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender:
	Reply-To:Content-ID:Content-Description:In-Reply-To:References;
	bh=2PMEFJAsyHquqVU1UCMzTBhAqBpdAstKfFqGwqJRTug=; b=bgrBsAFU5Fo3JWrACL2UvAvBHw
	COv+NqdTW1/NfsrmYMAou5LKZouWX1U1fjl5TLZyjZEQCRZ9SRCyjpi1SpxBHP3vDeiiyhiXdamD4
	ckC7JvY1jxzbmDMfFF9ELmgRynN0CzOCDN4iAhnNGUF/ovM+PiYz7mYK18wHw6njHHte2yNNyCnLB
	17ahUXBMh1XGbZLvqChIbvMqDk3mcqYJ1h/+oq7dm7SR1qFaybVxx5QuxCs34ZTwn8zYANLFaNDsj
	22vxFQq6Kel8uPpIIIYw7me7hbqZ2G1P/NK1oGR08pwH9dxDV+LmxSxjc9XWeo4EJfe4AufSJTT0p
	ErL5HEpQ==;
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSVa-0000000EOCD-3T9B
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:35:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796387735; x=1827923735;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=SIjEKPzfT6jpyuRINylRfo9S7NBTqZTSSNE39IUNTms=;
  b=h7WuxeRA3Xneb47/GlRps+G9ovjmVgnZLIN9ZsH0a8yIw9VOz7x4riUf
   vIfGwF/7RFY24rkKgjc4jFT9lEM8IkOmlau3WCR59G+yKx/LRDQxkMu+j
   jFdY2fKJfxm/vG+B8oJ+/k6XEBWp+QPVDD5vaicE7cE+m9UY5TLfNsNbl
   LxPVYwkux9rKm1Q67iULjEOe+89HZu3H2fu0leTvdsiWpS4iboZsCouD3
   MOPkNhCPxuHXBxUxS9srLbao9dAEjWDfZnXsqM4Y0vjx5r0jAA8X5FIW1
   unaQhGtrtFYigLT9ab7IIQ5bUhaOTpKtFG3vOcnSJaCHydKpCcuVV8QKU
   w==;
X-CSE-ConnectionGUID: Gb6yGFYgRy2srXi0/dn2IA==
X-CSE-MsgGUID: J86gtr+vSeWyTF/9zr4bzQ==
X-IronPort-AV: E=Sophos;i="6.29,78,1794898800"; 
   d="scan'208";a="78372893"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 05:35:30 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 4 Dec 2026 05:35:21 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex01.mchp-main.com (10.10.85.143) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 4 Dec 2026 05:35:19 -0700
From: Daniel Machon <daniel.machon@microchip.com>
Date: Fri, 4 Dec 2026 13:35:18 +0100
Subject: [PATCH net] net: sparx5/lan969x: don't report host FDB entries to
 the bridge
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-sparx5-host-fdb-report-v1-1-6fb6ec0f9b5f@microchip.com>
X-B4-Tracking: v=1; b=H4sIAIWzEmsC/x3MMQqAMAxA0atIZgO1YlGvIg5qo2ZpS1JEEO9uc
 XzD/w8oCZPCWD0gdLFyDAVNXcF2LuEgZF8M1ljXWNOipkXuDs+oGXe/olCKktG0dnB+o94ZByV
 OQjvf/3iCQBnm9/0A5k3rfG0AAAA=
X-Change-ID: 20261203-sparx5-host-fdb-report-03296dce8606
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Steen Hegelund
	<Steen.Hegelund@microchip.com>, <UNGLinuxDriver@microchip.com>, "Casper
 Andersson" <casper.casan@gmail.com>
CC: <netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>, "Kees
 Cook" <kees+treewide@kernel.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_123527_507023_BC4BD0E7 
X-CRM114-Status: GOOD (  17.52  )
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

Since commit 9f01cfbf2922 ("net: sparx5: Use Switchdev fdb events for
managing fdb entries"), the driver handles the FDB events of every
netdev in the system. The entries of a netdev that is not a sparx5 port
are trapped to the CPU as host entries, and, like port entries,
reported back to the bridge with SWITCHDEV_FDB_ADD_TO_BRIDGE on that
netdev.

For a foreign bridge port, such as a veth or tap in the offloaded
bridge, or a port of an unrelated software bridge, the report makes the
bridge entry extern_learn. On a VLAN-unaware bridge, where the driver
maps VID 0 to VID 1, it adds a second, extern_learn entry in VLAN 1
instead. The bridge does not age extern_learn entries, and the driver
never deletes them, so the learned entries of software bridges
accumulate, and `bridge fdb show` lists them as offloaded, although they
are bridged in software.

Only report the entries of sparx5 ports. Host entries are trapped to
the CPU and forwarded by the software bridge, so they are not
offloaded.

The issue was found by Sashiko while preparing LAG support for sparx5
and lan969x. It was reproduced on a lan9698 EV board with a static entry
on a veth in a software bridge, which `bridge fdb show` then lists as
"vlan 1 extern_learn offload":

  ip link add br1 type bridge
  ip link add veth0 type veth peer name veth1
  ip link set veth0 master br1
  ip link set br1 up
  ip link set veth0 up
  bridge fdb add 00:11:22:33:44:55 dev veth0 master static
  bridge fdb show dev veth0

An entry the bridge learns on the veth is listed the same way.

Fixes: 9f01cfbf2922 ("net: sparx5: Use Switchdev fdb events for managing fdb entries")
Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
---
 drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c b/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
index 57c58a3544714..391b37fb2c726 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
@@ -327,8 +327,10 @@ int sparx5_add_mact_entry(struct sparx5 *sparx5,
 	/* New entry? */
 	if (mact_entry->flags == 0) {
 		mact_entry->flags |= MAC_ENT_LOCK; /* Don't age this */
-		sparx5_fdb_call_notifiers(SWITCHDEV_FDB_ADD_TO_BRIDGE, addr, vid,
-					  dev, true);
+		/* Host entries are bridged in software, don't report them */
+		if (sparx5_netdevice_check(dev))
+			sparx5_fdb_call_notifiers(SWITCHDEV_FDB_ADD_TO_BRIDGE,
+						  addr, vid, dev, true);
 	}
 
 	return ret;

---
base-commit: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
change-id: 20261203-sparx5-host-fdb-report-03296dce8606

Best regards,
-- 
Daniel Machon <daniel.machon@microchip.com>


