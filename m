Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFBE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lu9tr/28;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=ZmqzAYuq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:CC:Subject:Message-ID:Date:Content-Type:Content-Transfer-Encoding:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=t4dJrudZUiTwgIFertJITQbn2tVszHvvTlSCjwlnbpA=; b=Lu9tr/28FqiZ0M
	7DEBBIvSws1f1MpNithYqDU7VMRj/O1JYtvn4OpmfPc/Skm9peWLj1eayfs103nEodxjxmI7m9ais
	Bqnp9mxtnzu/m6czCa83+pT6L7gUDb/yU/1yvA16Os8Ze/9iGTkkQEylVG/IrNbGgXFgSleGyDsOu
	VWgg8fB/9ShqZiH7iGuRs8TmPR38YqAMuQR8m/YL9ZAQPv2mTaQxg/C9PQ9+Ut4zR4MeH5U0RQHiP
	IXulp+y/jSEKypQ9rzn0Oto2p936LxxJG832PWcYHLtKpEHTrstyjAxdkiJLVBf72KamedXcETadd
	QnlVHLqSp8IbAiV1F8vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOQW-00000009yAz-13Ap;
	Tue, 15 Dec 2026 09:02:28 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOQS-00000009yAZ-3LwK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:02:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797325344; x=1828861344;
  h=mime-version:content-transfer-encoding:date:message-id:
   subject:cc:from:to:references:in-reply-to;
  bh=ZGi2n0X0S6nTBFKEAvBYkzOY01u/jbC+68XZOE4xgwM=;
  b=ZmqzAYuqquQdWYWUCgAJp48gVMOYNn2mxII2g9wLk5BZ+fVrmcJJaFmW
   CEnKBGlQzNe6UJ4smv34g1RalFRzqoIhuqIL+UQ0/pMxbMd2CoMMvtzs5
   haub/xRKNjyA2HY338e1hx9lXnvfK0PtEMBO0BDuMh6ToRupvtxQZbrtI
   axl2AFe46Pbd9NbTTrsaJWP8oVwMFXawSWn+uLjXx/zNORDigfsuUdBpR
   RGi8YhHrnHTx5eTilGSmaTeJ1eQE1FWXqQG859FOPjwHUkuWAYsRaYeIM
   megOz25Xp+lbu4lgFsUzrW9L28AmSJKSevSBvP6Jhr0aOc9ucjqF+MKkg
   Q==;
X-CSE-ConnectionGUID: E31sIRsNSy2yavQyXVC/Cw==
X-CSE-MsgGUID: CB2kPg41SNO3IJ9pZuc7sQ==
X-IronPort-AV: E=Sophos;i="6.29,103,1794898800"; 
   d="scan'208";a="78939532"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa1.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:02:22 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 15 Dec 2026 02:02:22 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Tue, 15 Dec 2026 02:02:21 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 15 Dec 2026 10:02:20 +0100
Message-ID: <DNL6NQR4OU3B.2CK80AI7636EE@microchip.com>
Subject: Re: [PATCH net-next v2 01/10] net: microchip: vcap: fix rule move
 for rules of coprime size
CC: <Steen.Hegelund@microchip.com>, <daniel.machon@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horatiu.vultur@microchip.com>,
	<linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: <netdev-bot+sashiko@kernel.org>, <jensemil.schulzostergaard@microchip.com>
X-Mailer: aerc 0.21.0
References: <20261210-sparx5-l3-fib-tracking-v2-1-a267d9b3606a@microchip.com> <179727177065.3136.8159723141065088924@kernel.org>
In-Reply-To: <179727177065.3136.8159723141065088924@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_010224_960199_83E6AA62 
X-CRM114-Status: GOOD (  23.47  )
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
> - [Medium] Rule moves in vcap_fill_rule_gap() and vcap_insert_rule()
>   (drivers/net/ethernet/microchip/vcap/vcap_api.c) no longer clear the=E2=
=80=A6
> - [Low] The patch changes how vcap_insert_rule() places a rule inserted
>   before the first rule.
>
> --
>
> net: microchip: vcap: fix rule move for rules of coprime size
>
> This commit changes vcap_insert_rule() and vcap_fill_rule_gap() to move
> all rules below the insertion or deletion point as one block. The offset
> is a multiple of the LCM of the rule sizes in the block. On delete, only
> the removed rule's own addresses are initialized before the move, the
> post-move init in vcap_del_rule() is dropped, and the kunit tests are
> updated to the new addresses.
>
>> diff --git a/drivers/net/ethernet/microchip/vcap/vcap_api.c b/drivers/ne=
t/ethernet/microchip/vcap/vcap_api.c
>> index 0f8d98f2094d0..4fed72509422a 100644
>> --- a/drivers/net/ethernet/microchip/vcap/vcap_api.c
>> +++ b/drivers/net/ethernet/microchip/vcap/vcap_api.c
>
> [ ... ]
>
>> @@ -2501,59 +2558,51 @@ int vcap_mod_rule(struct vcap_rule *rule)
>
> [ ... ]
>
>>  /* Rules needs to be moved to fill the gap of the deleted rule */
>>  static int vcap_fill_rule_gap(struct vcap_rule_internal *ri)
>>  {
>
> [ ... ]
>
>> +	block_lcm =3D vcap_find_move_block_lcm(admin, ri);
>> +	vcap_move_from_block(addr, block_first, block_last, block_lcm, &move);
>> =20
>> -	/* Update the address in the remaining rules in the list */
>> -	elem =3D ri;
>> -	list_for_each_entry_continue(elem, &admin->rules, list)
>> -		vcap_adjust_rule_addr(elem, ri->size + gap + offset);
>> +	/* Apply move to SW representation */
>> +	vcap_move_rules_sw(admin, ri, &move);
>> =20
>> -	/* Update the move info */
>> -	move.addr =3D admin->last_used_addr;
>> -	move.count =3D ri->addr - admin->last_used_addr - gap;
>> -	move.offset =3D -(ri->size + gap + offset);
>> +	/* Initialize space used by ri, as it may not be overwritten by move *=
/
>> +	ri->vctrl->ops->init(ndev, admin, ri->addr, ri->size);
>> =20
>> -	/* Do the actual move operation */
>> +	/* Apply move to HW. Move operations disable the rules they move, as
>> +	 * VCAP_UPDATE_CTRL documents, so the vacated positions need no init.
>> +	 */
>>  	vcap_move_rules(ri, &move);
>
> [Severity: Medium]
> Can this leave stale copies of moved rules in the VCAP?

False positive, same as on v1.

No. The VCAP_UPDATE_CTRL description, the same on sparx5, lan969x and
lan966x, says:

  "Move operations automatically disable rules when moved; so it is OK
   when source and destination ranges overlap."

The moved rules are left disabled at their source addresses, which is
why a move into an overlapping range is safe.

It is confirmed, and tested, for all clients. The old init was simply
unnecessary, the hardware does it.


[...]

