Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5147F606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ok2zliCB;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=ebqWk3sK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=v6Lr5Pfq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4WANlCjEnKTCHcsWqX/kEOwAAWHpe6jCtZ9RrhX8V+Y=; b=Ok2zliCBTMKSfJ
	gjJ6IimDDNNQTiLiAUCSdEV4aANqX5tQ8TvQe20NJYafHK1QEKf3dQep7ejKtF7DxfhUvs6JiLLOE
	jzMwatDuphSs8mTBaElNPWDTQ5AcufCa9nQI2q0l8ZJ9xs/8e5lnce9Pbt7nd8FVlLuBhCotXf6oR
	1HCIMpMYKUnPH/5ZN52H8mhLj6/HJfjdb2vIjVlrpcDYQGcrBa4gEgY+06xeJum4PlsNIjZhsP8dy
	y4VKuKf93dISJChQH37AlX7tpk8bp7gfECvaTUdq7UMllNesAZ51mLeJcGAz7hKNhnRpxUyRTmzOk
	MVjjJphIMMp66qv+EjGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJbi-000000075F2-1NjO;
	Tue, 01 Dec 2026 08:53:02 +0000
Received: from fout-b7-smtp.messagingengine.com ([202.12.124.150])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJbe-000000075DI-3i63
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:53:01 +0000
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfout.stl.internal (Postfix) with ESMTP id 8AB311D005A6
	for <linux-arm-kernel@lists.infradead.org>; Tue,  1 Dec 2026 03:52:53 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-01.internal (MEProxy); Tue, 01 Dec 2026 03:52:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796115169;
	 x=1796201569; bh=4WANlCjEnKTCHcsWqX/kEOwAAWHpe6jCtZ9RrhX8V+Y=; b=
	ebqWk3sKSkRaabINri/SujkkQarNqpzCoCzbctlmZLx3r/fPP5hmnn2yVmL+aOfV
	bI+ZLbIW5MI0pJdBh/jBTyIFKNTWLbKJCeWeOiok8JMhzyaFGrnLxfLEunPXFyJz
	/Twl9NIqeZISmSASm8iowQaX0+unZHfnzEHxF0N/0l0Vnn6Rv+gMl9JcURb1ew0U
	rBzc+RM+DxbwLMNKiaKBwcN7UF0wNvWN5c6L4BVYfy6FWp49gY0JTgdOuI34pRnR
	dWMt8VX4jwYm8gJHSxNODC6ibN2npFaxxasaCLN8+CxFVLxSp5RVmUyeHELeuhXF
	Q/CTFWN/3ANZert2Z6AeaQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796115169; x=
	1796201569; bh=4WANlCjEnKTCHcsWqX/kEOwAAWHpe6jCtZ9RrhX8V+Y=; b=v
	6Lr5Pfq2oU+u90MTxVMTlcU28HF4L56upWa0iEHQaJvblpyIvwbArDbY+9wg3tY/
	aBz8ejgGUagR506gtHu25moZdWJ/pSE3vpLNw01tKn5lVXyp8aKOQr6O7ErW9I2E
	B3fxskBIuDt1ss7ZDfXae+Ug6Eo2Gls5Bv/PgQ2roCXermM0nIPYjZOad2My+luL
	RONqu867IpuJ2mznLhRRqwX5CqknWnNZHaja/SPUcNI12goJ6PCeq1JIIa8yEkqY
	4RHZ2EZD1SHJx1aHaoWh8SZPBKLILfU2AhU8zKAjc7C1Q/NIpkqlZmcb39i5pP4k
	im5hY+kiGT52N/4VIodxA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796115169; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:ux1FjQPhrwxYW94e6vVQXNIUt26VU/QnkXXXoL8iJbVP3Bd
	6q5j46PWphMPzHtiMkx3k3MfgPqAHpfzQF2/7IAEXkmWbs4t1ZCltqMY2z+XmqyU
	+5pu8gq4d3YzfUUvPXVdxGsKMMcLRe6UVQiiclmRomzP+UxgbHXrAub1vMU2hMLG
	sdIKz+hmCVZ2B+Vf/h+10BkhG4fIYc0f2+3pfiVhv8O8E6jlCgyxRl4nu/3uqayf
	RGH/knKGQ5LZyG7+FcL0Gk99Ptie7IzAXIb4RfFG9h3F9hJUXCRTcdPhM/iRDhww
	fMvtJ4H3IlCceUl3Wc72HQnTDzWcqjYb950udXg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Ic43uz/mP0Oy9pyrNGk2VcijKkUIhE3nse7Af5/Tv+8=:WN/XLdbHCZ5MUx6hHEQopFSLBS5I1oWrKXzpXyvgbpU=;
X-ME-Sender: <xms:3YoOa-3kvO0uTnq3YDEL64fBKd5edwFGS8fPG5zKrdJOrQXtAqCK6A>
    <xme:3YoOa9yyQI1YfAbiZ-aCiff5Nz_g3-Q2OKdznypWwt2mVrKAvTIq8FU8AoyaXHIQJ
    ef95KVz1vKt79SSusHMBUqZkrLc-piVkP3fUSOVTzE_mz7c5ZWn5zqA>
