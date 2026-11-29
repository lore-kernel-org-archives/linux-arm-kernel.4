Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F97606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 06:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GvgIXeEI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sfHKNCgj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jpn3f5bbDnAPLTEa+VaxCV2dcEWXJm9UYuR+mngwnRs=; b=GvgIXeEIFv/XyG
	Tccxz5fwSQNiCKAVvCiJNbuVex0I5yi0r0T8Lj0aGmZ04+76l4EhEZSrGGnzQQT6NpvrUMEpETMqv
	/uQnmW12bNmOvomHS7zXqvnFwadP1OkHvFnX7kh08zzpvSYr2IdVELRB0EGpx3ueWazIN9Osxr3dG
	mgGfXE/5Hl4lSlJ9CeuXt3Jmyh4dT6eY87IM5LhQTNo2kUUlHG0I71dOSMpIlNlCJtnBjN7W0bqJC
	t0qVMcLduRB5l7FfUpzuBQCxDS6Ao6ENuMVeLvLdYxuPhiYTxI+HT5nxu5fbBolw24oDpckxelO+/
	VeCuxmS7Qzc8uMYBIkzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXYC7-00000001c7z-1QZj;
	Sun, 29 Nov 2026 06:15:27 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXYC3-00000001c7f-4B2w
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 06:15:25 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso4077140a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 22:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795932921; x=1796537721; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jpn3f5bbDnAPLTEa+VaxCV2dcEWXJm9UYuR+mngwnRs=;
        b=sfHKNCgjxPFzvG9xTsW51bTMneoACJpAekJjwwcOO1s/1FdFwEF5nSeKT0x0LOvQ0q
         3hFLe42lqNx0QWc2t9Zmk5kyCYorHZj5b+EPV+skl1ry6ACkRHXM4dRg1DQ/t1/ilROz
         DSM/CR/xVgq9b4gt7AOENadvWUcdLr/4feVCrs7BNEeGky6dQ65Y8Zb2aUn6Fj2+mfjZ
         u5uKEa7kiNrC00JPW9ktERAPAM3i5O2wQb/8Q0LPXZplyaQH5HxvUCQKBFaMyAFPp/Ec
         fj7Ns37Q0GyfCl5XKNvj422+LxzH9QuPc26K7XELdPUcRrb+GWR/tnz6SxJ53XQr6YIl
         jwBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795932921; x=1796537721;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jpn3f5bbDnAPLTEa+VaxCV2dcEWXJm9UYuR+mngwnRs=;
        b=NDIvY1ynGIJgpDF6BE/gluCDU492emYLmdX+XrCUetQhgeTaV1adUwW0snzNPiqL+7
         o4N43DL0PVvvp8lltcG+b3fZn/qkhefqwdoeLut/4GzK+/jBmXfHx36VsYN0hhNJ6zAX
         9u9ZCazDsJvuKlWZzOp03ri5H9SO1UKHiKZsVrDk7sYBGwTsuj7+Tq7uE20NPqe0tDvF
         y1sxLCVYyFsa2mLgGOasSHRTUl2hlLKaTdDfJxCRRg707ZPx2kbT9SRkWkhFVTxdhZOu
         G8S2fx5eVTqCmKzKlL2oTuFqWLa6tXjnM0aEP3YKlqXO+shEbSVToTtULRCAqqcFF1cw
         cDEA==
X-Forwarded-Encrypted: i=1; AL+hErGNZzdbGh9+s8SwheTiansGxehwIrnouK0j5F6jo7uMNJTRzDs6RkFK42vhxIVDMyBIbbELs+jDZ6GId2klFmpt@lists.infradead.org
X-Gm-Message-State: APuU4Z/AHq2oXDxpDs0kVLr1m3bA6OqdrG5EUcwIUgNm4mEpfSyvmDoM
	aC/EgV/N5ZnznBnVNU+obvTR2B06VQCirQT3F60c+SKJdHT9l8SmH8rD
X-Gm-Gg: AZFdTZfdDJLOrRQK1+fat5ZZwJB/lJqi8HuqMJ+xsF7QmOjssWs8qyqn/JoOyXPW90s
	DFomWRPihAHyDVQLXuzFR7NyE1RWVzi/YskfKp5ASoBDUf4Ti+y9qRNQDaB5B7XKHBUDI3zJJ5Q
	qVpspW8i0aMLDLjZuZfEgmdrjIw1nQ0o+eMLqv35VuNwsJjb5rQpAzBdZnYmgAhgVqqD6bJSbxE
	UV9erzG9de1BJusTNLIML5IMyfuuklV20Bl02+3nJa3ZMKXJODlsZxetUSc3q7ncSMeoaAg6DMy
	9zGb5qoiKr5dFnaPcd8cNaHedSfB3gJqyqum0aCviYiQH1zBrjeTVoHum28mbgoBTIrOBnezby/
	KDiI14iIRRzwdUtxU6GEcaT9D4eWA8uZSxJAephQYUkd7ZkHDXh0Jn/BRf0OyOnaxWcubrmxUmJ
	TQrF5xReGyPWG7iceg+0FzzfBpMtFU2XaWjUVvJIyUs0+u8u6ZPxjkW30RWG0lFHm3VU0Ud+k8z
	BVxHRtx4NIPthTqlCi/y7MLYW0OMXnlNcXWYrsDra4yZM80hlPqWunBU5iJe+P/hidqZdYHQUx2
	3uzRDnyfkSrQpf22q4HFEAknS+g42GofhkZBX5y/fd80cdtKDNxA8yCcLmJSWIUHvInvOiiWeWk
	+a9B+47kXHSi9oTQMKC2vQw==
X-Received: by 2002:a05:6402:210d:b0:6ac:c1fc:8a98 with SMTP id 4fb4d7f45d1cf-6ba37ec77e3mr23335254a12.42.1795932921234;
        Sat, 28 Nov 2026 22:15:21 -0800 (PST)
Received: from nixos-macbook (20-144-89-188.ftth.glasoperator.nl. [188.89.144.20])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fa8basm13323361a12.20.2026.11.28.22.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:15:20 -0800 (PST)
Date: Sun, 29 Nov 2026 07:15:16 +0100
From: Jacob Procee <sn125164@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>,
 Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, Neal Gompa
 <neal@gompa.dev>, Martin =?UTF-8?B?UG92acWhZXI=?= <povik+lin@cutebit.org>,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, Frank Li
 <Frank.Li@nxp.com>
Subject: Re: [PATCH v2] dmaengine: apple-admac: Fix position one period
 ahead at period boundary
Message-ID: <20261129071516.0a3c7bc2@nixos-macbook>
In-Reply-To: <20261030073909.21966-1-sn125164@gmail.com>
References: <20261030073909.21966-1-sn125164@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_221524_097533_4D61CF7A 
X-CRM114-Status: UNSURE (   9.07  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vinod,

On Fri, 30 Oct 2026 08:39:09 +0100
Jacob Procee <sn125164@gmail.com> wrote:
> Speaker playback on a MacBook Pro 14" (M1 Pro, J314s) underruns at
> irregular intervals, audible as a tick: 8 times in 3.7 hours of
> playback. Where an underrun was caught (4 of 8), the ALSA hw_ptr had
> jumped by one buffer size while about 70 ms of audio was still queued,
> and a kernel trace showed the DMA position stepping back by exactly
> one period at each of the 6 underruns it covered.

v2 carries Frank's Reviewed-by and Martin's Acked-by from v1. Can this
patch go through fixes in 7.4 and is anything else needed from me?

Cheers,
Jacob

