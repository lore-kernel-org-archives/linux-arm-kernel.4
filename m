Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5D9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 23:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bBqCv4T6;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=qJX4GgGv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=; b=bBqCv4T6usK1tj
	oe9RV0cfTpi4AuMHDiS8O2cmz+kIQFVfFGGHSapPTmXqKOBWXi9W7b3BGlXvCSDmKW8p5xPpsUKCb
	SW9cxLTu2OKnUmD7FCRHY7IU+bey5dv84IckPTRz0sENADIy0TUgMGQQMN4FJpFJqyihMXVQAqKZs
	obXzJ89cp6TWlYQXRevMFiCtuE9ByYrt8JyKOpFsm4mtfOjfQtyEbPZxvvAvOQTr/MpJZlcTD4vUf
	WAA5o0R6foS8HD6rt45fuY32H9NokGXcmybtCeBurA02yaKORSqQRheuQAApr+ciYmBDcvOsDKBuN
	4q+aF7JqTgSbWyljVRIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWDP-00000003j2i-2WJ8;
	Sat, 12 Dec 2026 23:09:19 +0000
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWDM-00000003j1p-3TM7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 23:09:18 +0000
Received: by mail-yx1-xb12f.google.com with SMTP id 956f58d0204a3-67da564d9f2so2773930d50.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 15:09:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797116955; cv=none;
        d=google.com; s=arc-20260327;
        b=nKA3bIF/U4GUjGHepu8xbX1/9M6EcKIvAD5Xp/cT3LA5M5UGLU6pl03Ptj6+wlQ6hx
         yx6WpdeJ4a5DhvFxAU3PGJdbJMmO8OVfHapPaB7/wwXmdZbuXesZupVW402EBKEOQ+3c
         yE6mrs+8MEzLDQaYUos2eROjrX1py7EdbimDaqdbxWDMxEZhovNYs2LF2uC0O3v90eGN
         imfb7dUrDVJy1pwhxkmxu0Nqpgh4jT7cEeztC83eQE/bjnL6KJQWiq6VB3rLHXH/E7ez
         CWTG97SmSASSNhFnaoLzjJNRzTs7awB4OHrTr3AApVfgTHs9zHKvcVGlA34eEr6v7WMa
         oQmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
        fh=cCPg5hml4/ujTNCyoPOTqlR65buLSixkBAAanUr55eU=;
        b=Tr46T24Helf5rh0Pdo0CuVYDU0d6+/TDra9ffMlq/9u3f8aYwH024efMbGWlMnDxLb
         ew84pN2VWkJhfNg6eGukYzEArl2+JBskeHdu4wKLAb+kLqKBlum0dmdHNlmw1w/DoYuS
         5jUxJqsL5Un0mlHmJrC/wIZTwgTgP1bbC+MjlZZkKR4cNvZMsAa6CFbMT32LaGZpkH5v
         Q+nuJyalN0Qfm8KSS+h6zKLIWFdDdzHIP9kEN+1ehCN79aY+fCCHszsLuCnQwi2YXgsr
         MaBjlxBQRZV/0VUfE9B4Q7KojLw7mN7i+keQ71F4wK0sxPI+h8O/VZXCjZikTmC7U2bW
         7X5g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797116955; x=1797721755; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
        b=qJX4GgGv1n8EquO4a71GS2U/5ci+FJbgtKw+CearrEy3z7EZGaBJ02/t9wGL7jQmvh
         SFH+Kj87+eSZzI3KnjeF9ej1o7Waux8XzYYEUJpFnW1csjsAvJ1ny67p9Zp2TAl7kvjm
         tTstYKdNrVBhBRtedPLGIrTLU8RpOHfd2kA1mlop85FaViZwnvMYhvKVHtCjy4ZimS6T
         sGMNITMHuwrpJCNO1Wl8zxH8wm4murk3fgtJkXp5ZFctSMHax39leAPRZCcKcNjfT7SX
         Lf1oJ8f+Uj4JJaVIuzk+ZXy/3L/7oTiunl3nkl6oxdK8vxvO5maVsgZi7nESP637So1o
         M5Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797116955; x=1797721755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
        b=cCUh8UrNLPIyHRkzRRe2vh5oYwAJx6usa6t56avir9d1MkxIjt3sWw7/u9he8q/rgL
         tDVpKMYkeeWSiua8g+QAF86nCi/XxQvHVftHl33RC3IEr4HfiSgqMFb42/do4JIgwGkc
         f81VHFENUEvHhrKVinzjtYT1buCcxE4ZVsOSLc93adlvnca2a4V1UjMnuOlhWMib+rfP
         d9r2yvuXvoV4PP6xxwX+QIIzYW4dsohj9oxVF25EJUeQzEpf6irSSYDMVIqCAZOMKgVZ
         tu6lqDAmUOEooAKOXonypvX0hVnkV7MoGjoJlzLIj0MRZG4aQ2j2eBWXaJCIQ/lwZB5/
         fIiw==
