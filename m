Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D057E606A334
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 19:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LrkBhvGM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEk6gfZ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O0HBc2gUlSG0sBT3q5egIPgUKzG4s9nvFtit6dJH6wg=; b=LrkBhvGM+svtu8
	yA30DUWR81NIajYoCyHpZbMEuncRW9IZRkw3wguyLYUu8dlrHQCjbvDFyrF2X4CZbii6Kn9BGtBX6
	2UyH3+F++4/2wZYFZ9KMwkRBUZECP9c/uqCJ5DbybgWQGrDcz8p0j5JqAhk+WcFRKywBtcfu1bWZv
	YUL4KuZDaJx5lyWt1THCr+QJdybYwSCxFnfJcuLVN+c2TWmNpRdE3mekipBZl0SQcq8M/iwObpmjn
	FdzRQn7m6kQLELcqw4OQpXhmIkYiKjRqogn4D107aDB3ZQcLGabu2iLMew/UzpYvbn4RVzJADe3+L
	Dg6RdAKXNaYU/DVza1lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5wh-00000001kPQ-3j3j;
	Fri, 11 Dec 2026 19:06:19 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5wg-00000001kPH-3RWu
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 19:06:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4AB1343957
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 19:06:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322281F0156B
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 19:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015978;
	bh=O0HBc2gUlSG0sBT3q5egIPgUKzG4s9nvFtit6dJH6wg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aEk6gfZ78BI/JMF85KeICeaT88MvUBojRPSMzoiDzoeFKHEWMsA+ukEsgs+VFV5O9
	 SlJy8eon1TVq7reubFAVZon/vV1QiOhdp3eVfv8GjMkmjBe6xqdDoPGOmi3oxYwVxg
	 sDGa2ailVPiu/W7bF+4USwawIfnvDI3ZxaXVMuBaU8pSjTYS9DAl/6PNJT0jloagn1
	 H8zVFwBh9JMBfBYQRoQXy2R0bGWDGy6HFONnaf3CVEnoD8hRmTGNxVr1MFubcdSKZz
	 nBu2HEfhdm+bHY6LR1SH6jZV8cqsAxZdBx6BQtekF+oDvByHPw830B8XjzoFmdiusn
	 /D0PGz8248iZw==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so869155e87.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:06:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEJUPJd/izn+m3LJMB1irmMNHpKDRztd+mTsBYIdzt49yqRI1kFS3qwcpPHATG5uX9QK4AP9Pz0YKuAIP8YWTN0@lists.infradead.org
X-Gm-Message-State: AB4q+uE9z6M5CCpoolpxI9r7pqicVXzxsWXWWEfEHueDt+GeU+7z6Pvu
	CN9/tJED4sXrC3/bpBeMA/Sgs/xXymq3qSGcgZUxTwSjp8J4UkzgRgdqAmcpVxfhkj+2Jy+BCQX
	ygArWD8uy3eyenwcES8QVdNj0LdORze0=
X-Received: by 2002:a05:6512:6d3:b0:5c1:5c55:2d2d with SMTP id
 2adb3069b0e04-5c5055342acmr877281e87.26.1797015976530; Fri, 11 Dec 2026
 11:06:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211122620.106367-1-paul.cercueil@bootlin.com>
In-Reply-To: <20261211122620.106367-1-paul.cercueil@bootlin.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 11 Dec 2026 20:06:03 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0gEVN3=0vuub+26c-eA30XkDwjdE8moC7uxGkCBr6urjg@mail.gmail.com>
X-Gm-Features: Aa3M54o2-K-Kpnw90tkabR_K-BP0Ae_e-55UKoQvTcX9bYeW81gwAC_CW12Y5iI
Message-ID: <CAJZ5v0gEVN3=0vuub+26c-eA30XkDwjdE8moC7uxGkCBr6urjg@mail.gmail.com>
Subject: Re: [PATCH v11 0/4] ACPI: Add ACPI 6.5 fixed clock support
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Russell King <linux@armlinux.org.uk>, 
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>, 
	Pawel Chmielewski <pawel.chmielewski@intel.com>, linux-acpi@vger.kernel.org, 
	linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	acpica-devel@lists.linux.dev, Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	gregory.clement@bootlin.com, maxime.chevallier@bootlin.com, 
	thomas.richard@bootlin.com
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 1:26=E2=80=AFPM Paul Cercueil <paul.cercueil@bootli=
n.com> wrote:
>
> Hi,
>
> Here's the v11 of my patchset that adds partial support for ACPI 6.5
> clock resources.
>
> It addresses comments from the never-happy Sashiko.

That still complains about a possible NULL pointer deref in patch 3:

https://sashiko.dev/#/patchset/20261211122620.106367-1-paul.cercueil%40boot=
lin.com

Is this real?

> The two parts (clk and ACPI) are needed for client code to just
> clk_get() the ACPI clocks, but there is no dependency between the two,
> which means that they can go through different trees if you think it's
> better this way.

Well, I guess it's better to route them together, but then I'd like to
get a tag on the clk part from someone.

Anyway, I think that this has just missed the mark for 7.5 because
I'll be sending pull requests for it next week and I want stuff to get
some linux-next coverage before I request it to be pulled.  Sorry
about that.

So please take your time, make Sashiko happy and target 7.6.

> Changelog in v11:
>
> [2/4]:
>   Instead of adding a new helper clk_find_hw_dev(), reuse
>   clk_find_hw() and pass it a new parameter.
>
> [4/4]:
>   Reword commit message
>
> Cheers,
> -Paul
>
> Paul Cercueil (4):
>   ACPI: Add basic support for ACPI 6.5 fixed clock resources
>   clk: Pass struct device to clk_find_hw()
>   clk: Update clk_find() to support an alt device name
>   clk: Search clocks of ACPI device with its companion device
>
>  drivers/acpi/internal.h |   3 +
>  drivers/acpi/resource.c | 157 ++++++++++++++++++++++++++++++++++++++++
>  drivers/acpi/scan.c     |   6 ++
>  drivers/clk/clk.c       |   2 +-
>  drivers/clk/clk.h       |   3 +-
>  drivers/clk/clkdev.c    |  48 ++++++++----
>  include/acpi/acpi_bus.h |   1 +
>  7 files changed, 205 insertions(+), 15 deletions(-)
>
> --
> 2.47.3
>

