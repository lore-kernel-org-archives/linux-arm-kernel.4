Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A51606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 12:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YN+x5K0G;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=aPu15wD0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:Message-ID:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NRT3IunVELiHuEXBxS2zbo0lOxtlB0DS0vPbzMa4q1A=; b=YN+x5K0GK/MV80xwg/JdEbEwYa
	8hRELr6EI+KcKenNeDIhPDLt6lQSc5tGc5iNlELa+4QpSe3jelW2qZGhnmyHnaTNbJoQdej1PH6DZ
	iqL4JFbUmBQLKee790sLWeOYSuvwLFK+As/01cPNy8wuKbSyAWZxXibGoXv93dlkCSvCaq75Hnf5R
	2wZyzmSMUcO3KdWz5Nh5hC2vomVTdGGMcbjUBofAGTyxPSIUcWFBZXslJ48aY8Yw908G61kKbjQEP
	RDyvHXiHqLElID/BL1NNSkSk1+n32boaCxLOcSTCruPjWWSyBn6Jl7N3PJRfK1QxHm7FMpFBLTG8S
	pWR8nUoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSXq-00000000Ij4-1mhv;
	Fri, 04 Dec 2026 12:37:46 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZSW7-00000000IHF-38bz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 12:36:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796387760; x=1827923760;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=u+Keb/r8bgnygwXiR535YJad9qh6CdbtMNp2xMCxhs8=;
  b=aPu15wD0qWzMXXU2MzIH3c5dGUewZPf9+zBiHXdM9L0D/p35nMKq3rsF
   7kUENF1p2cNQlCnVcQBFpbJLZEpbEzS3+7PkWEMyw8L3EHSoLE9s5aXoU
   HOwOqX1Ug15SSKpslMDdM3GAYVyY+SyeAB0xG08wPBiIzyS5UmVutCX+x
   GECdqAJ5bulS65V9bYX54mLTvQrHM9TCfa24z5xur3Y3mA0Lm8wjYs1Ws
   GHGVW6jRJch+mTL5/I3YfmcuXqVmu85IbowW9TZmPwEjQab1wsBFRIOS4
   l2NSSbpZTW6tbPc0kUEIaZh7DB2j43Q+KEuym5/kU3ks3sOrKu38Lk8Ot
   g==;
X-CSE-ConnectionGUID: ulbPJsX5QF2jfIhUjS/stg==
X-CSE-MsgGUID: wzBnb36iS0+CSK/CxUyF3w==
X-IronPort-AV: E=Sophos;i="6.29,78,1794898800"; 
   d="scan'208";a="298872375"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 04 Dec 2026 05:35:49 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Fri, 4 Dec 2026 05:35:48 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 4 Dec 2026 05:35:46 -0700
From: Daniel Machon <daniel.machon@microchip.com>
Date: Fri, 4 Dec 2026 13:35:45 +0100
Subject: [PATCH net-next] net: sparx5/lan969x: hold mact_lock while using a
 MAC table entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-sparx5-mact-entry-lock-v1-1-2a438292ba56@microchip.com>
X-B4-Tracking: v=1; b=H4sIAKCzEmsC/x3MQQrCMBBG4auUWTuQpNWKVxEXIf2rgzotkyCR0
 rsbXH6L9zbKMEGmS7eR4SNZFm3wh47SI+odLFMzBRdOPrie8xqtHvkdU2FosS+/lvTkcUiD66d
 5PHtQi1fDLPU/vpKisKIWuu37D7lD/A1yAAAA
X-Change-ID: 20261203-sparx5-mact-entry-lock-74c403df781e
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Steen Hegelund
	<Steen.Hegelund@microchip.com>, <UNGLinuxDriver@microchip.com>
CC: <netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>, "Kees
 Cook" <kees+treewide@kernel.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_043559_881845_FD5B38CE 
X-CRM114-Status: GOOD (  20.68  )
X-Spam-Score: -4.5 (----)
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

sparx5_add_mact_entry() looks up or adds a software MAC table entry
under mact_lock, drops the lock, programs the hardware, and only then
sets MAC_ENT_LOCK in the entry's flags. sparx5_mact_handle_entry() also
drops the lock after its list walk, and then reads MAC_ENT_MOVED from
the entry it found.

In the first gap, the MAC table pull can reap the entry as aged,
because MAC_ENT_LOCK is not set yet. In the second, the FDB work can
delete it through sparx5_del_mact_entry(). For a host entry, whose port
is a PGID, the reap also indexes sparx5->ports[] out of bounds.

