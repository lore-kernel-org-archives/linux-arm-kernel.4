Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD29F606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c5jogHRf;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=iBrxEiJN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:
	Subject:To:From:CC:Message-ID:Date:Content-Type:Content-Transfer-Encoding:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Id7rPUvX+muIt9Y4seikDl831qekqygi2sqLF1SN10I=; b=c5jogHRf2y5TDD
	NVyAUJ0p9dzqj2m6y1EWkwSDod4QSEsImLvwUD2Oea4jk56io2Xvf4VKfrSC5YrlbDGB+24OlNIf/
	JqsbDkKXw8ECesjpy7uDnH03lIK7xAy26utwhJsg0+Y6O74PGIYy3CgN3eSzZeTbxnxJMQbUwRuiD
	JaAHVYbaJk+f+yvhd7nNh1fh04vI2uLsIUtjOccPwOCXj3Df+ene1nMUMS4rS8ZwQdUTiOpdFwmhK
	AP4ZgX0QhHvQUdsJ/58NJhZHYw5bQU3vWosk3bW4JA0otMDwL0VRjwbJB9i2p6ifapzZE0we+vN+v
	XnDh/xhtN/PHM92mqa9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd28-0000000EwQd-1qCM;
	Thu, 10 Dec 2026 12:14:00 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd26-0000000EwQI-0cU7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:13:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796904847; x=1828440847;
  h=mime-version:content-transfer-encoding:date:message-id:
   cc:from:to:subject:references:in-reply-to;
  bh=mmYj/njzEGQUcwtH2TzTl4n6vWhxwD5G77way3NwBlw=;
  b=iBrxEiJNI5OCw1tnUbcdWjeEOWTettczIDp5qlPfrJ+uzoHVu0jM/aL5
   MSOc3g59X/rRxKr58hZHwX06mFE6VkhIsvqp8B0EYujZppOhB8/2VDq9O
   qNNtoFmMzEpsIu+FL9FjWECKS+8ovTgR/GyKLwqBsMPaicMF2z+dXOOpf
   TG++fUJVcdJlkmptVQpRzOwWpBwHicgC34szk5DdKBdhhd+G3fSq3OF1B
   kSgOeN7BKz4HXTgsgNWR+g+tJ96C8bGP+1/oj5noXsUSWFdZPjsKs6VAJ
   852EZRk121J+QcieBOz0OhvcCSB/tAowKEgXku+ECGhxpTzbYLApnr428
   A==;
X-CSE-ConnectionGUID: /x+pRDKKQXm7ay0yneJggA==
X-CSE-MsgGUID: +RJ5IohySWmfiCLWECzpqA==
X-IronPort-AV: E=Sophos;i="6.29,89,1794898800"; 
   d="scan'208";a="67728338"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:14:06 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.87.72) by
 chn-vm-ex4.mchp-main.com (10.10.87.33) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 10 Dec 2026 05:13:56 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex02.mchp-main.com
 (10.10.85.144) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 05:13:56 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 10 Dec 2026 13:13:54 +0100
Message-ID: <DNH1LP4Y61Z6.BDZWKOK3SGW3@microchip.com>
CC: <Steen.Hegelund@microchip.com>, <daniel.machon@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>,
	<linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: <netdev-bot+sashiko@kernel.org>, <jensemil.schulzostergaard@microchip.com>
Subject: Re: [PATCH net-next 7/9] net: sparx5: track IPv4 and IPv6 FIB
 entries
X-Mailer: aerc 0.21.0
References: <20261207-sparx5-l3-fib-tracking-v1-7-bb83dbbff918@microchip.com> <179687332071.3148.5135560252304513704@kernel.org>
In-Reply-To: <179687332071.3148.5135560252304513704@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_041358_194190_E5610909 
X-CRM114-Status: GOOD (  23.94  )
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

On Thu Dec 10, 2026 at 4:28 AM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] sparx5_rr_fib_event() runs kzalloc_obj(*fib_work, GFP_ATOMIC)
>   for every AF_INET/AF_INET6 FIB_EVENT_ENTRY_REPLACE/APPEND/DEL in=E2=80=
=A6
> - [Low] The block comment at the top of sparx5_router.c says without
>   qualification: "Every route in the main and local tables gets a fib=E2=
=80=A6
>
> --
>
> net: sparx5: track IPv4 and IPv6 FIB entries
>
> This commit registers a FIB notifier in the sparx5 router code. It keeps =
a
> software copy of IPv4 and IPv6 routes from the main and local tables in a=
n
> rhashtable, holding references to the kernel fib_info and fib6_info objec=
ts.
> FIB events are deferred from atomic context to the ordered router workque=
ue,
> and no LPM rules are programmed yet.
>
>> diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c b/dri=
vers/net/ethernet/microchip/sparx5/sparx5_router.c
>> index 068bf8c71b78c..2c065e21767db 100644
>> --- a/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
>> +++ b/drivers/net/ethernet/microchip/sparx5/sparx5_router.c
>
> [ ... ]
>
>> @@ -21,10 +25,40 @@
>>   * 1) Router legs, which correspond to IP interfaces. They can have mul=
tiple IPs
>>   *    attached and are associated with a VLAN, and are identified in ha=
rdware
>>   *    by their VMID.
>> + *
>> + * 2) Fib entries, which correspond to entries in the routing table.
>> + *    > ip route add 6.6.0.0/16 nexthop via 1.0.10.10
>> + *    creates a fib entry for 6.6.0.0/16. Every route in the main and
>> + *    local tables gets a fib entry.
>>   */
>
> [Severity: Low]
> This isn't a bug, but is this comment accurate? sparx5_rr_fib_replace() a=
nd
> sparx5_rr_fib6_append() both return early through
> sparx5_rr_fib_info_should_ignore():

Fixed in v2, the comment now lists the IPv6 multicast, link-local and
source-specific exclusions.

[...]

>> +	fib_work =3D kzalloc_obj(*fib_work, GFP_ATOMIC);
>> +	if (!fib_work)
>> +		return NOTIFY_BAD;
>
> [Severity: Medium]
> Can this NOTIFY_BAD make route updates fail because of this driver?

Only when the GFP_ATOMIC allocation of the work item fails, and that is
intended. It is what mlxsw_sp_router_fib_event() and prestera do, both
allocate before any table check and return NOTIFY_BAD on failure.

A route the driver never hears about is worse than a vetoed one. From
the later patches of this work on, a shorter prefix can be offloaded as
a forwarding rule, and it would then forward the traffic of the missed
route in hardware. Vetoing the update keeps the kernel and the hardware
in agreement.

[...]

> After a lost DEL, does the sparx5_rr_fib_entry keep its fib_info
> (fib_clntref) or fib6_info (fib6_ref) reference for a route that no longe=
r
> exists?

Yes, until a later REPLACE of the same key or until the driver is
unbound, as in mlxsw. It needs a GFP_ATOMIC failure on the DEL itself.

