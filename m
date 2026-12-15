Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C260606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iBwEUvzI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOJIq4P+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YbUS752aZZGNRHfbN5p+nMRk3pHUADiSZZAqRHu83nM=; b=iBwEUvzIX4AHJt
	uc/q5oKxKw2GS9WvBbjAugv+ysL6NAr3ikeGZhHWHAwze1+v769EdlZ66mUXaZOl17oXuWyWaqiTt
	IXgP6JMtXLvSaA3Rhi3NXYdH8b1kGLrEv9N18Uma88HoFPxZCQXucD8vD1Z34wsMgdsroLci+E6Y4
	Yxg/t/Wq/gQ3EBYGNGpa4C58pmwEJhKJGJA9E10D/fbaE5M59VausKzlC5KU5OYzOLzKCRt1FYeQk
	yz3U5sCxApM2IlG4BbzI5z57VmJLEbaQuuVddwBnOv80q10Ey4a8v795CMJ6KFAo9NQxS/gqMx4jj
	gYNgy999r/J0MDe5Lw+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPqC-0000000AA9M-0jhd;
	Tue, 15 Dec 2026 10:33:04 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPqA-0000000AA7u-17VX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:33:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CDB8645529;
	Tue, 15 Dec 2026 10:33:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E1421F01567;
	Tue, 15 Dec 2026 10:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330781;
	bh=YbUS752aZZGNRHfbN5p+nMRk3pHUADiSZZAqRHu83nM=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GOJIq4P+poPahLvmJiC+z7rF6rZnRJzwOljIDCXpMsEkUl8ODDy7ZulehhWuNNUkt
	 mnKs/EDNUkZTXcpZRx7wzZDbW42DsqQa/NmYYR6GJ1iY8iCM0K4LrWCXbowZI3UBJa
	 tMdI7UseBz4a1DhC+6GszJW9xGXzUR1KPmQEwnGqdIFK4kGpsFkIpRiWy77ZQOBgcD
	 IHN3W+u35sScemOOwPEHKndQ8EY8z77ZwpoCj0eIPdr2uYVkOPJc2nUQ9Z6wOF8aC2
	 69gb+ADGrxu/FXkZwklscJ2ak2QiGQ4jm8lKwKRUfS9vDV6egOgBdbJlGv3JrxAIho
	 t6ypS3uonnxKA==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 7A05B1980052;
	Tue, 15 Dec 2026 05:32:58 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 15 Dec 2026 05:32:58 -0500
X-ME-Sender: <xms:VxchaysomOaHBXNSKdyA_z8qggVyMECKJ1z5b3v3DzGB0jZl2W1VEw>
    <xme:VxchaySQEhC6hTRiYstjGfTqyaPV7tfO7jHDEWpGvqClN8ZL7i2I4yj0kkyUdaLiu
    Vis33y-nNbXWUzmtP0dO9OROescjcdDZ4JFf0gsG3GtKaWKZtF0bvDD>
X-ME-Proxy-Cause: dmFkZTFBKuReDkJCAqGQSLDEwDrkP6we/itM8kEr9HQvzhLuAlh51iZeM9A6fB2MEN0ENA
    WUPULjM8lzFsNLMACjdEzKDkXP60vfCl4mFA+3mdNHiaz4LggQM15jK8D761oN+JlcF5EW
    YEP3/XtT0ObdWUfEK2IETmO5QVtFGRPeUGoJqtR0FF5lgh4zEDllx48JAnAUEMStw5I62R
    YkcQpQ76POtDcfKGMTbWZeG3ZXs+sOOD2FddW/JRWhXivpiVaMoIEGgHDUWtpjAeDc3iJ3
    sOHKB5mtshrnNeWes9Ac/rZ0GgVOAA903nJTdhmGHCcrDmRD6gDIB7pPKSpDSlLm8lV+YP
    UiNX6xZSmCcjFjnRXrNco0bx3o1s6GRAkzCkz80c5KTuSNPjLKQR4E5RCYx2A/UdIL1SZL
    PH8ZtDZvihbXzhOp5/gIobkx7tlEeVedxH9tdid7YXvYcExL+Rr03/MWTYFk4mFkmNSfU5
    3KRy+GEhgKeZFcWCv8F/olrj3G4msRqWE01XKl7dRGhDkIc+b71EiUV7ShT8iE/3j56kbl
    5Rnnuj4ytmfv3qv/3WoiuE2qB9WJll871jkKmfZHSC/8PejdVh9RJFZty1CZGHurYatuSJ
    tqWAt8qU0axx3s5zW7F43RgScVVTa8Kxp02q3bbFTgzveizjMh7znNg2x2kg
X-ME-Proxy: <xmx:Whcha5WcFqU79wkLGs5uljCL-WQH8ZfVDEO5XEhwOFHbxKQlM2dvsA>
    <xmx:WhchaxhAoS54r-rk0yf7ataOC1T6lfnNcDnwFx_W_3RCz0uDW64Rkw>
    <xmx:Whcha8njA7akWvnftWWmHXAVs2V2_Fh8aRLyNYcch0tzQrT3LRv24w>
    <xmx:WhchayzwfV7yKmC0a9iqwc4xIJO1NSCA7aFA_LUwXp7m1TU6YjSX2w>
    <xmx:Whcha_sc5qOeGE8qmWQ3Ap__M-b_gnILbqXRp9thd1XlU1eWkLx868JB>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 33940F800A0; Tue, 15 Dec 2026 05:32:55 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 11:32:34 +0100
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
Message-Id: <993196c8-6af1-467d-8a4c-5046c2f17ac4@app.fastmail.com>
In-Reply-To: <ayBjHKUNVUlqKaEn@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
 <ayBGqsQXvSn9X1B_@jpoimboe>
 <d2b3a383-4a9e-4258-be9a-19e8fb3443f4@app.fastmail.com>
 <ayBjHKUNVUlqKaEn@jpoimboe>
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Mon, 14 Dec 2026, at 22:47, Josh Poimboeuf wrote:
> On Mon, Dec 14, 2026 at 10:05:43PM +0100, Ard Biesheuvel wrote:
>> 
>> 
>> On Mon, 14 Dec 2026, at 21:50, Josh Poimboeuf wrote:
>> > On Mon, Dec 14, 2026 at 01:14:45PM +0100, Ard Biesheuvel wrote:
>> >> (cc the other libcrypto co-maintainers)
>> >> 
>> >> Full thread for this patch starts at
>> >> 3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org
>> >> 
>> >> On Mon, 14 Dec 2026, at 08:28, Josh Poimboeuf wrote:
>> >> > Data embedded in .text pollutes i-cache and confuses objtool and other
>> >> > tools that try to disassemble it.  Move it to .rodata.
>> >> >
>> >> 
>> >> I agree with the patch in principle but this justification is bogus.
>> >> 
>> >> The data object in question is 64-byte aligned, so it never shares an
>> >> I-cache line with actual code.
>> >> 
>> >> As Peter also noted, the ELF psABI for AArch64 defines mapping symbols
>> >> that mark code and data regions in executable sections. Teaching
>> >> objtool to parse those seems like a more future proof approach here,
>> >
>> > In fact, patch 15 already does that (so technically this one isn't
>> > needed I believe)
>> >
>> 
>> We'd still need to update this code to actually emit the mapping
>> symbols, no?
>
> The assemblers seem to insert them automatically:
>
>    Num:    Value          Size Type    Bind   Vis      Ndx Name
>      1: 0000000000000000     0 NOTYPE  LOCAL  DEFAULT    2 $x
>      2: 0000000000000e40     0 NOTYPE  LOCAL  DEFAULT    2 $d
>      3: 0000000000000f90     0 NOTYPE  LOCAL  DEFAULT    2 $x
>      4: 0000000000000000  3620 FUNC    GLOBAL DEFAULT    2 
> sha256_block_data_order
>      5: 0000000000000f90  3328 FUNC    GLOBAL DEFAULT    2 
> sha256_block_neon
>      ...
>

Excellent. So this is just based on the .type declaration (object vs function)
and we should make sure that all asm code uses those consistently.

