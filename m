Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5921606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 01:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sYh4+k9E;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=e8Z3OlYX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJj4VMav
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:References:In-Reply-To:To:From:Subject:Cc:
	Message-Id:Date:Content-Type:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=; b=sYh4+k9ErwRnyjCsLrh6iFp2/K
	HNgEc7LkZHsjYTzZccJs64KbPYFn1yIkCj410mhlDKORWb3kGxHPWkmACUU0PxbaI2tVe2iYpA0gB
	IvkmWDKrhaaodz8V6a5+JKVo44Bu+HNcEqTccztodTjzi6Vgf+68ZGjpMCWtecqMnEIlZEMBI0+bc
	ot6YinqgXmDGfYPskfEaYZzkyubla97lC57dLgXLCP6oD+Gp/73pNhT0s15JGpJa/3cpTrHOU2Rmq
	c3Wmk435ERvn8cltwWfHHiNwoq0DHM+CyrBX6c6uVrkyjwAChyM9PPQ70O4IDDsMg69l1m/oyFuGU
	DPBKxihw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXplI-00000002jBi-2Upi;
	Mon, 30 Nov 2026 01:00:56 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXplH-00000002jB6-43VP
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 30 Nov 2026 01:00:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=MIME-Version:Content-Transfer-Encoding
	:References:In-Reply-To:To:From:Subject:Cc:Message-Id:Date:Content-Type:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=; b=e8Z3OlYX77UlANVcTF2qwt3hy0
	fvNeIvmR+G7co4ruq/wvmn7ZtdmEG9soOhNYVsWmNa1YmdrEFHmBlbI/lQuB8ih4N/nZfqjoWhYYc
	V5qTBjUrBpNDm4x2MQ+EyOB/+QjbWhDcHxDSZcBbNlnpqxW/IAIqie7iHLZ6lanWw+H5j3BBizGzK
	m0e+lfXRhm3iQAMd1ISR2MeReqRV7wqAvvx01vC/aO2vL52LIL170tiUS/sf/gm+cr4TTpqH2q2KC
	bcZJ2cEFT20s0yUz7AthN7NSz4ATWJBHUGe8vpvxyZZ9MLPSPPNdTvwYRuZj8iQxNJJvD/hzSDTnF
	Y1T831NA==;
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXplD-00000009Lzh-1W2y
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 01:00:54 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f037bc348dso77613045ad.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 17:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796000448; x=1796605248; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=;
        b=dJj4VMavEzx5DNlzl/PkgLJzKkRsHmaflneLkFBJpaYc/Ils7dU4cOte4+w2OSVEoV
         CEJQALlY6lmbMMV7MndbgnFInvcnBS8JepGzV1bIlf79dlThONWUB6H4EbekmVKt71aL
         ATFtdDhVMf9eo2+TWKK574pZL7IGvpzPSJQHq4P2PGstG01otKfBcvdxviuhJ0FYLzaL
         LrEHjC4ZojB0LPVp7FkUZlDcRGiucpQQNr0OtKVDPv9vchgA907h6a1tzdqMUfaZ3DRq
         AC/tPF98atN0NzXQZS86OaLnQoYix9H6s1DBhz/3Iww3VflOAxoSxBbMp5MrPo5Y5UIc
         DLJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796000448; x=1796605248;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=38cFzPvUMxtA7zizxQN7BCoRdpGhhcuH9gArMlGzi7s=;
        b=pycaWOKWfxKYNU1uIaYtgZ8f2kNA4S2fVi2RLHSU83Yl6JmnP8Uh2Pam1/Ep1zQom/
         OgO23gsCe9+WXvBY6sL9IPUC4nksAdYD6vue2PqhUiY6xF/LeR94VJq9SSW65jcE9k+Q
         ECp6SEMjj9D3RPMupQQ9GoR5eVeGebSuhGUJL8gpMv4l7CUws5Q+OxdKbCB80cKZ3Q7y
         vieNvMyR53/7Sn8B90Nb1DTE/0XQ5MQDS6OeTHyQT7YcX7wQpgeJcvy7Rzjbiy61kDr9
         iSOIktyNZZpzY9oSUWI6Od4DdWnSB9ISp1jnSbiWgF6vmUy62Qyr3ukKRxuDOwhmh2u/
         mxCg==
