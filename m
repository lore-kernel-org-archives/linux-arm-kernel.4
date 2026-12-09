Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5828606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PpX3GOdI;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U7qMpEgf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8DBQdJdLNRh21nEZziVYg31iHD6OGSzZOUZq/N6+EXA=; b=PpX3GOdIOxnvPw
	6c563Bh+Xl2oWZh7UukxPft/rG82BbrhfneQDmKQawZhNA7I8ICEAcRhFRYL0p/WNN2dpH7ftmEtJ
	KAfWtV8WKZISJnCP2e+JMAp+f9IUaMixUQNw71TyHrMeJefEXXbgsHReyyu3pGRcEP/8h/Q3ooa9V
	duc7JW62NMlEOYI0UxYzazsMjydXbj9LYDUV+UtmWxSjiyHwh5Yc/jZHOF0bP/bo0jTe6+d0FufqT
	55t6HVjb9MBR3/iyV39LyBudOdKF/KnRiaiOIwfVaNXeMTwre9j+Pb7dGq7phLEcAg/uYtFXjDPXM
	FONmglg3DJDAHZpnmXtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIYp-0000000CFpE-2l0q;
	Wed, 09 Dec 2026 14:22:23 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIYm-0000000CFnx-2TTi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:22:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796826138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8DBQdJdLNRh21nEZziVYg31iHD6OGSzZOUZq/N6+EXA=;
	b=U7qMpEgf3MMUsmWcpTyQIfX5iO2iFXn2hkCRuajNjWqpc3rgs5t/TdLP68jpIjfF0/ho7p
	r6GiQmhs5Zwe6A4v0VALOj8ISiDbuqRiT57wVRWrzxNSN1KbN4+lyGYnyAxl/XcQtaHBQX
	ahsz43CvoStk8YsWFIugFT0UN//hGVM=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-563-izFHHGMlP2GxlxOGa1ksPA-1; Wed, 9 Dec 2026 14:22:16 +0000
X-MC-Unique: izFHHGMlP2GxlxOGa1ksPA-1
X-Mimecast-MFC-AGG-ID: izFHHGMlP2GxlxOGa1ksPA_1796826135
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a35db2d6b3so8078315e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:22:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826135; x=1797430935;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8DBQdJdLNRh21nEZziVYg31iHD6OGSzZOUZq/N6+EXA=;
        b=qs2BCkXfDE0Rv2Lgh7eG11wJO3mbiseR132ye+Cg9XHcwIwIY95DgTszr5zHsIUPit
         BmxRhuDSi0xCW87aflTrX6abUOP7bew8O6UZq5vIBeMoXgQhxRQo0TImulx4sfLv0WeJ
         Vs+CqKTmzbjW54LSNVJtBJ3IPwUyMl3V8uY7uM06bqJu3+gF7Iiu3jdDdTwSCravkF2M
         gF9e0nP2FSCkUYFGk+TXIgd1+f3ixNGa4rOeH6lJWyqb378l6ceaqEdU2/d7z+ocw38q
         /9BkU6yu37OFlSfRbMllfkdmK0G0zBRpXWKa2A3nILg4b/KW4aW/Yy2NbbEeJGBBSyLn
         RBRw==
X-Forwarded-Encrypted: i=1; AL+hErHxvH5JirrU4csLa3GbMLKaGLB7/uORQZte3wQ78JkdaD2gfhrSpi4+NyYGp1Ce78GFSmAX4B9yjwlGgfWshn0C@lists.infradead.org
X-Gm-Message-State: APuU4Z8g+xLOMrQ7Y96Tt4JXO2KKOYMGkCOUiRodiozeT5IYzZC3vUpl
	zGufjgW/XAZ0WrJ05zaADTZI67HCMXFIXNlVyiTUADImW2OtRnqIkuwk/pAg7/4tAJgRA6lZFhj
	EwPoevXKZ6y2rv4c/IJmJUSjhIqkcdgLCFZyHSOCKv6uu21SwOLGU9vckh6j5yip72/TTdNcY+K
	gz
X-Gm-Gg: AZFdTZdi/wnGCU4n/ICsQUkQR+OlYh1hehWVdrVt5jGHob/uiUAUcrurYQ4//zZtN7Y
	YQO6UQTJ+sGZAst5e4g2N8HUbV3eMd5U8z2c5vx5GRpMVR5nzT0J4HhfmaoSJelhE919VlBPB/m
	ZmcdmObOfHhCswaCwzrVm+pFF+UVlqRQBxnyVw/gBdVQ+H6H6/zlrQVmHyPvObjLzKYHmL9ih14
	RrRKCdixLtwB4oJsvCEtonbpm61IaGLhrmBQIBRNSMxWJYcRUYu0az9+KLj86I6anFF4nPmadsK
	ie88mxWAxEAZpYQ6DSOFsScErUrkagwrj869V8F/LId6QLmhwG4+ogM5ElJTLMESiHPqqbljEx2
	FtwMh59kBqFXFns6aYMTi12I3mINB/C2JALAN9syTdzsiPKK9jsopjeLXiLGSv1jX1YMPHj5oZk
	XFmuriDDkoR0GF0ntzYyjbedyd4hqoKH49wykkpmA3b1Q=
X-Received: by 2002:a05:600c:3e14:b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bc0ed28b63mr53661935e9.29.1796826135499;
        Wed, 09 Dec 2026 06:22:15 -0800 (PST)
X-Received: by 2002:a05:600c:3e14:b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bc0ed28b63mr53661475e9.29.1796826135099;
        Wed, 09 Dec 2026 06:22:15 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d3ee92sm42233675e9.1.2026.12.09.06.22.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:22:14 -0800 (PST)
Message-ID: <9e9fb1b2-0b0b-4c06-93ab-5acc2a26dbfa@redhat.com>
Date: Wed, 9 Dec 2026 15:22:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3] net: sparx5/lan969x: remove MDB entries on last
 bridge leave
To: Daniel Machon <daniel.machon@microchip.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>,
 Steen Hegelund <Steen.Hegelund@microchip.com>, UNGLinuxDriver@microchip.com,
 Casper Andersson <casper.casan@gmail.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Haoxiang Li <haoxiang_li2024@163.com>
References: <20261203-sparx5-mdb-bridge-leave-v3-1-835c752ef628@microchip.com>
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261203-sparx5-mdb-bridge-leave-v3-1-835c752ef628@microchip.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: or2ZW7GFnOsAjC5y_dQ0TkfHOOztWO20G4-AVdnuF0o_1796826135
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062220_715927_D00E0475 
X-CRM114-Status: GOOD (  19.19  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 15:11, Daniel Machon wrote:
> sparx5_port_bridge_leave() clears hw_bridge_dev when the last port
> leaves the bridge. The bridge deletes the permanent MDB entries of a
> port only after the port has left it, in br_multicast_del_port(), and
> the deletes reach the driver from the switchdev deferred work.
> 
> Before this patch, sparx5_handle_port_mdb_del() then calls
> br_vlan_enabled() on the NULL hw_bridge_dev, so deleting a bridge with a
> permanent MDB entry on one of its ports crashes the kernel:
> 
>   Unable to handle kernel NULL pointer dereference at virtual address 0000000000000c10
>   Workqueue: events switchdev_deferred_process_work
>   pc : br_vlan_enabled+0x0/0xc
> 
> Remove all MDB entries when the last port leaves the bridge, before
> hw_bridge_dev is cleared, and ignore MDB adds and deletes while no
> bridge is offloaded. Disable the CPU copy of a host group before its
> PGID is freed, as sparx5_pgid_alloc_mcast() does not reset it for the
> next group.
> 
> The flush also removes the host groups, which the bridge keeps. Have the
> bridge replay its MDB when a port joins, so they are offloaded again,
> and ignore replayed objects of other ports. Flush again if the first
> port fails to join, as the bridge does not undo a partial replay. As
> the replay calls the blocking notifier block directly, set it up before
> a port can join.
> 
> Found by an internal test. Reproduced on a lan9698 EV board by deleting
> a bridge with a permanent group on a single port:
> 
>    ip link add br0 type bridge
>    ip link set <port> master br0
>    ip link set br0 up
>    ip link set <port> up
>    bridge mdb add dev br0 port <port> grp 239.1.1.1 permanent
>    ip link del br0
> 
> Fixes: 3bacfccdcb2d ("net: sparx5: Add mdb handlers")
> Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
> ---
> This is fine to take through net-next instead, if preferred.

It's preferred :) Reason for such choice: broken from day-1, very
late in the cycle, reasonably rare corner-case, relatively invasive
patch.

/P

