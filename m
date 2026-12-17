Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA609606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 10:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C1uGnwiz;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vB2bUBVI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yNavdC/TL2bEqpCwwAfgFQucvdAgD78ZFi6P7p2tjnE=; b=C1uGnwizvfnnvq
	g/pe2ItEQd70C26vG8MWdmm/mN+NyWYVVY0D4axd9MAjJFRWS8vfTEQOwM59pbT3unW+dbWsnZByp
	Omt5mEwIbK6hA4ChzsF561XCESuH2x8UfGcSZLnnh3Ii114i2z9HPOK8qc3SSFQfP29x9bqYSXmVC
	do7PpzSrR7NcqoCtW7ObdzFoZ8ZZXp7Qq9/B3cTd81iWd193yTqYAbguWFQZTwVygf/sTlaeFgbQr
	Ka/3T4ysaCnrp298WZp/HuHvKPOujhr89g4ecmbrctHZMXiXP07Ie8n3zQglcjZr/wvQSTNaX0Qip
	56AHOB5upvYE/PqlqD0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8N5-0000000GNK7-3vZk;
	Thu, 17 Dec 2026 10:05:59 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8N2-0000000GNI7-0oyU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 10:05:58 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D24E94E419FA;
	Thu, 17 Dec 2026 10:05:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9314F604ED;
	Thu, 17 Dec 2026 10:05:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DB173103C1B7C;
	Thu, 17 Dec 2026 11:05:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797501951; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=yNavdC/TL2bEqpCwwAfgFQucvdAgD78ZFi6P7p2tjnE=;
	b=vB2bUBVIC1C7GoHaPMBSSVvLes3TP/4YLgib9JOwDLJAIc/kJk6XySUh1B3X4UukMvnhJw
	TrM4Dr7CrM6ZDrb6q0lv0OHU17QyBfVLwfQ7gMbBxhTXLUFrsysABosCJRqnx52KptcLN9
	Y2sctJfL6EPsZiT/u4O6NZnLFCx5M9Cjno+6QNbWD9Wp+pFG59vBk4vXccVuG+Ma42eE5i
	z4Te0yOClokA8z+86KqlxtlFWHduNMp/l1H0/nLKOvh4Lqw8drgJOPPv92VA0jKOEHSkHx
	2o2K6lNJtNQBY+w0DwKTgMgypfyIeWw+OiH2lxNyus9QeJ1EwIoJKQiHdfMeHQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Brian Masney <bmasney@redhat.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,  Stephen Boyd <sboyd@kernel.org>,
  Abel Vesa <abelvesa@kernel.org>,  Peng Fan <peng.fan@nxp.com>,  Frank Li
 <Frank.Li@nxp.com>,  Sascha Hauer <s.hauer@pengutronix.de>,  Pengutronix
 Kernel Team <kernel@pengutronix.de>,  Fabio Estevam <festevam@gmail.com>,
  Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>,  Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>,  Ian Ray <ian.ray@gehealthcare.com>,
  =?utf-8?Q?Herv=C3=A9?= Codina <herve.codina@bootlin.com>,  Luca Ceresoli
 <luca.ceresoli@bootlin.com>,  linux-clk@vger.kernel.org,
  linux-kernel@vger.kernel.org,  imx@lists.linux.dev,
  linux-arm-kernel@lists.infradead.org,  devicetree@vger.kernel.org
Subject: Re: [PATCH 0/5] clk: Use v2 rate calculation on i.MX8MP
In-Reply-To: <ayLXaz2iejHT8wZy@redhat.com> (Brian Masney's message of "Wed, 16
	Dec 2026 13:24:43 -0500")
References: <20261021-ge-clk-lcm-v1-0-246cc35b5ffb@bootlin.com>
	<atjIIHkoNwBVDO5b@redhat.com>
	<1jtsmch5id.fsf@starbuckisacylon.baylibre.com>
	<87h5icnzs9.fsf@bootlin.com>
	<1j8q3kkd8t.fsf@starbuckisacylon.baylibre.com>
	<87cxsvh6po.fsf@bootlin.com> <87sdzxbaeu.fsf@bootlin.com>
	<ayLXaz2iejHT8wZy@redhat.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 11:05:45 +0100
Message-ID: <87v74sfchy.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_020556_591761_1BC3F561 
X-CRM114-Status: GOOD (  13.01  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Brian,

>> At least this is my current understanding, don't hesitate to correct me
>> if I'm wrong, but I'd definitely like to see this moving so we can then
>> tackle the other "big" problem, the prepare lock.
>
> I'm currently in the process of cleaning up a sync_state series that I
> posted that Sashiko ripped apart (as it does):

:'-)

> https://lore.kernel.org/linux-clk/20261206-clk-sync-state-v4-0-5990a685ec=
c6@redhat.com/
>
> I'm focusing on getting this cleaned up, and to get a new version
> posted. I'm taking some time off at the end of the year, so I know
> we'll

Of course. End of year should be peaceful for everyone, Torvalds said ;)

> probably come back to a large backlog of patches to review.
>
> Once I get caught back up on reviews, I want to spend some time to see
> what can be done to address Jerome's concerns on this series.

Great. either solution (J=C3=A9r=C3=B4me's or yours) work for me, I'll be g=
lad to
see this moving. I might be focusing again on the prepare_lock issue once
this first step will be sorted out. Keep us posted!

Thanks and happy end of year celebrations,
Miqu=C3=A8l

