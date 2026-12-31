Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 894C4606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 06:27:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5AlTE84n;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kfsMlHQf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mHb7Osq3H08CyHrk/SO3sSfgsqoGdwG89xhZZVKTA00=; b=5AlTE84nCLrl4lRZxSohDKdNhK
	vam+un6DX3HlqGWTpD1AU/cxbG29D3mhSXjuyrqQys58+c3+pVdHFyC6GJPLKu1ZeeidwTMTbbqL/
	gWREA2COIrKbKeMr5q8+EJ1fmyUlS1JUsuHQPFAJZpSV1CPkyisLwNa9DI54U+0+BtaBtWo1dIErz
	htfQxi27LFFrRZhu2WCr2pKYj0b6gCutGQJw+GXf7lp1lyt1mXBpj0zNQLSMyFuw+gZZJicf2DuKZ
	lIfY2T2Ddl3k/dWY5cM+FDf2VwNDRaacSTL2LqbbJU1KstIk0pOeXB3DzaXy8ApaW1N5oWK/zaVvb
	SND3mAyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj9dE-00000006x1B-3g38;
	Thu, 31 Dec 2026 06:27:24 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj9dB-00000006wzd-1rJB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 06:27:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=mH
	b7Osq3H08CyHrk/SO3sSfgsqoGdwG89xhZZVKTA00=; b=kfsMlHQfeU9ih2z2lN
	Vg/tv3fho6BahdiUdDrAMP7UzW3JSgcfnRvjTe2OVOOcj1903s+RZOnx4Faq/M8M
	BdBDNqPPVvI5zOBIouGHijG/EgDBU69QYaPe6c+lQAVzf88dPbt2rDXokM2P+FNi
	2oXioGDJIYv9Hebt37j5uX0N8=
