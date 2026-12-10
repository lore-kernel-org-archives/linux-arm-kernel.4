Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F57606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 01:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wgGOMB3Q;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=BYLXcndZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QQydr7GsSgxQHiHBWCJynGx8rXIYKfB0oxe/jc/H4Cw=; b=wgGOMB3Qfs2ejd
	csUw6Rla7vrXBGnK1TCyTa7xosUe/Rrs7nCV/eVpfvhtzHj9h+pRkjSdoXROHt5oiJ5Hmwnqx88Ra
	wcc8MrMRVMOAmH/Yh6OoLm7WfOIZn7NacJZjV6TxK6K1M5fBpBpz8hI0Og1UPM96L+Q1I1QasM3LB
	Jy4x7boVU4A5I9HW9A1cmBv0bPcT0TzKePWKYnMbMHC26JniJA5ELdeHAWAra9sRreipnBHC+ofTI
	95LLB0OtOWYso0v7S3tnK/wR2S68m2tV3k7YjfPUGUByWMGVacwbUtrOS001jcck//ALuBwa0DS6J
	p606zLG/s5fRAAUtJKxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbT8R-0000000DeGX-3QUJ;
	Thu, 10 Dec 2026 01:39:51 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbT8P-0000000DeGC-2avQ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 01:39:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796866784;
	bh=QQydr7GsSgxQHiHBWCJynGx8rXIYKfB0oxe/jc/H4Cw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BYLXcndZZXv7WeT1fJP11Xpms/psqBCyRnLSCZg7hIJdVr1OSPW/lUwE/PDFbrkZ3
	 LAvPH3rfj4L/oFCaF9CFrq5D9h9Bv760l7aPl78Yci22sMA3YuNlGr0sLNmTat6N+7
	 RxhltcXXWFhZCZZJ0jkrr0t6XqknXpKR7h9WnPemgxWlRgq1FuCNKGh4PejVQ53z4u
	 EKsXd3G3sg+JuJWcVWcNJthap+GTg10dUdZK+dNKvmoNQbGV78sO8dskbkqHD7s2si
	 9+f92cMSbjES9KKh4GgU/YYb0fnZHaS7mM9MNHQujbQumglT4EybOWtMUHUiW86Mv8
	 0XmkGB00p1PJQ==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 6BDBC6017F;
	Thu, 10 Dec 2026 09:39:42 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Zi-Yu Chen <zychennvt@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, linux-watchdog@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20260804070351.1846165-1-zychennvt@gmail.com>
References: <20260804070351.1846165-1-zychennvt@gmail.com>
Subject: Re: (subset) [PATCH v3 0/3] watchdog: ma35d1: Add support for
 MA35D1 Watchdog
Message-Id: <179686678238.2363143.7633010150326459382.b4-ty@b4>
Date: Thu, 10 Dec 2026 12:09:42 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_173949_900663_CCD3F577 
X-CRM114-Status: UNSURE (   8.04  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 04 Aug 2026 15:03:48 +0800, Zi-Yu Chen wrote:
> This patch series introduces watchdog timer support for the Nuvoton MA35D1
> SoC platform.
> 
> The MA35D1 watchdog timer hardware provides a programmable countdown timer
> capable of triggering a system reset upon timeout expiration or generating
> an interrupt to wake up the system from low-power states.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