X-Forwarded-Encrypted: i=1; AL+hErH64z9ikSEfkkGTG3K59lgc8X03PZDrNPwybYnW+H9mAW3GAcS+064CdRoMeLviLpzDVgunCvYO2z6LAUtey/TX@lists.infradead.org
X-Gm-Message-State: AB4q+uGLjXXXnixsVQn+VdfIUzy1L9KhEJCIpv/U/eRYSV5HDVprCAGi
	qlFFhojDnDVjZaKYNiaijs1UecVNjJUR9LZX3L1LJOYNg5YtEP+QvuwBuBTtgDXVfQm8Qiq+Fux
	6BXRe7iqbqG7qRnYaByXZ6FrlR8/XmGI=
X-Gm-Gg: AZFdTZf88eXEldFdRt7BMbtyOrDBLbkrlOynfjbdx6330DJhRmmqCWgf/L31EGqyhMr
	fwZ0mUO8AB2qy4n9/OTe3lb1qfrpgCqxuPvmGGjvaRp5NmaCGUgxAb64z89y0BXyEm2aC1IeDUO
	zyAxpCKUhyBsdEUEe3RN/fGcDWZvPc04XjERQlWWZyijPjrP4LqtW7O1P+dYoB6FF+6KQAGPaRo
	8xn9Gzgh9nuA15Smakd1LeGRHWqe9pGYuQTduq0ty/5Z+5KtB227RRw5gvQlSZPtSU6mpszU/Am
	FguuBM64sgM9fiYCnuTzuv8Vk4rTGvl4AeJmfsT8sk4fHIF/lGCadAci9e1bPFNw1E2qVvlcnNC
	SHDyAKxfa+/7aoFk7kI9QX2sLTpUZoy29vE+v84EucK7EfwBlJcaemTrluUPKCUBllGuSiw==
X-Received: by 2002:a05:690e:4799:20b0:680:4421:864a with SMTP id
 956f58d0204a3-68067e3df73mr391635d50.70.1797116955105; Sat, 12 Dec 2026
 15:09:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209161130.Qz2Vnt0p@linutronix.de> <20261210070207.367475-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261210070207.367475-1-shanshanzhang711@gmail.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:09:04 +0100
X-Gm-Features: Aa3M54ojGu8Ax0SRqZLqJ7RsqylMOSZVjjJIFTFt6C2f_xTEzI0GGAtoOZ1E23M
Message-ID: <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Xin Yin <yinxin_1989@aliyun.com>, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_150916_901015_7B102E0B 
X-CRM114-Status: GOOD (  12.11  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 8:02=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:
>
> The IRQ is requested with a primary handler and a threaded handler.
> The primary handler reads the ICTL and ISTA registers through regmap
> from hardirq context. The regmap uses spinlock_t by default, which
> sleeps under PREEMPT_RT.
>
> The IRQ is not shared, and IRQF_ONESHOT masks the interrupt while the
> threaded handler runs, so a separate primary handler has no advantage.
> Move the status decoding into the threaded handler and request only
> the threaded handler. This avoids regmap access from hardirq context.
>
> Keep use_raw_spinlock for the regmap; it is not harmful and keeps the
> MMIO accesses atomic-safe.
Before this patch .use_raw_spinlock was false.
What the patch is doing: setting it to true - it's definitely not keeping i=
t.
Please come up with a better explanation or drop the .use_raw_spinlock chan=
ge.

