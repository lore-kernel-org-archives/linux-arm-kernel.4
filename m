Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626CA606AB54
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 14:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lHdXSWIn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9SKgr91
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o+Gaz/9JiU1blyUSJIuWKZ15DPHBYM8cAD+ZBFZUX+w=; b=lHdXSWInM50Bzi
	xDMt5VANMNIya+fKO//I/8yzpccyGqG8HqhCgdXkf/ot5AnKtyp9/2Vk8j4SMtfmsAiSuulHAA0Up
	6jPKOO14LyDOlNIzMh2wNMJD1qheOJ13+3fQ83jfkQuAhipUraGiMFOE9Koi+S3aypau+15+Lbz4X
	mWrrYYe0sEJSzumU8jD35UO5/y0qkMJQ8TLQL3nknqgyfJJqYYxS8+a9Bd5OIiIcLOdPtBZBhDVrz
	EgUDNkjcMTmLxSr/QFkT3SdNSNFohNDge8cRmqpyhJlu70TyrE3ttsxINqxtP3vCF/fbDL9R+kPC+
	fOILQSKaN6rAqXoEjHaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7Jb-00000007sAL-1WnE;
	Mon, 14 Dec 2026 14:46:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7JZ-00000007sA3-49CE
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 14:46:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C8F8621F5;
	Mon, 14 Dec 2026 14:46:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42E6F1F01563;
	Mon, 14 Dec 2026 14:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259568;
	bh=o+Gaz/9JiU1blyUSJIuWKZ15DPHBYM8cAD+ZBFZUX+w=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=g9SKgr91v9/y9X6XJmMwL5QUD6OOKU7EFaPXcCMwKoBj4tJineXL/7aEzZCO0HwkI
	 LZDMwty+90ic9sVctYSsgg3ri4mxTiT7043HioPcD38Xl6AJ/sKzQ+1QhJroU8V4Pd
	 ZxccHmso/gxyTQ2aoEAgzmspTh6ZdQB5JMeFuOQqOSxBx3WSCR5hcwyjeU32yqAHyX
	 vT/OU5Cbpvdet3KdMbpL5ViDnVhgp+TS6TdCbCjN2PgM6KLTzNjy9dREtrFKgpCcF5
	 eMyRVagyJeXSeB48I58+9jMEr2NjRKwnGc+W+88U7mIi1Fs8CZPuLU2mFGvODA99rS
	 KJTncpmk/eu0w==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 7B7C0198003A;
	Mon, 14 Dec 2026 09:46:05 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 09:46:05 -0500
X-ME-Sender: <xms:KgEga_ieqP0pYbOzRRmoszKT8Ul4YQ45ENcxzxsfWW6FtR3yq5oasg>
    <xme:KgEga21TzfcnkphwQONRSszWR1KO6rIORfdfputCD3yQj187V6g2unWP13AzQUdNv
    C6rK_g-JAT3GSw6dJ_qpHoD9JDgvLNoblBWXBPPxtVeaEY0ujGqCWJl>
X-ME-Proxy-Cause: dmFkZTEdips3GUyrvv9ORNSnB8eagLTvSBO/aoGMt7z7o+9UEcENhpS0YdqtxidYzur02K
    h0ZbbMrcprXNi7iTQypfyxniWmkKcYSIXbt6rDOfsTs9qr/96EbzRJcgccGpTF9+k+uclS
    Qc1C9/r6pMtNk6djQWA6U+WJx9KYv9qD+2AlYYEFSZKVm2tqjeOYEBP0g4Oe5LREcid2f6
    6DYb43J02eoCINfniYvy2NTKtYELyy6eDovmy6Mmq6RWHnQDvqZZPu3YiUnJI7OWDn7R2V
    ZbqsRoEMqrZABeXnzoINfP3H1J57mcMyB2laDSgBe729EqeLtupREHcwUcZaRC2a688ITp
    NVCGTp3Oa2rV//wrDy42O9NVlqIdhDSsmzuNEHlVLCFzpq8zuntOosZM3Q9+G+czmf/QXz
    oCocSr0aqKMBG/PT5JkIPBOiswzTcb1qudTYnX6NDJnrmG47wFM0VEPGWNZr3H4eKg+Xzl
    9rQpuVq6RomSu/cUtN72KLjRY16PHg1Iq3PNJJDaAL9kdBQzMXYMd/JdCVkNe7Y553mEbg
    wdmTBY8syu1MddwdUbvH92WwIxfl+SB80UlH68wV0KSRWj5NaLYFPIaCNQGURoCrncl8n2
    pDpCXyhH4f4BFughzY/VECWCxIaYdK4KAJ8pLssil7h+m6UlVPDhstbcH8gw
X-ME-Proxy: <xmx:LQEga8JEmi5a646rdhOjUPzY7-ln01JImKzZb2wmI9qrcfEyo7BiFA>
    <xmx:LQEga0FJRBRifTkNAdFQagllPZFUu2vACJfLuAzN7QkojYRaZk1d-g>
    <xmx:LQEgaz6gdfb-WPCCN78eYur7vtT6nR0Pz9dn1u2vtl9VXzI1oadbfQ>
    <xmx:LQEga_1LGDBHcFUKilM4FIHSBfKUfCS_8KHhkJGR2lBLtZwjl44mOw>
    <xmx:LQEga_j6yHNgdi8o2uLVzZEm3F6QBPw6mwXFlSyHlV5NPODuUbG8m1E3>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5A881F80096; Mon, 14 Dec 2026 09:46:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 15:45:42 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org,
 "Jason A . Donenfeld" <Jason@zx2c4.com>, "Eric Biggers" <ebiggers@kernel.org>
Cc: linux-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Joe Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 linux-arm-kernel@lists.infradead.org, "Mark Rutland" <mark.rutland@arm.com>,
 "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Miroslav Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
Message-Id: <a2b79957-bcbf-4889-9899-25cc82bcb995@app.fastmail.com>
In-Reply-To: <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 14 Dec 2026, at 13:14, Ard Biesheuvel wrote:
...
> However, I do agree that explicitly putting data in a code section
> like this driver does is something that should be avoided, for the
> mere reason that it does not *need* to be there (and who knows
> which instructions those SHA constants disassemble to).
>

The flipside of course is that .S files that do require data objects in
.text sections must emit those mapping symbols too, and the SHA-2 code
fails to do so today. But there may be valid reasons for the compiler
to mix code and data like this, and that should remain allowed.


