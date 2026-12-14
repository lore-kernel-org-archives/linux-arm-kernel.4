Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845F0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sqgmpmUi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXVPOtRQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3lp/k8lYkZ2tvhBuPc324D6OSnBYilf1cVopyNqOpvY=; b=sqgmpmUiae1DqC
	of7fZf+0c7BydwpH+TuASo14Lpej5Nws/xM6q9ZTXpj9K6qp9yPktsoQOw1aXyKNa+FdJlYTkIWsW
	raNVbUfD+XCHLP1V4BrYQysQYhUVUwok4Tk+JUDjra0A8tFWdV6/8wEz5b4dsQs059jbNsUvThzh3
	v8zHR1v9/+sO0Y5prz9jPmpk5EGUMk0vyyGPpepfb8X7bSJlJp61L9Cj4jbfLTIZ1pf4+5Heh4cY4
	ICP8L6r6S4V5v+UEHd1AutDvYsPLug28BiTBDV/MGUTIdYJ/XXxA/IO2hAJjOmSHTXooilvuDgOzH
	XtCh96kMik2QumjM/LCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDFM-00000008wCQ-2P8w;
	Mon, 14 Dec 2026 21:06:12 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDFL-00000008wCK-2nNT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:06:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D3B2961CD9;
	Mon, 14 Dec 2026 21:06:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8811F01565;
	Mon, 14 Dec 2026 21:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282370;
	bh=3lp/k8lYkZ2tvhBuPc324D6OSnBYilf1cVopyNqOpvY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=MXVPOtRQk5KJCppucTypWPZr2OQceowoejSgrGBckKAQI6BW+aj7O7klRrT7Ktqgm
	 RF/g/ejFSGpbXwPEG75sbBzSxo47/ClcA/Fz010ffYKHKPES3ljuijLlzWJ3ubTmrF
	 YwSzUm+AVjmf1SbHk5kYld5J9z1sZUqZ35P7FSJiBLi0KL9JLfjioyyRAbCUVff2bB
	 z+Bd2kLSvZqMvdE9Mw0PHxYqLtMtlMvcQmX996EjqYoT8AxK+76O6bcYqUNXsaQSi0
	 IXYcu3C+y5H6LjuGsZDgAn0srECE+czqZhgCG6OBtuUn972lqYUr4jg0im17Jqu7Pv
	 rRevNrYK5KBLA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 191A7198003A;
	Mon, 14 Dec 2026 16:06:07 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 16:06:07 -0500
X-ME-Sender: <xms:O1oga690qquE4AidHVYP4lI7LOy7zzr7Seeh30S4YKlh132GM4QCdQ>
    <xme:O1oga1i8S2v06K_7oln5YUx8Hqx-pvOPSNhxkejXrUkWsQjxb14RS-BvJrJcQJJMg
    6GJQS5qXqTdA24haHrwNOJ9eLXJvHsNneHTOmrUJjLMLe8rBpzCtkrS>
X-ME-Proxy-Cause: dmFkZTEmjNR7TrVRmt4jaJtEgxofu1bsn3XAKV5w7oy8Of+eAHu5mWNVt8M0nNWhA72gh3
    1vgath4cfbkSrHXZU8OYGaXI9/QJa3zxMXRqXUKEzNd/jj6d8Pp5wRVV/k5P8gKAAQJWYr
    XaOsoIlLB8Ke7+6OO9YBe0E5ez7k5iGBRX0t5D1ThiRqWkKRzB6CxpXX7rntmENIISlnsa
    cGD606MxzbqC/MgZukmc2YT0PwuylpcHAeb1CZN4g8RcEsjn8pPeks1ONsd+3IcFflyb2s
    S8bPUMUsImdfoswfIIMVAi4/lMt4UqzCV20jAvmS/vAYhQIwdbrvug+2Bpl/exu2bKetZr
    4huMx86VAutqgWVOYQyLXoIVxjkogutvu3WkBsn/ppqr89ao8qeEPx2qEfh4B9EugYRxqx
    q9XNzo5XZ/pazvXQN/vP+PipzJjiIwSLTFLWnfv6c3OhObkvF3/EIa97c7ym9dxdnHoAtK
    kbEaXxCbBR3U3Im2K1vxdcA2FLAuKjCYVWUm+4jMyDuJ6bbRN8hO/foRi7sde2znK2iLjd
    H+R/Fa8MRrnoNkIdbKI9qAz2CTaLhY+uMZkdyTmubLPTqP22sgMQVmhiMI8gmvooZlS8xX
    Tilg3mq1oin4J8UBAA+tWi6YEsXUobhwW6iuwnzbUq7rRDGKPh6WOdIWUwFA
