Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A9B606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 12:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mR7tRufK;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=elu5qjIg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:CC:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j1xC0SE2l2Q6l5QSJM2z3v1BXLAO+y8DCX0w/U2qCvA=; b=mR7tRufKipkPmIaIjUImz71UJi
	HyEzKQKkm/fz2mLqoeEUbbzixtk2K9pcOEY2sJZVZjIGpDhW+0fFzHMNnauCpvTW+m1QFyRxfKYDe
	lAH1lKhWdAX2vcrQ/jNyu7KAhb3ASUGCBBUuwURJcU6LLm/oXKkYGk+59cUznR/CW2ZQE2ZA5G716
	zhyBN0q2ueW5Tf8aKhVrAIpn9Idgw8Ef7lMImfXjyRPZp8JpdGGu9QeR1hPUkFh4+rndvV8hUw7PJ
	wblLGBUNX2ovT9IItd23QjB8ILc86tvGyLNQvgNPvlZKcmPRARCFhXvl9PMEV7YKmGXbLo9HJDHmI
	mptWegdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5vZ-0000000EahJ-2hJg;
	Thu, 03 Dec 2026 12:28:45 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5vU-0000000EagN-3CvP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 12:28:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796300921; x=1827836921;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=BXyFvZ/nInRACGCMLu2GGBkdrQtqeHMA/wdOtDTbs/I=;
  b=elu5qjIgMOL1k1FzKeql+quRj6BE1PhJGOZdTWzSnO+VJppfhFz6JIDG
   MTBTz/PZK/RyjP9tCCuJKCJCl+cp3WV7XDu/fl2oIZ6G0X7jUgiiHN8X3
   SGHn6gKItTo0Y+udDywQ/9zX7SpcHbLLgVycHCiGDpPuHlB2N8fz+shdj
   rJBUCCqq2UbOdQtAelm9w9E91PRmh/xuVplNYmJshTy7JzdBi9OaZdtB0
   lu5a/qncPWj/xg1h+7qswqzWDFNUrkgkxHWne3a9RLS55et2j22F2Feac
   WLYkPqlgqwCNwl+ikhINHhoVQoS91s6A+oets9VnQLAe//UyJRw3nNYDl
   A==;
X-CSE-ConnectionGUID: ggBfFR+nQXK4MyKDbHLxrg==
X-CSE-MsgGUID: SOPZfu3aTcazKTRo3GXqcA==
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="67405263"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 05:28:39 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex3.mchp-main.com (10.10.87.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 3 Dec 2026 05:28:38 -0700
Received: from DEN-DL-M70577 (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server id 15.1.2507.58 via Frontend
 Transport; Thu, 3 Dec 2026 05:28:36 -0700
Date: Thu, 3 Dec 2026 13:28:35 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: <netdev-bot+sashiko@kernel.org>
CC: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <Steen.Hegelund@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <casper.casan@gmail.com>,
	<netdev@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<haoxiang_li2024@163.com>
Subject: Re: [PATCH net v2] net: sparx5/lan969x: remove MDB entries on last
 bridge leave
Message-ID: <20261203122835.foqxipclrjatk2xb@DEN-DL-M70577>
References: <20261201-sparx5-mdb-bridge-leave-v2-1-127cacfcba6d@microchip.com>
 <179625482476.3146.10404666530979450675@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179625482476.3146.10404666530979450675@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_042841_027039_A71639BE 
X-CRM114-Status: GOOD (  25.94  )
X-Spam-Score: -4.6 (----)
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> EXTERNAL EMAIL: Do not click links or open attachments unless you know the content is safe
> 
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In sparx5_port_bridge_join(), the patch now passes
>   &sparx5->switchdev_blocking_nb as the blocking_nb argument to…
> 
> --
> 
> net: sparx5/lan969x: remove MDB entries on last bridge leave
> 
> When the last port leaves the bridge, this patch flushes all MDB entries
> before hw_bridge_dev is cleared. MDB adds and deletes are ignored while no
> bridge is offloaded. To get host groups offloaded again on rejoin, the
> bridge is now asked to replay its objects through the blocking switchdev
> notifier when a port joins.
> 
> > diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > index dac4dd833127a..e52e6a7fbe64e 100644
> > --- a/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> > +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_switchdev.c
> 
> [ ... ]
> 
> > @@ -193,7 +217,8 @@ static int sparx5_port_bridge_join(struct sparx5_port *port,
> >
> >       set_bit(port->portno, sparx5->bridge_mask);
> >
> > -     err = switchdev_bridge_port_offload(ndev, ndev, NULL, NULL, NULL,
> > +     err = switchdev_bridge_port_offload(ndev, ndev, port, NULL,
> > +                                         &sparx5->switchdev_blocking_nb,
> >                                           false, extack);
> 
> [Severity: Medium]
> Can this call through a NULL notifier_call during probe?
> 
> The bridge replay helpers do not go through the notifier chain. They call
> the nb passed here directly, and they only check that the nb pointer is
> non-NULL:
> 
> net/bridge/br_switchdev.c:br_switchdev_vlan_replay_one() {
>     ...
>         err = nb->notifier_call(nb, action, &obj_info);
>         return notifier_to_errno(err);
> }
> 
> In sparx5_start(), the port netdevs are registered before the notifier
> blocks are set up:
> 
>         err = sparx5_register_netdevs(sparx5);
>         ...
>         err = sparx5_register_notifier_blocks(sparx5);
> 
> Inside sparx5_register_notifier_blocks(), the netdevice notifier goes live
> before switchdev_blocking_nb.notifier_call is assigned:
> 
>         s5->netdevice_nb.notifier_call = sparx5_netdevice_event;
>         err = register_netdevice_notifier(&s5->netdevice_nb);
>         ...
>         s5->switchdev_nb.notifier_call = sparx5_switchdev_event;
>         err = register_switchdev_notifier(&s5->switchdev_nb);
>         ...
>         s5->switchdev_blocking_nb.notifier_call = sparx5_switchdev_blocking_event;
> 
> The sparx5 struct is zero-allocated, so notifier_call stays NULL until that
> last assignment. If something like udev or networkd enslaves a port during
> that window, after register_netdevice_notifier() has dropped rtnl, the path
> would be:
> 
> br_add_if()
>   sparx5_netdevice_event()  (NETDEV_CHANGEUPPER)
>     sparx5_port_changeupper()
>       sparx5_port_bridge_join()
>         switchdev_bridge_port_offload()
>           nbp_switchdev_sync_objs()
>             br_switchdev_vlan_replay()
>               br_switchdev_vlan_replay_one()
>                 nb->notifier_call(...)  <-- NULL
> 
> With CONFIG_BRIDGE_VLAN_FILTERING, the bridge always has its default VLAN 1
> entry, so this call is reached for any bridge. It would happen with rtnl
> held.
> 
> Before this patch, blocking_nb was NULL and every replay helper returned
> early. Would it make sense to assign the notifier_call fields before
> register_netdevice_notifier(), or to initialize them statically?

Yes, it would. Will do so in v3.

pw-bot: cr

> 
> >       if (err)
> >               goto err_switchdev_offload;
> 
> [ ... ]
> 
> --
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261201-sparx5-mdb-bridge-leave-v2-1-127cacfcba6d%40microchip.com
> 

