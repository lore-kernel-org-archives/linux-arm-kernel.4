Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D23606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jLiAJHlH;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ExhTZRvs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vJv2mhP+++EjOt3YbXQ778yVdbzxWmlMMtymaASUwXk=; b=jLiAJHlH2/kjWv
	xNrfSm3Kza3Cm2WBpUz1Syx45+uu+abHG/skP27BUu8CzEfXMxyKtcBkGfLzQwrXxBNFSgADNsrl/
	rM60trmacN/snGWy5DsAQ0qRJf88spjb2vTjrOjBcPP3M4bhWzqnfHGXGqU9rVmiQwGe2TCC9Ov4H
	Jt91bAtFxwQfwcoBnrui73/PZU/jtwaX5Ns22byKpupWw4qmBBHaFl8N/CZwjMlhx5wI/5B1jwX9X
	Rm47i2gxXW4yGHeonIRlcBEjOZqaahlt5BVL0QRS4pRiM/9a0cBleeESSb+R7yVT71jFZiXd+6Mvd
	ihmzv0z67FA7qv1GIEeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdk5-0000000F8IW-2cS5;
	Thu, 10 Dec 2026 12:59:25 +0000
Received: from out-50.mta0.migadu.com ([2001:41d0:1004:224b::32] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdk2-0000000F8HH-1Nj0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:59:24 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=njziA01SBjSI90ltvLnCdlzMEFk3nDh8Bzy6Wiy7h4g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796907559; v=1; x=1797512359;
 b=ExhTZRvsjUZ4Yz52al8UXccB1fVBP6gs/0Ti42hHRiboioMavN775zd1+oAXMfgF49yeQubx
 KUyKEB0DmIDzZ58tPv7mU7a3UBgNEGxusOU30NP7SlcQ96OGH8gBuP4XZerM+zdwtqv+yKVw/s6
 Cwvh8vF++UW5M5c1OeAgEEVg=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 12d585fc436c0421;
	Thu, 10 Dec 2026 12:59:18 +0000
X-Mizu-Trace-ID: 12d585fc436c0421
X-Migadu-Flow: FLOW_OUT
Message-ID: <3db9f205-0036-4904-8607-ef42dbeab75b@linux.dev>
Date: Thu, 10 Dec 2026 12:59:16 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via
 shared-memory mmap
To: Zxyan Zhu <zxyan0222@gmail.com>,
 Richard Cochran <richardcochran@gmail.com>, Thomas Gleixner
 <tglx@kernel.org>, John Stultz <jstultz@google.com>,
 Jonathan Corbet <corbet@lwn.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Russell King <rmk+kernel@armlinux.org.uk>,
 Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
 Huacai Chen <chenhuacai@kernel.org>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_045922_980024_8D130ED5 
X-CRM114-Status: GOOD (  11.19  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 12:34, Zxyan Zhu wrote:
> Reading a physical PTP hardware clock (PHC) today needs a system call:
> the PTP_SYS_OFFSET_PRECISE ioctl.  For code that timestamps every
> packet, that syscall dominates the cost; on an arm64 board we measure
> ~576 ns per read, ~1.68M reads/s.
> 
> This series adds a generic PTP-core facility that publishes the PHC
> time on a read-only shared page.  A process maps /dev/ptp_mmapN once
> and reads the time with no system call, interpolating the last
> kernel-refreshed counter/time pair via the system counter (cntvct_el0
> on arm64, TSC on x86) under the same seqlock scheme the in-kernel
> vmclock device already uses for virtual clocks.  Measured ~21 ns per
> read, ~47.5M reads/s, i.e. ~27x lower latency.
Why do we have to put this ABI into kernel? Why user-space application
cannot run a thread reading the PTP_SYS_OFFSET_PRECISE ioctl data every
~10ms and full fill the same structure for other threads?

system_device_crosststamp structure already has sys_monoraw field which
is backed by TSC or cntvct_el0 counters, and can be used to extrapolate
PHC value. We have to have strong reason to have another ABI exposed
from kernel.

