Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E08606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 12:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Abd2+iZ;
	dkim=pass (1024-bit key, unprotected) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=UIrF4R4i;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=B4F0FFIs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Date:Content-Transfer-Encoding:Message-ID:Subject:Cc:To:From:References:
	In-Reply-To:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n/vYJH7W/KlqBr80CcRGmDK/EBbqBrTDq9Wr027+dbk=; b=4Abd2+iZPmtXx8
	dLfebiOlv7i0Vw2/bPyenNu+oU5kcYlKVGWogm2vGPZmeTWWFq2kPwfXouO38gH5D7/8EhWwiyE7g
	MFFi+ySMMIUnuPEHtqXKjEVBjBSaazedMcK72/4mn8VInxWALOrPw3Uz9xBgoctnUJLLNqfw1OdxC
	p34UfTx6eY42lQf8b5iSSwp3qi2BWplowecwIdq0lCvktnIqyOZcLjDkOtrLH3UQs0og8Lz16/5xx
	Y2r7vm1C7ubCBK7H8DSoI13BA8TeNuilz3euq8EeCwtuyOekzGw6SYdZEyd9aG+PCHR6iNadxk6iS
	oo4R4cxJvyauhU7y1oDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetSy-00000004nPD-3k5R;
	Sat, 19 Dec 2026 12:23:12 +0000
Received: from a48-63.smtp-out.amazonses.com ([54.240.48.63])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetSv-00000004nOY-1917;
	Sat, 19 Dec 2026 12:23:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1797682986;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=nQwRrmYpb0BNr+HAnC6T69Q9Ye8+4dse9lpw6J9og0o=;
	b=UIrF4R4iiyJoYntBr2hvgkEXlAkdR/Fh/jYdPRZ83tkCJdl7vkz1yojY9bCGnC7P
	/38bg+xp5lhjn4W/XbrO7Zi+P5qZQ0CIUegVK31s04SQWrQQMP1nWeLjW66+6qyb1qh
	o3EQmZeF7jYzFTz8IY21r8B24ttAIsT+rh1+DJnw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1797682986;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=nQwRrmYpb0BNr+HAnC6T69Q9Ye8+4dse9lpw6J9og0o=;
	b=B4F0FFIsDBZU5BGe0VgNg/jF/Nrl7OilQDRIN9mEP4kkPwsWcsVghPwI/V+LQj//
	VCQ5D8RN2IEeO0rkAtz+N4L/TQR3aJpwxj/N/9Mqv5ADt2/cL342L+ycjoyXxFPwwe1
	Yd7D5ww2zFFKrnwsYQypqt3Gpp5GntsNRbKDMfoY=
In-Reply-To: <20261218-elephant-scribing-a7eee8b9452a@spud>
References: <bUhPTkswQO2GM8OO86VNtg@sntech.de>
 <010001a2841020e2-34425869-1440-4c4d-90d6-2d80be2bcd80-000000@email.amazonses.com>
 <20261218-elephant-scribing-a7eee8b9452a@spud>
X-Mailer: git-send-email 2.56.1.windows.2
From: Arthur Saylor <me@asailor.org>
To: Conor Dooley <conor@kernel.org>
Cc: heiko@sntech.de, devicetree@vger.kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, shawn.lin@rock-chips.com, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add NLnet
Message-ID: <010001a28e417cef-9165a227-d00c-4988-b409-6b262f9c0844-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 19 Dec 2026 12:23:06 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.19-54.240.48.63
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_042309_408919_EC07F499 
X-CRM114-Status: UNSURE (   8.28  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 06:27:20PM +0000, Conor Dooley wrote:
> Maybe just use "nuli"?

Hi Conor,

Thanks for looking into this and =
discussing it with Geert. I really
appreciate it.

As a Chinese developer, =
I'm fairly confident that the "NL" in "NLnet"
comes from the Pinyin =
initials of "=E5=8A=AA=E5=8A=9B" (Nu Li). Using the Pinyin
initials of an online handle is quite common in Chinese online
communities, although I haven't been able to confirm the origin of this
particular name directly.

My only hesitation about using "nuli" is that I =
haven't come across it
being used as a name for the project itself.

"NLnet" may well have started as an informal name chosen by the project
organizer based on their online handle. It has, however, been in use
since 2023, across multiple generations of the hardware [1].

Both ImmortalWrt and iStoreOS, two downstream OpenWrt projects with
large user bases in China, have also adopted the name. ImmortalWrt
already uses "nlnet,xiguapi-v3" for board-specific network
configuration [2].

Given the existing downstream usage, would it make =
sense to keep the
"nlnet" prefix and clarify the description in =
vendor-prefixes.yaml
along these lines?

  "^nlnet,.*":
    description: NLnet (XiGuaPi hardware project)

We could also include =
the Chinese name in the description if that's
what Geert had in mind.

I'm open to other suggestions, of course.

Thanks,
Arthur

[1] https://github.com/6ang996/lede/commit/55e5e8244f668e983ece3891b2c6d29a=
abd02922
[2] https://github.com/immortalwrt/immortalwrt/blob/78eb1c4aeb24ef=
3f48676a682255beb7fa31bc8b/target/linux/rockchip/armv8/base-files/etc/board=
.d/02_network#L114-L118

