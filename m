Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EBB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nQw/+L4S;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=FFPdqxJc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bpMMny1Y96INd4oe3X0HaHcb79yLhbSS4RIBG7Kmfzo=; b=nQw/+L4SXNzz2O
	T+v2HPo3nux8F1KOsrDfKj5rn/YOvipJjbaqwAQ5uNJAhnbH8T9bouFDvB6nH7vevlP7dVy3oup4b
	AmfGJbrQ7BXa7xyRdxfmy6bYCIYYokwG/6yKvjqq0vNrRvMuPXjiwcMLirN+5DPGLA2JmNRzQ8+RT
	uwu4rQVPheQSIjhQqV3f1iRvdzCJ3tN811PpHQmr+to7JEcAv1PaUjq8ex1h2TcN2kyRixySgqN81
	gz1LCpUYC73I1IIQzC69a7C8qQ+7OnJKvS5c+5Rou4I1nQOCbu8T41zgf+Y23OoveaTo6vke5LcmM
	SfYHS3kBbRqOFMmZEUHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaPT-0000000ELP4-32P2;
	Thu, 10 Dec 2026 09:25:55 +0000
Received: from relay.yourmailgateway.de ([188.68.63.166])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaPO-0000000ELMf-2qpn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:25:54 +0000
Received: from mors-relay-8202.netcup.net (localhost [127.0.0.1])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jlS3T1WSBz4VZs;
	Thu, 10 Dec 2026 10:25:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796894709;
	bh=Kgny97FH5fCamUEwdSMvKZuil3II5ri2w6GBJRI9KL4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=FFPdqxJcVOu0F4bmrQS18FzQEb9L0AQ2yVyCTvz5aUnAaKSQ6a1MK9GNAQ8YOtg37
	 B6exPpHCRBLw2HjfoG9wmID+S0HKXpM/CflF+r2KPh3GzgOlZS6erwUfn0uZgVWV+O
	 xFZ4YP0agDx4o6RWQwPVyN5zwwok9NCm+Rraq7jHnr5FHNrizYvIGXlyWiv5dniiWd
	 r7PscCjG/tsq1b9UqzBorEtFma4kQbGkEgNDbCw1JRGVnHgPbwt40LjRdSUi+YDihE
	 CTwvdzL0dszF5zVLzrYRP1WTYjwlklClTlmqwNPD6Px2o3LUJjcod9FHyKZWy+0MAH
	 yEjFY11EXh5vA==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-8202.netcup.net (Postfix) with ESMTPS id 4jlS3T0mZNz4VYQ;
	Thu, 10 Dec 2026 10:25:09 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Score: -2.901
X-Spam-Level: 
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jlS3T15pDz8v1w;
	Thu, 10 Dec 2026 10:25:08 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id EB98C5F9EF;
	Thu, 10 Dec 2026 10:24:57 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <c6316630-b3be-462e-9ac0-293b0be99dcd@leemhuis.info>
Date: Thu, 10 Dec 2026 10:24:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "arm64: enable HAVE_SHARED_GPIOS for all ARM64
 platforms"
To: Bartosz Golaszewski <brgl@kernel.org>, James Clark <jjc@jclark.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>,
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
 <2d4fdbbe-39dd-4a4d-b19a-08b6d8ece81a@leemhuis.info>
 <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <pfnvfic3dxtcldlfmlmiatnutnmwcx2ghydbyxsdrfuiwqokb6@dmcssndl4qau>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-PPP-Message-ID: <179689469861.2079576.11471522050079232197@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: EB98C5F9EF
X-NC-CID: lEx8TIWGGA/sWb7jeEdnBm7VChwQrxNBTiY93eGKtxBNMtG0fQ8=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_012551_088229_CFAB72FB 
X-CRM114-Status: GOOD (  27.18  )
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



On 12/9/26 15:15, Bartosz Golaszewski wrote:
> On Wed, Dec 09, 2026 at 10:10:35AM +0100, Thorsten Leemhuis wrote:
>> On 12/9/26 09:02, James Clark wrote:
>>> On Thu, Dec 03, 2026 at 11:50:30AM +0000, Catalin Marinas wrote:
>>>> I agree. Before this commit, HAVE_SHARED_GPIOS was already selected by
>>>> ARCH_QCOM and ARCH_APPLE, both enabled in the arm64 defconfig (and
>>>> likely in most distro kernels). So I'd expect the BeagleY-AI to hit the
>>>> same problem with a 7.3 defconfig kernel.
>>>
>>> That is true of defconfig, but not of kernels built without ARCH_QCOM
>>> and ARCH_APPLE: a 7.3 kernel built without them boots fine on the
>>> BeagleY-AI, and a 7.4 one does not. For those kernels this is a
>>> regression in 7.4.
>>>
>>> Where the onboard_usb_dev fix [1] stands: Alan acked 1/2 and was OK
>>> with the basic approach; 2/2 does what Johan suggested, dropping
>>> generic_subclass so that the driver's probe can defer before the
>>> device is configured; Sashiko found no issues; I have been running it
>>> for several weeks; and it is in BeagleBoard's 7.4 kernels. But 2/2 has
>>> not been reviewed by a USB developer, and USB is not my area of
>>> expertise.
>>>
>>> Bartosz and Catalin would rather not revert, Arnd has not commented,
>>> and Greg offered, as a fallback, to take the onboard_usb_dev fix for
>>> -final. But nothing is queued yet, neither the revert nor the fix.
>>> Thorsten, could you help get a decision?
>>
>> Please go with the revert at the start of the thread. This afaics is the
>> safest option at this point of the cycle. And I might be mistaken, but
>> I'm pretty sure that it is what Linus would prefer (among other from
>> what is quoted in [1]). And he will be unhappy with all of us if we do
>> not fix this for -rc7 given that we are way past the target time-frame
>> to fix regressions he mentioned on [1].
>>
>> [1]
>> https://www.kernel.org/doc/html/latest/process/handling-regressions.html#on-how-quickly-regressions-should-be-fixed
>>
>> Direct links:
>> https://lore.kernel.org/all/CAHk-=wheQNiW_WtHGO7bKkT7Uib-p+ai2JP9M+z+FYcZ6CAxYA@mail.gmail.com/
>> https://lore.kernel.org/all/CAHk-%3Dwi86AosXs66-yi54%2BmpQjPu0upxB8ZAfG%2BLsMyJmcuMSA@mail.gmail.com/
>>
>> And sure, the real problem is in another subsystem. But the developers
>> there didn't get around yet to review and merge the fix -- an applying
>> it now is likely more dangerous then this revert (or is there a bigger
>> risk?), which just brings us to the established base (which Linus
>> usually prefers afaics[2]).
>>
>> [2]
>> https://www.kernel.org/doc/html/latest/process/handling-regressions.html#on-back-and-forth
>>
>> Ciao, Thorsten
>>
>>> [1] https://lore.kernel.org/all/cover.1794018128.git.jjc@jclark.com/
> 
> If a revert is what happens: can I ask whomever will take care of
> getting the actual fix upstream to Cc me on any discussions and
> preferably include a patch re-reverting the defconfig change in their
> series?

Sure. Can you maybe quickly mention which "defconfig change" you mean
exactly, I looked and was not totally sure which one your meant. Or
James: do you known which one Bart meant exactly? Then it would likely
be good if you could submit a v2 that with a second patch that reverts
said defconfig change for now.

Ciao, Thorten


