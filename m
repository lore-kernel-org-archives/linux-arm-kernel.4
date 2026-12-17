Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA8A606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YbaqJSAQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=js+q7eYg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=; b=YbaqJSAQFG4mHU
	237WNIggVshjDMU3N5O2blNoLhR5kEUE2sl62gpBzV8ZRdvA/BiiMMP2pWoivX0RlSOdgfLQ1hp/i
	infXqUqN98oOc29E/O3cWsnTeQqCd4pN4SFFtGavjsb/3Ls1qTCyaWHYUi8IxCzykCojX1xaRFAbV
	uyV5d2nlPuUUyMt1Cg8H48HotpgC0ywFo0UfhrKvi9pZDlrhHFVetKZA0gM6xoi4gKFSLxT1z6fBu
	+2HUdUbJprgA5q0NsRxbvhrp0vR2O+6j3QVKBqT/oijBSg45iV30DjujY/50+oFRYTyunYMTOisHp
	kWNTk+MWLVsN2NkIeXhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7jo-0000000GCXy-3zE4;
	Thu, 17 Dec 2026 09:25:25 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7jY-0000000GCSw-08AP
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:25:09 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd81927addso4231955e9.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499506; x=1798104306; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
        b=js+q7eYg31tnOGrd//dJODnvo1Gl/DsZP1YsdTizK4SMOPwh2+4f8W3WasPDm4Xywk
         30pNsF5K4oKIXZD4FQvMBdbHwzPDtsyqz/mnQLYrpT+1GEmto86Rhpc2J05Y3q1gOaEQ
         Q9QcX2xelSfhiUR8kWRbdmZ6OjiayFcYfFEe2wbYtLNOBUnuHoXU3O9cZE2MFXWZZ2XL
         2EO1F7iuvhHIIGmkYEgxk8DJE48PpuD5B024ALJc/4Y4eH7QDKuqvTf7+o8lkgvWpbjd
         OOdGm5HiCB9RivkmKuHG8+Vfd2L11riHK1fWtxTNBE7pv4hSQZ69tyRzA7pcAzbp1SQ+
         LSTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499506; x=1798104306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
        b=E+to7OIV/TJQ2aY4sLoADgc+cBDtAhCp78j+8Sg7qCzdZMCNIXCt4Hw2rvwRqmUil2
         YKJDLUjYa5m5pYN0Ep23Ad1dqqC7ZWDjy5TZHT9wcEyz/UpPYUbKQ+shzZ6lUGDBx68m
         AfQwQgndnny90G+eUi8UCVyxp5IcfUI7nmIDKOyVjxBEllnyyAwpFEHEOMI5Aiwxxbvj
         tp4cU2J7uaCQ96eggOtr3Tc2HrGqBxp4rtq+E9V7hNvpV/l1aVJyGJVV9OwPb4aAMTvE
         3Nn30uGIEioANokmI6aokD2gs4Ezh2Mt4XfzkepCOuPBqyaVsCZsJkQ6vLsKQsKSjG32
         DA9A==
X-Forwarded-Encrypted: i=1; AL+hErF0sSC6a9B2ABiXNcyZTCFFUMGasmO27d3PjJF6Be0RcHw19Fj+nlaUwkgJMSSDZ9GqrziAiDa66LQNV0iQ9VaD@lists.infradead.org
X-Gm-Message-State: AB4q+uF7i1zr+qYllKKHtBDR4tMm3DB7UUglaLkXLMZR+kP2Y03QfrK/
	nr5cO8OGJ9Xt2QTTKuJqCGwF1c94oP6cTPOYmSrKqwRiIl/uhqRIjLXD
X-Gm-Gg: AZFdTZe5dBT4oT/yHgG2hExCcD/SaC3+QKVuHGJlQ7RQfEfbuUleNVcS8GZDkPtukoP
	tY6Qw9MEG4JR+1HJ4lcTiHzjnAhtSNZbHq0fr/GzUdy/0+bE1ReNTE3pX603ytfz/psAU3waRl/
	pufBQMtTxm5FHcSa4B+YnhABOAQaWVWJ/d7CgqVNdqJimaWVodgmNqf7cX/xNLFSvN5pJUoYXSQ
	QmBt9Sa/2a7bma5IKbFYq7MbUBmev7siqUmfL8HQ1n+dPAdNW5ZLO2QWH8IVXQb36lGh7cgYaiy
	1steBc84YECp5sN0NBq7oinR+UheHffhE4HtlMtwwJaoseXmqlGEvMNEsz1gKM8H3yPWAOo7q2V
	ymvKqdKwAvdt7KnbHn1zAqX114FsLPpnUTtKfp4C21rrfYlmn5ZJIRMpGF0BQTT5F5QJR3x8qR4
	WPsbFLlORtsm0bQkd+4Gdkhsqg9wnQjJCAMoTL3cWW1lm8jtC8pXs9naQzWNHdM5UpxZgnSnTJd
	THaxVEYMilAb4s/kysctNop2q4aLiO52M42Pb+GpVeckPBhR9bgYaEHXFSTGfmI9uYopPt7gJUO
	YSSW7utYwEEiGcqurN398dESi1GB10FnY2BqCxDdPsS9v2uZhTIp002Y7OQxoSBmXzoUbh+F
X-Received: by 2002:a05:600c:6749:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bd9df4e1dcmr21719595e9.2.1797499506041;
        Thu, 17 Dec 2026 01:25:06 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm100320425e9.3.2026.12.17.01.25.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:25:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 10:25:03 +0100
Message-ID: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_012508_084265_D579C144 
X-CRM114-Status: GOOD (  10.06  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
<james.hilliard1@gmail.com> wrote:
> This seems like it might overlap with what this series of mine does?:
> https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-5236b215cfdb@gmail.com/T/

Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
H616 patch, but without the RX trigger work.

The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
A523 setup as it is, with only a new compatible.

Would you like to add the D1 to your series, or should I send it on top
of your series?

