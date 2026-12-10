Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C2E7606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u21vpJbn;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=w3nZVEe/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:To:
	From:CC:Subject:Message-ID:Date:Content-Type:Content-Transfer-Encoding:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RCO7avjff7FX/FGNq3U+paPvwHEldKG2Gx+daI0ksIE=; b=u21vpJbnoyCinU
	LhCs2qObJ8gkN0jHhleu1DBmXmNf29DRDo/3XRRbbHZb20kQ9dgqTkj26GStX87LT2akz9O37lDLb
	bAHg9+HgU7uBOuiND7rToDvktwcu0kSZeSuyjZZxP0ZIHIkbRvrwx1TVLbOfCLAA3B+Ib6+wvGqil
	7U0mnS1Lq8gBu5ksnXaU/bFgwIqBhLM2p2CdRhWPJtYYCJUoxu4FmE7QSJ5r5/3x7s5Zz3FUhVnfG
	OBi/jOO68MlGTBII8towJPgV6MmmGgvJr993ZYCfv0gP1L5GSNfuE66cW/FHR5ELLMLcp03srsKSa
	XuZHAkwS1AB/NfgSB5Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd5p-0000000ExLq-24kl;
	Thu, 10 Dec 2026 12:17:49 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd5n-0000000ExLW-15Qk
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:17:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796905076; x=1828441076;
  h=mime-version:content-transfer-encoding:date:message-id:
   subject:cc:from:to:references:in-reply-to;
  bh=+b9PpTy+TRsEY+lgoid/IoCPIiadjm8B1p1FgNaooBo=;
  b=w3nZVEe/lIHn88nepNvPinunzxAiXp+gPgdYS1VvCF2/zWwQLGh7405P
   +rzio4grjaqT4Ym86XUCEQE7GFZIkc/6SjNr3npakcN8B/puE1Ie1zn0g
   YQIiiGGkkz5cnwk2WbxiCeAHVAPQJIFyg8imr1YZ4msYcoMJg6V434y92
   9auHeTsJTge/EdUKCXxLu/ZRr/A4xv6i3GwnwnopopXIj1Mu87FVGLM8R
   H96OS+HyYubxysgekuXUWbmHJI2qABaIaogCOvXLQ5M6TcYQL4r2aGDUh
   krK/soSspWT8yK/ZL9s0tRZA+3eGJBgNmiW1vS9eVEhNKb7xp5oDBjr9M
   g==;
X-CSE-ConnectionGUID: 0oOBYvU5QDulTDNIwxJd3g==
X-CSE-MsgGUID: dOx7oPxVTaiD9WIjssX4bQ==
X-IronPort-AV: E=Sophos;i="6.29,89,1794898800"; 
   d="scan'208";a="67728461"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 10 Dec 2026 05:17:55 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.85.152) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Thu, 10 Dec 2026 05:17:46 -0700
Received: from localhost (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Thu, 10 Dec 2026 05:17:45 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Thu, 10 Dec 2026 13:17:44 +0100
Message-ID: <DNH1OMORGL5Y.2C12MY5620WJE@microchip.com>
Subject: Re: [PATCH net-next 1/9] net: microchip: vcap: fix rule move for
 rules of coprime size
CC: <Steen.Hegelund@microchip.com>, <daniel.machon@microchip.com>,
	<UNGLinuxDriver@microchip.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>,
	<linux-arm-kernel@lists.infradead.org>, <netdev@vger.kernel.org>
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
To: <netdev-bot+sashiko@kernel.org>, <jensemil.schulzostergaard@microchip.com>
X-Mailer: aerc 0.21.0
References: <20261207-sparx5-l3-fib-tracking-v1-1-bb83dbbff918@microchip.com> <179687331790.3148.8022734801643793277@kernel.org>
In-Reply-To: <179687331790.3148.8022734801643793277@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_041747_301145_8D249896 
X-CRM114-Status: GOOD (  21.95  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 4:28 AM CET, netdev-bot+sashiko wrote:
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
> - [Medium] After this patch, the shared VCAP API relies on the hardware
>   MOVE command (VCAP_UPDATE_CTRL UPDATE_CMD MOVE_UP/MOVE_DOWN) to=E2=80=
=A6
> - [Low] vcap_insert_rule() gains behaviour changes that the commit
>   message does not describe.
> - [Low] No kunit test reaches the new front-insert branch of
>   vcap_insert_rule() any more: `addr =3D admin->last_valid_addr + 1` at=
=E2=80=A6
>
> --
>
> net: microchip: vcap: fix rule move for rules of coprime size
>
> This commit changes VCAP rule insertion and deletion so that all rules
> below the insertion or deletion point move as one block. The block moves
> by an offset that is a multiple of the LCM of the rule sizes in it.
>
> On delete, only the addresses of the removed rule are initialized, before
> the move. The patch relies on the hardware move to disable the source
> rules. The kunit tests are updated to the new offsets and addresses.
>

[...]

>> -	/* Do the actual move operation */
>> +	/* Apply move to HW. Move operations disable the rules they move, as
>> +	 * VCAP_UPDATE_CTRL documents, so the vacated positions need no init.
>> +	 */
>>  	vcap_move_rules(ri, &move);
>
> [Severity: Medium]
> Is it safe for the shared VCAP API to rely on the hardware move to
> invalidate every source address it vacates?

Yes. The old code was unnecessary. The VCAP_UPDATE_CTRL register
description is the same on sparx5, lan969x and lan966x:

  "Move operations automatically disable rules when moved; so it is OK
   when source and destination ranges overlap."

A source address that the move does not overwrite is left disabled by
the move itself, so no stale copy stays active. This holds for every
current client, lan966x included. In your insert example, addresses
22-23 are source addresses of the move and are disabled by it.



