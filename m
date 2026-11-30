Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F366606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 08:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ck+zPEIs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3P9ZgqYw5WWK0o4YGL0p/92OR0gE4QcgDteYN4dpyLk=; b=ck+zPEIsNU8qB//+1Q0EiZ+4pQ
	Ki87hCIpfalkNW5+WRwaefaBiPMpbLiIbm82hVxnrCnabqFNOXNRPP/yxkP/9PCQdnaaA46aF7LUs
	4HMFOTSq0nW/wQmC4TKZnAxIg7fPzpubh3T1RlT95l/gl1ZEHL4EtXCdutVTCXfS8ieuzhJNCNpIY
	b9xc1HbwlPIHix1Dj4fij4RbV+8AHKbDK6ftIoGR9fd5kbDwpx944WPdYTnYuvXcK0Qaa/ni9AmPG
	cOeyVMIdiCMEW138TZh0xzZAJreSSz52hfzoaHxMfa+UPXeg4ZLxl2X9/mOPgau1OeMEjj6WIoKDi
	SQO6gm5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwyC-00000003o5Q-0gWO;
	Mon, 30 Nov 2026 08:42:44 +0000
Received: from mail-ot1-f50.google.com ([209.85.210.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwyA-00000003o4z-1emp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 08:42:43 +0000
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-84a248254f4so6015256a34.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:42:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028161; x=1796632961;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3P9ZgqYw5WWK0o4YGL0p/92OR0gE4QcgDteYN4dpyLk=;
        b=h08aquBTqzlT8KcHcDuH36w8K12H26BUq15ZGeS2myPE6iJuC+j8mqTokWKqBbNaZr
         gUP78kowW4vyi6LZvCpPM36aoMq9jio5lt7nrPbrzS0+q5eQ63xqXRik7qU7Ss7XRpQN
         VCV10X53XC8Xmh1AY1QuSMK4IZTYT7070t76PQpGrNHgQmDEl7xxm3tv1XEySXjYh96f
         2nlW37ip9W5a6dAaXAQnQwQLToXxTHlAgkfWT8gedE4mAgHEp1mSrn7KTSWIujYRD34A
         fqOAR9qE+B1buDi9tKDzD9o40R604rfZeytcUgrtT2xUaxE5nXewECpYHydNfpskfTiH
         EwVw==
X-Forwarded-Encrypted: i=1; AL+hErGGhHYkCvLgIvV4XStLI+Ehirew7DvRDWnSY3uQjPKBfT6ZVS+caRR83508c+s1VQO/6zWI1jkH05KEOWwhpQzI@lists.infradead.org
X-Gm-Message-State: APuU4Z+cyM+yviMPQ37bYm01kAQapZdRuf7oEDP3n35sFou2692OGcE0
	ZXzVFf7ujjtqXp//g0zKtQqShGF/8kapS1CNcRSzNQ095in7pY3qUiIdKIO+wyEP
X-Gm-Gg: AZFdTZdFj0NZBvgR8olzXVq54XxsodSRNCqzsPTXmH7iKyypjiDbqDwz4rQmxXaX2/R
	4Q1KS4q0GyDAahLPQkyTHfdsgmspDoH0dK4/nVhZUiShelJH4i5z142OKVfHWuUTYsxcHO+v3tW
	UYAAstv6eg1lxsxaTw8HUubcs0KIISZ2V3DRS9O98Cp2cOMkU8K3nI1SjUD10UGo0z95U19bBcH
	yT0dsTwm8xfcCsuoHA4nd53faj8k9vJIIcIid3+PZFWYZazQYcc/dXekzk7fpGokMk/hs0e84wz
	Tat3bYuXzQiHLA8U2UMwg9KH/DtJxoJd3W5JjG/QEssTcbhy+4gZ3/W+fQ2AhZUe7BlTWave5MB
	wT7pwsS6aM3tGxc3IaeNYnIK41CEf8ps5jxPcTdSubQ4//E8VW/TAEpVB0NDkPDoP0oAdXoLKB+
	L4jMfwZGqPpbUJ131FbNb/3wBefygj/iN9DE6i2A5Wrr/LDpYu1reTEg3fOuMX4jDmn4Qm8pBNw
	LBD4ANu1je9aM1w2GItA2/TrfkNjf+hM4BXzHk5WTI+Gquar98leDbtTk5D9qcdVKJhC+GCKJ0K
	91301pD2vy8CnMF0kCJCCSFwmduNU5Pl++oNQoN6jd6/3l+5a8qWWG97jUMRysfODIIv4LKB
X-Received: by 2002:a05:6830:4411:b0:862:a53e:6f5f with SMTP id 46e09a7af769-863159193admr32091065a34.11.1796028161035;
        Mon, 30 Nov 2026 00:42:41 -0800 (PST)
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com. [209.85.167.172])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdc75sm25201982a34.8.2026.11.30.00.42.40
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:42:40 -0800 (PST)
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4af81963f35so7267679b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 00:42:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEXjefCvL0bRRaQQS6a4LdRX1p2SOzGzCXHUX3cdcOiXOEbOhJfZRIE+N8M+7r2xAJPKMxJxXdJMxcprPnvuQmw@lists.infradead.org
X-Received: by 2002:a05:6122:4f9a:b0:5ec:b6d7:9c86 with SMTP id
 71dfb90a1353d-5ee8af4a6a9mr20982604e0c.18.1796027788396; Mon, 30 Nov 2026
 00:36:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795094688.git.geert+renesas@glider.be> <awyaZluUxJKkStsG@x1g10>
In-Reply-To: <awyaZluUxJKkStsG@x1g10>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 09:36:17 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
X-Gm-Features: Aa3M54ppsbAw07rxi7d6jCOCNz-g8XEpE29N79D0meWC2wdxWntNl2AIVEscFPY
Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
Subject: Re: [PATCH 0/6] clk: Improve consumer field in debugfs clk_summary
To: Brian Masney <masneyb@kernel.org>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>, Andreas Kemnade <andreas@kemnade.info>, 
	Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
	Tony Lindgren <tony@atomide.com>, Russell King <linux@armlinux.org.uk>, Paul Walmsley <paul@pwsan.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-clk@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_004242_436468_8794017F 
X-CRM114-Status: GOOD (  33.29  )
X-Spam-Score: -0.7 (/)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian,

On Sun, 29 Nov 2026 at 22:35, Brian Masney <masneyb@kernel.org> wrote:
> On Thu, Nov 19, 2026 at 02:40:33PM +0100, Geert Uytterhoeven wrote:
> > When a driver uses of_clk_get_from_provider() to obtain clocks, the
> > latter show up as "deviceless" in the consumer column of the clk_summary
> > file in debugfs.
> >
> > This patch series aims to improve that, by introducing a new variant
> > dev_clk_get_from_provider() that also takes a consumer device.
> > When callers provide it, the consumer's name will be shown in the
> > clk_summary output.
> >
> > Sample clk_summary change snippet on R-Car H1 Marzen:
> >     - sata 1 1 0 62500000 0 0 50000 Y deviceless    of_clk_get_from_provider
> >     + sata 1 1 0 62500000 0 0 50000 Y fc600000.sata dev_clk_get_from_provider
> >
> > Overview:
> >   - The first patch removes the unused "dev" member from struct clk and
> >     the "dev" parameter from clk_hw_create_clk(): it felt wrong to add
> >     yet another user of clk_hw_create_clk() passing a useless device
> >     pointer,
> >   - The second patch introduces the new dev_clk_get_from_provider()
> >     function,
> >   - Patches 3-6 convert users to the new helper:
> >       - The Renesas clock patch was tested on R-Car H1 and H3, and
> >       should work fine on other Renesas SoCs,
> >       - The Rockchip HDMI patch was only compile-tested, but is probably
> >       fine, too,
> >       - The OMAP2+ patch definitely needs testing,
> >       - The Renesas pmdomain patch depends on work in progress.
> >
> > This series has been tested on R-Car H1, H3, and X5H.
>
> Jerome and I reviewed the core changes on patches 1 and 2. Feel free
> to add those to the Renesas clk tree if you'd like.

I had planned to send a v2 with an "of_"-prefix added to
dev_clk_get_from_provider(), and the OMAP2+ patch dropped.
Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds

