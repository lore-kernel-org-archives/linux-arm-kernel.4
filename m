Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98D0606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 21:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WmykhIVQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qNCtrHRU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=f60nKPQA0eUYJe6ckGc9yR7FBEjTLviBNTol7UbHd7U=; b=WmykhIVQX/H//S
	iOl+8Yu1VADV3u3qJ8erV0Tam82WpBp9HTG1yiZecLNqSVqMszpduAWKYhngW8YuMTGTZmkYm4yCS
	rJrodjNH0RpmCp666ao2l+WjBJjltHXMFih3E4tyghr4LGxyHRxCo0jFu+ivNyQ+qJROej13QdYzQ
	cmI1+M6HcWeULgSr7ssYNWG0smYsDn4jmegFOTmDBvMh9CO+JaMevz1rRvsnI5Up3X+vnyoevsUlA
	YUw9F8QAKUd8f67qFq/0y+SGZ9DtZFSYaJQQdRoZ3NHXEiMHecrpRhbk4kictSs7zF3QXRB9dv/VW
	4+oeLdlPgwwBDp9p06/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOqh-0000000DJb5-0jUT;
	Wed, 09 Dec 2026 21:05:15 +0000
Received: from mail-dy2-x00.google.com ([2607:f8b0:4864:36::])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOqe-0000000DJaY-35f8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 21:05:13 +0000
Received: by mail-dy2-x00.google.com with SMTP id 5a478bee46e88-327b1d5824fso749334eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 13:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796850309; x=1797455109; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f60nKPQA0eUYJe6ckGc9yR7FBEjTLviBNTol7UbHd7U=;
        b=qNCtrHRUSjCiR+FJAWzZsv6Gp1qiBexx4SqeLMyjB2n80v8ydEy+/vIyJti1BWqJnH
         c2Gfthh9xv58YEmpt8CAXCAqdVjbmO6eYRcrjTKb1DI4uq6NY7kKlEqi3rP5FAEVYIRh
         e5h1b7h48qTgWAfRo5Q71bDEdlRYw1J5URAYaMgWRgikn13hJ+ql3HFsnYPEjcsJUpE0
         +hrKCN5r7QHg1ooCX+MmzjrqzQyLS7VlsD38yCpvo7utNi9cI3vjKIlkjHBLtQDn3v0E
         he9vk2krD4PdU4eMo72Y+vF6MXWEKRA8ROyeFIg9ysbZBMJdKokRiIAqBlcSt2K0ApJb
         XDRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850309; x=1797455109;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f60nKPQA0eUYJe6ckGc9yR7FBEjTLviBNTol7UbHd7U=;
        b=KQYhFfkr6wwEM92RPIvzuuhKNTFfC3qQGZBityDZk9mZpiqYLdmqQuROz6Gazlbg+H
         huPBHNmKsdiG+Rzc5PmP8E/XfgGFHTSxAPDmxN3XkgFRE0QoftTG5jHPYMxTPPsQaNQR
         jVCCBskH8IWx9Zj2FsFDDJ0In5pyJor/ivzuPSAPyACPceFSBZwVbMtpJw8nPK/2rbdu
         U3q/VbEKu/08e1W+LjPSqHAVVBW0sOgEZO+cxyfMZrJjERk365jyMWC5Z/zpOoXo4bj4
         aYjZSFOtfdvPWYEzJCuFS9uKZGO65gYHkikvi9vqlPmLw0bMeRHt+XPjj8Ea0qfPMeFu
         cnZQ==
X-Forwarded-Encrypted: i=1; AL+hErHElgenXFH8270ycyOCtCKqjqbzuh/8Q4BksUiBoJJ+/0cqBGk497j03vznLkkiJGXiW5JPzX+JrE6WYDAsgLoR@lists.infradead.org
X-Gm-Message-State: AB4q+uEe3SAqQOkFOP+WXB+/M8oocleUwrmRaICSDkr4NEkeXJ0XDFx7
	UcRgTHEBr41J7dQ6TUi39ypFAHWkUrlfkIA6MPbdwNXlZvZQsej225E8cPdIo5jkpTY=
X-Gm-Gg: AZFdTZcf5YL7s/TihPxfcqRD7sv926GVF2Evg+2VUya+8l+VxLSmZX08UKWpd0CIl8G
	G4CURjt01Ul34MWdVTIfXkUXwOdtA2EFm0c6EWdbXI7eF8gxJRLOG8r1DZMz24TFFob7JNu/1Kr
	2PtcrJL+hIN+hqOxcx7SG93N+t6+mImZUmBweMLRXWJDuKZ2rz2tJc8ttIcEv9IYFwQSOk1liS9
	Rql7FjQXxessd0UudUzb3u0RqBHmAZ2eM791QnNU9NibcPNfL03J9f7KO058WkgGUSTwLi2SWnJ
	tAzybh3i/vrDiOOn/aY7ZSilBGGvE2hNmYD06I6ttLRaGVn4/meOMz8PNq/OZddf1fatffg5tfr
	du5FLNe/hdkYtKGeSMWnxoL6+sz8DsU+oHLaJW64vM9smjueP1R+LM4c1/y9FBm3ThpCSfb4xG2
	cRz5Ve/w3zQ8VcGXyaQdhuXFEbD1HwxICG7Zl9nm4/9a+Qy8Q8R2ii4elkEd51uq8OEAzyZhCdA
	v6ja6G8AhWHVcuEn35DkNXargIG9njFABwgCsZrtV5Wy4aXD9lfIgfyvrp2is/U0X4WnjZoV0fO
	jW5Z7nC3RwbOYYF0k7fg51zWMd+vVtmXSK+xoXNjVuUH6hoLYtBUVOUXuEy7R5VWsYscNfAVna0
	LjSXe/1h3Il6CoNBkEsYQeDvs3hVxHzX0VjYcKJ3k1RST4mFDKRTHA+LkNxjDl4Urpj9UoPaZjS
	EBIt8sSpM6TA==