X-ME-Proxy-Cause: dmFkZTGTxyyHdRqRYL8pOfc0tvA67Cl0rXIWIXYIMutcBqolwj45d09FP+w5/6JcoxanMz
    fgDt/7i7Esh4UX/2v0xTnZbt7oCdJ4m5Hc0OB65y+ZfQ4SV2pNPm/fZhlLJwBvqpWRfqXL
    Hol0gaAIk4LHlv+25cJSufFqUd+3F57fSDsUmfUIzX7l3MT9cI2JxcOY6c/t244GQRqWXn
    cXE0IWRDijDWdkAWYCqLkKPCkouD5OdsReruskO3EY36P4VS9X3vh/DNjR/Pxfi4auCs4C
    6xr1Nxrv247xKNEBqzGhaMitTz7fukL3XQ04UzeVTYmBDWOWAmT5t4R0d4Z/GIG4eRn6Qi
    Se8jkMXe9drn0xJwI5Mwr8hYazGIX0qBsJ3ME+N63rIqP6iTCYHWeuPrXbNaQNQKqI20Gd
    M6de6/NtvqEWFLf5P72nE15lFhl39eMfokPT0UIVINqKoRG0tpI0YxeII35bVAXJ9UZgmR
    cgEHo3bV8A+kvQXU7fsqKPZbueYS3WI0u8eYPaTj72KOy7yN4TgS95RWWIHwR9hgxVbFX1
    bW4tNaw0iH+SwxIc5EERPxElC1rUgdVbuJcmk3L/hzIBEDqB2IL3gLxWGT/zO+4b6b/w1a
    R93nbvYIGGXsoQiGwqr0uBcVuy+Z9jZwyYPE5BYpZ5YsAT1SexItA63e4s0Q
X-ME-Proxy: <xmx:34oOa0rzqFobgLkys6PuehcLZCvMZzJlMdVpZ2iVbj-9wcW1Ne6ecA>
    <xmx:34oOaxupF5mC1xjj0EndEfyEChNw6Z1b6N18PNrRuTue9H9i3uJN1A>
    <xmx:34oOaw5kr8lbKWGy3Hh1xX1rNxEAA9707dHF0ZiRmpVSCXiHDziLmA>
    <xmx:34oOayTiiJ6BkRH1_k00wQJ4tch_C-Be6ikJlN4mu6NLWyFozz0Oww>
    <xmx:4YoOa-Y2d2LEbvtHpRwdrYAy9kTdFuCfuxXV7LJtsG4iPRFURuK7Nlqo>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 597F532A009C; Tue,  1 Dec 2026 03:52:45 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A_PQNvsJLwyB
Date: Tue, 01 Dec 2026 09:52:24 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Ard Biesheuvel" <ardb+git@google.com>,
 linux-arm-kernel@lists.infradead.org
Cc: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Will Deacon" <will@kernel.org>, llvm@lists.linux.dev,
 "Ard Biesheuvel" <ardb@kernel.org>, "kernel test robot" <lkp@intel.com>
Message-Id: <53bf5606-d884-4148-a80a-a71e49c75578@app.fastmail.com>
In-Reply-To: <20261130175121.1358891-2-ardb+git@google.com>
References: <20261130175121.1358891-2-ardb+git@google.com>
Subject: Re: [PATCH] arm64: Fix transient negative image size observed by the linker
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_005259_345097_A119D883 
X-CRM114-Status: GOOD (  14.29  )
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026, at 18:51, Ard Biesheuvel wrote:
> From: Ard Biesheuvel <ardb@kernel.org>
>
> LLD occasionally errors out with a mysterious 'assignment to symbol foo
> does not converge', usually with a 16k page size kernel config.
>
> This turns out to be caused by the evaluation of the SPAN_NR_ENTRIES()
> macro using a preliminary value for _end that is below KIMAGE_VADDR,
> resulting in the difference to become negative. Subsequent passes
> usually recover from this, but not always, hence the config-dependent
> error.
>
> So ensure that SPAN_NR_ENTRIES() returns 1 for spans where the end
> address is smaller than or equal to the start address. This never
> occurs on the linker passes that matter, but prevents the iterative
> algorithm that LLD implements from diverging.
>
> This reverts commit dc0a08394804 ("arm64: Work around convergence
> issue with LLD linker"), which is superseded by this change.
>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: 
> https://lore.kernel.org/oe-kbuild-all/20261129124345.eiR8unSx-lkp@intel.com/
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>

Hi Ard,

I've successfully tested one known instance of the bug being fixed by
this. I'll keep my randconfig tests running to ensure there are no
remaining corner cases that still run into the same symptom. If you
don't hear back from my by tomorrow:

Tested-by: Arnd Bergmann <arnd@arndb.de>

