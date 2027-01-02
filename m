Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E53606A683
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 18:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ps0agkxs;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=aJfOUrNi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=A19Eue7o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pPI+kb/A1VHS1VsFhfOwjopQuDPOoT/olaMKSPRDJqY=; b=Ps0agkxsNAc5TK
	2qfbIplFafy3vleO2SBUX6PnenGzBL8cCGJ7xhmU9AwWQSZqu1FoimmuU5XoSFnP+rMDoPgZsKA/j
	ZibZrEyJ2E6lYojUOt0Sa4ZcdL2qRDdrzNGaWKRCmyvQr5WdniXWVFYkg/07VpWlDgpgT+zHFdu3a
	qrGYHbBe1SEZLfCHn10Z/4ony3BRlLBkrPlwtWRsK/0lzJRvM4Owr6iaW6RB1dEjVlhjGHUJNI8QD
	H4FXl8xmRu/MMqeVcMXhOoRc0YQ/ifaq9WFCxAUYCxAlxqp9GSKXv6UmcrQ9bLSc4yS5O81C2+u/W
	0Yv92V0LkXRvsEVTMAlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3kC-00000002nKL-0BX6;
	Sat, 02 Jan 2027 18:22:20 +0000
Received: from fout-a5-smtp.messagingengine.com ([103.168.172.148])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk3k8-00000002nJj-4A0M
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 18:22:18 +0000
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfout.phl.internal (Postfix) with ESMTP id CF28DEC0237
	for <linux-arm-kernel@lists.infradead.org>; Sat,  2 Jan 2027 13:22:15 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-01.internal (MEProxy); Sat, 02 Jan 2027 13:22:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798914133;
	 x=1799000533; bh=pPI+kb/A1VHS1VsFhfOwjopQuDPOoT/olaMKSPRDJqY=; b=
	aJfOUrNiB661oZY5adlU5CO+N3sAx2CO2WegKfSReoSOIXSyqT29hc7dgG6T/iSu
	GdUj9QrDvkmS4lMUfLkywPUrQIJWJTBvrjHmjJfc8CwvwKpk7QBrx9Cc7czx4E2Y
	INJln+OqlLhj6+0+aS/GhEXIiFb8oBunQ7I7I+fd6FyLKka6sQCjwyu4f6At7lSc
	EhUJWmsT8nyL3EFgYfvehBJrmJfyhIA5AvT5zsnDb2AAmNBH8z6pwjU5nQePzfbD
	mAHAF9Q3MhXEDQ6vH015G07XQeHvkmMU47174t++juvqeUN8x3mOepZCIGC3YJKp
	NtHtiJtoP4DZ8LZyxk1dPQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798914133; x=
	1799000533; bh=pPI+kb/A1VHS1VsFhfOwjopQuDPOoT/olaMKSPRDJqY=; b=A
	19Eue7oGGjqZrO90Kh0+bgnEDhZb600H+bdMlYrOjKH2d4bhjqCalILel+bXae/z
	ZogOdDVxArgAPPn8kwalELJoVRTtQ0hJtAVFVZnq6ZI0tZzT28mjFKL/9VYGxGfV
	rBSxTH8UL8mvXZHnFrgV+sbcbWmevx9r4q+OHNn66jyQIlXOHZWRAjIayClg+94Q
	liqgIwMWv3G+I8mD6FmaAzuETpbY4dHrmkCErwd5NpswpQIu99j4a5GFu2z6cRUv
	ruNl9+FSiDVSNyMD+ep665Efgc2qspSdgbI0KmZiAig/tBLq5u/9o7gWiZJudc6w
	Z6YsA5RAoVnOFx9cpYV/Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798914133; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm1:rsa-sha256:Cm8Ii+JFKq9ONNU8aRerXWthHSKQkQKZ2aqFBjx6OIry1Xg
	v1QL7/kKzwEFrRaqJ+ISzEzMru5Mos0GbjraQjTEtz6vX9ZJeynMNqsa1lh4zxoz
	eswFp8Yty/ePtfbbw0DwvBH5u5Qi0kGwFA5RQT+Rcp8T0wEc1HhyTLTTGEFMxhPX
	NB9tB5+VWs83uV1kXsCzQ4wchZw3LjuP+sOpL9Zj0dr3/X8jmHIYhctd/HUacsEx
	KywVivV36KKvSe8V55II0u38DyXIrEjvWLavrniJMcmrv4zG0SfM6/5rTYOvvu9s
	7Bmw5IERE7U6JSpA1UA0mbgqW3SAMXxHFokfh3g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vHgoiuku9Kup4oAx2xGiujAkBGnEezkCnipz3tXUx4o=:TamnHiMpf+1QIdvpI5TYqD06QukUw3KZ4dMf9AOaFEQ=;
X-ME-Sender: <xms:UEA5a_WcE14kKMdLQffZIpe9rHmaWyfQLJa9N9a6b1xdqKv-zB-kEw>
    <xme:UEA5aybGyLDbAUJu3ZCK1R9Rvoeh858ChEz8TM__LsoeGlkJuLMFmaLWv1vdfcoiG
    7qilgGi7GSc9ohA6yEve3zQNClHX0LiDLrNmcW_T4bkEUs8ejpnrn_S>