X-Received: by 2002:a05:693c:87da:20b0:386:c850:1f25 with SMTP id 5a478bee46e88-389bc522ed0mr3894410eec.21.1796850309391;
        Wed, 09 Dec 2026 13:05:09 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becab538sm11630136eec.1.2026.12.09.13.05.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 13:05:09 -0800 (PST)
Message-ID: <913e4546-2d70-41f8-8e05-1a68d74abbe8@gmail.com>
Date: Wed, 9 Dec 2026 13:05:07 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] soc: deprecated platform removal for 7.5
To: Arnd Bergmann <arnd@arndb.de>, soc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Russell King <rmk+kernel@armlinux.org.uk>, Vladimir Zapolskiy
 <vz@mleia.com>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 Andrew Lunn <andrew@lunn.ch>,
 Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Frank Li
 <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
 Daniel Mack <daniel@zonque.org>, Haojian Zhuang <haojian.zhuang@gmail.com>,
 Robert Jarzmik <robert.jarzmik@free.fr>
References: <7d052ff3-6d0a-47ff-a1cb-b7864ad2c248@app.fastmail.com>
 <6e65b544-ac64-42b4-a204-8bb2ea0008a7@gmail.com>
 <bc0047b7-b1ea-47a0-b73c-2e7302952189@gmail.com>
 <d071a834-353b-4552-bbeb-19bf4ffae3d1@app.fastmail.com>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <d071a834-353b-4552-bbeb-19bf4ffae3d1@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_130512_813173_4F509685 
X-CRM114-Status: GOOD (  30.14  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Arnd,

On 12/9/26 06:28, Arnd Bergmann wrote:
> I moved the riscpc patches to the end of my series when you sent your
> patches originally, with the plan to upstream the other patches first
> before restarting the discussion on riscpc.

That makes sense. Thanks for explaining.

> I personally don't think there is any point in keeping riscpc alive
> when gcc-8 drops out of the list of supported toolchains even if
> you have a patched gcc-16, as those patches are unlikely to get
> upstreamed. The lack of atomic stores to 16-bit integers breaks
> assumptions that both kernel and userspace depend on these days,
> which is also the main reason we don't support Alpha EV5 or
> earlier any more.
> 
> Paul McKenney was particularly keen on phasing out riscpc from
> the kernel in order to get to a more consistent memory model that
> applies to all CPUs and have the ability to rely on 16-bit atomic
> stores in architecture-independent code. The SCSI maintainers
> in turn want to drop the acorn specific drivers because these
> keep getting in the way of treewide cleanups.

That is a very good point. I was just thinking of this issue in terms of 
missing instructions, but I just realized that code could get preempted 
in the middle of the replacement instruction sequence. I'm not sure how 
I didn't think of that before.

I was not aware that the Acorn SCSI drivers were making cleanups harder. 
Thanks for letting me know.

> I was also hoping we could remove riscpc along with sa1100 and
> footbridge because that frees up a number of features that are
> only used by either the CPU or the platforms (OABI, nwfpe, ISA
> DMA, Acorn SCSI/network drivers -- the total is 30k lines of code).
> If you actually use yours, I'm happy to wait with sending
> my removal patches until the next gcc update forces it out.

Neither I nor, AFAIK, Karl Mehltretter (who wrote the Risc PC emulator 
capable of running Linux, using an LLM) own a Risc PC. Risc PC hardware 
is vanishingly rare, and when it is available, it is very expensive. I 
was doing this for the historical significance/coolness factor.

I was planning to ask people to test on real hardware before merging 
more significant changes. (There is an active Acorn forum where I could 
have done so.)

Given the fact that the lack of ldrh/strh likely causes things to be 
broken in subtle ways, that none of this has been tested on physical 
hardware, and the associated baggage such as OABI and SCSI drivers, I 
say it should all just be removed as soon as possible, preferably at the 
same time as Footbridge.

Sorry for the noise caused by this pipe-dream retrocomputing project.

(Side note: there is a third-party CPU card called the Kinetic which has 
its own bus and memory and is therefore not subject to this issue, but 
it is even rarer than stock Risc PCs. Linux also does not currently work 
on it because it does not know that the card's memory can't be used for 
DMA, and the fact that no one has fixed this in the entire history of 
ARM Linux indicates that there are very few users of Kinetic cards.)
Ethan

