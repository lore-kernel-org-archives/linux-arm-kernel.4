Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8AC606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 06:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nmUSpe3F;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=HPTY0Fw6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6qCunmTOVqjGMi9CbPGgM/8H5KIIRYvPGb1aYBcofrc=; b=nmUSpe3FItJ4/N
	UMvRjpseVuNWwylo4ywMRvEvj4Uxf3iibhPTcQ2cnNMmZR51rBm8fqKIjsGjfr4MpotfInvquvLWg
	BKkpB+KIj7qGlzIGlO771fwT7bz0nibxPchKONkaV6fDB3+6BX9vGe+aM4XXzEpaZI94o7SK287MC
	LYatfLFNGVksITLEJXHkPo83KB3e0Ub3P5wwDzt9bU1EiSUvcdOIxaCw2LTav0nFaNaNy6LudzkM/
	SfwD4AtIEwTRplRPNUl0ZIGgI61/G+iKRPC1brhXgsf4xQ0yVhR7a/ueAh9U5S8G+mGvWAR9VuWuD
	r0a1v/KMKaklPiSC8UQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4WP-00000001ij4-0Bqi;
	Mon, 28 Dec 2026 06:47:53 +0000
Received: from relay.yourmailgateway.de ([188.68.63.174])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4WL-00000001iiP-2gFn;
	Mon, 28 Dec 2026 06:47:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1798438891;
	bh=rCYw+32VduZ2GdgyGPu6JI1bT2/pePob/4O0n1DcP2M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=HPTY0Fw67IKjTmXsBftyQrMKiTMjn5kEYI/+cclfAiOpj5aZriY7JRfKvhypTPeA2
	 /HdXrSPQVnFhEKNNKiu/two3pBND4qtGvZ6q9ftKkBVn6YRuo2uLNUrG87HS4PphYP
	 jL+FkdA/vOnCSB0TUlEQMvZoHf/Unzxt9L2UD62ifMuvAgkratxpS0S7P4ymzbIBi7
	 5v/yz0YaKbv+0QCcl3AJwEOwzopbJ0dZru/9bFRha0Cbf5vgJGytxpbQUhgFebu4LB
	 rgQ/4vgckTv0NJHaX5BTei3xJXgey+ct4ZPwsIvIhrVCRkpKqBSuCum1aMpl8QeD1Z
	 kXqlC+JsetAlQ==
Received: from mors-relay8204.netcup.net (localhost [127.0.0.1])
	by mors-relay8204.netcup.net (Postfix) with ESMTPS id 4jyR7H5mklz92fZ;
	Mon, 28 Dec 2026 06:21:31 +0000 (UTC)
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay8204.netcup.net (Postfix) with ESMTPS id 4jxqWP2rY8zCbKK;
	Sun, 27 Dec 2026 06:36:49 +0000 (UTC)
X-Virus-Scanned: Debian amavis at policy01-mors.netcup.net
X-Spam-Score: -2.901
X-Spam-Level: 
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jxqWM5MFSz8t7v;
	Sun, 27 Dec 2026 07:36:47 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id E3A165F792;
	Sun, 27 Dec 2026 07:36:41 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <7ece0d9e-c442-4d30-9993-133c3c4793df@leemhuis.info>
Date: Sun, 27 Dec 2026 07:36:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Ray Jui <rjui@broadcom.com>,
 Scott Branden <sbranden@broadcom.com>, Eric Anholt <eric@anholt.net>,
 Stefan Wahren <wahrenst@gmx.net>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 regressions@lists.linux.dev
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <ay5oircIf0RCLGqV@monoceros>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179835340274.1798130.18018658172079055531@mxe9fb.netcup.net>
X-Rspamd-Queue-Id: E3A165F792
X-Rspamd-Server: rspamd-worker-8403
X-Rspamd-Action: no action
X-NC-CID: lQSRTacoSGK73AulJgDjeJur480YDH7R1U5mgu+U7bsae74S7xs=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_224750_277524_2DCCECE5 
X-CRM114-Status: GOOD (  17.16  )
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25.12.26 14:06, Uwe Kleine-König wrote:
> On Mon, Aug 10, 2026 at 01:46:34PM +0200, Gregor Herburger wrote:
>> The bcm2712 found on the Raspberry Pi 5 is available in the d Stepping
>> and in a c Stepping. There are two separate dts files. The
>> bcm2712-rpi-5-b.dts for the c Stepping and the bcm2712-d-rpi-5-b.dts for
>> the d Stepping. The d stepping does not set its own compatible/model
>> string but uses "raspberrypi,5-model-b" through its include.
>> [...]
>
> This patch became v7.4-rc1~162^2~19^2~7 = ef76568f5191 ("arm64: dts:
> broadcom: bcm2712-d-rpi-5-b: add compatible"). It was also backported to
> 7.3.x (as v7.3.6~2456 = e5038c8f5007 ("arm64: dts: broadcom:
> bcm2712-d-rpi-5-b: add compatible"))
>
> With the new compatible string my rpi5 fails to boot, the bootrom emits:
> [...]
>
> #regzbot introduced: ef76568f5191
> 
> (Not sure if I'm supposed to also tell regzbot about e5038c8f5007??)
Thx for the report. FWIW, to answer the implicit question: No need to.
Don't have numbers to back this up, but backports from what I see almost
always cause the same problems as the original change does in mainline
(obviously the other way around that's not always the case). The idea is
to make regzbot show that in the UI by default -- and maybe(!) add a
flag for the rare cases where that's not the case.

Ciao, Thorsten



