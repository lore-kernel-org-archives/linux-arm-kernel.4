Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1036D606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mv6oFMK2;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=PNTZb4vq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mqq9hwgcrvGhtSMso48QQW3pjoqRE6pw57oNaeMIRXY=; b=Mv6oFMK2kNVdsY6UdJoSMfeXF2
	AkHR4P+yvSkqt+oBhxaQ+xd9nbWkPm5k5hX2RFeEayaMFGFvyeJJxnZraC8PlzbM9/2HysOzawXtc
	oBBmQpjtcc96dBowGNYjJZyctN2UyHALcMeUtUshbgU4xH/R/LnvLDtUrMrRQKg1RDhDHJZSMzgOI
	VCjhHY507TcvXkMEBr70IObaFwfUVN1PMPd9Wj7EipTEZ9mbazFxGUPdSO0O0SWGU0KRyCDGGDEei
	/DfbQWiVcVCNzJJZ71sbVsGZU9csijfcTvWNyJP05+ljPrDRJr6p2/LmK2JFEaocA0nFHBv4zp9QS
	c5Ecy3QA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEmL-0000000BX6q-0kzt;
	Wed, 09 Dec 2026 10:20:05 +0000
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbElC-0000000BWxL-1TUi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:19:22 +0000
Received: by mail-dl1-x1230.google.com with SMTP id a92af1059eb24-1a2761c69fbso1669519c88.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 02:18:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796811530; cv=none;
        d=google.com; s=arc-20260327;
        b=eRekxc5yv2ytblTw2cfv3gcG/2pX8WD1TrIT1xdrVUe72V/e6GXgii2jiPYZMEsfxs
         Wc2pi+Z/Fv2l5qxuIQm7KdYs2oRh298X+KPixy5vEPfcpSmSGSnXLoI1fg/muS47ZLWC
         5tcHJgQgYAdDpDIRx2/MMj/v4kQR8HUHhz0hw3pBoyQNxhztpDgMfqAQcA1t1McYcZ/X
         ndXe4faYIAWxitQWk/XaREbv9rG9FYGf/mqP3B50zAuyFIuLPEtoKQeHOIelYTAFtkS8
         xLdu2vG4kAz9gLKHqCQuHGEai8UIFZCG65xOI5pwrie23KtjuMjPByrpsP5AmsDoPm//
         hX7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mqq9hwgcrvGhtSMso48QQW3pjoqRE6pw57oNaeMIRXY=;
        fh=+cXUkGrS2XudmUCMDLliXJL4Vay1BVPEIxGde854gM8=;
        b=VTE9PYphNtkg5oe2/ajsNmsmboWuYiHY8DmrwCAFqGk3H4OczvrAsLahPBjGvtwvBp
         2KCus+QHAZXeaDOJrziBvgCTkGOXJ8b74f8qFyrAKcOptx8uKEGWg7HL6SjjxjQEawIc
         BUmqmDYASSmbukJvV66cMi83dxQd5P3IZ4/x2LFIc8v/sFxGY4a8X9JQhXB8MoU/6SxT
         e4Il5TLlJ6vwHAQj3KUAD8DeK9wfDNQXqN502BUG0BlqJvZ0U1FuWeihXw8PG3V2E/1w
         L1Qygtxg4E8CqIocTgzVXWT+iZW/5PoTqJyjG5q5kywU/QAdhLB9A976Ecj+bdi9fYPf
         H6Rg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796811530; x=1797416330; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqq9hwgcrvGhtSMso48QQW3pjoqRE6pw57oNaeMIRXY=;
        b=PNTZb4vqj5OZkhQzYYVTY1EgnQyEAG97lFaJu6atFTMxDNYevAe8ZfIo0me42E0S3y
         C2I5+SKyL9poSHjvb6siggy70v3kl+eW8Up/EQRyx4P31UEz0czYtQM8jQiOMimtK+eK
         iYHVumip/ltMwGqH+KhWAKAIZbTUmz0GwGeMg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811530; x=1797416330;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mqq9hwgcrvGhtSMso48QQW3pjoqRE6pw57oNaeMIRXY=;
        b=APRc61IWITNp0WMbe5DgIRhKorRMGP/jpmHRankQ8w7BLeCDcdA9PDvyVm0frJDzx0
         xyM/MgXKPfJtGz2vStjY34Ey8vr+y5vb9KR+INmi739fZbzDKKSHGYSvc4WCEZDNCZC+
         DAtAyCoWLDC1Nztt3b7/IP+HPiTw8IdO2A5nLJ2ZxcU4cj9qh8iz0DBbcWylx5aBdMzR
         5QrOl0uHSjyC2lfZHbHAHSihlnzTaBKbQiVIk7PVW+3XchcyXjGbP0mav4Kw0O/c7IsP
         Kwt5yYxox+v36zBcrHwmLrN7WOEHI2KtU+t2Um2n9RDrOEtwDfTc8VQ16WKp+udIcyXW
         crwA==
