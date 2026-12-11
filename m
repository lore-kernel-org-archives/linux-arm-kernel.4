Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3329606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 12:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WfPae+hz;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=GvYGVlbV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O3vXMQlN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A3Jb8TmQOOw4btfsPqe7b5felhUE/OLTxO51c1tTNR0=; b=WfPae+hzZ8QeIxH7iDgbfLgoqE
	bP1tMfBdNYfCe20DWZUkANrptud7smTIvFfxzT0uLDQJNURan/dDSjxV2PWk/kEqYpLtdu/9a9JmC
	IJcRpYOAYk6siyBJk7TRu+BmMXxeFg8L8chf+2DiZWlNUsTN9yC5Zn9hl4U/xs6PuAj1V6AO+Q/R8
	uE0T0mvHaFb8QnbH+MQPHk1OEfjo89+2RtY19Am4CiGniOodQwozh9AGlt85dELzThdZjqTqSayzy
	WVwONUStvx4aGWw2joXi/hI+WCkn821cKALX9wJW5wqeZ4H3HUZfOzrUUzY3YksoUh3yxjJqEHx5E
	NkwHA9VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzfm-00000000fhQ-3IWB;
	Fri, 11 Dec 2026 12:24:26 +0000
Received: from flow-b4-smtp.messagingengine.com ([202.12.124.139])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzfk-00000000fgd-0tZq
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 12:24:25 +0000
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailflow.stl.internal (Postfix) with ESMTP id 116B21301056
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 07:24:21 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Fri, 11 Dec 2026 07:24:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796991860;
	 x=1796995460; bh=A3Jb8TmQOOw4btfsPqe7b5felhUE/OLTxO51c1tTNR0=; b=
	GvYGVlbV0XDlSeLwc4Ry8HnNe4DaUR/UskvMpwEbag5wD2FvTp5mkMxKUsgAPNiC
	ZaH8311/Pfmn1AgKN/qapGKrU7tabAt2+wV+e2ItYHz69y6/65fzAm+sKH6MKpfH
	idUwLNzcvSeibti5QO8nmap+sL10vQY29MSzE3lTs4fHmXCMQRqDlSpeU2ebRn9I
	NIxU81kH8RqgVCRIsvNn1WxsBdRTaXDrsFyQZhqsCrKiWrLofIp+HCSt+/JWtGjU
	mCpAiBsFcH/C28SNp41A9G0Vy5PFzbEjKTbKl/+XGPEIm4xnZMTzH3eCkqugd7rS
	bnVQlosT/Q47ySTwFSGqgA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796991860; x=
	1796995460; bh=A3Jb8TmQOOw4btfsPqe7b5felhUE/OLTxO51c1tTNR0=; b=O
	3vXMQlN7NSkegCCIU4TJX6hnBNxqa11R2JrIlQ1be1ykHLaXS6EfM3LaCzzUSYY6
	26nhgv1RFbpbWAj8+mvsBvDVePsL0pFL85HAVEsHLlUMqbLOALG8phW5F/GHENnh
	Jd9e4X87rqpzsm48c2bumfSNKwneX4CxuW8Lt8CeZXcN/MZBxcvaxUdhZAnExNzv
	Yom3GHcdtGZJ05e4P1k0um6V6AyxyEuGY87630iD5+E5UrJQjFYDVYUE0zDit23p
	n81I/9PFPX+w4RrJQoS97QovRfYxm7HHo4T8alN5qEFKmsidMGPIb8i59rKg9wS6
	JqXnw3r5q3JEsuG+ol5cw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796991860; d=fastmail.com;
	mf=PGV2YW4uemVhbkBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:AudJTwHsfEo/ua6KS+PwClwmr6iO+UUu0tFrRs54C8y6bwF
	SYq4DvX3e13AFO52bfUAcvSArJ8V1pRFCFJs4SabjpXTE9ug5kMaA6UTmAMPR7wz
	SWQ40T+WCtScf5J4Td1I4JZv9RLotezlcGiwnH9iL0cXCFNtm3MGPbDHCFfhkaVp
	gNyJ/qppIf4OI3lz8p+4q46zi2l5FTBDosFkIGyAjZQZfby0hD6duXLotvV7O9wQ
	0WtArK/Zsl8f6fBd+eaTU17FtJgdr5nItkSThuIcrHJpfQGzcjb5LeNkb6R4BZiH
	y+xZOrzM1TEpXHejnSJFXqDeDvwH0pDu7uvg+1Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8fr0yZQ/XmI4yh3wdnTan+EY8zeJWirCm06KrPIelgM=:A3Jb8TmQOOw4btfsPqe7b5felhUE/OLTxO51c1tTNR0=;
