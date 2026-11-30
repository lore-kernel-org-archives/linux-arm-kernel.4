Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CF1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 20:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WKwLNjOk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dRG4elLc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZYX1Z0TBslXVkPNohN43ZsO7RJBHNprSVIFfidKoTP4=; b=WKwLNjOkzk298s
	q8XkexPi+LHdFSzZQYIULBCQR9Xfg8TEEAxOopBVMlIABWMX9N1LGigyTLVjBYSeIcbLWhFbhLM3V
	r1/LcXuBS2Z/WIqfkQ5lUF5P5hytXx3pJCAOVw7sC28rgLKDNYSE7KT+3m4avbEw9Esrf2fBBu1Cy
	4y+6dd7TbigfSsHX/xADQNsyafo0VTrofcRHOJuyYgMYubS3mVsSLZcmqYHNQm1vKrCrLtqAejD+Z
	gdB4PbSDNEt+dFky2UXKSJ8Yq5oydMR/XggWYOLLSMGS54JLpLpYbUPjA2NhHB8uQP2BClqgm93CW
	48NLCQHuJlC8TwAxtBqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8J2-00000005pbo-3DwD;
	Mon, 30 Nov 2026 20:49:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8J1-00000005pbd-0Uhg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 20:48:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 73D3E40292
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 20:48:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52F7E1F00899
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 20:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796071738;
	bh=ZYX1Z0TBslXVkPNohN43ZsO7RJBHNprSVIFfidKoTP4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dRG4elLcF/M4vl2eSry4qeN8nZU3EQWFyOAw5+6SIsW1+f2vgASEl4/us/ZOKAuwl
	 rBOFKe5qBM4V/om1kcBJKLJZCRK29kEq9SqzZ+bU+RG4R/aIOTP/JqLiSzXA9gD9O7
	 XNtDd/CzJaVhC0FTYsBY3CHqVt1vtZpBauK6mjg2ceIefz0f/X768muZsBcGQqi9hK
	 SCV98E3u31p/tNNnv8s/MVXrH211xUU+5BQzeONt1lPrkvBT0GtyQRDGDpk4VtOTTM
	 6Ie4jOE4oV8LGvU2WXwPS2zqMuj+FvUxFwcZXkGMBKLfYC/R0oBxv1B41IUbenIbzs
	 CiXOeKbaw018A==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c1b8120565so6988613e87.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 12:48:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErExzzsEhWPZFmlO9rXX7QVGleYnAnILoy/liBY1M7h9+yd0m8W685S8N4XeKgV3wnuBjZxR9Xj7WmpZaSdBLn3e@lists.infradead.org
X-Gm-Message-State: APuU4Z+ueBbxsi5qcLc7NqcGcysdtObRQUH03gouh2FxuwWauJd11FjV
	dxufvleV/3VJopuP/fwn1Jsbm2WsCCte0CqOdP3gST2eSFwGgTx2Q2YaQxiBIfz2wZ5VfEGsB+e
	U/qvzpXeX+lmELh4h2k/vVeVvSYOmkmU=
X-Received: by 2002:a05:6512:1045:b0:5bf:a89f:d46a with SMTP id
 2adb3069b0e04-5c1bc6812afmr10563270e87.7.1796071737105; Mon, 30 Nov 2026
 12:48:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118111816.2483052-1-sai.krishna.potthuri@amd.com>
In-Reply-To: <20261118111816.2483052-1-sai.krishna.potthuri@amd.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 21:48:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLkq5t4Ro+v0-2aNFG-vtguEaKRAArb_ZGeOAz3tGs0vRA@mail.gmail.com>
X-Gm-Features: Aa3M54r1r5WBVGA97ivik68TeAiFbafvtgypFbojxGYRYa3jfncGhbxNmEKg3C8
Message-ID: <CAD++jLkq5t4Ro+v0-2aNFG-vtguEaKRAArb_ZGeOAz3tGs0vRA@mail.gmail.com>
Subject: Re: [PATCH v2] pinctrl: zynqmp: Ensure function names are NUL terminated
To: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Cc: Michal Simek <michal.simek@amd.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	saikrishna12468@gmail.com, git@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 12:18=E2=80=AFPM Sai Krishna Potthuri
<sai.krishna.potthuri@amd.com> wrote:

> PM_QID_PINCTRL_GET_FUNCTION_NAME returns the function name in a fixed
> 16-byte field and does not guarantee NUL termination. A 16-character
> name fills the entire field.
> The driver copies this field into a 16-byte buffer and subsequently
> uses it as a C string. For a non-NUL-terminated name, string operations
> can read past the end of the buffer into the adjacent groups pointer.
>
> Reserve an extra byte for the NUL terminator and explicitly terminate
> the copied function name.
>
> Signed-off-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>

Patch applied!

Yours,
Linus Walleij

