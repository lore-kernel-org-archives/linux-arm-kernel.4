Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F80606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 22:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zCvWdywA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AY116eSm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n7bSo3gX6IXKvF8gMghHLn/DlY0Ld/anC9YVjjwYGUE=; b=zCvWdywAWj+dNQ
	pwU/kJG9By6kosszoBJenQ0AdCTtLfmZju9IVmL+fKORx9aN5Rusqq+Xhi3J345oybms/HTgM+8Za
	Th6ZpWj9idEVbMGInwhF7dni/NKKL2ckAHAnuA4hY9plXivfXyahM0QpeiUC3hArzUulfoNSKBO+5
	NCsVqnzOL2TFzQhkhCkXMMrx5Vfg2O1p2FPH0WeIQ2g40eA7wJbT9TGJGqpt6GCQGJjSNubWBgYo5
	DYOUGJ2ugb6+iVoyHKpseUYqc7Tc0jnF+QhAwzUtVoCU3/glsY2+Ndw7ERUzVlHdQhwE9iVVQqz2h
	dtDCCouBaQ23V2POFS0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWHC-00000009Y98-0AXI;
	Tue, 01 Dec 2026 22:24:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYWHA-00000009Y91-2glx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 22:24:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 13CBD61B5F
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 22:24:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A151F00929
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 22:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163879;
	bh=n7bSo3gX6IXKvF8gMghHLn/DlY0Ld/anC9YVjjwYGUE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AY116eSm58sK3r31PfqNXObphJagSfk6z73gwD0W+rDWmTEognDRK2Stz8YZEMYfT
	 FqgiDnEJ6b8Eo/mli12EUkNsPEPvSCqpt/PeSLi0hS0iqXOE7QDWeAGyzajwckzolB
	 Cg4LaGzQWHWTWDkT2FuUjr33Uj/ln+MKyyBqBkckbXMhXx5l4JipZbTjelZmOBcbTE
	 zL6lceRgkOmOR/FwIpIPDCKCzFEasfGdAExfKTZMniqqL7c5x/xm8KkblVopphxy6+
	 QUCVGA6CZoqOKHwwjYAHmyrqoYXnv3cOCe0is5uS9Zdy4fJwH8f6GqFg5oYolah0pl
	 v7gdE8dvMGlTg==
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3afa1c39cbdso68139561fa.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 14:24:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHkmIenSZ6kv+8cGUtNqPt8KEw2yK5Sdq/5N88+CXe8vLu0gk9YvGZIq16FPIjTemMchAVMRIEPtlN4MsiUNvZ0@lists.infradead.org
X-Gm-Message-State: APuU4Z9iiLk7bA5RPXYDkth+ifgLbXRcORixJehX0mRj72O8ItEojkwX
	690V0kqWc6phRTtKGYEIs1xKtArZ07MhA1ZevVjD5kFqLnJOuxZH7MMzcSYvoe+zCez+GmOqkz4
	uVApcXf4HdjTDxHA1HHFqefruvy8tCJ0=
X-Received: by 2002:a05:6512:1322:b0:5bf:d063:619 with SMTP id
 2adb3069b0e04-5c1bc800ae5mr12099697e87.28.1796163878531; Tue, 01 Dec 2026
 14:24:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
In-Reply-To: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:24:25 +0100
X-Gmail-Original-Message-ID: <CAD++jL=x6expey+mOKbrx-SwX4sR7i5KmFHajgtLSjQGnaExUQ@mail.gmail.com>
X-Gm-Features: Aa3M54qBpoL6n1tgnpNQoH87XU3HOQUmV_8zUJoSWiyu7QuCz1qADuypEyraWpw
Message-ID: <CAD++jL=x6expey+mOKbrx-SwX4sR7i5KmFHajgtLSjQGnaExUQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
To: Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-pm@vger.kernel.org, 
	Brian Masney <masneyb@kernel.org>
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

Hi Lee,

On Sun, Nov 22, 2026 at 9:32=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:


> MERGE STRATEGY:
>
> Through an MFD immutable branch once everyone ACKs the subdrivers,
> it will take time I guess. Queue the bindings and drivers in MFD.

I think we have ACKs on all patches with Ulfs coming in, and
just a non-issue Sashiko rambling on patch 1, so I think this
is good to go, if you agree.

Yours,
Linus Walleij

