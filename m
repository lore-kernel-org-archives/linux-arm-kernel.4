Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC07606A338
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 00:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u0toDx8g;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbcghwDf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mWa+MhxKaybmSzN/NxmNU3jkYssURaj4T3UayKrvwl0=; b=u0toDx8gW5cJ2yrFzzAxaH7t94
	KdfZNUIY6jNdDZrCdBAvtCYp+BGKroOtkSV/CnE9SFhLqUeEoVBPu+OhpdSyEdsuzgflRuPey+RaE
	GsfJX0tj7+E0uIRKyfyAOuLfX4xfgeFwsF1hXzwpd9rXO36UhajGZSGsuGPq7xpBY4xFTvBccr4Gm
	QCYjow3oU7Ny8Gk8zbp6F82QHyDbg4EZI3ljcmT1c3tZWz4FHp27HrXPxkD1JT6KQbTssXy5TBYq5
	oW90d2J/IzpQEFJUVWuO6CVDI0nE9eCRoAETyiJLHDXsBzUI+1EeWvCXP3GoMrarbkiMrv8kJa/Pe
	2D9EE6vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbotk-0000000GwsB-3v6F;
	Fri, 11 Dec 2026 00:54:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbotj-0000000Gws4-0xOq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 00:54:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8608241090;
	Fri, 11 Dec 2026 00:54:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17961F0092B;
	Fri, 11 Dec 2026 00:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950446;
	bh=mWa+MhxKaybmSzN/NxmNU3jkYssURaj4T3UayKrvwl0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lbcghwDf9SDhiLBC9EhRNBhJgL47iCogjCD5M25Q+OUzH49fMfGd1RV4SbXQ4DvKA
	 KQG8F02XClub8ja8vLfDwnkTXzAApzpK1d+NlSuO7lfQOsYmFzyPKYABaXPtFgYvMp
	 VyM7e6Br1uzxdgtxe+VSeMK23cQbg2OwoZynkZAOU3AoeL2DWkPGIH/5Fv3mCv8r41
	 PQMd2apFf3Yx6J/RK/ylJKB3/0pV1EKEODXBwyhpz9CnVXc0Awym+z3Mum8eIbq793
	 iBKySMwZ+EtqW5Kq1do0oulUFVTVoJwWboaEsxvrltwEaQPbQh7Yn5KjYcuQIdEE7L
	 LmhaeEliZWQoA==
Subject: Re: [PATCH net-next v4] net: sparx5/lan969x: remove MDB entries on
 last bridge leave
From: netdev-bot+sashiko@kernel.org
To: daniel.machon@microchip.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, Steen.Hegelund@microchip.com,
 UNGLinuxDriver@microchip.com, casper.casan@gmail.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, haoxiang_li2024@163.com,
 jensemil.schulzostergaard@microchip.com
Date: Fri, 11 Dec 2026 00:54:05 +0000
Message-ID: <179695044522.3148.5053502698543541570@kernel.org>
In-Reply-To: <20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645@microchip.com>
References: <20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645@microchip.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Joining a sparx5/lan969x port to a bridge can now fail when the
  multicast PGID table is full.

--

net: sparx5/lan969x: remove MDB entries on last bridge leave

This patch flushes all driver MDB entries when the last port leaves the
bridge. It also ignores MDB adds and deletes while no bridge is offloaded,
which fixes a NULL dereference of hw_bridge_dev in
sparx5_handle_port_mdb_del(). To restore host groups after the flush, it
passes the blocking notifier block to switchdev_bridge_port_offload(), so
the bridge replays its MDB when a port joins.

> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> index 322806fbfe2bb..b63117d7a9805 100644
> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c

[ ... ]

> @@ -207,7 +231,8 @@ static int sparx5_port_bridge_join(struct sparx5_port *port,
>  
>  	set_bit(port->portno, sparx5->bridge_mask);
>  
> -	err = switchdev_bridge_port_offload(ndev, ndev, NULL, NULL, NULL,
> +	err = switchdev_bridge_port_offload(ndev, ndev, port, NULL,
> +					    &sparx5->switchdev_blocking_nb,
>  					    false, extack);
>  	if (err)
>  		goto err_switchdev_offload;

[Severity: High]
Can a port now fail to join the bridge because the multicast PGID area is
full?

With blocking_nb set, the bridge replays its MDB into the driver
synchronously during the join:

sparx5_port_bridge_join()
  switchdev_bridge_port_offload()
    br_switchdev_port_offload()
      nbp_switchdev_sync_objs()
        br_switchdev_mdb_replay()
          sparx5_switchdev_blocking_event()
            sparx5_handle_port_obj_add()
              sparx5_handle_port_mdb_add()
                sparx5_alloc_mdb_entry()
                  sparx5_pgid_alloc_mcast()

Each replayed host group that has no sparx5_mdb_entry yet needs a PGID.
sparx5_pgid_alloc_mcast() returns -EBUSY once every PGID between
PGID_MCAST_START and n_pgids is in use. n_pgids is 2113 on sparx5 and 1054
on lan969x. The entry allocation can also return -ENOMEM.

br_switchdev_mdb_replay() only filters out -EOPNOTSUPP:

net/bridge/br_switchdev.c:br_switchdev_mdb_replay() {
    ...
		err = br_switchdev_mdb_replay_one(nb, dev,
						  SWITCHDEV_OBJ_PORT_MDB(obj),
						  action, ctx, extack);
		if (err == -EOPNOTSUPP)
			err = 0;
		if (err)
			goto out_free_mdb;
    ...
}

So nbp_switchdev_sync_objs() returns the error and
br_switchdev_port_offload() undoes the offload. sparx5_port_bridge_join()
then fails, and so does "ip link set <port> master br0".

Before this patch blocking_nb was NULL, so br_switchdev_mdb_replay()
returned 0 right away. Running out of PGIDs then only made some deferred
MDB adds fail. It never blocked a port join.

There are a couple of ways to hit this:

- After sparx5_mdb_flush() runs on the last leave, the first port to
  rejoin needs a new PGID for every host group the bridge kept. The
  bridge allows up to hash_max groups (4096 by default), which is more
  than the PGID area can hold.

- If the PGID area is full and the bridge holds even one host group that
  the driver could not offload earlier, every later port join would get
  -EBUSY on that group.

Host-joined groups are created from local IGMP/MLD reports sent through
br0 (br_dev_xmit() -> br_multicast_rcv()). With snooping enabled, which is
the default, an unprivileged user joining multicast groups on br0 could
fill the table and stop switch ports from being added to the bridge.

Should the replayed host group adds tolerate PGID or memory exhaustion, so
that the join itself is not blocked? The commit message describes the
replay only as a way to restore the flushed host groups. Could it also
mention that a bridge join can now fail when MDB offload resources run
out?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-sparx5-mdb-bridge-leave-v4-1-baadb8a6d645%40microchip.com

