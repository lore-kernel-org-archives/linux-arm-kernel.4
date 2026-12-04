Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB774606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tY8uvVDg;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=FtlWKdFv;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rSqX49yY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QOCHHqpjRa/oLy/1PQ00Ito0hlTKnhxRpIiW1VBB4p8=; b=tY8uvVDgB3jxlH
	EmE1cSpVYf396COm+aAZYFH8mJw3BOHYj0I1GaKYEDEjwH6CbDRLdK/Na2K0FvRUGLU3H35CjFLLv
	wP8wT7MXJkofKtrUHATr0lA+mhTVbIlzHCiYb/17IqJ6hMC7ZqRqVGeBRxjo9s2haaYEN7Co7ipS2
	+fztp+XtwkDmvHMu3m8euh4yPGZFm8ybgv235TXKGFULX58F5Ox4ChP012+8fyKzy3QCWXqCBQio6
	tnk0hflUvz7ISSLPfCVzEbqj7F76UNpnqmPv7h4QdVa6phsuWKbkISVQn5C6OzI5mCTfTkQzcYK7N
	pk5P8PJyM6pBWQ3hH9kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZT4R-00000000MUS-0gAp;
	Fri, 04 Dec 2026 13:11:27 +0000
Received: from fout-b2-smtp.messagingengine.com ([202.12.124.145])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZT4J-00000000MTX-0aJm
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 13:11:25 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id CF7A61D001ED
	for <linux-arm-kernel@lists.infradead.org>; Fri,  4 Dec 2026 08:11:17 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 08:11:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796389869;
	 x=1796476269; bh=QOCHHqpjRa/oLy/1PQ00Ito0hlTKnhxRpIiW1VBB4p8=; b=
	FtlWKdFvJh8b8ksBpbSKB0y78M/IdXAz56MKRDbWh3Q8/gpbumuES9V2ukr54WGI
	JG60Ri3koYwHeicOvNR7PAk7akqttyDaGPc7tQAw3DHkvi7nwHHarC9ilGPd2TdC
	Mh3EfseYnYUPsJE5/dMTWlBLqLKdfuiP81r6UrQHP24t/lZpqX6OUrnzPBZ2nAV8
	1TyPyLVYEMqqgjyJCtlWvLKPV6i3zGmOOzS000TebvPZWwM4/2afbmnLd3cFCgze
	Y1OWEZrtjADqzIxXVp3XlQqP4qwQXRO163nefagzA8MCvq2GRhwTQbBGOU/dKyuf
	oilZzj6z4IRIV1xpUKGdSg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796389869; x=
	1796476269; bh=QOCHHqpjRa/oLy/1PQ00Ito0hlTKnhxRpIiW1VBB4p8=; b=r
	SqX49yYZqyN5lrvJbwGoo+nIPu9mKO/unAIU+tGPkXRL1FPac9KXo8BcBf0l4bcB
	yp6kYFgpC93jCicbgNsWkBpawO8bc2K5sChy482GLpX+UCAFgWY2Rk/N5JZbL6uQ
	A+9qXOMTcXCWy3LU8zCmJGyheimQRnK60xPljRFeOJchF9IAx/hSTQJWXvf9U8BY
	mIHxcOZNVBDgSCVt5OJxBo7YJc6P7s9bO7OYdohC+dJ1wZJwvuUTwYIko2mSmSwN
	KimV+NfLSZ2oSt3szCkQLCe/FKFMlVu9k2rMzZr+w+WPn/4W/dCprHpTNcYm3MHT
	5EUkDNmlXW1PtxltVFzSQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796389869; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:o1fa4W4cZTa40EUP4VzoWXd8oQ/As5L+IAgRCE4hwoGeV0m
	J6Y0C0GHPvff/dKpRQ/L1OYXH/Qzgo2e/Mvnl7yekNVurbUR7BNSp8kOI0t/QPtI
	5eSPtuVF+oJO5ZX14Ax9IgDqf61Iht8Z7+/8pC4rzBINTD/lG6aoFwaX/oyj+a6r
	FcrwqHzSEoMXE9K+Sm1ktt1lYf1mhBr91dIsaQ+3dTH6mN2HHbi93uB5rqJAB9cn
	166UaLXWKaY4DJxqVnPCR/22Vjz3ktdla9kqc7XieC5/foyhuR7Y/xadrYP/wDoU
	umZBLaqUF8DckbqkY5V1P03LGMm8Zs1PrXgNIjA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gO8SuFhSNueUzoD9VBa9QrepO8N/C17W7GM/GoPuSmc=:UnjT8t2Vl6oIeClo311DHS+Y0jPATwSZm1HS/gXaP1Y=;
X-ME-Sender: <xms:6bsSa4l3G-3lpqvzFkP0JpjETWqHC2PG1Ria30-AleNXsQ55ok40WQ>
    <xme:6bsSayrP8X3WuFbRZTy5zE_2cnQxK2XZbAbKFkovzMAAloSkfaSyZet1M6bfWWXqt
    2OmJy0XYoQIbNZljzU2H821Q0JjjlP4guPRff6fy7oTeDI7HzDpgpPF>
