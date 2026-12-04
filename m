Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24BA606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G0q5twJm;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=glCcfvbg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3XhaqISA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YmoQmswqTZARNc6mWusSabw2PYstdBiB1OQNGmQIqLY=; b=G0q5twJmb6zLr7
	bbTSfksw5aqSyhaZaxaIayA1fgCyS/ahJxoFFfZXtsnO72h5Ku4w+adBZ+w9NviGs/AkfRDruCBx1
	SvuQpv+t1UE2NOWVzQ6jEY7bk7Rm7KbbfjVraKL4hPBAR5jzjXZUlb5Eqr25AXPr9374NpdEdX1P1
	Z/dFFkx7hh3eNeRWQ8gNZyT68Fqsvb+T7NUaW712rCalAl0+YwgvddqTPNQ7dTgGTQvgLWzMu3jr+
	oIUJcSbX18fcYAkasR6tgPt+1AvYtNc5VUuPdaVFXTPerCH5w84w+oBaJGT6FCkJs5SAeYkaL5S8u
	jCE/MNg2XuZxjs9k8ltA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWRl-00000000yYn-3k3D;
	Fri, 04 Dec 2026 16:47:46 +0000
Received: from fout-b8-smtp.messagingengine.com ([202.12.124.151])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZWQR-00000000yQP-2NdY
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:47:21 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 9D9C91D000E7
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 11:46:22 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 11:46:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796402774;
	 x=1796489174; bh=YmoQmswqTZARNc6mWusSabw2PYstdBiB1OQNGmQIqLY=; b=
	glCcfvbgWK9pkZpfQGZmd8qBm0K0WiGtwlYnvsnI2ruTCZdONJI+9WECepJGviEh
	XpBW26B6pYqMxqw+U1sSz1acOPM90+EaJ0IT49RCLNLg71eroW4dfRacpjXVI4dj
	EFesARel025yvmMVsLxOZUIufPEtp9zzHAn18l9ns4QoXs7BacCCji3ixJa48SEY
	qpRT5OuA/wYn96N37NwEZ9Lugp2HgpGsrlqDVfAW2L/WWqT7WRdX1zd/VmZ60KsU
	M2XUXEdP3ycgmZ6B2/kVYekTe7ZSScXv5stqHDa/gHjG4Nz3KiIpDSW7DstIV5LU
	Q00WYRKEgVjS55hRMINSbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796402774; x=
	1796489174; bh=YmoQmswqTZARNc6mWusSabw2PYstdBiB1OQNGmQIqLY=; b=3
	XhaqISAhhOa5+Zbe0/pQujm+DuBacuwsfies3HmjKeGg2gydgjAizppBNUcS77SN
	MwvRhVV7GvnuhJMpMcGMh3/cvFNh5ZDfI9HSDuy4nNEj21g/J3AcEGkfzXAXUThJ
	uWAltdMCysPzlgIwuuQL1O740qs963ruQ1MbjKD53zGfsc7OLh6chZdzeXpKARaR
	vwMxYywotswpAX6Oj2IeqNBzTpkdkoRQ4of6AfbFX/4ii013mNqrJQ7cIOKeXwu0
	ZSWgPJLJkOSpZlOP7vVnYG/7HXuacbQePOf2vzEbi+HefvD/MKTdZSHVkTIFsasV
	my3AVg8BnGjZgGnNU6q/A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796402774; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:svYucf7XE0TDgnfGFhybrHQM9N3JT66YWclCis6QIlHRbxV
	PdehNVOB9uh3sIIHtcAszN+4MyqZ4gOGcBJBY1GC3F+t6+MIcjC7lm9arCXMl9Oj
	RWxwqBcV/+EPmAtBp5i1r6WeW/fOPwiN321B7QqVxBHqrDqS9M9gS/COxQp1JbtH
	zAq9cnvhEnLvPYF2EweMf1KiF8wu2RkwiPO/lm3P1m47Db7Kuh/H0ZCPfJpfPJ8r
	FLo99vMNJKDHr5YQmsHKkiCv0qfhX0YFA9wxBvmovm0DkyOR/xJA6kF5e+dsESzb
	iVYul9E0lQVd0pRpunlzz85wHvkdetgXsaTrlJA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IqxMVMmlGCbhyK5fjvZM3AhXTKQHnbctSuUbdUwr9R0=:MIYNDC4l80rJS75nM9d/UB/3nh7kly8ql95mNmn3oao=;
X-ME-Sender: <xms:UO4Sa01IF3IQYWYR3l8sYiymLPeQ8Ca1RZBhIMUmAdwGdNgZ9qCZAg>
    <xme:UO4Sa57Kacc1SKA6W825nNyX35Tw1mWO0TO3UuQaQaLk1z-8RZZL-uwUhD2th7U-b
    -6zqSVdCxiNGSD9Cr-UJMgCTdYdPoCBEoHgRkSXzdWfuGeOOSPMQOc7>
