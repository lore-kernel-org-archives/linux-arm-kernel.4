Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC5F606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SjzKk/IE;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=fJiloDm4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=DnY2twrf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SlCO3xSEMBnni+580JEskU0jki++m5kPtEfX/9+6FO8=; b=SjzKk/IEMcHy+B
	7VbSTX+MHpI9pQzU1+55rtIxnFOW+Du2s6kOw8wPzKsQBPaXfFa/qPXZe4BOsGieuQwwrUywwKpZ0
	LNpExnuLlz8FYj1gqnIBfZluVsysCTVi04wP/+Q5CnoAqkn8N4nOriEMgSRyM+k4RfHqFYBmYzqYZ
	h+wgnA4hKHjKUHy8muSWInaHirpGyJZY0s91z1K7A9BRUDZ6ZEoSe3w52m4oABn3pOteEQxuk6VA2
	1NV7/Xm6rTcmN+RoFOgj8v0axm4odkH52Hyb2rzk2GNJYmwiRBcukNeKVqdVf9dOGIKyLiIIcyz4f
	bKOnSaKVNKBNKqufPAAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhlH-0000000BCU5-1QwW;
	Wed, 02 Dec 2026 10:40:31 +0000
Received: from flow-a3-smtp.messagingengine.com ([103.168.172.138])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhlE-0000000BCSp-0rd7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:40:29 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id A67631380162
	for <linux-arm-kernel@lists.infradead.org>; Wed,  2 Dec 2026 05:40:26 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:40:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796208019;
	 x=1796211619; bh=SlCO3xSEMBnni+580JEskU0jki++m5kPtEfX/9+6FO8=; b=
	fJiloDm4RyS7KuxLMfLDOM65fIikHK2xTfD1THuDM9Jf0j3hQGZ8jceHW1w9Jk8o
	I79Tww0H+Pc5pc+Yg7kxQ6tiahKsBVdEst4fxoVv3dQ7bEucLp+vA69Ao2s7RTk+
	1X5uulqUHO59F34bZBZRqQL/3T7m1N0tET2d//VltOyrXnWYiEF2G8krziEuwXUh
	I+RatuA5Y6AzIJCwahiJdLqttqZ9KXICMsZlpOVeDACz+RPYuMKZX/eooDhPIarw
	C6OFaMVUfnSBWiLpp9WEa4ntVz++wKeONuYnxOE2tU8qmL2XH7RkqujTczKgUTVQ
	bQXYPY7RNkjBuJR6Z1KjcA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796208019; x=
	1796211619; bh=SlCO3xSEMBnni+580JEskU0jki++m5kPtEfX/9+6FO8=; b=D
	nY2twrfDSqonhbKUC+EUdt8v0epobJBtkYA26UNA5i0HAa0bGuL3V3ahmP8rRA1s
	/dGaUelZYFv2Pqejzqb/AhU6A6nPaW/sPKv4tbCK5/ExeXJ4Fl1U0ajI/ZCUcQJj
	30gQO4lKd3eDPDhzNrROurXVk8p+5a7ZCGJ3TFCFGlLueuAJ81CC48Id/60vdMbw
	H/2QL+quPX/tFNCy7sR1LzhRN8yzZdPgr1H4aGmPU/nizdYzJpluKtNgVZxldDU2
	SE4cmjIC9maXqq4r6JYHUoIOO0UqGmZI1nmY9TwKrDo4ORbNjUYGAZG/8t/pWV9J
	UrNyQU3vAqunQZewzx+3w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796208019; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:fPna42ITZC4bOQ2hdtKV0pmz0QnXpf540dOMUpog/XI7pcN
	LaGzGtObDf3/V0MUuVqvW6nUfzj2V4KNV4WNvknovhNTQpNps/cd65tmY4zAhEcA
	vnKHxx7ACVwTiPeV7ll3HlntbL3k0iTZDwVeIRzqwzXvRC8nhrf/8X+zdS++WpGM
	xGRG+Sdpx06w7sy5Gze2LarU/Oj9KjvK9w6ZEysAxH4KCUW3JaHKpO2zDmydN+01
	vZ1EzBoCHMVWFQbsmw5NFiVvlHtAXd8aLfbrJxiLfDhHYxAMcbyEVNmJxMNOTOZG
	kBkAhKL7OxV6StpNwA4R1cARnJXzzZZ3ld1tcwA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ht1DFNkJFZZz4Wld7e0xZ4oatmsgQqonQd3fLgAVkqs=:Qe4lUw4WB3tZH1aMAy4VPqIqpiI1IdkVh+rlo54zrH8=;
