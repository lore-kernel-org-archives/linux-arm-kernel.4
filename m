Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F746606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l9t4oRVv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=A2Ck3CFh;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=OZ8n5jgZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b7queJRpajzC9mV1cJ/rAnm0vkpMarVkCSYc4BH5law=; b=l9t4oRVv26/OO7
	1qLQrGQ4l9/awunf4qPSFi3NpFrIr06R9Laoy39Gw4c66sTlBd4091+9+u96xU4RTRAG1Qdq8oSEc
	LSH1qu16xdG5ON4GSbqQ2fE9CFPspEAuZyDCFzlDakseVAnF+dDUwE4bYG7GrL69MNY0lydRg8z6d
	UkHwhUTPXShRksNBAvF2OgPA3KxnqnRLm7DaTTAKISqKhbmE5dEY8mwa8JZWVTMaEbsSTE4iM1hHG
	Bor+vjhlR9SZ1VicpGj8ZFbC6frsslO2/zJ3WoFA28jM9tBaXT0mMZ5nPKwvariYIwFTU4bZcwlNL
	a1pc0zMeJIJp3kd2Zryw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDjr-0000000BKyd-11K7;
	Wed, 09 Dec 2026 09:13:27 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDhb-0000000BKmt-1lJo
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 09 Dec 2026 09:11:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=b7queJRpajzC9mV1cJ/rAnm0vkpMarVkCSYc4BH5law=; b=A2Ck3CFhDrrCvSGMUN+i3CiIjV
	jswIJsXt5/drSBfk8hDofBOWPsRXOPEgFXLKjNuVwuHETc3nJm3rr6HyE8jZavjxF1EVJoOfcEaYJ
	HNQ1+XHTS0uGPAw9P6LDBM/ObNPBRQzotiV5oKfZRfQ1NFQxulxrOdfWZEEc/37jdVO7k5apH8gxn
	X68tJ+kburIU9MkXg38oxpTl6csiULfGMGGHdDmqPddOoc61eFez9NtCdE5V4n8hsr0plQu8grkIE
	anlOLFco4We1CoTvZ+ELmheFFLRIOqdtZ9Kq4cGS0+6GKSh99t/KWolHWzsaYBwyCRKOwRSyiRDyS
	Q9AY1LCw==;
Received: from relay.yourmailgateway.de ([188.68.63.166])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDhX-00000000XWu-1y16
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:11:05 +0000
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jkqnL6QGMz4GPC;
	Wed,  9 Dec 2026 10:10:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796807446;
	bh=36MiG8G4T6iB1cXnIyq74kPlJJJorc767CQLLvNPhBM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=OZ8n5jgZ6GbfSGOoTlUnS/2yC7W/v+JGSOE//ORb45//IxzWkCyQy2NZ/gZWzwErO
	 eLhPt4iM9204/CkAoaILp6WnxjQwYNq1Pg4qc3rHDK32rKbDKPn/x2N2RItaWDI76V
	 9Rhy42CvVRtG9T5oT83ESEeXTfevFjU1GewLyKLMYrTdjgXAJyDkTV1bAYR45uEGeY
	 b33qSXAYoQqm1kN7jlxxVrZyfVFmiuR7KtIqerESEPFHd6f0NCW2rTUyFcWAnsELkq
	 NNrIDJPvjC/0oVTVhnhhYAkAIgKSld2p1uakRq4y5Jgr/BLOohrV4IKkeDaATDaiTq
	 mFg28AEz6TBAA==
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jkqnL0qpNz4G0N;
	Wed,  9 Dec 2026 10:10:46 +0100 (CET)
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4jkqnL4ncmz8svH;
	Wed,  9 Dec 2026 10:10:46 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 396FD5F790;
	Wed,  9 Dec 2026 10:10:37 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info>
Date: Wed, 9 Dec 2026 10:10:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
To: Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>,
 Bartosz Golaszewski <brgl@kernel.org>, Will Deacon <will@kernel.org>
Cc: James Clark <jjc@jclark.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Linus Walleij <linusw@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Mark Rutland <mark.rutland@arm.com>, Matthias Kaehlcke <mka@chromium.org>,
 Robert Nelson <robertcnelson@gmail.com>, soc@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev
References: <20261202103853.3885406-1-jjc@jclark.com>
 <rn5onpjymzbdzemuxa6qd7jbm4kpm5stpqv6z3mtozizavmmqu@nibvjcnwtu7h>
 <axFXhmo9SIPVT_F0@arm.com> <20261209080241.628879-1-jjc@jclark.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <20261209080241.628879-1-jjc@jclark.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179680743806.1903859.2887951350891703803@mxe9fb.netcup.net>
X-NC-CID: gULMRBwsC90WwEA5lkjiKxoDgpZC2H55KTx/cPOYNO3A89kp8gw=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_091103_607475_776039A3 
X-CRM114-Status: GOOD (  24.85  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 09:02, James Clark wrote:
> On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
>> I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
>> ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
>> likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
>> same problem with a 7.3 defconfig kernel.
> 
> That is true of defconfig, but not of kernels built without ARCH_QCOM
> and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
> BeagleY-AI, and a 7.4 one does not. For those kernels this is a
> regression in 7.4.
> 
> Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
> with the basic approach; 2/2 does what Johan suggested, dropping
> generic_subclass so that the driver's probe can defer before the
> device is configured; Sashiko found no issues; I have been running it
> for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
> not been reviewed by a USB developer, and USB is not my area of
> expertise.
> 
> Bartosz and Catalin would rather not revert, Arnd has not commented,
> and Greg offered, as a fallback, to take the onboard_usb_dev fix for
> -final. But nothing is queued yet, neither the revert nor the fix.
> Thorsten, could you help get a decision?

Please go with the revert at the start of the thread. This afaics is the
safest option at this point of the cycle. And I might be mistaken, but
I'm pretty sure that it is what Linus would prefer (among other from
what is quoted in [1]). And he will be unhappy with all of us if we do
not fix this for -rc7 given that we are way past the target time-frame
to fix regressions he mentioned on [1].

[1]
https://www.kernel.org/doc/html/latest/process/handling-regressions.html#on-how-quickly-regressions-should-be-fixed

Direct links:
https://lore.kernel.org/all/CAHk-=wheQNiW_WtHGO7bKkT7Uib-p+ai2JP9M+z+FYcZ6CAxYA@mail.gmail.com/
https://lore.kernel.org/all/CAHk-%3Dwi86AosXs66-yi54%2BmpQjPu0upxB8ZAfG%2BLsMyJmcuMSA@mail.gmail.com/

And sure, the real problem is in another subsystem. But the developers
there didn't get around yet to review and merge the fix -- an applying
it now is likely more dangerous then this revert (or is there a bigger
risk?), which just brings us to the established base (which Linus
usually prefers afaics[2]).

[2]
https://www.kernel.org/doc/html/latest/process/handling-regressions.html#on-back-and-forth

Ciao, Thorsten

> [1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/