X-ME-Proxy-Cause: dmFkZTGqJZ8H/l4w2xjGoub6aQlcGTkhj/cxi0KriJlJBGkRY58DtMbl1giFlhRS14EeJZ
    vD0VTUIiYM5At7JltHjzCwO+vqdN/VGRV+qDnhEuMuJ9O7drQYCDk/kDMdybe058n1XTb6
    VXn/yThkeLNKNiyzdmIquKQC1oaz+0bZUHP9XgCONloS4+MrACWzVe2o23SGp09mhNwmQl
    Qfu1c68Q+CPx/o+KgozHL1UzaNW6+ySdwj8wafI+N+hdeHhB4o3WlhTyHmbhK6U6fZ7CRo
    +hPiqQoGID9O10kzS7RzvU06dKu4NdbatNFrJB4WOkWCuaiuOBqxLuxsiduiFbqiWxZ2ou
    cUbKDfEAJ9xirIrcWEDTJWmjNNer3rOfVlXug8RgLZV58LJ7O/erIZIk9fwshy0qTxomZx
    7uWHZ1pHQ3DyoZk9UXc2v2wAOXRXLazj6LIC3glUbO4O981YbdTMdwLRgfX5FyDIYTDlm5
    Cu5OBkk9lutKuqf1ifvfz5tveQw1/JRWDjZgTet5c8oVRfgUPKjGZ7O7LjTQRtciUUtZtf
    wCYbjNureFwWt76keGV/O6fqpZwRL2709qqrLd6rFrxet2gLV8Da//N3EumombndgYbOhL
    fabAvU9Hi3/wGVJidMkvk30lOCHQROt9JXFz24TBsolRl3J2YqyRFvE6ACiw
X-ME-Proxy: <xmx:Uu4Sa4YJOrsjNTuYXjzUAQfCByyy98gDqVuixnDh1CSjXLfYa8oOaw>
    <xmx:Uu4Sa8IN9XTEAT_NuZbsfvZO00N8OulhNQ_FabcNPQpKFmzo8Z0chQ>
    <xmx:Uu4SaxpHKizqWJQJofKMeVg73SCA9-lVHBcndhR1CwDlJ2X94dB8Kg>
    <xmx:Uu4Sa1A59EMEbq5A3LCK4RODnmsqF14rwMuShyieNgZIpl8lMTWmjQ>
    <xmx:Vu4Sa-gdHsdsSJUGE_U0VipJK-AYcq_a_jHLl2p3oZa9pUe1ygOVyQnN>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 1362932A0099; Fri,  4 Dec 2026 11:46:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ASOO244DLyLR
Date: Fri, 04 Dec 2026 17:45:47 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Harry Bit" <idleassetsd@gmail.com>
Cc: "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Will Deacon" <will@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Linus Walleij" <linusw@kernel.org>, "Drew Fustini" <fustini@kernel.org>,
 "Lorenzo Pieralisi" <lpieralisi@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 soc@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Tao Tang" <tangtao1634@phytium.com.cn>
Message-Id: <ad074052-c482-4dab-9fa8-fcbec73de1a5@app.fastmail.com>
In-Reply-To: <20261204155938.29156-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
 <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com>
 <20261204155938.29156-1-idleassetsd@gmail.com>
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1
 support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_084627_621258_55153A5A 
X-CRM114-Status: GOOD (  21.74  )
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026, at 16:59, Harry Bit wrote:
>
> On Fri, 04 Dec 2026 14:09:29 +0100, Arnd Bergmann wrote:
>> Can you tell us a bit about yourself, what your interest in this
>> platform is and what you plan to do for the remaining device drivers?
>
> I am an independent developer working on hardware tools, embedded Linux,
> and application software. My GitHub account is:
> https://github.com/LHX369963
>
> My email address was previously kept private on GitHub (and some older
> repositories were committed under a different address), which is why my
> name and email did not show up in web searches. My public repositories
> include STM32 firmware and PCB design (custom-psu-firmware), Linux
> USBTMC lab instrument CLIs (such as sds824-cli), PCB review tooling, and
> application software (BIT101-dev/BIT101-iOS).
>
> I am expanding into upstream Linux kernel development. I started working
> with the Phytium Pi V2.1 (PE2204) for a performance-oriented embedded
> development competition, forward-ported the vendor BSP to mainline Linux
> (v7.4-rc5), and test directly on my own V2.1 board with serial console
> and cold power-cycle boots. I also recently had my first upstream kernel
> fix applied to broonie/sound.git for-7.5 (commit e09a197917f5, "ASoC:
> es8316: fix MCLK_DIV clearing and 20dB mic boost routing").

Ok, thanks for the background! I'm mainly checking since this does
have legal consequences if you use a 'Signed-off-by' on a significant
contribution but end up being untraceable in case there are legal
concerns about your work later. While we can take patches from
developers with established pseudonyms, the DCO doesn't work if
use an untraceable alias.

> I intend to keep maintaining this platform long-term and submit the
> remaining device support incrementally by subsystem:
> 1. Minimal bootable SoC and board support (this v3 series)
> 2. Core platform infrastructure (pinctrl, GPIO, reset, I2C/MIO)
> 3. Storage and connectivity (MMC/SDIO, Ethernet/MACB, USB)
> 4. Audio, display, and multimedia drivers once cleaned up to upstream
>    standards

Good, I agree that this is the right order to do these in.

>> Are you coordinating this with the maintainers of the
>> https://gitee.com/phytium_embedded/phytium-linux-kernel tree?
>
> Not yet. This has been an independent community effort based on their
> public GPL-2.0 tree (linux-6.6 branch). I would be glad to reach out to
> the Phytium kernel maintainers and CC them on future series if that
> helps coordinate upstreaming.

Yes, that is probably a good idea. I see that they have been contributing
to the kernel in various places, but those patches seem to be mainly
for the server chips and I don't know what their plans are for embedded.

     Arnd