X-ME-Proxy: <xmx:P1oga5m0_7fLlklwMkMHiHe7irGaHjDdXc29YptO8hW4YnCnNNMxGg>
    <xmx:P1oga8wRJEPljs2WPWcfzN1pKWSAmmueiLcgw-grvNCYgdvkhaKlTg>
    <xmx:P1oga23lDmT2fxw-kIdMFc93QUsjychWJyn3iC7ftuCWpmVzp4M3-g>
    <xmx:P1ogawD71hd_Wq5cuC3pNWuu3ncbUIrmFcCtnU9ggr8O6Za-KnhFVw>
    <xmx:P1ogaz8x-mFAgTyz0WQbD7djbisy3MbjbU3j3yc9hDKubzy7RekSqKHw>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id BB209F80093; Mon, 14 Dec 2026 16:06:03 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AiPFGCIMIPrJ
Date: Mon, 14 Dec 2026 22:05:43 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>
Cc: x86@kernel.org, "Jason A . Donenfeld" <Jason@zx2c4.com>,
 "Eric Biggers" <ebiggers@kernel.org>, linux-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>,
 "Joe Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 linux-arm-kernel@lists.infradead.org, "Mark Rutland" <mark.rutland@arm.com>,
 "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Miroslav Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
Message-Id: <d2b3a383-4a9e-4258-be9a-19e8fb3443f4@app.fastmail.com>
In-Reply-To: <ayBGqsQXvSn9X1B_@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
 <ayBGqsQXvSn9X1B_@jpoimboe>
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



On Mon, 14 Dec 2026, at 21:50, Josh Poimboeuf wrote:
> On Mon, Dec 14, 2026 at 01:14:45PM +0100, Ard Biesheuvel wrote:
>> (cc the other libcrypto co-maintainers)
>> 
>> Full thread for this patch starts at
>> 3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org
>> 
>> On Mon, 14 Dec 2026, at 08:28, Josh Poimboeuf wrote:
>> > Data embedded in .text pollutes i-cache and confuses objtool and other
>> > tools that try to disassemble it.  Move it to .rodata.
>> >
>> 
>> I agree with the patch in principle but this justification is bogus.
>> 
>> The data object in question is 64-byte aligned, so it never shares an
>> I-cache line with actual code.
>> 
>> As Peter also noted, the ELF psABI for AArch64 defines mapping symbols
>> that mark code and data regions in executable sections. Teaching
>> objtool to parse those seems like a more future proof approach here,
>
> In fact, patch 15 already does that (so technically this one isn't
> needed I believe)
>

We'd still need to update this code to actually emit the mapping
symbols, no?

>> rather than tweaking the code to placate the tool (which is something
>> we should really stop doing imho).
>
> This was not "placating the tool", this was intended to improve the code
> (bogus as the justification may have been).
>

Fair enough.

>> However, I do agree that explicitly putting data in a code section
>> like this driver does is something that should be avoided, for the
>> mere reason that it does not *need* to be there (and who knows
>> which instructions those SHA constants disassemble to).
>> 
>> As Will points out, touching the perlasm we incorporate from
>> OpenSSL/Cryptogams is best avoided in general, but there is prior
>> art for tweaks such as this one, so I don't think that is a
>> showstopper here.
>> 
>> Given that this code is incorporated into the same module that
>> carries the generic fallback (since the SHA-2 instructions are
>> optional in the architecture), we might just as well replace
>> those references with sha256_K[]/sha512_K[] (assuming Eric is on
>> board with that) and move the #ifndef __KERNEL__ to the module's
>> own tables are omitted from the build.
>
> This code expects the data to be NULL-terminated, so unless we tweak the
> perlasm algorithms, we'd need to change sha256_K[] and sha512_K[] to be
> NULL-terminated (which should be fine AFAICT).
>

I'd completely missed that, tbh.