X-ME-Proxy-Cause: dmFkZTGNLwRwbHEt6SDYk1b8qHae9qEBpsxCrhCzC85vMV0psfkCEt4QnjyVheIaGZxhIl
    EaSovJgPKeJpVOaDe+Wj6I9PgDcnPxDzj/4NYQQXMRlk9PMu/a1cnQOpi4wEN9c0n2HDo5
    GQnP0EV2V6xB+r5SZjb4DgGQomriUy1VjIQVkp8mt7ByhPlRVOB2Gz8qn7bzoacl50s96N
    WQF11m9NFlrLjkkZRYStU3EbFxVzumAUmDMs4i3631eWcCC+aVQ9uKiUQlAqfGXXniT22a
    WaeHcEm9BBx418ipj+o/10O4VPICFtGuFucrOo6ngSWtBKgm0W2ER+DE8Qla+1sfOafVF8
    tRE4sBTJS9SkGkejFF6y0KD+fVwtTCDjRiAQ+f0aoJnqnWRgE6psnP2CBOQkiv2HUlSDAW
    ewawQ2saRC0l8knI3y+k4lIwD4kbw96vZmemGqxTCpGbZ8D6P/W4ysQllNe4NQ5ceHPHDt
    1xOZ//j3Y8OZPB4LzBeWLLy/GIFWfn2WC8ORocAKUOcLyZDyjFiblSxbuDGAX2mBJpvhRH
    GPTD0DgM4uaY9t65Nkw3Dle7XxWteyJGmLGy6xdFGS18V+L+dNMcqr38G74T6EXC+BtWtY
    mVT95gZ0Eu5DGMgb7S2TOi8nroDowu4A9OXdohPY/XWKVFE0uod8O0V0dTxg
X-ME-Proxy: <xmx:UkA5awHdM6QqhSY7-AOSr041EioWR6_olMP7gppaCNo7xjz9Rk6Usg>
    <xmx:UkA5a77fQ1C-sbacRiC55BU3J3NZhLqZSkn_cxIQkPcY4zEdGLEeqQ>
    <xmx:UkA5a9zMMLbpJOr7FyZ8BYxdOuP5QT7x8jMHpBnXcKhiUgcCbko0UA>
    <xmx:UkA5ayOXMRvGkHF8bwaS5JNSamLOz5swBlIK6SuvPiUlAG3Is9ZUDg>
    <xmx:VUA5ayi7MIOShiYjVwUJWLsyQtVBd6ntWJdyTGK2MpQaeI-vhd6M1bSF>
Feedback-ID: iccec46d4:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B4F3FF8009C; Sat,  2 Jan 2027 13:22:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A-qpUNCGG4tk
Date: Sat, 02 Jan 2027 19:21:48 +0100
From: "Anisse Astier" <anisse@astier.eu>
To: "Janne Grunau" <j@jannau.net>
Cc: "Sven Peter" <sven@kernel.org>, "Neal Gompa" <neal@gompa.dev>,
 "Marcel Holtmann" <marcel@holtmann.org>,
 "Luiz Augusto von Dentz" <luiz.dentz@gmail.com>, asahi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-bluetooth@vger.kernel.org
Message-Id: <4645eac5-fafa-4677-90ba-b6a547d1d165@app.fastmail.com>
In-Reply-To: <20270102155047.GA1841365@robin.jannau.net>
References: <20270102103644.350119-1-anisse@astier.eu>
 <20270102103644.350119-3-anisse@astier.eu>
 <20270102155047.GA1841365@robin.jannau.net>
Subject: Re: [PATCH 2/2] Bluetooth: hci_bcm4377: add ack mechanism for sleeping
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_102217_187640_B259965B 
X-CRM114-Status: GOOD (  12.73  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 2 Jan 2027, at 16:50, Janne Grunau wrote:
> On Sat, Jan 02, 2027 at 11:36:43AM +0100, Anisse Astier wrote:
[...]
>> 
>> Tested on J293 laptop / BCM4378 hardware.
>
> Tested on j314c and j414s with BCM4387 and BCM4388 which leaves only
> BCM4377 for testing.
>
> Tested-by: Janne Grunau <j@jannau.net>

Thanks for the tests!

>
> Janne
>
> ps: b4 is confused by the per patch versioning (v2 for Patch 1/2 and
> without version for Patch 2/2). Please drop this. I believe the
> versioning is for the series itself. It's perfectly fine to integrate
> the patch into this series as dependency and abandon the older "series".
> Mentioning this in the cover letter (could be more explicit) and as
> reply to the "v1" "[PATCH] Bluetooth: hci_bcm4377: fix completion
> ordering issue" would be appropriate.

Noted. If maintainers don't pick-up the patch with your tested-by, I'll send a
new series directly as v3 in the next few days.

Regards,

Anisse

