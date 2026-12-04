Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08662606A698
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 08:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KTm6heh6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=HmdSNCKK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=24PbCfWJ6CpEHnSAuVzxLLr/64fXXckgskCdKxPv7wY=; b=KTm6heh6/gLnth0n8+7hVg9ODL
	PBGnXZbsBA+PBHmN3Ov7rMFAJn7cIqewhsllgIufejehMSvBWA7eC9aBELPjBE5gUMOc+ZmQDqiWD
	GhHhOeIoLkL81NmoTVfpbCJR5eq1I0ZiVGotBWSzpwdqgwJ3R/7KyaAhKsorHH6M0L42zWBc5DOK8
	avwDDIX2mYmqoZwAis5oiQTCYSL2OGsik8EXCTmNUSMzxlT1S+kEzzsMt3nxdQjfPyaDdxLi/6fNz
	v2aO0b8wwcJOoWbBslBQTzcrlfwEbo6MEBZP9P+UZpymhWkj9dLLRI4AhY9x52wiiYAu8I1Ss50YE
	fFh38KBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOoF-0000000HC5u-2Huh;
	Fri, 04 Dec 2026 08:38:27 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOnp-0000000HBa5-24Wc
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 08:38:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:Subject:Message-ID:
	Date:From:In-Reply-To:References:MIME-Version:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=24PbCfWJ6CpEHnSAuVzxLLr/64fXXckgskCdKxPv7wY=; b=HmdSNCKKqQP5SGQXa5vZRodZFh
	xShSpBlrQwryoxbCB+KpvA293ybMTGnq+okNf2dk8gopc/TuBDkbpqU9UiRweBh3jw0a1lD5tm8gg
	MHIw+Mo2I300L4vDzjd4viJgR5LvRRgcWuQTVw0JyA5x6pNc6aYtYGCSe9qzjyrVVTP7Hz+jT4ECG
	MKcBlfmV9A3Lw0UgRbpBkpn4A48XZzqvHNtK1pbVyrTYg+FtooPziAopzkJemDITDOxqp4phvKEFc
	bBvJ4GO/ls4qyVVeif5vBvnpN3aB2Fm+25RNI+AZzPvY0tvGovfgw+ChVZYwQs2//TcQBUCqKw0sw
	TqMJm2cw==;
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOnm-0000000EAph-33Qk
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 08:38:00 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso6011025e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:37:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373477; x=1796978277;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=24PbCfWJ6CpEHnSAuVzxLLr/64fXXckgskCdKxPv7wY=;
        b=gAaUwbAcatvmJsEZgb4OLNznXpWCP33lpOPjhBDPzEpmGwkiS+/6Sm1QG7F/aWsqDs
         SauxR+6nWmUSn2cn4x+0m3bEjCcXA9lJbSjSndtmyMWFh5w0i2v85o6KlPWhGylaL8g7
         n3r1QfQGp2S8WjFx3ghbMCXu7jQgjRshfHuqHpwu4J88fFHk0oUN+hVJLOzf5px3OjWI
         v/JzooqqtmGSNB42oUFH9Lb50O7mjDoKOyysC8YKBjKmKO6N5ofOItqciv/6kFAc5RcM
         vIw6RZdK3T3WydmNdr4cJdUGSPr/pwWf/AiQv1mhf8+lcWq5R4dIgWXogXvL2tNBATf8
         Jmnw==
X-Forwarded-Encrypted: i=1; AL+hErEPgCEF6dypZ2/89BsdOm7Jm4owhEo0eWrelkmoHDJ50EuxFPHWiOrhIH+Lo0ESdXKzVdcvTnkAB7IYiQ2QRKKa@lists.infradead.org
X-Gm-Message-State: APuU4Z9AfOVWu3q5HnIRfqIs5JbRByPaT+mUOhsW+t2zhyIPuQ+x/K7n
	nhZAiZpc2nJbY/Ypq+1IfPHqJ1VDCQzOHeQA2TOX+bEqywSSixWc1SirdhwZzwyFnrE=
