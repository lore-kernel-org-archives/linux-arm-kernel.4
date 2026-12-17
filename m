Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8AD606A336
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 14:05:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mNZbcYxr;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SiEbTn8p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=17/lPIggzNpQSw1orVFK20OJfq1hRxby7pjquEoGmi8=; b=mNZbcYxrtvlh+44aZ5YFaEedVN
	aXN2YaLwgYKpWjUtM8AaEbv2Fa0ihsJ4dCDP4cd0pfUiFTpefNfWMN+tQKHnToUag94ZHNB9/mE+z
	OGSeoaUEjRTy684LFIlH/gC8vDsucqM5rIqa+bPVTOQEyMG2GxIBE14wb9sYYG4GdvbCZC+01joF0
	TDFhqDMfbFh1X09/ko1N9iFQ/rQhhma9g6szg9pKsGMlv5ZhlMRvURItKbzLaGGN8KAxfauWeO304
	KYEMxcyxjOEXGIySVTjKwCp8PiAmlctt5u1I6smQVj7eNiQfFpYvm5+JQw31LdIpBDggBC2wh5sCU
	12mo9Xrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeC6c-0000000GzGX-1WkW;
	Thu, 17 Dec 2026 14:05:14 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeC6X-0000000GzAJ-2BX9
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 14:05:11 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2336CC072A5
	for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:05:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 77D30604ED;
	Thu, 17 Dec 2026 14:05:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A686E103C1126;
	Thu, 17 Dec 2026 15:05:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797516305; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=17/lPIggzNpQSw1orVFK20OJfq1hRxby7pjquEoGmi8=;
	b=SiEbTn8pp656RsdHYDo5qpIGHrTU8vttyLwqOYkZd6n3qP7N5Ubp+6bnDdqdM4WQ1FllCz
	bXcl05rL4j8qvkaId3yQ5baMmORvgdQEHoQvZ7L2Biawkmou4SirVWMDTUGEVgfoSd1mol
	2Jd6Ya7uTp2SXW+EmwRLO2tFU9KwBIyqH1M+ZpGQcsjirsZdiWAT2Co0E/qMEowYOvNhiZ
	QKDF3FESmsT8N/zJP0d6kNYSa37WBRb/YMsUhZ35NuGWmBKmFIHetUgYuHsufpvk4B5sJL
	fUCxvZeOiRWMWMtaoqqnjEKpftkCQHgiKvTQFf7l9Szu6RWjomLJLOEXCG52TA==
Date: Thu, 17 Dec 2026 15:05:02 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Krystian Kaniewski <krystian.kaniewski@canonical.com>
Cc: Michal Simek <michal.simek@amd.com>, Harini T <harini.t@amd.com>,
	Tomas Melin <tomas.melin@vaisala.com>, linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rtc: zynqmp: reprogram an implausible calibration at
 probe
Message-ID: <20261217140502e89a3e11@mail.local>
References: <20261217115204.3539127-1-krystian.kaniewski@canonical.com>
 <2026121713091867da8df0@mail.local>
 <20261217133733.3580666-1-krystian.kaniewski@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217133733.3580666-1-krystian.kaniewski@canonical.com>
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_060510_010539_5A1A9F2E 
X-CRM114-Status: GOOD (  20.96  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 14:37:30+0100, Krystian Kaniewski wrote:
> On Thu, Dec 17, 2026 at 02:09:18PM +0100, Alexandre Belloni wrote:
> > And so the question becomes: why aren't you setting the proper
> > calibration from userspace instead of encoding policy in the kernel?
> > You are going to have to set the time anyway.
> 
> The driver already does this at probe: if the register reads 0, it
> writes the value from the rtc clock or the calibration property. Before
> 07dcc6f9c762 it always wrote it. My patch doesn't add anything new, it
> just fixes the check, because on this board the register isn't 0 after
> a power loss.

Yes and I was against having this check in the kernel in the first place
because this is userspace policy.

> 
> Setting the time doesn't fix the calibration. set_time doesn't write
> it, and nothing in userspace I know of (timesyncd, chrony, hwclock)
> touches the offset. So the RTC keeps running at half speed even after
> the time is set, and loses about 30 s per minute until the next sync.
> 
> To fix it from userspace, every distro would need a board-specific
> script that checks the offset and writes 0 if it looks wrong. That's
> the same check, just in a worse place.
> 

My answer there is just fix userspace so it actually sets the offset
properly. There is nothing board specific here which was a very
important part of the userspace interface design.. Chrony even gives you
the correct value to put in the file so a very simple shell script is
enough.

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