X-ME-Sender: <xms:ivUPa7H6RxaKJZCiRZMdnaE9imenxGWKNHK5TgGWBQ8KimArgXqZ5Q>
    <xme:ivUPazKXm5z8CFAkTpBefVJvbEqE0nFGSSYDl0X-Hqg4BIxO-2tg0A9kwNU9sbWPf
    jpetzSJb7ZRC_eEUmKFhd7Thec9AN_ULRRxiOxo5xkyVzVjL_qmaGk>
X-ME-Proxy-Cause: dmFkZTEcMJmWPFFjS4u2HbnEJ9xwwjAvj7KLpy4DUxEPwuLoTX6da37Y7rt5ltjIipIGB1
    olJjbIzb1CZZ7e/i8S/pSuYGsDUJsumVB9av7QkBrwIdp2aWENuJ2u6ja9fgRwy4IxYk1q
    ErpO4sCRRH+GaOnriXWvO0ygAkmkvXXBnbdFBQjnJINuI1L0MGihy09yNpVleMyxXID9v8
    MB25K8HdQpnz+ZhVL6sGZ4ZipTgDVqt/NoXQ0f0BGdOhWLDTJo860blLh6oPr0mY20L422
    PgMfwk23NDdNYDjdETDpIvgizFqpI977gsecMrhtFCZ58or8d+rLdbtj/x33m4C4mTjZUI
    w1qkbexPqEo+2jwU/NYyVLRGEK0/GQILAMNUhAzcIV3/KbFD/sOpCGhFwrPxgpQb8mALd6
    0I2IFgU0FsJ58hxyHt/Cdwq1uJpvf5eY+bzaQ+XWpDwYz0U64FGu+QlBpBM1J0YDyh95YT
    /u1MxsjTX2l0oOqDR6FlA1oVLrvspiFqSPqMW7h/24y9usM4An6tdfwHtpKz83rE5cNemI
    bRxUxjr9j7M/W89gWu+isn6BEzpptGCaLPsEIW3OXWCfeTsh25UKH1XpLi9SwA9GjSq4mU
    SIsAx/GRplu0E5g1DTTc63Eb0Rd6OfUz1BYC+BPEigu9Fv/fy0GfpYMBC5dg
X-ME-Proxy: <xmx:jvUPa7of6xNHB3bCqqOwZOjpl_O2pS_z5qkmC78rtXxqQo-HfUrQBQ>
    <xmx:jvUPa1OI0CmVtozmgArDT8I4rbv02kFZxZtLqbY_nf4ET-VQOkLS5w>
    <xmx:jvUPaxkhFEsa7Fhms5D2Ch5vyvTUo8au3aHwxSWykifsnBgeDWYnMg>
    <xmx:jvUPa3v1v2q3b-6jRskgtqXdi-s6Y3lUXkoP5R_aIK4P5FLqIMImQQ>
    <xmx:kvUPay-DUKw4_pVWcX1WyDq1I_biSGxMxLJbZmSuWkZjHpMucZDZ5swp>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B005DF8009C; Wed,  2 Dec 2026 05:40:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AKN9Nm8pr6Uk