Received: from flipped.mshome.net (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3nxKr9TVrqqtpRg--.56718S2;
	Thu, 31 Dec 2026 14:26:52 +0800 (CST)
From: Sicong Huang <congei42@163.com>
To: netdev@vger.kernel.org,
	Steen.Hegelund@microchip.com,
	daniel.machon@microchip.com,
	UNGLinuxDriver@microchip.com
Cc: bjarni.jonasson@microchip.com,
	lars.povlsen@microchip.com,
	linux-arm-kernel@lists.infradead.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Sicong Huang <congei42@163.com>
Subject: [PATCH net] net: sparx5: fix sparx5_owq use-after-free with switchdev notifier
Date: Thu, 31 Dec 2026 14:26:50 +0800
Message-Id: <20261231062650.2344265-1-congei42@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3nxKr9TVrqqtpRg--.56718S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3AFykXry3GF1rZFWkKw17ZFb_yoW7Xr43pa
	yfCF93Gr48tr4Uua1j9F18CFy5Ww4xG3y8ur1rtry0k3Z0kF93Ga48tFy5ta4rC3srZ3s3
	Xa98ZayxZ3yUArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pE-txDUUUUU=
X-CM-SenderInfo: 5frqwvrlusqiywtou0bp/xtbC9QzQw2s19aym+AAA3z
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_222722_359731_8C2B2A30 
X-CRM114-Status: GOOD (  12.32  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Sparx5 switchdev driver registers sparx5_switchdev_event() on the
global atomic switchdev notifier chain. For every FDB add or delete
event, the callback allocates a work item, takes a netdevice reference
via dev_hold(), and queues it onto the file-global ordered workqueue
sparx5_owq without filtering by sparx5_netdevice_check(). As a result,
bridge FDB activity unrelated to Sparx5 ports can reach sparx5_owq.

During teardown, however, sparx5_unregister_notifier_blocks() invokes
destroy_workqueue(sparx5_owq) before unregistering the atomic switchdev
notifier. destroy_workqueue() sets __WQ_DESTROYING and schedules
RCU-delayed freeing of the workqueue_struct via rcu_free_wq(), while
the subsequent unregister_switchdev_blocking_notifier() acquires
rtnl_lock() and may sleep. Because the atomic notifier remains active
in this window, concurrent FDB events violate memory safety:

  CPU0 (remove)                     CPU1 (any bridge FDB event)
  -------------                     ---------------------------
  sparx5_unregister_notifier_blocks()
    destroy_workqueue(sparx5_owq)
      /* sets __WQ_DESTROYING;
       * call_rcu(rcu_free_wq) */
    unregister_switchdev_blocking_notifier()
      rtnl_lock()  /* may block */
                                    /* RCU grace period ends;
                                     * sparx5_owq is kfree'd */
                                    br_switchdev_fdb_notify()
                                      sparx5_switchdev_event()
                                        kzalloc(); dev_hold(dev)
                                        queue_work(sparx5_owq, ...)
                                          /* UAF read of wq->flags */
    unregister_switchdev_notifier()

If the event arrives before the RCU grace period finishes,
__queue_work() observes __WQ_DESTROYING, warns, and drops the work,
leaking the allocated work item, MAC address buffer, and netdevice
reference. Symmetrically, sparx5_register_notifier_blocks() registers
the notifiers before allocating sparx5_owq, allowing events in that
window to queue work onto a NULL pointer (on initial probe) or a stale
freed pointer left behind by a previously removed instance.

Fix both windows by allocating sparx5_owq before registering any
notifier in sparx5_register_notifier_blocks(), and destroying it only
after unregistering the notifiers on error. In
sparx5_unregister_notifier_blocks(), unregister the atomic switchdev
notifier first (so its synchronize_rcu() waits for in-flight callbacks
to finish queueing), followed by the remaining notifiers, then destroy
sparx5_owq and reset the global pointer to NULL.

AI-assisted code review identified the race by tracing workqueue
lifetime ordering across notifier registration and teardown.

Fixes: d6fce5141929 ("net: sparx5: add switching support")
Signed-off-by: Sicong Huang <congei42@163.com>
---
 .../microchip/sparx5/sparx5_switchdev.c       | 32 +++++++++----------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
index 030544c69cc5..e5c91879cdc6 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
@@ -837,44 +837,44 @@ int sparx5_register_notifier_blocks(struct sparx5 *s5)
 {
 	int err;
 
+	sparx5_owq = alloc_ordered_workqueue("sparx5_order", 0);
+	if (!sparx5_owq)
+		return -ENOMEM;
+
 	s5->netdevice_nb.notifier_call = sparx5_netdevice_event;
 	s5->switchdev_blocking_nb.notifier_call = sparx5_switchdev_blocking_event;
 	err = register_netdevice_notifier(&s5->netdevice_nb);
 	if (err)
-		return err;
+		goto err_free_workqueue;
 
 	s5->switchdev_nb.notifier_call = sparx5_switchdev_event;
 	err = register_switchdev_notifier(&s5->switchdev_nb);
 	if (err)
-		goto err_switchdev_nb;
+		goto err_unregister_netdevice_nb;
 
 	err = register_switchdev_blocking_notifier(&s5->switchdev_blocking_nb);
 	if (err)
-		goto err_switchdev_blocking_nb;
-
-	sparx5_owq = alloc_ordered_workqueue("sparx5_order", 0);
-	if (!sparx5_owq) {
-		err = -ENOMEM;
-		goto err_alloc_workqueue;
-	}
+		goto err_unregister_switchdev_nb;
 
 	return 0;
 
-err_alloc_workqueue:
-	unregister_switchdev_blocking_notifier(&s5->switchdev_blocking_nb);
-err_switchdev_blocking_nb:
+err_unregister_switchdev_nb:
 	unregister_switchdev_notifier(&s5->switchdev_nb);
-err_switchdev_nb:
+err_unregister_netdevice_nb:
 	unregister_netdevice_notifier(&s5->netdevice_nb);
+err_free_workqueue:
+	destroy_workqueue(sparx5_owq);
+	sparx5_owq = NULL;
 
 	return err;
 }
 
 void sparx5_unregister_notifier_blocks(struct sparx5 *s5)
 {
-	destroy_workqueue(sparx5_owq);
-
-	unregister_switchdev_blocking_notifier(&s5->switchdev_blocking_nb);
 	unregister_switchdev_notifier(&s5->switchdev_nb);
+	unregister_switchdev_blocking_notifier(&s5->switchdev_blocking_nb);
 	unregister_netdevice_notifier(&s5->netdevice_nb);
+
+	destroy_workqueue(sparx5_owq);
+	sparx5_owq = NULL;
 }

base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
-- 
2.34.1