X-Forwarded-Encrypted: i=1; AL+hErFURMMna0vfwt7j5TwwTTW9S5NNwelHGfohTbEABJ0u1qvV3Ox3nEqcMaRZCQiHXIb01pEKv/DNvMcwy42xh1k6@lists.infradead.org
X-Gm-Message-State: APuU4Z8nsTrbGbHxISEqkuS4Djjv8rhEKnTK4G9Sog4CLRILrOhC5xtY
	ECUkAxWG22ZvWvtDSbBMcM82bky0WT9nnA78LvT8TcChojU9iLXeHRs8
X-Gm-Gg: AZFdTZfMYQz78grCmtg/CRe2Rxkz6Nz8Tqv9EDzeuhIf/hBds0TTEJryXNrJEhP1qmv
	R3n8cl8lVy/4Cxezvf2rM98SjuEeA9SaCjLvMV3aOKqmGAwrRyBHtsmAYBN9BO8CNid/rlYop0q
	SDFJDvVg5SeStv97CJ6eu/TvYZDVFLsnyPa0vT9L0HJbBO6luSOv7j+s4xblShzb6Y0UM7lnq5U
	WP3jED6u5YNJJVDoY53jYOjOodT+AbdegwrpOxr54yoD8uyAVihoehiDCZSKUd6FanMb/fOb4ul
	nzAHYkt4p7s28JrYqyCobnBRjJUuA2bWShNPM0eHZ9XHS9n6WkRVqKK/SnTzEaXoTkFZC1d83Yo
	fu92pIMhaH37hhE/z2oHY3QTnb6b8Pb/Cek5XneTFRPJPsVggwFixglysvgS0PUW9ynONyVCEI3
	xTTyymlCR7vSlExoPpOADmJy6xZ13PLTWJyV20hgbqFOYuEY0Crb1VW/6wE3iY6b6ort4jxiy45
	+t/4bMA6xN4VJtXJn/HKduih9mFMHPfs174Sph410Ny8eeyJhRaKTtxicLWbdcquIuCnSDnqZoU
	D1O9xGYg95lwgOxNVlUCi5JFLb4tZh7SvUd1MzBGNNFg+oorOVrBuG1HyPVr/hFyw7Fl75EflRf
	RKXGePu/OhIA0+H6cDI/iUEpJvxmuwjYYj4c=
X-Received: by 2002:a17:903:1745:b0:2f0:5b55:edf3 with SMTP id d9443c01a7336-2f05b55ee4bmr302842025ad.32.1796000447842;
        Sun, 29 Nov 2026 17:00:47 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1207f1sm155588925ad.64.2026.11.29.17.00.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 17:00:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 01:00:46 +0000
Message-Id: <DN850V177P5S.2F41971NJXQTD@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Richard Cochran" <richardcochran@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, "Nicolas Schichan"
 <nschichan@freebox.fr>, <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3] bpf, arm32: build constants inline instead
 of using a literal pool
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ramin Moussavi" <ramin.moussavi@yacoub.de>, "Russell King"
 <linux@armlinux.org.uk>, "Puranjay Mohan" <puranjay@kernel.org>
In-Reply-To: <20261129232844.2693843-1-ramin.moussavi@yacoub.de>
References: <20261122195600.2573516-1-ramin.moussavi@yacoub.de> <20261129232844.2693843-1-ramin.moussavi@yacoub.de>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_010052_179764_F6B38276 
X-CRM114-Status: UNSURE (   9.56  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 03:28 PM Ramin Moussavi <ramin.moussavi@yacoub.de> wrote:
> Ping.  v3 has been sitting in patchwork since Nov 22 with no reply, and
> it still applies cleanly to bpf-next/master (fcd1857c35eb).

Applied to bpf-next,
but let me ask why do you care about arm32?
You didn't test it on real HW. Only on qemu.
Why bother touching a mostly dead architecture?