Hold mact_lock in sparx5_add_mact_entry() from the lookup until the
flags are set, and in sparx5_mact_handle_entry() until it is done with
the entry. find_mact_entry() now expects the lock to be held.

The lock is now also held while the hardware entry is written and while
the bridge is notified with SWITCHDEV_FDB_ADD_TO_BRIDGE.
sparx5_del_mact_entry() already writes the hardware, and the reap
already notifies the bridge, with the lock held. The lock is only taken
by the FDB work and the MAC table pull, neither of which is on the
datapath.

This is in preparation for LAG support, which follows in a later
series.

Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
---
This does not fix a regression, so it is targeted at net-next.
---
 .../ethernet/microchip/sparx5/sparx5_mactable.c    | 25 ++++++++++++----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c b/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
index 57c58a3544714..023039270e2ba 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_mactable.c
@@ -261,7 +261,8 @@ static struct sparx5_mact_entry *find_mact_entry(struct sparx5 *sparx5,
 	struct sparx5_mact_entry *mact_entry;
 	struct sparx5_mact_entry *res = NULL;
 
-	mutex_lock(&sparx5->mact_lock);
+	lockdep_assert_held(&sparx5->mact_lock);
+
 	list_for_each_entry(mact_entry, &sparx5->mact_entries, list) {
 		if (mact_entry->vid == vid &&
 		    ether_addr_equal(mac, mact_entry->mac) &&
@@ -270,7 +271,6 @@ static struct sparx5_mact_entry *find_mact_entry(struct sparx5 *sparx5,
 			break;
 		}
 	}
-	mutex_unlock(&sparx5->mact_lock);
 
 	return res;
 }
@@ -306,6 +306,7 @@ int sparx5_add_mact_entry(struct sparx5 *sparx5,
 	 * mact thread to start the frame will reach CPU and the CPU will
 	 * add the entry but without the extern_learn flag.
 	 */
+	mutex_lock(&sparx5->mact_lock);
 	mact_entry = find_mact_entry(sparx5, addr, vid, portno);
 	if (mact_entry)
 		goto update_hw;
@@ -314,12 +315,12 @@ int sparx5_add_mact_entry(struct sparx5 *sparx5,
 	 * SW is pulling again
 	 */
 	mact_entry = alloc_mact_entry(sparx5, addr, vid, portno);
-	if (!mact_entry)
-		return -ENOMEM;
+	if (!mact_entry) {
+		ret = -ENOMEM;
+		goto out;
+	}
 
-	mutex_lock(&sparx5->mact_lock);
 	list_add_tail(&mact_entry->list, &sparx5->mact_entries);
-	mutex_unlock(&sparx5->mact_lock);
 
 update_hw:
 	ret = sparx5_mact_learn(sparx5, portno, addr, vid);
@@ -331,6 +332,9 @@ int sparx5_add_mact_entry(struct sparx5 *sparx5,
 					  dev, true);
 	}
 
+out:
+	mutex_unlock(&sparx5->mact_lock);
+
 	return ret;
 }
 
@@ -394,28 +398,27 @@ static void sparx5_mact_handle_entry(struct sparx5 *sparx5,
 			break;
 		}
 	}
-	mutex_unlock(&sparx5->mact_lock);
 
 	if (found && !(mact_entry->flags & MAC_ENT_MOVED))
 		/* Present, not moved */
-		return;
+		goto out;
 
 	if (!found) {
 		/* Entry not found - now add */
 		mact_entry = alloc_mact_entry(sparx5, mac, vid, port);
 		if (!mact_entry)
-			return;
+			goto out;
 
 		mact_entry->flags |= MAC_ENT_ALIVE;
-		mutex_lock(&sparx5->mact_lock);
 		list_add_tail(&mact_entry->list, &sparx5->mact_entries);
-		mutex_unlock(&sparx5->mact_lock);
 	}
 
 	/* New or moved entry - notify bridge */
 	sparx5_fdb_call_notifiers(SWITCHDEV_FDB_ADD_TO_BRIDGE,
 				  mac, vid, sparx5->ports[port]->ndev,
 				  true);
+out:
+	mutex_unlock(&sparx5->mact_lock);
 }
 
 static void sparx5_mact_pull_work(struct work_struct *work)

---
base-commit: ffd713dc373629317dc374f71690dae61060ead0
change-id: 20261203-sparx5-mact-entry-lock-74c403df781e

Best regards,
-- 
Daniel Machon <daniel.machon@microchip.com>


