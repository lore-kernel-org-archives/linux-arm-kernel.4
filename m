Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDFA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 16:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EfejzHYS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NOldzbTr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Content-Transfer-Encoding:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=; b=EfejzHYSM7S7Ac
	FfKf3kcSab0kn0BjEFfZWgiscPcjKLVjyjgNXcZF9kEQcXN5TyoQzN7/REr4AQlMqKSv7e8AGfrLx
	H7+VPGAsmOrK76TsGlIpUaK+OWJsTOp6Vyk/7sQCJL9hbMWuqpwU+7ovUC8zHwdPrDTAPc+FNYnLp
	WTbEQUd7TEni3x113lfKj0eyugcSlNNNG9yVASYmlBn+LZ6cgZ2nNXJACWVrI9F1eqRfaToZN1M0+
	sgiqIV07dxT6pGthqWk9m9uOc5VJZVuEV3jmTRCgMYwuKTGlVdA3eGKR1k2xVnDbJWB0t4zZaQ0D8
	IurCajqSnlyN4C+Wigmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDzb-00000002bLX-1R3Q;
	Mon, 28 Dec 2026 16:54:39 +0000
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDzZ-00000002bL9-2DEd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 16:54:38 +0000
Received: by mail-qk1-x731.google.com with SMTP id af79cd13be357-930c0f9c1b1so756466085a.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 08:54:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798476876; x=1799081676; darn=lists.infradead.org;
        h=content-type:mime-version:content-transfer-encoding:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
        b=NOldzbTr5co3wkAMZTh1JDBAq3RXOilXIY11zQ/Ml/4qh9tRW0jhiYEh2QuWVBSVwU
         lutaE873h/w9GfU2MKqBDe/v/0xd1MKPiPvARok5N0LFNkvNmjH5rC/rgFi9z4vdsv7e
         rsJBijtqozrJ/tvZBczTILS68U+qU5N6I5yfPlISo5CkxPcrVrHhOj3UKq+Dti6LyJzt
         P38lDlv9ig0ieW/OrDOpnrcuy6yBohs8+cMrsBYQzDtvpZQNBPvKoWVzdO9oa/iBqHj6
         1er6DFAlrGh703dtpwO4H6DG7t61zZ1pI/6sRfF5njRvfZ8pX5mEtwlow7J4xklW/h4m
         xO5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476876; x=1799081676;
        h=content-type:mime-version:content-transfer-encoding:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
        b=roxmghDxkuzolklhl8V3QtHRVc9gjhZB2p9wQ+S8/B9BrZSQgPNrg6viEVmGfSQW9p
         LBCeI9BFuJ1niJ9EXWB6ryq4mubfi0lVaEh67gEjHcTqaVEPn+CSq/9j+vxrL22sqq8p
         8ggdTsbTuW67JrPNA5opZllGMvbmOtTxzI6h1wbuWYJKkFuCitpfZXj23PYs8tzBWugT
         W89e5dQU/egkCgI3OdwVXdW4NZtgi9n1tzZvJ9rkqqhd+68wv+iUNnDztbw5T2RI2wqk
         BTstcANS3BqGtnJ+baNWznyo6G8UFLEXTKtkMzCRb/FONUCs+oHkyP0QJsPBqTiOH2PC
         2XFw==
X-Forwarded-Encrypted: i=1; AL+hErHyvdbMpZCgXFICFAyo/P5HKcqhsRjJ6zq1uWEWdhp+BIqWOtwCAxmB3Lxg/4R1O4qQ6IfZMg7ngSg9OpzLsuS4@lists.infradead.org
X-Gm-Message-State: AB4q+uFfeVr5ch/PXS4StZjYYh/vOwN0M2pPBvz8itkK4kip+HXgk2ZN
	vvYQuueSygPPzY5VXWvbCdjGUQ3Nf+0hWM02/rbUglc6emW+qzR6mG8B
