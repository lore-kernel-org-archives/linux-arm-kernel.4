Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57EC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2BAVLGd9;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ivzem06d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:CC:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7JqkP0kZVbONklKsQoBn/+Smg9ijOEpYqp53rx3uWEU=; b=2BAVLGd9umXLboYOA/NFWrAVWO
	jQyZBrN2zkK+7Ntcj5fErOzz34byzMkmrnHmoy0R/eKNGg7byAfD2K9bf/uHXCEcyQuTnmlnLY1bF
	X3y6Bn7+UHwyt+2U1ePnpcksK+2GBes1TP6bm9Jfitc5e0reI6M+HxTYo9wEPjH8feoP+1lmgvt1y
	XwnxcHJtCJxucbB/iLabNvcq3mW/7b7mcxrFff+CTsRNKUx4VjqUqnN/rdJccVWCB4E2auB/FefsS
	c4qLCNrD/hVoVP4ghzRWC1lCgsXh+CRQTeM6K2tSMObewApNvDrUAINgMUobIvY6aLN3izJ/HhwTc
	2qhnOunQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvrg-000000002Se-1ULk;
	Fri, 11 Dec 2026 08:20:28 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvrc-000000002SF-1STT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:20:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796977225; x=1828513225;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=osn02EzjjKE8sCUylIJzaSTAZG4o2J8HPebzReZLSoE=;
  b=ivzem06dAiBSg7/WT9W9mreNo/wpW0OTo2cMQq/7OJmUtxbaCWytTmrB
   M4hOKEGvn5ZlA5bJ+s3dMyV8XbWq1gKJ53ATC00IlbkawuMKQJlDCe610
   1P4fQI4MF/D7Z/CcYHL2d1pbZpTkdqmsR0u5zYhqfJaHgYdLVD6U3um79
   IOXa68TiO0L7JmiTmSH2O92UeMrcEhrTtvzVEcs896XBYHTnY6ELtUVku
   Ysz550k0Mg60UNwuH50UQNU1HSD+TR93G2obPBVornOOpNJ8ANzlVtgul
   dermSu72y1YN6S4niY+TM8gLX7IFd8a1WgLb2YMlpPhtszSSh0CV4Ia1J
   w==;
X-CSE-ConnectionGUID: u0Co+uoKS8epyX/PyEQQOQ==
X-CSE-MsgGUID: 2b9krUQjRbyMD8/fFuu46g==
X-IronPort-AV: E=Sophos;i="6.29,91,1794898800"; 
   d="scan'208";a="299184516"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 01:20:23 -0700
Received: from chn-vm-ex03.mchp-main.com (10.10.87.152) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 11 Dec 2026 01:20:21 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Fri, 11 Dec 2026 01:20:19 -0700
Date: Fri, 11 Dec 2026 09:20:18 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <Steen.Hegelund@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <casper.casan@gmail.com>,
	<netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<haoxiang_li2024@163.com>, <jensemil.schulzostergaard@microchip.com>
Subject: Re: [PATCH net-next v4] net: sparx5/lan969x: remove MDB entries on
 last bridge leave
Message-ID: <20261211082018.7m6jej7tu4eh6t5a@DEN-DL-M70577.microsemi.net>
References: <20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645@microchip.com>
 <179695044522.3148.5053502698543541570@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179695044522.3148.5053502698543541570@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_002024_618429_4928A735 