X-ME-Sender: <xms:dOsba_Fr8TuqMrnW75n3aG5n141ri6zKrHOgBNxEiB87sYqVWxB7mQ>
    <xme:dOsbay0bX1K-X-nTXzTf_djo5eqzTKMt7U0dkEavyh4qiiy9MeeJ-Xlbf86ZMfNrR
    lSG1rJJ5O2GS4meRBCaO-GRg7ascjTpOmBnUY4ibD5KV7uMsB4EUwBo>
X-ME-Received: <xmr:dOsba_IKTzHBg-1_0aezksb_Q6NFyi2tfuEqyX-geW-qkXdz6nbl9X8wEfJYR3KRf0nV>
X-ME-Proxy-Cause: dmFkZTFaHSqh65qs603Z6HR5bAzsF3h6+osMyujz42Mv1ZMUcSSS8XvZy+qTlRZcll5uJS
    n4p2qAMBdXsArcUdB1s3oQWJSVd0xuZvKIHbE/rU7y3teMkKLFwbUK9xdDoEercfKcleuU
    6GM+b4stKxjNhfjwoPLPCi29hg0H2+INtxS7h+yBaKGcciuBlYesvAUGHHHn38qJbLSzmL
    Gd+knH8ib+zM6IWGIbNIUEME5FQq8XEgWco1wF14DtMAaQQ4zYEnAUr/7ED8yq4wivZ6hm
    oFomb1EeJZthV3m1vjDLc4YgwsMsqIM0WWFwUVxtVyDXYWxZ8JesO3sBlOQ0OMw0JPeJL2
    xscWA1cRLi4giXRmKSx8stcTZbaA231Qq2Mf2i9xu2AlGokyqEgGoTdPwC9jgq+DI5fjYr
    f0P/Zq+akzHf7EuXWXJtOTDDSm1psVdmS5brPInvd9AcJ4LqxyGcn/1Kk1clV878UM3/ay
    GM5R7oQvaKzrTTHHQXquzQroeindYmTpm97lF1vEwAnCUU+TlM1DFjS2ipSBv6GH7w03If
    yvLMCAfWbyIHV7+HXoW9V4cDm2Ee2gVwozDyFmUC4S2N8j59HNDB6KKNFYSx0LMulJNzUb
    8K0UhesvWo0V58ut3NgsewaRNqs4N/cHas4hcDWeC2VFvZ3Gu/HXAmzF59jg
X-ME-Proxy: <xmx:dOsba_1gPwNZH5qXLyKgwailpBBhvJ8hXlniSc5IMsR-8CdOHHPDaw>
    <xmx:dOsba7l8SZz4DHSwUhjKlZNJ188YI9zQIYy2-ZpLgbrQCle7cVZLeQ>
    <xmx:dOsbayhEqpeUu87MYFmRcX2GZVs3PILnzSx_gv9XJRRCG1vSNoBsQw>
    <xmx:dOsba6RCEtk7BKQc-wwPpPMZ2Ld439fECrvlRrfywUGA4BGZQt2WDw>
    <xmx:dOsba_K1vtR6iL2lVYJ7QJzeA_OeWg0oiKt0yMMhtiNFK8-UzuDI2F96>
Feedback-ID: i7c6e4a98:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 07:24:15 -0500 (EST)
From: Evan Zane <evan.zean@fastmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 	arnd@arndb.de, linux@armlinux.org.uk, robh@kernel.org, krzk+dt@kernel.org,
 	conor+dt@kernel.org, alexandre.belloni@bootlin.com, fustini@kernel.org,
 	soc@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/3] ARM: Add initial support for the Novatek NA51089 SoC
Date: Fri, 11 Dec 2026 20:23:58 +0800
Message-ID: <179699183827.4306.15549538950764489808@fastmail.com>
In-Reply-To: <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
References: <cover.1796227386.git.evan.zean@fastmail.com>
 <CAD++jLn335W23mGW9J=qj70TomSf2m7dY8oJsby1qxd=Q0WEiA@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_042424_506557_2C1F5F26 
X-CRM114-Status: UNSURE (   8.44  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

> What is it used for? Something display, since Novatek is usually
> this display driver company?

The NT9856x chips are designed for IP cameras. NA51089 is the name
Novatek uses for this platform in its BSP.

The NT98560 can encode 5 MP video at 30 fps. It comes in a 288-ball
BGA (12 x 12 mm) and uses a separate DDR3 chip on the board. The
memory bus is 16 bits wide, and the RAM capacity depends on which
DDR3 chip the board uses.

The NT98562 and NT98566 use pin-compatible 88-pin QFN packages
(9 x 9 mm) with the DRAM inside the package. The NT98562 has 64 MiB
of DDR2L and targets 2 to 4 MP cameras. The NT98566 has 128 MiB of
DDR3 and targets 4 to 5 MP cameras.

Thanks for reviewing the series!

Best regards,
Evan

