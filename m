Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2882606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AM226PrR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LZrP2vGGw/9DEnj3SW9/C9t1GZOn1XGqYUidxUbVzGM=; b=AM226PrR9/sD/7
	AIwxZfeRdhvYDojU/+wEVz/IxttwFLhXzCH1RpcmlYDPi5+2Z2kJdq1+hRYU+3BY1ate4FXHUxkyf
	DA/tKhVrXNWUoCDYu10V3OwI9bys7mCum1nr4NYDBlytN4BKn5Us840/y2aIgoKBrEabzfDKq/J12
	jaArLWOQWNwhbd1tzo6Pbn+G5Uy4yQw2R5JHGQ4JhpZPePtYlw9A5EDFxqqGyZnZG4Dx8CiBJ9y2g
	tK9c4fhdFCDMs4HcCAkgF6Pc06HwA81CVrXBJ8258bzPP0cahpHygz3TVYOEgpRLrIsEyq1bT4KXC
	zEcE/JCkjFlnw5dVapJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnuf-0000000Gt9W-1BBQ;
	Thu, 10 Dec 2026 23:51:01 +0000
Received: from mail-oo1-f53.google.com ([209.85.161.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnuc-0000000Gt6b-3kX3
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:51:00 +0000
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71aea92f666so265484eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:50:58 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946657; x=1797551457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LZrP2vGGw/9DEnj3SW9/C9t1GZOn1XGqYUidxUbVzGM=;
        b=TwTpD8B6pjEWfPfJSPICzKM/VUQMsDKlj3kXRJReBuYC+frc0AMfY/XXYA0oMW3X/X
         lW9jAER/DhZOlnIPnTPcqYtdEkTRYpb8fpd+5mYXcfOvXPoMW5bErDBfBQ6hPpCyPlqR
         NErqC2O61eSBd2wz/4j5GHd9VkbWubE6U4JimRxPPot+WSbRxlZ82t9pw+VKIVAiG3q9
         R926OAFIo2wCFbCM4xbXLbismtK1gm+GuuGJp2Dk0Dchp9tXgzQ3w5k2ZicneUEvym2l
         q4QQpM85DJq25Y9QdEpPWen5aj8YoPWqJsdFbiGz6/oRmnPeuc27scXpqIdDIYGeAerX
         W5Hg==
X-Forwarded-Encrypted: i=1; AL+hErHn17WBdxwDuk1BaXNmCcYCz/Bk7GQS4tkid0Wx8833FJkMLH5AjknqjpcdF2/ipRwkr2TLJ6TNK7mq+g732gH9@lists.infradead.org
X-Gm-Message-State: APuU4Z/XH6SAGpqBG41XW4FPrPC+KIb3m46OK7CjuhqdBn+6SgQuVMhE
	zhPEJ84k9JONcwARpG3YuPiBZBdN4IqCH+nn0uRQatLJ6r/d1opmwuhiozgFyvbGIA==
X-Gm-Gg: AZFdTZemMVBxNl1nCGUz5Qh2IDtuS67TxD/lQV6Dl6FNdNNPdD+8qHdPGyWegLrZCxe
	nkdstaE+PrhruQmeacfqfZCqq/3rXkE8V65c9OblOWKCygJgZPPjbArZ9uc5hiM89lK72KfcYkc
	u/1/MHo5fhAf7IK9u55dxUalD7JS01oRG07pPnY1/vn5XbETXuHRsahO4trF2UU2q/2v6gHSChW
	fQhSQ1QfPzT+c93vXNEe0pa8ymWDfpUGx5WjT/oVhkWPuCe93tYN6zPcALG8iYEiXjKP9LKBj5G
	Soxfu6QDEih6+OX7KBO31ty1MGmYQPVx0DEEJlGWMb6V7519j5MWWfMmLgArtX2h5eVHzjitumI
	AdDSy4u20RwRU1glfkYUw/0OoblU+rXUIqQjNDVSS4Z1e49aie2aodwOijjW3H5fOvaS63Sa2fu
	BdqzR//Cq7zClT1QO3afi0V+el/jmmsBurfaG0jb6HUhQi9c95+x0pvx8CcKJBIzyzAHACJBFyq
	qfVfeQEv0EYhR3jfgNwPXhJiFYrcGJbDGUjFl97YZqYoCyIPid8MfTR3Da+eSDCSLeGP/u8u2Oz
	sEdfsH0NmafIZpuDwFbUSmz9Mh/H14FDWwm5BV4kP/Tk3eSAirfYdCFVCC1iF7UJkFXX8IuuCQO
	fhQf8H2LmYeOFQlZf/n3CR2dC
X-Received: by 2002:a05:6820:308c:b0:70d:d3a7:24bd with SMTP id 006d021491bc7-71c4cf3ef33mr562039eaf.49.1796946657304;
        Thu, 10 Dec 2026 15:50:57 -0800 (PST)
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com. [209.85.210.43])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d5ff378sm435402eaf.10.2026.12.10.15.50.57
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:57 -0800 (PST)
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86428dfb8a9so277553a34.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:50:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEkS5kznSNMguc80eYOBgvvCHY8lSNFxF8gyRN0cQroQSpWryYxDuiBpmTx2u09uzN8cGh1hwALRXMCdsGLg9tR@lists.infradead.org
X-Received: by 2002:a05:6830:348a:b0:864:3d56:9f46 with SMTP id
 46e09a7af769-8645be14866mr1363562a34.3.1796946656894; Thu, 10 Dec 2026
 15:50:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210153108.27122-1-fourdollars@debian.org> <axrJ5V4zJWyArDjZ@ashevche-desk.local>
In-Reply-To: <axrJ5V4zJWyArDjZ@ashevche-desk.local>
From: "Shih-Yuan Lee (FourDollars)" <fourdollars@debian.org>
Date: Fri, 11 Dec 2026 07:50:42 +0800
X-Gmail-Original-Message-ID: <CAAT15mMFVDsEQfk2ZTrqMgHxj4QVgFvzjO42Ngzr1xRs4E=jJQ@mail.gmail.com>
X-Gm-Features: Aa3M54owrsYEOEogm9Qa4ZwVksTB35RWxlLxdydSKrYeNnlWg-c_M03Qzgi3AyE
Message-ID: <CAAT15mMFVDsEQfk2ZTrqMgHxj4QVgFvzjO42Ngzr1xRs4E=jJQ@mail.gmail.com>
Subject: Re: [PATCH] spi: pxa2xx: rename local status variable to ret
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Mark Brown <broonie@kernel.org>, Daniel Mack <daniel@zonque.org>, 
	Haojian Zhuang <haojian.zhuang@gmail.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
	linux-spi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_155058_935420_4C0C83A5 
X-CRM114-Status: GOOD (  17.63  )
X-Spam-Score: -1.0 (-)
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
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 11:49=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Thu, Dec 10, 2026 at 11:31:08PM +0800, Shih-Yuan Lee wrote:
> > Rename the return value variable from 'status' to 'ret' in
> > pxa2xx_spi_probe(), pxa2xx_spi_suspend(), and pxa2xx_spi_resume() to
> > conform to standard Linux kernel coding conventions. While touching
> > those lines, join the wrapped request_irq() call onto a single line and
> > simplify the gpiod_ready error check with PTR_ERR_OR_ZERO().
> >
> > Signed-off-by: Shih-Yuan Lee <fourdollars@debian.org>
> > ---
> > Split out from [PATCH v18 1/6] ("spi: pxa2xx: PM fixes, teardown
> > overhaul, and LPSS restore for MacBook8,1") and rebased onto
> > spi/for-next so this standalone cleanup can be applied independently.
>
> This confuses me. Mark can apply the first patch in that series
> separately. Do you have any changelog from that and this one?

Sorry for the confusion and the duplicate submission. There are no code
changes compared to [PATCH v18 1/6] -- the diff is identical.

After sending v18, I noticed a few PM/IRQ issues in patches 2, 3, and 5
that need reworking, so I mistakenly thought splitting out patch 1 first
would reduce churn. Please ignore this standalone copy.

>
> Note, it's assumed that your series (or individual patch) are made agains=
t
> spi/for-next to begin with.

Understood, thanks for the reminder. I will base future SPI submissions
directly on spi/for-next.

Best regards,
Shih-Yuan Lee

