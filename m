Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C65606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f1dMP5on;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=bMhpnpkB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:CC:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LA4OVS5S0v53krNI3SnF9VIrvKScYA2Wwczch7Rksag=; b=f1dMP5onsEvEZT46bxXNNtOHyF
	dmDanYM8iQQmIeoWzAiy7vIxWlqCI0dnKuNGxB1iSDayT2cWl/LU5SYx4BGRCiD9TtZrzvNZvjEeY
	4hYo3E1zVSe0ks2Rjkooe89OR1ibxa+8DVY6Pndv6MzzbgOAaGqyO4Q79eZsw/spKbG73Idd9cmAu
	ovSnDWzKMOytumDEKKdrl6YmOXga8U/PeTPeHiW2CqpbDmaUxDe/c8t6Vd+i43lZ6lLPDk/rxb2Vp
	oxqwEmDmFtSeR616SPu6chW96/X9eI3rLa8H1cgRKHNA4q47BduII4Fv5UlGKW42eydRxweDKaj3J
	FQ6UrmUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVJk-0000000591H-0pt0;
	Mon, 07 Dec 2026 09:47:32 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVJi-0000000590d-00S9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:47:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796636859; x=1828172859;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=FQVi7wzmrJi0z+iDcikyzM6zVdH4VQBBBPbHUsSTKDA=;
  b=bMhpnpkBHWqXTXy3xTr538R5FNmxLDTr38qzu1DiMGQMkwAptQCKNxMA
   R4Mi08dhGorcPaKtsjiqQ0OreYICvHhCjt70aKGO0StMif3zxQuUz3E8N
   R0Ke3ekJgVTb1o0xJ7cUDjyghxGwRWdoZro0HQihDxU3bkQIZE7k9/RXo
   RcwAgRWix7NtETVWopPaqnOttW0oQCMWx4/daD/uoMzPowNlsfF1Mo8f1
   DZvtVGcuQsyJgi3WRbV9efZQAaBAfdG7rS4YX5Zhcb/b7cA/tMgQgn/u8
   9oQOG331vaChJh0B2kBvrCgQpqev32OVu6gWHX2nq4WesPUrOjNLkslxO
   Q==;
X-CSE-ConnectionGUID: 7nsmQdbnQlug3KPM6GebEg==
X-CSE-MsgGUID: ZfkX0CXGS6mDYyALWAqFAg==
X-IronPort-AV: E=Sophos;i="6.29,83,1794898800"; 
   d="scan'208";a="298960564"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 07 Dec 2026 02:47:38 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 7 Dec 2026 02:47:28 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Mon, 7 Dec 2026 02:47:25 -0700
Date: Mon, 7 Dec 2026 10:47:25 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <Steen.Hegelund@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <casper.casan@gmail.com>,
	<netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<haoxiang_li2024@163.com>
Subject: Re: [PATCH net v3] net: sparx5/lan969x: remove MDB entries on last
 bridge leave
Message-ID: <20261207094725.tikq63llzovrerew@DEN-DL-M70577>
References: <20261203-sparx5-mdb-bridge-leave-v3-1-835c752ef628@microchip.com>
 <179639723737.3146.2801107171885145585@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179639723737.3146.2801107171885145585@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014730_269239_CC4C8C86 
X-CRM114-Status: GOOD (  28.47  )
X-Spam-Score: -4.7 (----)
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
> Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0 (1)
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The patch flushes all MDB entries, host groups included, on
>   the last bridge leave (sparx5_port_bridge_leave(),…
> 
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but
>   sparx5_register_notifier_blocks() registers the atomic switchdev…
> - [Low] The new ctx filter in sparx5_handle_port_obj_add() (`if
>   (info->info.ctx && info->info.ctx != netdev_priv(dev)) return 0;`,…
> 
> --
> 
> net: sparx5/lan969x: remove MDB entries on last bridge leave
> 
> This patch flushes all MDB entries when the last sparx5 port leaves the
> bridge, before hw_bridge_dev is cleared. It also ignores MDB add/del while
> no bridge is offloaded. To restore host groups, it has the bridge replay
> its MDB on join and filters out replayed objects that belong to other
> ports.
> 
> > diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > index dac4dd833127a..5bd5d3474e54a 100644
> > --- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> 
> [ ... ]
> 
> > @@ -227,8 +256,10 @@ static void sparx5_port_bridge_leave(struct sparx5_port *port,
> >  	switchdev_bridge_port_unoffload(port->ndev, NULL, NULL, NULL);
> >  
> >  	clear_bit(port->portno, sparx5->bridge_mask);
> > -	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS))
> > +	if (bitmap_empty(sparx5->bridge_mask, SPX5_PORTS)) {
> > +		sparx5_mdb_flush(sparx5);
> >  		sparx5->hw_bridge_dev = NULL;
> > +	}
> 
> [Severity: Medium]
> This flush also removes the host groups. The commit message relies on the
> MDB replay at the next join to bring them back. Is the replay guaranteed
> to happen?
> 
> br_switchdev_mdb_replay() returns early when multicast snooping is off:
> 
> net/bridge/br_switchdev.c:br_switchdev_mdb_replay() {
>     ...
> 	if (!br_opt_get(br, BROPT_MULTICAST_ENABLED))
> 		return 0;
>     ...
> }
> 
> Turning snooping back on in br_multicast_toggle() only calls
> br_multicast_open() and br_multicast_enable_all_ports(). Nothing replays
> the MDB to switchdev.
> 
> For example:
> 
>   bridge mdb add dev br0 port br0 grp 239.1.1.1 permanent
>   ip link set br0 type bridge mcast_snooping 0
>   ip link set <last sparx5 port> nomaster   -> sparx5_mdb_flush()
>   ip link set <port> master br0             -> replay skipped
>   ip link set br0 type bridge mcast_snooping 1
> 
> After this, the bridge MDB still has the host group, but the switch has no
> PGID/MAC entry and no CPU copy for it. sparx5_port_bridge_join() unsyncs
> the standalone mc list. Would the host then stop receiving this group's
> traffic from the sparx5 ports?
> 
> Before this patch, the host group's hardware entry was not touched on
> leave, so this sequence kept working.

This depends on disabling multicast snooping, which sparx5 does not handle. It
ignores SWITCHDEV_ATTR_ID_BRIDGE_MC_DISABLED, so the hardware is already out of
sync with the bridge while snooping is off.  Before this patch, the host entry
survived only because nothing was ever removed. The same entries leaked on every
bridge delete.

Toggling snooping will be handled properly once support for that is upstreamed.


