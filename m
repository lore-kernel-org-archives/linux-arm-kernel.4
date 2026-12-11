Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEC5606A681
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YoM69x2P;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=inSfpe3H;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z9bZljZk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xnevdQWG1ZpG5DJpcHk8LgH5iDr4sZ73E6OSwjdPcKw=; b=YoM69x2P//cS21
	sHEAooT1FeZoa4m69AiuPAgqCz1cEwwDZpSlY4C3utfMj4rexbimK2/DlJLv7uTj1x7hJHw4TCm9X
	ST1q1GlBM9wacgPlGRr+Nw76ireYXSUSdJEEMxUdOF4cqug+6QEf2c9NoS7UQPZzTPhIXqaOCUp69
	ix/0exBT4n5BTpo1fIeGe1h7YdBVawx+ZJQpkzZl13XzFMnCf9442FLEz+Fpi6tNFkeENDMVKDvQj
	7TMEEUPLjm9U/+jM6j2yHlsIU1DEjij4hZ4DgL+GcrJLnrgwdVTjbMnJRvhYBi0Lcor/tBouXfT9E
	ql9H5NVvXkmQpJPmfC7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0HJ-00000000lCC-3AKI;
	Fri, 11 Dec 2026 13:03:13 +0000
Received: from fout-b7-smtp.messagingengine.com ([202.12.124.150])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0HG-00000000lBo-3Elc
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:03:12 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 4A7EE1D000CD
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:03:09 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 08:03:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796994175;
	 x=1797080575; bh=xnevdQWG1ZpG5DJpcHk8LgH5iDr4sZ73E6OSwjdPcKw=; b=
	inSfpe3HHVJELl5sV3AssLYk+fo23S4RcmmnY7qKUav+Q0ucHSwiN0hqWSjwSD7A
	rpDJm5lSNDe1IpjmocNBbWaOv1LSzKqyisklHBGxWAX8aSbMBZHkyNa9T6CRZprT
	KrzKhRovh270WKJHgX7l+IQHFR5qwTLUE1Vc8OGqKneEYIkMxzUukMwLcrBkm9fj
	UYaNlY1a+Kf76H57Zepy/fKU6M+wCg9HjVu9MU/kJrt81nAYYuQLwSQEiKz+TkkK
	DlZmGZiQ945XU7H2S24sQFiBmiBgAw0mUpGagiCWOaR89z5scfjAm1uoJXJhWXiN
	rY0v2GfATvQNWE1h7VBGOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796994175; x=
	1797080575; bh=xnevdQWG1ZpG5DJpcHk8LgH5iDr4sZ73E6OSwjdPcKw=; b=z
	9bZljZkU/9lFXyjJCf6IUgeEPiqBiAw7aiP3Dg8BeYviKqUsIPV5ocaFElbOTj5v
	ND1mKuGucai17GYSd0iabj3c03WKPXANYzU9ctPj+POBBfHBvab5uItOqo44ix2o
	G5NscsJhUYXbJTe8IJL46W1lUSIJMK/OqJLy2EHgoIMFtdTv690YSj9KZUV/aPCP
	tEOjpuVdvE3OPKB8EUnri99/Dx+TLsQV6TtsdYTxCGd1YiSeRFZHqWHFeT4nc+f6
	iiiv+ZXG1AgnF7pqxgU12iGcofV38GatmYSfTlUagm9GDb9DLn2mmnNKemg8Qe96
	uglySwJ7IJXhePCTEeytQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796994175; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:R3id+5wOZgraMYo/uV45enhDyKUzOxmAq29R5K5K4hE/iiM
	iQBiREyzCcjowYPzDCFqimiPeJMCXluj95HZMWJTphwLVkwZeraGsC90I0ULwP0v
	8ncwVxSArCflmCHh6KjQ84ZVqU7IGww71pyC8lHnrhyIDJU4IWaFA6Qp9mFZnUl9
	lFvlI6Clft4CkvJfrViMXMICnfUPlVQ2dJJ1RKfA5uNhNkt5kzo6rUkMj1yv1NbK
	LEngLxTOU7spveznCyRkJVdIxFi+3LQ5oQXqB4mF5Cl2rGh3W8wZFoZMj2pFPKjj
	bRYFE97Mffb2Bm5JJwuzQrP4+JFYJnmffVp2cKQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bJXnKqVp7+4p58U8stfggLRnEYEwJ6Gl19tRSDBXhZA=:xnevdQWG1ZpG5DJpcHk8LgH5iDr4sZ73E6OSwjdPcKw=;
X-ME-Sender: <xms:d_Qba5KerdW6yM1HrGe9IoaoV0YNZ8-6ppoj842CacoYLGcezSFBTQ>
    <xme:d_Qba_-Dip1qTiIuuLXIm8jE6nZQJNsgLvmlrRKOdu5OvFX8N3Wef54QDxCSSlF60
    jNF13vR3Q3QJkslzMdY06DFWLfpxwQVLnvEI0y2Pf14qYXwdCH0_H8>