X-Gm-Gg: AZFdTZdl7qG8mQzDuSrtydPpkWwZnI2gtfkY889oLQNZhHnb9kH5/jtITPZD4apd/2F
	xXWaX8khl4PwlVjmaGAg0QreEzmgAN8Ir9NdPkPrV0CiGUs0RBfqvG3DLwC3hWAfhMtfUBf5g+i
	WSJTzeBaoDGvM86lwVjhD0HtnX5HRfiO4VgnrlZH4ChIBfDyyVK5TDHugXhtn0QtPLuyQQQZHHf
	A2szv7Isy8jSogzDO8NQ9jDgZcvZ5wMay5pNEATHPL5sdHOsYUEuCeg9RXADp42DBjIsQentabO
	0kwL8kBdXSvNHQ81ApT3NGbxBDaSbu7cmebTVlQMHCGXZS9VMwb2HBDxC0+Z1oDzPorLsSVKHre
	d8rlQknS1tMJfnJperz16W4gMlqb/5WZzUsmQg6+r4f09Xno9udOg2eSkmgaQv2OAvseRhyUxBZ
	aZxN4XwfPUr+sJ5iQhGK8BGnYfUjMb1kbhUmn0vyMpi8buETz6/8kmqid9td3CNz+fXe88prQ4e
	oglzPxecqXmovmm2zkjzz+iqTi7TvQaZXU7HFNaaqAzmQibnf+aUS+4dWhHleyzxYStZ3pacyKh
	JHcLNUXByZwBqwpys6UnDME3nm5LdWAr3Px8SZUfxUHC0kHhrOoEyG9s9HcbmdfRZM9QtVofnDn
	+Pnf45ujKnkM=
X-Received: by 2002:a05:600c:5027:b0:4bb:6626:5a25 with SMTP id 5b1f17b1804b1-4bbeb8be480mr21805925e9.20.1796373476576;
        Fri, 04 Dec 2026 00:37:56 -0800 (PST)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com. [209.85.208.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm37962235e9.11.2026.12.04.00.37.54
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:37:54 -0800 (PST)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so737885a12.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 00:37:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHVfFZNmlasoToXQdf6J23CVODGUxpePEOF1EsBH+3fTQ4rSKbPaxYNX796xg3miMghOFqdW1EJaVPP6hMBped6@lists.infradead.org
X-Received: by 2002:a05:6402:5d0:b0:6b7:b12e:1638 with SMTP id
 4fb4d7f45d1cf-6bcc1141f15mr721560a12.37.1796373473756; Fri, 04 Dec 2026
 00:37:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Fri, 4 Dec 2026 09:37:39 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWt14N_e+kOvTP6zoFwz=4+G4DseqP1A2CMNRH0V4DwqA@mail.gmail.com>
X-Gm-Features: Aa3M54pMPzzqhLh_FSsEcRHh0M4NjR5zzN-GrgS7tapIVB9BDYwlR4AGFe88JJA
Message-ID: <CAMuHMdWt14N_e+kOvTP6zoFwz=4+G4DseqP1A2CMNRH0V4DwqA@mail.gmail.com>
Subject: Re: [PATCH] driver core: fw_devlink: Print supplier's OF node for a
 pending sync_state
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, driver-core@lists.linux.dev, 
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	Linux-Renesas <linux-renesas-soc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_083758_638325_20A1B9EC 
X-CRM114-Status: GOOD (  21.50  )
X-Spam-Score: 0.9 (/)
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 18:06, Ulf Hansson <ulf.hansson@oss.qualcomm.com> wrote:
> The current message that is printed when a supplier is waiting for a
> pending consumer may in some cases be misleading. More precisely, when a
> supplier represents multiple providers that share the same OF node, one
> expects that it's the provider's device name that is printed, rather than
> the supplier's device name.
>
> Unfortunately fixing this accordingly isn't straightforward, as we don't
> have access to the provider's device at this point. Instead, let's improve
> the situation by printing the name and the unit address for the supplier's
> OF node, as it's a better indication for where the consumer belongs to.
>
> Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

E.g. on Salvator-XS with R-Car H3 ES2.0:

-genpd_provider ca57-cpu0: sync_state() pending due to ee000000.usb
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to ee000000.usb
-genpd_provider ca57-cpu0: sync_state() pending due to fe000000.pcie
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe000000.pcie
-genpd_provider ca57-cpu0: sync_state() pending due to ee800000.pcie
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to ee800000.pcie
-genpd_provider ca57-cpu0: sync_state() pending due to fe860000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe860000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe870000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe870000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe880000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe880000.imr-lx4
-genpd_provider ca57-cpu0: sync_state() pending due to fe890000.imr-lx4
-renesas-cpg-mssr e6150000.clock-controller: sync_state() pending due
to fe890000.imr-lx4
+system-controller@e6180000: sync_state() pending due to ee000000.usb
+clock-controller@e6150000: sync_state() pending due to ee000000.usb
+system-controller@e6180000: sync_state() pending due to fe000000.pcie
+clock-controller@e6150000: sync_state() pending due to fe000000.pcie
+system-controller@e6180000: sync_state() pending due to ee800000.pcie
+clock-controller@e6150000: sync_state() pending due to ee800000.pcie
+system-controller@e6180000: sync_state() pending due to fe860000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe860000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe870000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe870000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe880000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe880000.imr-lx4
+system-controller@e6180000: sync_state() pending due to fe890000.imr-lx4
+clock-controller@e6150000: sync_state() pending due to fe890000.imr-lx4

which looks much better, as the Cortex-A57 CPU nodes don't have anything
to do with this, thus confusing the user.

Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert


--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds

