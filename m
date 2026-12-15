Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70271606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=13AV+zDQ;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=JsqeFqUl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:CC:Subject:Message-ID:Date:Content-Type:Content-Transfer-Encoding:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T5bmAkLuiI+S9+9/Z/WzXS2H0Nr3f42KxiQt1EBxNPk=; b=13AV+zDQElfX4W
	sMtoV9jEXn5Anc2yfK77ksPnSbDEr+qI2Yar+uuHv4tLLWidax2FZnW7gsi7OvKOK+DEtseg5UasS
	uukOS3k+qaUqhDKJmyj821+Ee9Gt0JSNCu6KonjR2lAAVXCRWypUR6kmuWl07VBGOH8bGqkMPrwJN
	PGKnu3jouhkr7qEbyQkwhqyb7Tz+ZWTMThSjbYzq2MIAgOPctNj4sc9VAZDxXJqNTxF/JHyANR7bq
	DpbdmP8vj5/vWIdqfyLPx6ynQ/rebqz/39EJXHtQUeFHjz5i3Ecr5ktgGDjLYlzABWL8oxH8jC6wK
	DtgCCwRWuknvngazAqWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOSK-00000009ySJ-1slr;
	Tue, 15 Dec 2026 09:04:20 +0000
Received: from esa.microchip.iphmx.com ([68.232.154.123])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOSI-00000009yRl-03L8
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:04:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797325458; x=1828861458;
  h=mime-version:content-transfer-encoding:date:message-id:
   subject:cc:from:to:references:in-reply-to;
  bh=QCjrVuGQ6jD8UlJ6AroKfqomJUXsrdR120PgGkb+hIU=;
  b=JsqeFqUlV0+8U8CROidQucWWoEMKGbXQqrwZwCGzBhLoXIvcYsjtkOM/
   wmmRf3dkaoJZTgJ38soh88vqRwUZENslgJgNvUS5mmpeLG1ZeWolqTBwx
   uCmLm9wpBQhryPhJ2K3nbOt0HbOroFeU+2RObbAwQq+2Ewk1OyXCJS6T1
   GePr5uIysew+cVCVBrZLN5FxcVabocLBsMvKXsbCKO1E2m0p6OmJOJOlQ
   IBTYF1MNeZxONUeD/2XLizeWPS892BuVj1/8OjKMxbp5xVgotpxpOY6Ou
   fXNHfYOPkAGxdulz/E7YaieGAoGJ6c0zwnZ2IgfnfzJObGv+Awz42bwnG
   Q==;
X-CSE-ConnectionGUID: B5exKbSDQruoQgnVmc8L2A==
X-CSE-MsgGUID: dxkJW9ltQh6NJJ6rhbKm6Q==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="68129408"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 15 Dec 2026 02:04:17 -0700
Received: from chn-vm-ex01.mchp-main.com (10.10.85.143) by
 chn-vm-ex03.mchp-main.com (10.10.85.151) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Tue, 15 Dec 2026 02:04:16 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex01.mchp-main.com
 (10.10.85.143) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 02:04:16 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 15 Dec 2026 10:04:14 +0100
Message-ID: <DNL6P7AHHBDN.1RGC5OOVO8ESZ@microchip.com>
Subject: Re: [PATCH net-next v2 08/10] net: sparx5: track IPv4 and IPv6 FIB
 entries
CC: <Steen.Hegelund@microchip.com>, <daniel.machon@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horatiu.vultur@microchip.com>,
	<linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: <netdev-bot+sashiko@kernel.org>, <jensemil.schulzostergaard@microchip.com>
