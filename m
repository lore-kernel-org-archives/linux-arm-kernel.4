Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED5A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 15:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=El/uJt5j;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0dEH/E7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MCw+EZ6DxSTzyxXJoyyl4xslvXejYd9wao5fX60LImU=; b=El/uJt5jq43hf0
	GgMJiSqbqsBs70+RtF/1qjnSFm8ECPR3dv87eWP09d3T2pG/MF+h73QlFzD3Ap+TRzfjE1uiNkiMV
	KKUj0LLnAikXwnxHMS2Hj5eGGiPEAOkewnopQBwPLAMOAtRHJQr4Eng8VEETuEP1fDw5MsBrkylaI
	mtYJoBEL9coPRjlJLWEWdBtqm3VLvY1WVnk5z9UoPAFi5brmbgOP5zZMiP0vJcql2oU8lT0x6l8UN
	/pp6Fc1qGiTD4S4m43v8Kb9pD0EGJuo+Z05lw7Lnw0y+qRSgh6EXEibYEte6jVu/nyzcqljo9XZhG
	5mownKE3yICNEJVMCO5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPkM-00000008XNr-30lZ;
	Tue, 01 Dec 2026 15:26:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYPkL-00000008XNk-1q4a
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 15:26:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D93E444D18
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 15:26:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B36621F0089F
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 15:26:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138780;
	bh=MCw+EZ6DxSTzyxXJoyyl4xslvXejYd9wao5fX60LImU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=I0dEH/E7VX5IImIEZ/wpIhyAeBqqBROjVpH6RC8we4gOyy2/ZBy4sawjwkwVYVd+L
	 pmd3AaZlpgwwlwCpVEc8lmC8oulS6wKKrv33YFUt8cjRplH3ANuVBUka29oqkyvvkj
	 soXuoo1j+pPLR58pt/fPgQFfowBa5rNkqPCxVOJwnUCxRwv4k+bexQV6W7UkM/JBtQ
	 LqVNGEqpV4TDFr1h7N9+kGTCrwBHfQz943JdcoE2wrR6LcWbpOLKGH/yPXMiAUiil9
	 jiu9cYzMy8tMKZERP3/GRazC3O/9n+9d9fm7A0e3g+256QTIuL3jxzgnovUKqh/rUi
	 e7VgcqeJfcNgA==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3acd523a802so100654871fa.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 07:26:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9a4dEoakSbSnZJY+DybzjjwTTccCWfpkzhA41+vkWMsJCcN+PlZdhLE7Lf3vP3vcaEm8qhKP/hIv9MNQ1OdjB@lists.infradead.org
X-Gm-Message-State: APuU4Z/YOt/u/erTRqhZf18v1pHErHIPyTJeSLHEzrODKS4qcgdo53X3
	T1awZtIobp5D/lVrS9mCc7d+IWEYACcTUCOp20mgjIcFBSKQ5+PZgTE40b6X5se6H35Um6tUhcM
	BDl7vDVaaos3W0Ql1vkHBADlDb0R0QcQ=
X-Received: by 2002:a05:6512:3f03:b0:5c1:4bbc:45d2 with SMTP id
 2adb3069b0e04-5c1bc80745emr11717280e87.17.1796138779468; Tue, 01 Dec 2026
 07:26:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123142203.3860616-1-hjf3108@gmail.com> <20261123142203.3860616-3-hjf3108@gmail.com>
 <CAD++jLmHRkL7Zmw7VrV-UFo14nwgMTLB3UVA15vn9JWsvrXQfw@mail.gmail.com>
 <CABOQOSWT8pFPEECEfH6oR9yQT1_-_QU-okJGOGgdm_k9G=Ft6g@mail.gmail.com>
 <CAD++jLnfgAk3=G1vwZfGshs=89akrwrMEPAqy=PJOOG8gH168w@mail.gmail.com> <CABOQOSVMBQHnZRzr38pe8we9QReYgPvx5v3=JgxGwy4LyeJAGA@mail.gmail.com>
In-Reply-To: <CABOQOSVMBQHnZRzr38pe8we9QReYgPvx5v3=JgxGwy4LyeJAGA@mail.gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 16:26:06 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Rf2jg85g75fbW-RC_=6JhPB3KaqWij436VwvkaWSX7Q@mail.gmail.com>
X-Gm-Features: Aa3M54pw4CwdSaRYa7IwUvmLgve18CdlNMCXqfb1xLyc7uaiSJ0fCYcNMVuuU4I
Message-ID: <CAD++jL=Rf2jg85g75fbW-RC_=6JhPB3KaqWij436VwvkaWSX7Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] ARM: bcm: support more than two CPUs on BCMBCA
To: Jie Feng <hjf3108@gmail.com>, Marc Zyngier <maz@kernel.org>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Russell King <linux@armlinux.org.uk>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 3:49=E2=80=AFPM Jie Feng <hjf3108@gmail.com> wrote:

> > Yes? And it wakes up the secondary core targeted by that IPI,
> > right?

> And all the other secondary cores too. arch_send_wakeup_ipi_mask(CPU1)
> wakes up CPU2 and CPU3.

Aha OK that's unfortunate :(

> I tested what you had suggested, write
> secondary_startup_arm into the mailbox before the IPI and the router
> crashed on boot up.
> The reason is because irq-gic's gic_cpu_map is 0xff, so IPIs get sent
> to all CPUs. I am not sure how to solve this without a holding pen, or
> bypassing irq-gic directly writing to the GIC registers.

Actually I think it is 0xfe when we get here.
irq-gic.c initializes each gic_cpu_map[] entry to 0xff, but CPU0 then
discovers its own interface bit from the banked GICD_ITARGETSR0=E2=80=937
registers and clears it from every other entry.

But yes it has the same effect that IPIs from CPU0 will get broadcast
to CPU1, 2, 3. The idea is for CPU1 to mask itself from the mask
once it starts, and if the IPI has the effect of sending a broadcast
to all three secondary CPUs this causes problems of course :/

We ask Marc Zyngier what is going on here and how
to fix it.

Marc is there a good way to direct IPIs to a specific CPU for
secondary CPU startup in the arm,cortex-a7-gic? Or do we need
to use the "pen" method of putting the three CPUs to a spin wait?

Yours,
Linus Walleij

