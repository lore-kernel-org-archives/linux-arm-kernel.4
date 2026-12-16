Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3619B606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 22:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FZtwBNrs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGa/nPt3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XycwIs7F4qG35m04DlAZa2LruD168jjGKBPFzo3a4WI=; b=FZtwBNrs1fIhEb
	0tTshkobu5LSqTp1d5fkWL5IZhM85XUzmipyAaqnI2DQahpdQUa7h0bNy7XAvPtuMZinn3XCZz4f2
	3FkdrW09h1EqQ98pBgG3XtDyoyADraHrccE7pu+Gp5LTT2z82BdXVTn9YDYCJVYdvuTibMd6tPIf1
	1gSf4rUSLUKXpXwJ/m5RADlx4qh+1wISwHVyDaTJclKJMWp2WensmbLp3ZmzSESl7aBPQznt4qFYO
	NzXVdg5OjX7rmwufQYHKJ2DC/qxA9yZ5/IrWCTG2rXTDqBFx2BH3Dy4JZd3Xg2kgObwMtPoZb8Gxv
	PdsuiGCi3EsjmihpqctA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxCO-0000000FHB1-0nQ9;
	Wed, 16 Dec 2026 22:10:12 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxCM-0000000FHAa-2MYv
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 22:10:11 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c55abbe80d3so23569966b.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 14:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797459009; x=1798063809; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XycwIs7F4qG35m04DlAZa2LruD168jjGKBPFzo3a4WI=;
        b=xGa/nPt3RT7LYrt/Ee9VFXqXJoFkCGIIw1DqbjtgybNFZznNWAHiXYlHnEPzKBFULJ
         2sTnwed74AEbREUKKiXC86oYI42waTO4UfcNYyYBqxYqwSBgN04Ge5bq8Vw/Nu0L7Mzx
         /geq3QpfcvRb3KFgBf1wJFa52rvrKxrrtIcTkxcfCWgsiU19UeAPF2xHAGY8INuw9oLd
         gParB+OMRjlBgfFj/1UjCeYHz7qJ2e3sljTxqkh4hDuiCWONWYhjiFxXrP5dTng9e8Qh
         vyJ1e792KhFJkzfkh05OOhqd6VwuU3J3uW3Yty2gX9mHVmfdaimmdOVbdXpU/IR3o7+N
         goCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459009; x=1798063809;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XycwIs7F4qG35m04DlAZa2LruD168jjGKBPFzo3a4WI=;
        b=CdupMMsjmwW/w7dhRKmYqjLnBIQbla+rj6apz4iYGDXU7ZURRp1150t6GuZ1Hu9Ify
         fc8sUF6D7focKnygs1Cpnwm0ofi3MZRobFa3nMAsmj/rEWycBPp6xTmvaRrIWkDqgr9P
         xC+6cLbIHk0oUKR5aYL1oPHmAJcc4dTYOkWJypw4VUAxFpUdmWhg3awpUB1hhRkVjHFS
         onbQHc0yiKEWNTZU+6y7okkYbxeQzqDej0b7R4aCVbnhkgPDpp+cuubdWdAhGDWQ4IKv
         r0V8eQHWbuGYkfLyInp9NuyT1oqvCxdiWCtOcmoOPUO9cIpaG1vt+4GzuQA5iIXcipSj
         um9g==
X-Gm-Message-State: AB4q+uH6/qaVes9h1kcnA9bJclfeOdKPjBRvzHm7EnWbFU1p7aE5lgTd
	jUsk9OFWPTXxm64HoRkUPuxtVCbGDwpAWvzU8/xiSjvMUAivlBCqTCPO
X-Gm-Gg: AZFdTZfUbEAsC5NQyiT5e+lmLr7sJug+eHwDj9ZOrZlBTBoDpMR7On3DEFIbeQrOZvA
	yck+3jZIxZfeXNwx17A39BmlFVuLBZlk8XnSvtVpBB3gK/lTF3ajFso8fbtB4k1UuiY+58zXzBD
	tCXQDo+JeR8DUaNEgsJC84jURzJVqHDO6ffCchhd9MJ9vL7KEnhRI+ohIefM2j6NF7bDuvpNTRl
	5R2rc/zhY7ED5WvN+Y2q3elmtWQXAExeMsExr06pxzuIF78kAt6EDHbvsMGnyxx5hzhwL8igG7+
	xVBd13SVX2sOtPnn5gv8pYwy+rf1wm19CzSyP7H8P2QH6K7OhYBOGBPXCcj3S/LdJKLcT9Wuym7
	nyGVA3hZRq2n/ASi1RCFpH252fnSA7bYznKyAhZMyIBIfUFXTe703DFYU1xMKRGO4LOR3Szpoug
	m0/1NAgEzNLzRz3xGUHO2wV/SbXiqdUQpm4qwgUvfwCl9Lhw0CQiPglFtDDB7yDU6eD0j5GX5Ko
	uQ5nN5HuU3SYMr+UVdQNhVHteCMKtqe+LuWfVyHA6POsSvePZu3AaTxnwcPGzUVLWWEyOMdt6tk
	Ey6jlmUZwyH42MAfYxb8QGPFfrQAZMG3NXMJ2nqJ91E47MiYPIZz9C822XguxsOf+zYi
X-Received: by 2002:a17:907:3d45:b0:c55:8c17:377c with SMTP id a640c23a62f3a-c566e265baemr385358766b.4.1797459008450;
        Wed, 16 Dec 2026 14:10:08 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5edbsm116794066b.77.2026.12.16.14.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:10:08 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Jie Feng <hjf3108@gmail.com>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Wed, 16 Dec 2026 23:10:07 +0100
Message-ID: <20261216221007.321889-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jLnLN0oKo6XpK0igLm8MVuT49NMyR9OSR9FnKsJPirn2rw@mail.gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com> <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com> <20261216203107.123295-1-wafgo01@gmail.com> <CAD++jLnLN0oKo6XpK0igLm8MVuT49NMyR9OSR9FnKsJPirn2rw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_141010_620520_B6137BF0 
X-CRM114-Status: GOOD (  12.69  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

On Wed, Dec 16, 2026 at 10:00 PM Linus Walleij wrote:
> I think these could be massaged to handle also other BCMBCA
> PMC/PMBs with a few new compatibles and patches to new blocks
> here and there.

I tried this today on the RT-AX56U: your v6 series plus a small
BCM47622 part, and the WLAN driver on top. It works, both WLAN slices
probe from the new power domains and my AP test passes.

The BCM47622 part is small:

- MFD: match data per SoC, BCM47622 gets only the power cell (no
  clock or reset user yet)
- pmdomain: a per SoC domain table; BCM47622 has two domains, WLAN0 =
  bus 0 devices 5-7 and WLAN1 = devices 8-10, one zone each
- new header dt-bindings/power/brcm,bcm47622-pmb.h and the
  brcm,bcm47622-pmc/-pmb/-pmb-power compatibles in your schemas

The WLAN domains are always-on for now. CFE leaves them powered, and
power down by direct BPCM writes gets stuck here, it seems to need the
PMC firmware.

How do you prefer it: I send it as a small series on top of Lee's
immutable branch after the merge window, or you take it into your
series?

Thanks,
Wadim