X-Gm-Gg: AZFdTZeM4vxZHBJlAtXxGKPq0dtUTkHi6LDBBu15uNSYD/rJgnMg8GxtJlu7zDD3N4K
	f1m6BATCoGNt5fZTrkUFyGbA9ue6kEIBXinsKER4nyaMm2vX9ninNnTV94NhR/jiiNnMfm2fV4M
	36qcCqMTxD9OONOVfZkFuhetIZavmCRHmffuFlo9e1jcCj6iJ7WP95cgaaS5jHKpo+NG4iveO5W
	n8iNCe/gtS0WzxLvZGoihh0gDQ3OFxFmQ3Lr+tTQ/cQ7RgXezwJXhw7cxrDlH9kdYYtChxYJyY1
	4OZQz3w15tij3huizL2bjdQ6G/B7UIicWjY18DOGI99g/pMuEw9s/ogxzixt3DJ2o+PwzFexsTA
	7lLFG+EyXrRsRahAo2SABXtrJcGnrjeQ8A2Ywurz7O1p46nAXoAeaWFvAjTl/gksLNXzI91UNPh
	88T0IVVl/gmeA+L4I6kTBdheLCwG8zWrSvnRVAoA1nfwP5AgMXZTKqrK0hMdh/QR79DG21h4k5u
	nEbKugpoL8Opohfsm2/xf7J+mvwlm91CoJBJD39EoeI++P4IU5XJytqKoQN80Y82BXlpbDGAsWW
	8MfxqSIBcLxzz0th+vEIWvWuweAybLJ/2+IZjp7uX5Ap9XNptiD2a2LkWejYlNeEp+vYyz7Pumh
	vodeSRU7Rw90JV1bABahk4qtsM9gOKDGuxTPlrWXmD+YEYy8V30TKpKZz5oDKiAatLQfU7mVIrY
	czlIrxwfk7mebzcsxztwv8Gzwvs8cdxxj0cBNrgsgOPOPqNJZ6y4Bf253YjySZnUdJzroI9n2uG
	tXPS3rdThlI11wfdJoRkg==
X-Received: by 2002:a05:620a:448f:b0:939:fde0:a71b with SMTP id af79cd13be357-956248ca469mr3417450885a.0.1798476875867;
        Mon, 28 Dec 2026 08:54:35 -0800 (PST)
Received: from [127.0.1.1] (nat.dr01.bb.hop.net.rochester.edu. [128.151.150.104])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d52bsm2130065485a.19.2026.12.28.08.54.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:54:35 -0800 (PST)
From: Xingjian Du <xingjian.du97@gmail.com>
To: Dominik Brodowski <linux@dominikbrodowski.net>
Cc: Daniel Mack <daniel@zonque.org>, 
 Haojian Zhuang <haojian.zhuang@gmail.com>, 
 Robert Jarzmik <robert.jarzmik@free.fr>, 
 Russell King <linux@armlinux.org.uk>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Arnd Bergmann <arnd@kernel.org>, 
 soc@kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] pcmcia: pxa2xx: update socket timing after every
 CPU frequency change
Date: Mon, 28 Dec 2026 11:54:34 -0500
Message-ID: <20261228-reply-pxa2xx-pcmcia-13df5336f141@gmail.com>
In-Reply-To: <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
References: <20261227-b4-series-1-pxa27x-fixes-v1-0-a63c1416be8d@gmail.com>
 <20261227-b4-series-1-pxa27x-fixes-v1-5-a63c1416be8d@gmail.com>
 <azHuLlLvU9BIKRlk@scops.dominikbrodowski.net>
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798476874; l=1187;
 i=xingjian.du97@gmail.com; s=20261228; h=from:subject:message-id;
 bh=s5LzedDv4yarR+Q2fCUeWbFir+Rh2Q6aAxmDllgtzYo=;
 b=hwhm9PIWS+pYk7lsPyzAvbma65vzH+/aN6HJfRb1YiVfzAbtu/ykLbJYTjgJTn4RzVg6Xr/nl
 MOsixI4RRggBPghEHfXqxhU6LFlkI9Zk458/4+z3MSF/9Zoy9GAHcxD
X-Developer-Key: i=xingjian.du97@gmail.com; a=ed25519;
 pk=GpFy4vAWEcPF9KpjB4bG0NmCI97UaWCgbQow8i5E0gc=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_085437_585973_21FF535D 
X-CRM114-Status: GOOD (  11.06  )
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 06:05:50AM +0100, Dominik Brodowski wrote:
> Shouldn't pxa2xx_pcmcia_set_timing() be updated to make use of freqs->new
> instead?

Hi Dominik,

Unlike SA1100, PXA2xx PCMCIA wait states are timed by the memory bus
clock (CLK_MEMC, queried via clk_get_rate(skt->clk)), not the CPU core
frequency passed in freqs->new.

On PXA27x, the core frequency and CLK_MEMC are not 1:1: for example, the
312, 416, 520, and 624 MHz operating points all share a 208 MHz memory
bus, while 104, 156, and 208 MHz use 104 MHz. Passing freqs->new
directly into pxa2xx_mcxx_asst() would both miscalculate wait states and
overflow the 5-bit MCXX_ASST field (at 416 MHz with a 300 ns card, the
assert count wraps past 31 down to 10).

To avoid leaving a brief window of too-short strobes while scaling up
(between the clock change and CPUFREQ_POSTCHANGE), I plan in v2 to widen
the socket wait states to the safe hardware maximum (MCXX_MAX_TIMING)
during CPUFREQ_PRECHANGE when freqs->new > freqs->old, and then always
program the exact timings from clk_get_rate(skt->clk) during
CPUFREQ_POSTCHANGE. Does that approach look good to you?

Best regards,
Xingjian


