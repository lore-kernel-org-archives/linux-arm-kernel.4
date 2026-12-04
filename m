Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F46F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y3wOTuc6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7YtnEF9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=; b=y3wOTuc61LSz1ay9T6mWo/WV7u
	W/7S8mGuWNuJC71Wu4LB92xJNT/LkVf+LP44OCdwAvUPUHOKZ5d+CTur3cG/3bkYKZyzFvxGzxx3e
	cEJudCok2j+LjtLyOa5CX7RyykKldOo8nijF5rX4JNUbl3eAIH2tbIDotyNW9gB0IRR8EfUemsBsM
	fyBzW+cXzyqYaE65YjYIC+AmggOGo8V6MZuHMj0yiKdPJ7HkAMcsdN6HA9LbyMdO+C0n+wpIrjI8L
	8/7mVYDLctUzRPsafpks5lzDp+YJiFhKfB7kr6HjYrJ+fZOjOL8UzJu4IpppD1YVIorbEmIc1C8qY
	xQBPjDUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRTW-000000009bu-3iOF;
	Fri, 04 Dec 2026 11:29:14 +0000
Received: from mail-oo2-x03.google.com ([2607:f8b0:4864:31::3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRT1-000000009Xo-1AVm
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:29:13 +0000
Received: by mail-oo2-x03.google.com with SMTP id 46e09a7af769-8459f7bc7c0so395358a34.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 03:28:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796383722; cv=none;
        d=google.com; s=arc-20260327;
        b=V3ok5Ccb/2Erg1yd7WCv09ggcf1TvHH3hPFvBaLZxoyC3w0K8Hv0ZDSjYhdsCkbOwv
         i/Shss0qVkXU9OEpe8DE5vQYMBGjdU2k4Lz1hRPEl5ra+gLH04FCKPuHxuhT26Ec65Ff
         K+zoQMsEi441zxSJIDvKiyoNB9qfyf2D8XYg8WAFDKfcoICB2MFTxQ6xLv6uerLa2NBA
         q+PKx0/wTHtqoAwPKZlSAa2BmHOVKib1APb7Bn4FXDvMOvdJ/yr4PQzp7DiI9mtP7DLt
         DXB3rpvFhTTK1c11y65ykvG93p0aPcFsC6/NGnysLy0vXG6NCeq/cQKUlouFg7L14sKN
         afaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
        fh=DOIlmA6WpJqS9ebDURIwNAVwok+397pKyKIGIVka6IQ=;
        b=gQYU/opGrXiHGjxBZ4ueS1dySUdTbesv3wG5ft4jlMC7f7yLp2uqzkgVO/063VPJxl
         Xv7gmYVLexMu3XcE+e7RXvsVYrjfzu7zLV2glqAA3nkJnCiUEWPbbqS8PQ5YnWgZFXwa
         8NTgqSiWpKHCDXOdhYIJ0JY9haF6y37nNR14DBfiomqt+m6p3OfWwlGusChLEIHv4PTG
         jFX5YVDRjxVD/09PYkItq4ldR9j+SNz36T9/gOJPOoPo5ck3AdXPVqFqTlu+fchiIKaM
         vwDU0s/Nc9Or/BV/GzjRoPkRQT9bbccuo8OTNMzQHvJdQ73CFb1p1nOjgnRpgjuQ4c6K
         KgnA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383722; x=1796988522; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
        b=Z7YtnEF9YDo8MMOuToNuxvm18vnehZBOFJweZKBNC13Su0M4mY4n320ud5MUFedvd9
         Oxy/+Xu3GaMgmnDfE2X5CGrynqLTvrYFhE4iSBcKtHXBx7I6Yyjj8FH6jl8ufa0R/RVp
         TRz9mutfmWwu/ZWXd7x9GQ4lbAO6CO1BS24/m/P4rPrWmh07JKwxI7ynhYj+STkVdl2a
         PbgwepZolD7QKuX+2d62PNLDu6PsAa7rKZp8yD6podX5yW6t3UxBRjLN5n7HZtUJqt78
         zeca0QPtu8y9JSr7UAnXw15yKrTSUAG4OQhiRypQRUJ/RHaR8JtVF8wiF2jvFuxPX1rc
         kPEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383722; x=1796988522;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ALgFqi25Hgz787/zeYRf3a/YzF6pjDSR2HLuw1JvNXE=;
        b=yMYOhHmIYIDw36XfpsN2HTolWATD+cAMI0134rpi9+vqho5GxP86v+NSMaNDSziGA5
         6KUUbtTL2cBvGLdHUm1EZ/sbRVxMAUyAlWae5laOvSUJs0pFOM48JvMkhsgBAtjqZ2t/
         Lw+aYXbAiiD+IuQJhn3nLHXsi5LlRRSduGyaX11kvxDh2KLo6KH/nyuABLi+eRbXP3PL
         s3cdwU4O/f8ZWm5wsNT9O7vz2NHkjlWeU+Mxpt8leCWNs9RmiOPpEQ2bzBdx/VB2RiFs
         A0XCMYwglYaADhZXSIR0HZZ/bRFtVQ98uU7MsIWt6VVuYlOFyrVy/9Qq3+FYN2i0S9En
         EZwA==
X-Forwarded-Encrypted: i=1; AL+hErEBiC6JdUxOAi650fTzgW8kwVzJAXAK6ATWlugS6amLV37jcadiM6zUblGh9h8vrVKMMpwY9aPenf8rV3YUFFPH@lists.infradead.org
X-Gm-Message-State: APuU4Z8O2dtwcpWYFvO1NFNAx5EpDEy0FOh+sXHnI+45ygME7murbpqG
	MM/VZQeEEqr/VCteOMMfb9wTYNw/AJ1g5e9SyV5QZ804pBUsMJiWTNYtgkaJukQHU8NVoWzcmqB
	SbWIz+D02OrPDvNjQ+hE3la2TDev0ob8=
X-Gm-Gg: AZFdTZecY5T+tKNEjYtLbA9YuoakgbywrZH1y16PucC+Uf/ewkRTxtZMuzfJ9epzRbh
	W71lT5hfmcsysEoupLFAmPM4uwaNWzu4QxH83yfwFbyyEo5k0gAm1jnusvjKo0QyYGzw47JKagU
	t+u/ETi9uE1M/GjgK4AcwBY9yhrgDPGjdVJ7WCfGR5myxyFxVOcObukUVKztCjSJ2swQGTcCucX
	AkDI3Ec9iXD+xJ01dZpR4f0PRXhgkf7K+S8Pb/kPoCdhZvgKFv/fdQ2jQ917h/ONJgQlJEr1oX9
	DNhS5BWwDByfCXN+lbRTaWjD1sagaAAE1XeOxw1tIabscbjb0rdYgL0PzlUESGrS3CUZD64Rzbh
	fAUM0h/LVHIxrOIol8HTJXBQuHfXpMorV4b1BYTWyhKfB7bX8t2J9vufd4/gKh43a9tW5I3a6HW
	gNKXwfHi6uvgO5tUQKY2wPZ3sqLQZkMrKv7qUsFNzQMplX+l4u4DCi
X-Received: by 2002:a05:6820:1518:b0:716:c04a:4771 with SMTP id
 006d021491bc7-71bf203da86mr1309812eaf.24.1796383722131; Fri, 04 Dec 2026
 03:28:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120103753.56194-1-dennylin0707@gmail.com>
In-Reply-To: <20261120103753.56194-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 03:28:31 -0800
X-Gm-Features: Aa3M54qByUkK8aVzy65aOgiTj4w54IU5tZ2Q0fSKf4emd4w-yMY7gjZIF8OJqV0
Message-ID: <CAGEkeHfzmbaS8MHt3gc-f2VLnxStYLZwvan_q5onWJCgYVGHVA@mail.gmail.com>
Subject: Re: [PATCH v2] dmaengine: qcom: hidma: avoid world-writable channel
 sysfs files
To: okaya@kernel.org, vkoul@kernel.org
Cc: Frank.Li@kernel.org, andy.shevchenko@gmail.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Frank Li <Frank.Li@nxp.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_032844_102767_56830535 
X-CRM114-Status: UNSURE (   8.54  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 2:37 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> hidma_mgmt_init_sys() creates the per-channel priority and weight
> attributes with S_IRUGO | S_IWUGO, so any local user can write them.
> A write stores the new value and calls hidma_mgmt_setup(), which
> programs it into the channel's QoS register.

Vinod, gentle ping. This has Frank's Reviewed-by, and it still applies
cleanly to dmaengine next. Could this be picked up?

Thanks,
Hungyu

