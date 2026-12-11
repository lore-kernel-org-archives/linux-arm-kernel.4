Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41AC2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 07:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hCjQDI2u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNItY7vj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UoY01C+ZBOIAP/gLYiC/Xo8jjMRuPu4pp1lvgxqf9EE=; b=hCjQDI2u8lwmJD6Kxqo0mDaZ1V
	fODTp0LANjog9qOs8jhCcNFB82PCkzuwSL1gj11FEXK2c7zpLoZCyQQNwiAJGjtQN651IG9Vwlsii
	T8aUpcGN0fbUJDNf995GVNaIoPM/RLqU5tps/AbuuYsprEwV32sSNmOTcnLX8QEpa4vU8V2y99oSW
	mQXSdlqShgZtOoZh2wembfzmrEchiWoF/rtUnhSatpuChwLk5xnV+4C+/24IxG9b92tHX4zpQfty6
	AU4804WN1NzCeFnmKmYOSAEl5i8F8CCwHfjru0NU2wNvk8Jo+iq2mSG2ZdEkuWMTbMQFm2TG5yAWG
	ug3ysBxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvQp-0000000HaFv-1PUh;
	Fri, 11 Dec 2026 07:52:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvQo-0000000HaFb-0vjn
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 07:52:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with UTF8SMTP id A041241A92;
	Fri, 11 Dec 2026 07:52:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7EEA11F00A04;
	Fri, 11 Dec 2026 07:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796975561;
	bh=UoY01C+ZBOIAP/gLYiC/Xo8jjMRuPu4pp1lvgxqf9EE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hNItY7vjtTdRvU7Mdqh8SZ5yGXCibPOG/MAlseXnDIlItZngeAqwBmXnJpA3WEdKO
	 h281FBz6Vc2PYebTTGA19AVN2O8tv7wYhEjvqONo5KzvWkwaYWrk1al7wGKIHOdoaK
	 93URVHpYwXNp0T90F6osilVYP5H3gVWN5VlenfVKCRWtqmfJorbrfp1tPcVn9tnz3n
	 EaejZXd9Qn3lFsYRV0S0EHWdZyxvdMRc0VgYKusC6ou+5KDMzbv224ysdl/i4zkOSG
	 LvJ52Qt9wuE6+MCA8z5pGzb8FuXIIlYg9sr4Ww7R51W8ZeiCapEVFHAJftpCmkcMf2
	 uyxQqF0Sc2OhQ==
Date: Fri, 11 Dec 2026 08:52:34 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Lee Jones <lee@kernel.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v2 0/4] gpio: Unify the GPIO controller node check
Message-ID: <3tgs3o4qxwyrxktd65iavvgxm7s6p2o34bzinqhpf3smb5ffsb@verlykoer4ue>
References: <20261208184412.470788-1-andriy.shevchenko@linux.intel.com>
 <s6a7nuzcqxrlw7qgfogdk5bit45nhuw2naflrmzutw6gzpit63@k4bf4rdks7id>
 <CAD++jLmoYekitKQtXA=78hawEXtnc7V76AOHQQmz6t4U_NWR-Q@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jLmoYekitKQtXA=78hawEXtnc7V76AOHQQmz6t4U_NWR-Q@mail.gmail.com>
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

On Thu, Dec 10, 2026 at 11:41:54PM +0100, Linus Walleij wrote:
> On Wed, Dec 9, 2026 at 3:26 PM Bartosz Golaszewski <brgl@kernel.org> wrote:
> > On Tue, Dec 08, 2026 at 07:35:09PM +0100, Andy Shevchenko wrote:
> 
> > > There are handful of drivers perform the same check in different variations
> > > over and over with a potential to make subtle mistakes. Unify the check by
> > > providing a new helper and convert a few users as an example.
> > >
> >
> > Does this series have any dependencies? Sashiko failed to apply it. It
> > looks good to me but I'd like the clanker to sign off anyway.
> >
> > BTW Linus: is it ok for me to take it through the GPIO tree?
> 
> Who dares wins!
> 
> I have other patches to these drivers so it may lead to conflicts.
> 
> What about, you try to merge it into linux-next for tomorrow and
> if that conflicts please merge the base patches for gpio on an
> immutable branch based off v7.4-rc1 and send me that branch
> after merging it to you for-next and I will apply the two
> pinctrl patches to my tree after pulling that?
>

FYI There's a v3 on the list:
  https://lore.kernel.org/all/20261210093024.842770-1-andriy.shevchenko@linux.intel.com/

Bart