X-Gm-Message-State: APuU4Z+IxhnKgu8E9Qdfy2v3iMj2oaLMLBx7iJQK08Y2G4bZr4G/SQzt
	RbhaSeiq7iOS87OiniQf+Wm0CgahGgtC3w0TuHVv6aLWC6yl6B6qlwJb3CKIO+njI2IJyxNiytw
	cAqQ95kNDI6ps4brL+yiNg9MDojHtUTPWT8fzRtrXOg==
X-Gm-Gg: AZFdTZdVS84twUthFRHb7idDFYX3ZjFGK1wgk1GPlW18TsmdolK14XNJr0CYDNmmzkG
	o6TkhTDYQhsmeEJA0PfVDEKext/KDoGeg6/4K7b4V5aTSGv0ZT5mfkjjWlv9hOLr11t6eUi1q0B
	VRO+lwu3JkNE+ba3Tj5VOTdKKjZAsp4onuxOoYJpWUZMBf41XtNXLgV6FZJfY1gFR+UzmQQOeV4
	ERU/DlZ6P5JIqhvbYi2ACzn4FFOAzw+rltr4ttF+DUslJ+7GL2q7fxOFcar5i4HdNCDBERrlge9
	NjAfQe3UhvTOvllHDPldJi492/DvPH/poQJu6JHhYxvj4KpRRU0Br8ORcWA3AtZ0AVhcYyMKC1a
	TzhxNXL3ZzRIfTDaqeUY3fwM9dFthnINGzlDp6w==
X-Received: by 2002:a05:701b:4247:10b0:1b3:a22c:7f37 with SMTP id
 a92af1059eb24-1b5fe8e31f1mr1892462c88.39.1796811530132; Wed, 09 Dec 2026
 02:18:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208073144.2257688-1-emfox@debian.org>
In-Reply-To: <20261208073144.2257688-1-emfox@debian.org>
From: Daniel Palmer <daniel@thingy.jp>
Date: Wed, 9 Dec 2026 19:18:38 +0900
X-Gm-Features: Aa3M54og7wvC_i5CfKDcJrkLwyDnZKWL5LA1czDoD26PfC3i0zS_GqBQDjXFJcU
Message-ID: <CAFr9PXng9w7uwU7ZA6Aff+2mGsfU=WmSn_sZOVLrRpWzctvfgw@mail.gmail.com>
Subject: Re: [PATCH 0/4] arm64: mstar: add the M7642 SoC and the FFALCON
 65S535D Pro
To: Emfox Zhou <emfox@debian.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, arnd@arndb.de, romain.perier@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_021920_502965_E61A009E 
X-CRM114-Status: GOOD (  13.31  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Emfox,

On Tue, 8 Dec 2026 at 16:32, Emfox Zhou <emfox@debian.org> wrote:
> Everything else is deliberately absent. eMMC and USB have drivers that
> work on this board, but they are bring-up quality and need cleaning up
> before they can be submitted;

Are the IPs used the same/a variant of the ones the related MIPS, 32
bit ARM etc chips used?
I have ~700 commits with drivers for almost everything on the 32 bit ARM chips.
It'd be nice to get some of that cleaned up and mainlined.
From what I remember some people managed to get my drivers running on
the MIPS chips too. :)

>ethernet receives but does not transmit

mmm I hope the 64bit ARM chips don't happen to have the same issue the
32 bit ones have where you have to manually flush the memory
controllers queue for DMA to work properly.
I have a memory somewhere in the back of my brain that ethernet not
working properly was how I worked that out on the 32 bit ones.

Cheers,

Daniel