X-Mailer: aerc 0.21.0
References: <20261210-sparx5-l3-fib-tracking-v2-8-a267d9b3606a@microchip.com> <179727177459.3136.8123136841479067953@kernel.org>
In-Reply-To: <179727177459.3136.8123136841479067953@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_010418_118351_30665745 
X-CRM114-Status: GOOD (  34.71  )
X-Spam-Score: -6.0 (------)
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 14, 2026 at 7:09 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] Each tracked FIB entry keeps a long-lived reference on the
>   kernel route: fib_info_hold() in sparx5_rr_fib_entry_fib4_info_set(),=
=E2=80=A6
> - [Low] In sparx5_rr_fib_event()
>   (drivers/net/ethernet/microchip/sparx5/sparx5_router.c), the new FIB=E2=
=80=A6
> - [Low] In struct sparx5_rr_fib_key
>   (drivers/net/ethernet/microchip/sparx5/sparx5_router.c), the new tb_id=
=E2=80=A6
>
> --
>
> net: sparx5: track IPv4 and IPv6 FIB entries
>
> This patch registers a FIB notifier and keeps a software copy of every
> route in the main and local tables, keyed by prefix, prefix length and
> table. FIB events are deferred to the ordered router workqueue while a
> reference on the fib_info or fib6_info is held. No LPM rule is programmed
> yet.
>
>> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/dri=
vers/net/ethernet/microchip/sparx5/sparx5_router.c
>> index 068bf8c71b78c..45d9c3afeb811 100644
>> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
>> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
>
> [ ... ]
>
>> @@ -36,6 +71,27 @@ struct sparx5_rr_router_leg {
>>  	bool vlan_present;
>>  };
>> =20
>> +struct sparx5_iaddr {
>> +	union {
>> +		__be32 ipv4;
>> +		struct in6_addr ipv6;
>> +	};
>> +	enum sparx5_rr_l3_version version;
>> +};
>> +
>> +struct sparx5_rr_fib_key {
>> +	struct sparx5_iaddr addr;
>> +	u32 prefix_len;
>> +	u32 tb_id; /* Routing table type: RT_TABLE_* */
>
> [Severity: Low]
> This isn't a bug, but is "Routing table type" the right description for
> this field?
>
> sparx5_rr_to_fib4_key() and sparx5_rr_to_fib6_key() fill it from
> fen_info->tb_id and rt->fib6_table->tb6_id. sparx5_rr_fib_info_should_tra=
ck()
> compares it with RT_TABLE_MAIN and RT_TABLE_LOCAL, which are table
> identifiers. It can also hold any user table number.
>
> Elsewhere in the driver, "type" means the RTN_* route type from
> fib_entry_notifier_info::type, which later patches map to enum
> sparx5_rr_fib_type. Would something like "Routing table id" be clearer?
> The comment is still unchanged at the end of the series.
>
>> +};
>
> [ ... ]
>
>> @@ -487,6 +1078,72 @@ static int sparx5_rr_inetaddr_event_handle(struct =
sparx5 *sparx5,
>>  	return NOTIFY_DONE;
>>  }
>> =20
>> +/* Handle fib events. Called in atomic context, with rcu_read_lock(). *=
/
>> +static int sparx5_rr_fib_event(struct notifier_block *nb, unsigned long=
 event,
>> +			       void *ptr)
>> +{
>
> [ ... ]
>
>> +	router =3D container_of(nb, struct sparx5_router, fib_nb);
>> +
>> +	fib_work =3D kzalloc_obj(*fib_work, GFP_ATOMIC);
>> +	if (!fib_work)
>> +		return NOTIFY_BAD;
>
> [Severity: Low]
> Can this allocation failure block route inserts that the driver would
> discard anyway?
>
> NOTIFY_BAD is returned before any filtering is done. The
> sparx5_rr_fib_info_should_track() and sparx5_rr_fib_info_should_ignore()
> checks only run later, in the work item. The FIB core turns NOTIFY_BAD
> into an errno and aborts the insert:
>
> net/ipv4/fib_trie.c:fib_table_insert() {
>     ...
> 		err =3D call_fib_entry_notifiers(net, fib_event, key, plen,
> 					       new_fa, extack);
> 		if (err)
> 			goto out_remove_new_fa;
>     ...
> }
>
> fib6_add_rt2node() does the same with call_fib6_entry_notifiers(). A
> GFP_ATOMIC failure here, or of the rt_arr allocation in
> sparx5_rr_fib6_work_init() (via the err_free_work path), can therefore
> make "ip route add" fail with -EPERM. That includes routes in user
> tables such as "table 100", and IPv6 multicast, link-local and
> source-specific routes.
>
> If the same failure happens during the initial dump,
> register_fib_notifier() fails. sparx5_rr_router_init() then fails as
> well, so even the router legs that were offloaded before this patch are
> lost.
>
> The commit message describes the patch as software tracking only and
> doesn't mention this. Could the table id and the IPv6 ignore conditions
> be checked in the notifier before allocating, so that only routes the
> driver actually tracks can be refused? mlxsw and prestera use the same
> allocate-then-NOTIFY_BAD pattern. The difference here is that routes the
> driver ignores can be refused too.
>
> [Severity: Medium]
> What happens if this allocation, or the rt_arr allocation in
> sparx5_rr_fib6_work_init(), fails for a FIB_EVENT_ENTRY_DEL?

Yes, until a later REPLACE of the same key or until the driver is
unbound. It needs a GFP_ATOMIC failure on the DEL itself. mlxsw
(mlxsw_sp_router_fib_event()) and prestera allocate their work item the
same way and have the same behaviour on a lost DEL.

[...]