X-CRM114-Status: GOOD (  32.30  )
X-Spam-Score: -5.2 (-----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 � High: 1 � Medium: 0 � Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] Joining a sparx5/lan969x port to a bridge can now fail when the
>   multicast PGID table is full.
> 
> --
> 
> net: sparx5/lan969x: remove MDB entries on last bridge leave
> 
> This patch flushes all driver MDB entries when the last port leaves the
> bridge. It also ignores MDB adds and deletes while no bridge is offloaded,
> which fixes a NULL dereference of hw_bridge_dev in
> sparx5_handle_port_mdb_del(). To restore host groups after the flush, it
> passes the blocking notifier block to switchdev_bridge_port_offload(), so
> the bridge replays its MDB when a port joins.
> 
> > diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > index 322806fbfe2bb..b63117d7a9805 100644
> > --- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> 
> [ ... ]
> 
> > @@ -207,7 +231,8 @@ static int sparx5_port_bridge_join(struct sparx5_port *port,
> >  
> >  	set_bit(port->portno, sparx5->bridge_mask);
> >  
> > -	err = switchdev_bridge_port_offload(ndev, ndev, NULL, NULL, NULL,
> > +	err = switchdev_bridge_port_offload(ndev, ndev, port, NULL,
> > +					    &sparx5->switchdev_blocking_nb,
> >  					    false, extack);
> >  	if (err)
> >  		goto err_switchdev_offload;
> 
> [Severity: High]
> Can a port now fail to join the bridge because the multicast PGID area is
> full?
> 
> With blocking_nb set, the bridge replays its MDB into the driver
> synchronously during the join:
> 
> sparx5_port_bridge_join()
>   switchdev_bridge_port_offload()
>     br_switchdev_port_offload()
>       nbp_switchdev_sync_objs()
>         br_switchdev_mdb_replay()
>           sparx5_switchdev_blocking_event()
>             sparx5_handle_port_obj_add()
>               sparx5_handle_port_mdb_add()
>                 sparx5_alloc_mdb_entry()
>                   sparx5_pgid_alloc_mcast()
> 
> Each replayed host group that has no sparx5_mdb_entry yet needs a PGID.
> sparx5_pgid_alloc_mcast() returns -EBUSY once every PGID between
> PGID_MCAST_START and n_pgids is in use. n_pgids is 2113 on sparx5 and 1054
> on lan969x. The entry allocation can also return -ENOMEM.
> 
> br_switchdev_mdb_replay() only filters out -EOPNOTSUPP:
> 
> net/bridge/br_switchdev.c:br_switchdev_mdb_replay() {
>     ...
> 		err = br_switchdev_mdb_replay_one(nb, dev,
> 						  SWITCHDEV_OBJ_PORT_MDB(obj),
> 						  action, ctx, extack);
> 		if (err == -EOPNOTSUPP)
> 			err = 0;
> 		if (err)
> 			goto out_free_mdb;
>     ...
> }
> 
> So nbp_switchdev_sync_objs() returns the error and
> br_switchdev_port_offload() undoes the offload. sparx5_port_bridge_join()
> then fails, and so does "ip link set <port> master br0".
> 
> Before this patch blocking_nb was NULL, so br_switchdev_mdb_replay()
> returned 0 right away. Running out of PGIDs then only made some deferred
> MDB adds fail. It never blocked a port join.
> 
> There are a couple of ways to hit this:
> 
> - After sparx5_mdb_flush() runs on the last leave, the first port to
>   rejoin needs a new PGID for every host group the bridge kept. The
>   bridge allows up to hash_max groups (4096 by default), which is more
>   than the PGID area can hold.
> 
> - If the PGID area is full and the bridge holds even one host group that
>   the driver could not offload earlier, every later port join would get
>   -EBUSY on that group.
> 
> Host-joined groups are created from local IGMP/MLD reports sent through
> br0 (br_dev_xmit() -> br_multicast_rcv()). With snooping enabled, which is
> the default, an unprivileged user joining multicast groups on br0 could
> fill the table and stop switch ports from being added to the bridge.
> 
> Should the replayed host group adds tolerate PGID or memory exhaustion, so
> that the join itself is not blocked? The commit message describes the
> replay only as a way to restore the flushed host groups. Could it also
> mention that a bridge join can now fail when MDB offload resources run
> out?

This is intended.

lan966x and DSA also fail the join when a replayed MDB entry cannot be
offloaded, so sparx5 now does the same.  This also needs the multicast PGIDs to
be exhausted already, at which point new groups fail to offload anyway. A failed
join leaves the driver clean.

> 
> [ ... ]
> 
> -- 
> Sashiko AI review � https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645%40microchip.com

