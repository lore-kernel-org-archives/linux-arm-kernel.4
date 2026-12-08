Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAA6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 20:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xm6sNorT;
	dkim=pass (2048-bit key) header.d=deq.rocks header.i=@deq.rocks header.a=rsa-sha256 header.s=securedbylima-20251205 header.b=ewRWVB97
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xlraG0Y6tMQdSt1i8OirTuWDBxnibvPXMVuNTGAFtTA=; b=xm6sNorTWEFtog
	2bVKxlXEOd7oAMPn+C9V2ZDygXozzP8Xi+CJ+SmBsBuFplqdkrOrziTGK7yiSYNSGVmjkBWP1sA5i
	mkKVsDCkrcX9C5ULmDAWdK1AB4Q/lAIJhweHud8PzhAreVPvAnxXx0LZSPWNXcNbaEDXeeFRz/qx2
	U90V57W5WpAruJBE+1IQVbFD+c++QX5uKU844tjK7SLvcqL2k1iBY6mgoFTJqfx0s235liWWaHx2s
	KRvh86ZPUVcdbYQmz/CNlHKcnCdY5hqscQolKO9uHc09rRMAc7OHWxMiayscBmwvZX/ICmAk0ore+
	Y2bpmNoWGdR0TFA6Rbbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1Rs-0000000ADo4-0S17;
	Tue, 08 Dec 2026 20:06:04 +0000
Received: from bulk0.mail-out.lima-city.de ([91.216.248.212])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1Rm-0000000ADn7-43U1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 20:06:00 +0000
Date: Tue, 8 Dec 2026 21:05:52 +0100
X-Lima-ML-UUID: 678ca4f8-6664-4483-8adf-597093c1ead3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=deq.rocks;
	s=securedbylima-20251205; t=1796760356;
	bh=xlraG0Y6tMQdSt1i8OirTuWDBxnibvPXMVuNTGAFtTA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=ewRWVB97ss+4Na4jBDNGOE68FWb92zQrEjymt7qHbawDMT1Fi7fXgx+wE9w5tLcOk
	 Xe4rD7YaQNa+92q7yCbcz6BonHXJJCnBjaFvHRO/kGtq2ewodMEhFijfM3yKQoICzh
	 p5Fq0tkKwBa9VaX4i9sRJ6u5N2HRukVeURRwmhSpqAFLJbiyOQGPB7kqKpWhkS6n0g
	 kTRo2zFhXd50Y5LafLXV+Mro4s6RUzknA7zfn8WCth7UvGSNz8M/n9ThF/LcKjcyLp
	 0C8zNSxmNi7t+SUzJW0P12olWf9bKkWP/xrBXoOATpFFgA9RYa3EeVzGmaxXqctOYs
	 3gkufRULHS1Qw==
From: =?UTF-8?B?QW5kcsOp?= Eikmeyer <dev@deq.rocks>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, Raymond
 Berger <ray.berger@archive.org>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and
 ASPM
Message-ID: <20261208210552.5c93cb2e@kait2en-mbp15-1>
In-Reply-To: <CABBYNZK_8iKesVQ5ZdxYigOKVLiL2yaRq2GeOL+P0n1vwka=kQ@mail.gmail.com>
References: <20261208114537.148960-1-dev@deq.rocks>
	<CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
	<AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks>
	<CABBYNZK_8iKesVQ5ZdxYigOKVLiL2yaRq2GeOL+P0n1vwka=kQ@mail.gmail.com>
Organization: KaiT2en
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_120559_497870_2BD9A388 
X-CRM114-Status: UNSURE (   8.10  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:39:34 -0500
Luiz Augusto von Dentz <luiz.dentz@gmail.com> wrote:

> Also, typically I only agree
> to ignore low-severity issues; you must try to clear everything else
> with Sashiko.

I understand and respect your opinion on this. But at this point I am
out, because that would add around 200-250 lines of code and comments
for actually rather simple fixes. V4 only exists because Raymond's
clanker found something that doesnt happen on my 9,1 but on his 9,1 for
reasons unknown (Omarchy/modified kernel?). Now Sachiko found something
in this possibly unneccessary fix and we are already at v4. I feel a bit
like a ping-pong ball between AIs. What they say may all be correct,
but it isn't the fun it should be. I mean Linus could be my younger
brother.
Oh well...I will leave this to others and touch grass instead.