X-ME-Proxy-Cause: dmFkZTG4PAfAc1CUnJ/1oS741Zqbqud3XjDlSRO0nI4XtgTKTB232iW+S1gV77eDmJbFC9
    rm9CVYR9r3svJ3mU/0kxYUHmAco2QXQuWVBCzsPfnhigvPlw8CEPXWaemZpYKtdhDvI6ik
    uJqPkGvV+UgPVzDqGst5dKtiXJcBNdLIT4RWDJDEVJe3vglnn8yBJQ/ySuFTLtsbTUc/2V
    kH89ZHJFbgvHR3d9zJejikwYnGTxVPWX4BW8+7PyY/GQ+4hqrFeohP18IsGsJOwped3Pz9
    Fj3QCzqRO9erXeN8VVtIO792z+MEWMMm0PeH/X51eAHMUSPHabsyNFtA/dZw0YpbZh3/A7
    nRdAoHAfx6XSXloQJGFjNPauzvCVvsk6Qe46+PeXCpbAIY8aQyX6eFIERsJzMgawuls6kq
    2gFzfNYCkAAalGfIOG25ijK4p/U98sQFnkdKWh84vg5WNsh5dr9GUMVTC49eBsqOYygqVW
    hd3lVzdmMz00S+uNt9XhU1+VMionAfeqPyNToufjUzAGwePRGlMXYOIK/nlAy2IPmrX5e9
    WJDQxFgyvCxpzEL4lqkKxj4lPZlJ/9dgCvqnZJFMm/7Mi9rMTlj0n+iUR3XxmHw+Lhz838
    om4w/Lntc6iLTR2EHTo4ai4XOcp0DwgPcmcco026He/o/gU/cnf60n9KqHAQ
X-ME-Proxy: <xmx:67sSaxsXUx812fasQMx1c8pozyp8df9eGROcipPyF4LmsUPCeTZOlg>
    <xmx:67sSa7aWP_DRPz0UntpAqclmzAiOsd3nNbkgeDh22fqgphni8s40RA>
    <xmx:67sSa1G17w5AkBOrFYnpIUyvFPfogzJmyU-GMl66y-zv7tdttshmRQ>
    <xmx:67sSa2rDJMufZcDkAtWIF_pOXWSCfUGRbFGWKKjQjGJbSZkREKzmFQ>
    <xmx:7bsSa5qwtBU2gL9X2zZYzqd0OMnFoBHS8twDGrc6ihpzWn8NJ_pbeXf6>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7BD2732A0099; Fri,  4 Dec 2026 08:11:05 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: ASOO244DLyLR
Date: Fri, 04 Dec 2026 14:09:29 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Harry Bit" <idleassetsd@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Will Deacon" <will@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Linus Walleij" <linusw@kernel.org>
Cc: "Drew Fustini" <fustini@kernel.org>,
 "Lorenzo Pieralisi" <lpieralisi@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 soc@lists.linux.dev, linux-kernel@vger.kernel.org
Message-Id: <0791f7d3-67d7-4146-8f05-b70a7ece1a7f@app.fastmail.com>
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
Subject: Re: [PATCH v3 0/9] arm64: phytium: add minimal PE2204 SoC and Phytium Pi V2.1
 support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_051119_249840_9A8DE417 
X-CRM114-Status: GOOD (  14.67  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026, at 01:58, Harry Bit wrote:
> This series introduces initial minimal bootable support for the Phytium
> PE2204 (E2000Q) ARMv8 SoC and the Phytium Pi V2.1 single-board computer,
> following the SoC subsystem upstreaming guidelines
> (Documentation/process/maintainer-soc.rst):
>
>   1. Add the 'phytium' vendor prefix binding (Acked-by Krzysztof Kozlowski).
>   2. Document the Phytium FTC310 and FTC664 CPU compatibles.
>   3. Document the Phytium FTC310 and FTC664 PMU compatibles.
>   4. Document the Phytium PE2204 SoC and Phytium Pi V2.1 board bindings.
>   5. Add the ARCH_PHYTIUM arm64 platform Kconfig option.
>   6. Add FTC310 and FTC664 PMUv3 support to drivers/perf/arm_pmuv3.
>   7. Add minimal bootable PE2204 SoC dtsi and Phytium Pi V2.1 board dts
>      (CPUs, PSCI, one PMU per CPU type with GICv3 PPI partitions,
>      GICv3/ITS, architected timer, memory, firmware reserved-memory,
>      and PL011 UART console).
>   8. Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig.
>   9. Add the ARM/PHYTIUM ARCHITECTURE MAINTAINERS entry.
>
> The series is intended for community review first and subsequent merge
> through the SoC tree once reviewed and acked by the arm-perf maintainers
> for patches 3 and 6.

Hi Harry,

I see nothing wrong with your patches, and I would certainly
welcome a port for this SoC, but I am worried about your ability
to maintain this longer term: Your name and email address do not
show up anywhere else on the internet before this submission, so
I suspect that you are either using a fake identity, or you
have no prior experience with the code base and are just sending
someone else's work under your name.

Can you tell us a bit about yourself, what your interest in this
platform is and what you plan to do for the remaining device
drivers? Do you have a git tree with a complete port that you
maintain somewhere? Are any distros using that kernel?
Are you coordinating this with the maintainers of the
https://gitee.com/phytium_embedded/phytium-linux-kernel tree?

     Arnd