X-ME-Proxy-Cause: dmFkZTGGeyVvAdV0RBXLBZIMP2r+nOtpuVuG4xZWYYjpFbu97Agu1EXSHwmk8/QHz+Zexg
    RQlYFO6T2jpUif4rdO3xbIr+lWLIC1hAIRWAwRkMI8im5wqSzo/YQpzBbzcQOYIMSfKhzY
    94SK7CKiVket4BSu+IxpPCnN3gffTMwwrAAy5VuZWcAoGxHeJRzlaVpOauyy8cAA9YFX3q
    iHySZUXLObagWRojlUnUw3uvoeu+9QbtBu0SppMAT5Wp40yNx6W7CeCzKrZ/BvP2R4KXg2
    5Izve9ovSCGhxtWDxoh7OP9OlPaimIo4jtdRQs0h7j5ZJoXmr4XP5HJBehTGDi59S6yMRP
    r/WSJmzYPiHLcGugEx8eYRlQA+h/gmDcCT/3QWoBJ45pifkCeLj0oztk9dRt2JJgdiIEPh
    4R7B0Zt0evhDMi1bFa7VSrZfZ5pTaqIC13Y+mZvd2cQ/sOcb3gxP4EQ4OGys5mHqUHFFS0
    5MzZGD0wdnd5dgRCnRfgrkY2x8FZGO/UtOcM0eaDzjWW94aC9ePvvYuA5lZcHmfiMrJua4
    fnicm0YD0JXnLB/otj22F8Tfr9EimWvE0sa4dSURKeSTWCFglOjYzJbz0riI47xcTmkxgq
    QQSSrWPOhusl0T+Bz3JCYF/YqwRozodhXjxkBlbCc9+8sd8yBzqt3L5AdtYQ
X-ME-Proxy: <xmx:e_Qba74His6iWGnW6f5-1x9Ryt1_0NHxrrYzZb4oypGyTQtR00EdKg>
    <xmx:e_QbaymbPm48zk2cM2JZEqGT9mAiBtB6EAVVPYefg3kQC7Ac7xg0Yg>
    <xmx:e_Qba16X2cTib9kAUrUeHlKqBJx-4CQvyKU1bzP5S752yt5t7DIyHA>
    <xmx:e_Qba7_curYXbE4Ryt0MWVMC39unvJ08pFDjD_KrVIaeitLr-FTKoA>
    <xmx:f_Qba1aIWtcPA8KCMdDrjIkEQF6gL4l9JiKYZumDwAWg9Ff4xaiQlP5k>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id DF3FB32A009C; Fri, 11 Dec 2026 08:02:47 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ArHBddkkM75k
Date: Fri, 11 Dec 2026 14:02:27 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "FUJITA Tomonori" <tomo@flapping.org>, "Miguel Ojeda" <ojeda@kernel.org>
Cc: "Andreas Hindborg" <a.hindborg@kernel.org>, acourbot@nvidia.com,
 "Alice Ryhl" <aliceryhl@google.com>, "Ard Biesheuvel" <ardb@kernel.org>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 "Boqun Feng" <boqun@kernel.org>,
 "Christian Schrefl" <chrisi.schrefl@gmail.com>,
 "Danilo Krummrich" <dakr@kernel.org>,
 "Daniel Almeida" <daniel.almeida@collabora.com>,
 "Gary Guo" <gary@garyguo.net>, "Rudraksha Gupta" <guptarud@gmail.com>,
 linux-arm-kernel@lists.infradead.org, "Russell King" <linux@armlinux.org.uk>,
 "Benno Lossin" <lossin@kernel.org>, "Tamir Duberstein" <tamird@kernel.org>,
 "Trevor Gross" <tmgross@umich.edu>,
 =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 rust-for-linux@vger.kernel.org, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Julian Braha" <julianbraha@gmail.com>,
 linux-kbuild@vger.kernel.org, "FUJITA Tomonori" <fujita.tomonori@gmail.com>
Message-Id: <7534e987-91d1-42b7-826e-d97cc019ee88@app.fastmail.com>
In-Reply-To: <20261211120006.199386-1-tomo@flapping.org>
References: <20261211120006.199386-1-tomo@flapping.org>
Subject: Re: [PATCH v2] rust: core_builtins: Implement __aeabi_uldivmod() for arm
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_050311_225779_477C90A4 
X-CRM114-Status: UNSURE (   9.82  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, at 13:00, FUJITA Tomonori wrote:
> Implement __rust__aeabi_uldivmod() with div64_u64_rem(). Only calls
> from core are redirected, so u64 division in kernel code still fails
> to link, as in C. The ARM run-time ABI returns the quotient in {r0, r1}
> and the remainder in {r2, r3}. A normal Rust function cannot return
> values this way, so the function is a naked function written in
> assembly.
...
> Fixes: ccb8ce526807 ("ARM: 9441/1: rust: Enable Rust support for ARMv7")
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Acked-by: Arnd Bergmann <arnd@arndb.de>

