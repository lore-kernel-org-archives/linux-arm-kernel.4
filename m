Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F049606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 19:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q3dD5Dib;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OKcMmLMZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=; b=Q3dD5DiblcxpOd
	6fr8BIktq+fJdsef614rfX5rx3vaTxFo1VXDmguUOKgBo04x0hYo4YJbYFHM7OETzmCyfw5Pitv7l
	TOhjFkhnjfA0cqNvcam5rKqAshEV6pcnu72fu0qEnfagkSbS/RfOqNpf0ZEiC1cQy+pOh7VCkVUpK
	63IhaqrcdgvkJRiCCvN+UOWkoxe2bJf4KKI5oiCl1wKKViJ9cUss6vn/wB57EyG1La40gfwH3UU0l
	CjGHdv88cPHGEOlBqBr7LB1CeT1cwpPXfngC1ADSZeTaK6SF5DJtiCGkR6fBxffe5qtt6T6dwcpWW
	T2YdgErJunkspct4WACA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGrr-00000000Dy0-3gdd;
	Thu, 17 Dec 2026 19:10:19 +0000
Received: from mail-ua1-x92a.google.com ([2607:f8b0:4864:20::92a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGrp-00000000DwK-0wAH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 19:10:18 +0000
Received: by mail-ua1-x92a.google.com with SMTP id a1e0cc1a2514c-992f6d8cb51so233903241.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 11:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534616; cv=none;
        d=google.com; s=arc-20260327;
        b=Om5IA09+Itnv/KleU7zIilfwvSwXfmAR9MNeKyz/E0C+VQTWvECY2VCvi4GpVHzHM6
         d0RKqzeQUrlYNq9dCOW/1WIswu3DtgrcxaZQR05yWq1LTcps4RyKJWlv8gqZaL0HyBhO
         MsIQLWIdb92/JS92EU9IgKhIm+eu9Ke5JL3g9bGSWDg/Hsyh09DYgBfJP8IcJewS2woQ
         817PHjqnewwKG9PLAKGXFS8ZZeWNygmfitRStSWGwqzV1qshorsP7840G01GTSDZ+fbJ
         Gl56TfYmE7nBffJkpA+q8CGCaNlFvUSGRqXj2XIMszQauh/z95qm6HkXT0Z5O3w7qY8z
         7SVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        fh=c/wArWSC+Kt4S9S4XLXcEZ/n5d2PES3NmzH0/rFl9kU=;
        b=ZG+M2hIzYXmpRRF3sJTI6e1DKl7riDjfrbFXr3qEX13QaA17T4WlNvC3baOqQFLZFQ
         C7+C9tN0Iu4/YU6D/pz5MiFKldh7qPu6FouHQGo44BWMpipj6/On3V8zwGmuABgup/tw
         mf4AHzkbZetZVG3ivqkhMNJ9Rnlbaqwn04LEFi9r5SW+ur1BDVKPCFs+JBVKgw+q4dex
         nZ2K3qGcrsfbkkIAxpQSJeBww2YL+vUqDDEhC7qmYwq9RL/tRzeRcW9YqAlFgI8h2Dpc
         1nWrylAA8BgDvTb2DP5Nx/7sLfDyI3n2Oe0kAABG3/TMyPw4L4iXu12syleILR4OL2ro
         SDRQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534616; x=1798139416; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        b=OKcMmLMZswsQA/Yk7mZGZ4tYWWH8EsFKBYCB1k5X/ljH6YwAoLI2GV/vwqFnmV5Kiy
         Zjfq+934kfi++M7np9PGLcHNJSwrOOOgc6N/LjdbnKsPz465OkBu9ZhilIrBDUKDy8tN
         Gej6x2mHtrNXiABdbunds1be0w8bF5pMw1+F2b6iGr0BM8naNJz6aiSwkOhtXiB5HgV5
         W/ZdkmBk+CfAbBbQlsjEiwRVCr+6MQm3k8uhbjMD9a1QBYvzDvLThHXqsMn6z0hMuXoS
         qSUSa3sfWRMEo3NqX6a5tsDKZ4kiOBpg34Qaxyu4ZZ6cW7228jnm4wZkcsJX6So7xYXt
         StTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534616; x=1798139416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s5aqagdXl0Al7pwm8u7/ze95dDtVvhrwDW6DDrbr368=;
        b=GBwUwEthVs2I6WzmVhW9/DDhaQfN2YfleGZVQvfizr93iIDzHCUE26hQrjfIX4A/cY
         aKbsP6XCcZab9ZygpobN6UjvtuEknPej6EOZ0KjoFKv+t4P0QHyMUH9dFnhP2VlbkCrG
         iUdYtbjtgkzOaJje+wHa4QIlY/E5BwQ0npRyzlWMvU+kyiMoGWogkDIda3TMGhrveuQp
         xNsehEq93hqtgDc+0M2SFbiC+Va6D6w2pdW6t7O/boksk1uYVZrMCAXWdwAn83LxoXKX
         h3waYa7ITWWNUglldU9mv22JgbDueDTN8DTVDepW3xjAqu8ojRMt/yXkIQSzZkQZi5XQ
         C/Zg==
X-Forwarded-Encrypted: i=1; AL+hErFat4gjLBfLRvo0e6QCt9KIOfxCkrx0dWJYdgWvzSLTdu6vR5mYE8FykcntubfBH8gNeWbKe/v6hVTEBFjwb+93@lists.infradead.org
X-Gm-Message-State: AB4q+uHovEESYljlpnNJKlvDPRGvYejK7+PczPQdIZTvTr+6rnmi913k
	09h/KURQbGbJgJumHV1vUq2HDw4/mYxxVt0oFbr/I0gR7XqIWdgqJWi6c9b4f65nhqgZv+37u9I
	JDVYhdsYMezKTkLcjcTRWuVw1Qcaq8N0=
X-Gm-Gg: AZFdTZf6Lu+NrCYkS7R0q/Xbp/2e5YRSeqgfBB1SdijExSTiGiH9pRLXVLa8acnVl1V
	uBQwRi5esH1p6y8G0jchyeEvgiLenpskUIQrMoH89Hb7JExSMKcghL6S/wrDJSyn1EMmCAsyd2B
	BaDLVxIJ0TYs+vjpmMc4djASMnPiholY0vJ8Lqn7QS0M523kZK0AjRHBH04DP51Nh0iuGqB6jFa
	5CrIBTZvWRs9w+dTpRUma1nnRVZUvvmFFGsQwRB1VvpSJ4ht1t3p2LpRp0/CLadQOwWPPdSjcRC
	vdT73PDUqZlU1nGBuyRSAWlbrLJlmwomWdCcHu+Fu1OLnJCSyzdwvS6OmwBtRQuUnUgruZqfYk3
	cfb8rJwsJtffG78KACLWQZQcCygxPOaqHRfcF1ONUOHqFoAYlHpXQjLw2R/lD/EfyAlI2FZPffl
	3oKM9IE8XcZjQHz17D77YUBZV1YGNyXCCjFxEBST75r2tUhjEJ3nnAxZggPJoCYelrKz5d2hxLA
	Hd1QoWggVeEtWDlHhqbGK75IMksWT4RDMe5W9FzAfYkRt6qLTGK
X-Received: by 2002:a05:6122:8f0d:b0:5f1:a88d:c159 with SMTP id
 71dfb90a1353d-5f1bfb63fa5mr1845027e0c.5.1797534616012; Thu, 17 Dec 2026
 11:10:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
 <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
 <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 12:10:04 -0700
X-Gm-Features: Aa3M54okbulSmajx1LcVjzePrdfM7c7IFXmDtkngKLIJaWsc4r13rAh_PtEDgS4
Message-ID: <CADvTj4pswFZkdpbJdU4gzZdMo_tXAfR5WLuWcgaxYKNb+VDprw@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_111017_272320_F9B649D3 
X-CRM114-Status: GOOD (  13.13  )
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

On Thu, Dec 17, 2026 at 2:25=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
> <james.hilliard1@gmail.com> wrote:
> > This seems like it might overlap with what this series of mine does?:
> > https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-52=
36b215cfdb@gmail.com/T/
>
> Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
> H616 patch, but without the RX trigger work.
>
> The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
> reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
> A523 setup as it is, with only a new compatible.
>
> Would you like to add the D1 to your series, or should I send it on top
> of your series?

Added D1 support to my series[0].

[0] https://lore.kernel.org/all/20261217-submit-h616-uart-fifo-v1-v15-0-619=
03c94db4a@gmail.com/T/