Date: Wed, 02 Dec 2026 11:39:48 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Ulf Hansson" <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 "Sudeep Holla" <sudeep.holla@kernel.org>,
 "Laurent Pinchart" <laurent.pinchart+renesas@ideasonboard.com>,
 "Vinod Koul" <vkoul@kernel.org>,
 "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 "Marek Vasut" <marek.vasut+renesas@mailbox.org>,
 "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>,
 "Kevin Hilman" <khilman@baylibre.com>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Philipp Zabel" <p.zabel@pengutronix.de>,
 "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>,
 =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 "Paul Elder" <paul.elder+renesas@ideasonboard.com>,
 "Cristian Marussi" <cristian.marussi@arm.com>
Message-Id: <c4947487-7e17-4ef5-a782-8772b2d090ec@app.fastmail.com>
In-Reply-To: <cover.1796043912.git.geert+renesas@glider.be>
References: <cover.1796043912.git.geert+renesas@glider.be>
Subject: Re: [PATCH v7 00/14] R-Car X5H Ironhide CPG/MDLC SCMI remapping support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_024028_398477_7F6EFA6B 
X-CRM114-Status: GOOD (  22.49  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulf,

On Mon, Nov 30, 2026, at 14:12, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
>
> 	Hi all,
>
> TL;DR:
>
>     Describe hardware in DT, and perform mapping to abstractions offered
>     by SCMI in Linux.

[...]

> This series consists of four parts:
>   A. Patches 1-5 prepare and add SCMI remapping support to the R-Car X5H
>      CPG clock driver,
>   B. Patches 6-9 fix and add new interfaces needed for remapping in the
>      R-Car X5H MDLC pmdomain driver,
>   C. Patches 10-13 prepare and add SCMI remapping support to the R-Car
>      X5H MDLC pmdomain driver,
>   D. Patch 14 enables more SCMI protocols on R-Car X5H Ironhide.
>
> Dependencies and merge strategy:
>   - A targets the renesas-clk tree,
>   - C depends on B, so both target the pmdomain tree,
>   - D depends on A, B, C, and out-of-tree SCMI quirks, so needs to be
>     postponed.

Are you happy to take patches 6-13 through the pmdomain tree?
Thanks a lot!

> Geert Uytterhoeven (14):
>   clk: renesas: r8a78000: Merge debug prints in r8a78000_clk_get()
>   clk: renesas: r8a78000: Replace sentinel by explicit ID map size
>   clk: renesas: r8a78000: Shrink IDs to 16 bits
>   clk: renesas: r8a78000: Add clk_hw to clk_map
>   clk: renesas: r8a78000: Add SCMI remapping support
>   reset: Extract __reset_control_get_from_provider()
>   reset: Add reset_control_get_from_provider_exclusive()
>   pmdomain: Make genpd_get_from_provider() return -EPROBE_DEFER
>   pmdomain: Make genpd_get_from_provider() public
>   pmdomain: renesas: r8a78000: Drop MDLC name comment
>   pmdomain: renesas: r8a78000: Replace sentinel by explicit ID map size
>   pmdomain: renesas: r8a78000: Shrink IDs to 16 bits
>   pmdomain: renesas: r8a78000: Add SCMI remapping support
>   arm64: dts: renesas: ironhide: Enable SCMI devpd, sys, clock, and
>     reset
>
>  .../boot/dts/renesas/r8a78000-ironhide.dts    |  19 +
>  drivers/clk/renesas/r8a78000-cpg.c            | 254 ++++++++--
>  drivers/pmdomain/core.c                       |  26 +-
>  drivers/pmdomain/renesas/r8a78000-mdlc.c      | 478 ++++++++++++++++--
>  drivers/reset/core.c                          | 115 +++--
>  include/linux/pm_domain.h                     |   7 +
>  include/linux/reset.h                         |   8 +
>  7 files changed, 753 insertions(+), 154 deletions(-)

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds

