Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E04B9606A684
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 17:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ug1Ap6E4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+Hsf5qH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=; b=ug1Ap6E4InJQKf50ZDHnEOHM/g
	REEjpUZuDv7aAFiybcJl+CIUi8iO2NmQp9yB0VuF0tobDlIj3/9VRHF6Z32fbyAaXuStktOUN80DU
	6q1ebxbaPK5UCNsJrlkp5p5+nu3wHgczb5EMB8gy8FMcWQMPY3boViJ3ecBHQpgZJaSQhpofdORIV
	xYgM1rbOX/EQb4i3PJ+5bFVLUYzonFewTjQfS0laLFLFJXUWr+OcWyulRW7oU2OwDjS9Fna2peVDe
	jkA5rIOF7StACMnh+Pi36Bfn+iUpZ03Y9eURtGfXIr249EZqpVfYw0ZYoKkdE0Bisu/QhDv3AdchO
	Qum77dNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmQQ-0000000FXMK-1DBc;
	Thu, 24 Dec 2026 17:16:22 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgmQO-0000000FXM1-0BK5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 17:16:21 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so1746671a91.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 09:16:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798132579; cv=none;
        d=google.com; s=arc-20260327;
        b=lqSKUheJ86BYtLhvFkkEEkF8r899HiiHrfZ3slpYO3DgS8+4IUDVhUXt9G9RFRPXC4
         EoPdyzXgonA8vX6Pb8sEyhmOZwC/AHRwbDZ8kCw15gANzLHAVlYDxAJy+eX1WdUTxv1h
         wTYiBKfmOTqKGsbOG2hzYOKJox3Cluwrp8lPUpUQt223PKqcdvSSGpnhIt3qm/dWhoGF
         3lBC2/xSom8ntdjugo2w7ItxBou1zqryvLDUdxeyRnFq4fD7cix4XoMbgkX47NUrz+f2
         qyCUvDKI2M/gp/7dYYCzcCNV3TaOUc+FMEjGp5fR4NR4yV8WaoEkRl+K4NuJ2Q6TdBHP
         cIUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        fh=4oV2AUMofZ5YzAds/Jnrn/1a6JBMlPIcEVFycjnV4mU=;
        b=Gluq5vUE5Tjl6R7EKsHjiekpGk7OJC+ocHo+2JZrLlfqK+45DghnfWfFSIppGl0Vfo
         KS/sTJpvOhsmhwjPc1ZW2t+NaVKw0kxEMvQVqPiPlwmGyVP9CqUrpsCLiOQ8WU6AgY/7
         +VP02sY1r/twX9PWjHph6Oidikdgg5EuuH80jvo510Teq6FH4dg2cqWAUjyvBlzr3sDJ
         v4WGPBL8WO9n5vznipTrnpJ1vKtp1ryv3e+52dZTkt00NyriF6ghlmbnNZfyn/pRGumK
         aWBoL/emmHxjI+Fo3vIXbj19qcsv25JpyDcjInAw/3WYdbVMMqfPP5FBmjw8LplQK9Zm
         nr3w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132579; x=1798737379; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        b=r+Hsf5qHaTNc6eioKGuzTeQjcbSIaDsRbeoWVlfENE+UU7CuBueUOv0jUZg2jakfJM
         prqQlX+tKmFQZucXH5iA6Ov5bjLy2m9vljNKfKjl889R4cwV0JTlFiIjnlSd9uS/MBBc
         qeJ/QR4+ry+sPKeoN24ma57LHSQM7/QTixHPCRXYODSN7wgtlQDv518nX47u3c9HM13t
         mH/BzmnSHEpLdYNEJ4hIaiAW2akPzGc0OQwLnUVkrh8XjCanqxst7Q/h48JmYdnRh3/R
         Pco/KotkU+SYd/i3TiEPoMNXm8lU/aeV+eQxakK1rP5Pr5cAh7BWuQF9eVdYvuBum3xT
         PuCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132579; x=1798737379;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9OzniWKjFEP8XanONml6tH4vGO/4BJzpGdG4aoIox9E=;
        b=jZbdxTu+l8OMD4L2rRBUVuaKwLuMKkfXC2zp+gQ8sMdvjzRyOZpvax0A/Tv3tbIPjr
         sOkcU9VfQd5fmuafmD+MrI88Wbo/9mfXYoXWN9KIxwgZ2iN5Xn7XygIpXEO5Q6VLKrA5
         BnX4gcpH8HN3j7avKLSG3tGoKzKFftM6tKml/J0P7h5Ul3UXI0i1SYMHJO8mpbn2zrw2
         uiBad7Bk6gPSCyz9dqC11fRbsev5SRMoveSXRLP0YvkM/acPpzZLjoViEoBJm83OffKG
         du4YhWY5DfK6ieU3nYsbb9SVwg7CkzvNB3XLVFeQDwK+ZIjwiIwpG/Avi3bTGjLAZS8j
         iPTA==
X-Forwarded-Encrypted: i=1; AL+hErHC+QJ+twgwPiNQ1eMTrbWlBD+OOsGVG31k7kfZCp2fXuPUafFbL0DANLSoI3Xb84GC5P+gL8GsdYRwlz1tj6C+@lists.infradead.org
X-Gm-Message-State: AB4q+uEb5FlsKVNmE/m1fVU/XAz7Zuv7b8JOIV6Csd66/jWdqNgnSkev
	OS7fAsnpn1UP0d7VqILh+B1DoIyQ44KBGJVuH/Z4EPg4DKHnfdThj+2wfrNltFVVF7Jkc9tzk7t
	qtOi/gm98G+PmNFhJPyrcljX/BNiLaEQ=
X-Gm-Gg: AZFdTZcMpfGUpApdn8dz0oiPUsdB1a/qNb/kOn/9LfRDL69XoaSpphQ0gh/BZkoShBy
	UrkirVbr87DgOsun3YoJRTG5m7OkXv5XMqGfavMA1/+NmTg65OfEt2RxwqQAQrVYxOT9kGK/qK0
	gsWyFNbkiZTWF32EECHWztWY1rv7OBbJloivyC9jJ9qx1S581fEZbmeGVKGb4lsBY0WD1TvTNHB
	daN2xtKeecQ5n+/MzE6KMmVBfsOwgvQ5gMHC2OntNFOirYfgl0DZSMEB+at3D1DMYcUSxEzevJW
	G/PQ4YKu8KVNyEG0aIa8/aKTO5x/gbVXEr+cDZRW5xTtVCUu6q1l8hQF9KWVv/jgzryrfLJR39R
	/F3XFck+68a5v2UdAnUCU6l49aY+6EBLS9SdrevkL5iLBLREC3wDPxEKd5lSvpijhdWlx8a2daF
	qXADSiP4uzxU2FPZ6I+2zK/DFwRBOACUP4Glc=
X-Received: by 2002:a17:90b:17c2:b0:3bb:9469:3fa3 with SMTP id
 98e67ed59e1d1-3bbbb44e530mr9448083a91.11.1798132578682; Thu, 24 Dec 2026
 09:16:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
In-Reply-To: <CAL_Jsq+ZMV6XK6auQ=PjOm+RCycWPqm-_MSiWB7kEz_7S_gMsQ@mail.gmail.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Thu, 24 Dec 2026 17:15:50 +0000
X-Gm-Features: Aa3M54rjM0FH9d6pBKpupYO2_r_4sKchJMFpRlUjemk_oymFSNVMVB3YVA3BRfc
Message-ID: <CAAxh=js=o_fA7PaOoxkW+w9VwRtv34gRL05N1QorKbJbPh8obw@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Rob Herring <robh@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, "Alastair D'Silva" <alastair@d-silva.org>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_091620_099693_856BEDBD 
X-CRM114-Status: UNSURE (   9.14  )
X-CRM114-Notice: Please train this message.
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

Hi Rob,

On Thu, Dec 24, 2026 at 1:39 PM Rob Herring <robh@kernel.org> wrote:
> There's warnings in linux-next related to this or something else that went in:
> [... quoted warnings ...]
> Please investigate and fix.

This is a merge problem in the pinctrl tree, not the patches. The
current for-next merge, 0ddc3f619a63, resolved the conflict between this
series (fixes) and the V861 binding (devel) with the old file, dropping
both changes.

Linus, the file from your earlier for-next, 38ba73aad949, is right; with
it, dtbs_check is clean.

Thanks,
Pablo

